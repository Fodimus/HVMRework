"""Read the client's packed 2D rig, atlas, and the visual timelines used for figure sheets."""
from dataclasses import dataclass
from pathlib import Path
import math
import struct

import numpy as np
from PIL import Image


def matrix(x, y, angle, scale_x=1, scale_y=1, shear_x=0, shear_y=0):
    angle = math.radians(angle)
    return np.array([[math.cos(angle + shear_x) * scale_x, -math.sin(angle + shear_y) * scale_y, x],
                     [math.sin(angle + shear_x) * scale_x, math.cos(angle + shear_y) * scale_y, y],
                     [0, 0, 1.]])


def trim_rotation(angle):
    return (angle + 180) % 360 - 180


def load_regions(folder, roots, atlas='skeleton.atlas'):
    regions = {}
    sheet_cache = {}
    page = None
    active = None
    for line in (folder / atlas).read_text(encoding='utf-8-sig').splitlines():
        line = line.strip()
        if not line:
            continue
        if ':' in line:
            if active is not None:
                key, value = line.split(':', 1)
                active[key] = value.strip()
        elif line == 'skeleton.png' or line.startswith('@'):
            if line.startswith('@'):
                relative = Path(line[1:]).with_suffix('.png')
                page = next((r / relative for r in roots if (r / relative).is_file()), None)
            else:
                page = folder / line
            active = None
        else:
            active = {'page': page}
            regions[line] = active
    pixels = {}
    for name, region in regions.items():
        path = region['page']
        if path is None:
            continue
        if path not in sheet_cache:
            with Image.open(path) as image:
                sheet_cache[path] = image.convert('RGBA')
        def pair(key):
            return tuple(map(int, region[key].split(',')))
        x, y = pair('xy')
        w, h = pair('size')
        ow, oh = pair('orig')
        ox, oy = pair('offset')
        rotated = region['rotate'] == 'true'
        fragment = sheet_cache[path].crop((x, y, x + (h if rotated else w), y + (w if rotated else h)))
        if rotated:
            fragment = fragment.transpose(Image.Transpose.ROTATE_270)
        image = Image.new('RGBA', (ow, oh))
        image.paste(fragment, (ox, oh - h - oy))
        pixels[name] = np.asarray(image)
    return pixels


@dataclass
class Attachment:
    kind: int
    texture: str
    vertices: object
    uvs: np.ndarray
    triangles: np.ndarray
    color: np.ndarray


@dataclass
class Draw:
    vertices: np.ndarray
    uvs: np.ndarray
    triangles: np.ndarray
    pixels: np.ndarray
    color: np.ndarray


class RigReader:
    def __init__(self, file):
        self.data = file.read_bytes()

    def shorts(self, offset, count):
        return struct.unpack_from('<' + str(count) + 'H', self.data, offset)

    def floats(self, offset, count):
        return struct.unpack_from('<' + str(count) + 'f', self.data, offset)

    def text(self, base, displacement):
        if not displacement:
            return None
        start = base + displacement
        return self.data[start:self.data.index(0, start)].decode('utf-8')

    def next(self, offset):
        length = self.shorts(offset, 1)[0]
        if length < 4 or length % 4 or offset + length > len(self.data):
            raise ValueError(f'Invalid record length {length} at {offset}')
        return offset + length

    def mesh(self, offset, kind, name_offset):
        count, triangle_count, uv_count, _ = self.shorts(offset + 24, 4)
        vertices = np.asarray(self.floats(offset + 32, count))
        indices = offset + 32 + count * 4
        triangles = np.array(self.shorts(indices, triangle_count)).reshape(-1, 3)
        uv_start = (indices + 2 * triangle_count + 3) & ~3
        if uv_start + uv_count * 4 > offset + name_offset:
            raise ValueError(f'Mesh geometry crosses its string data at {offset}')
        uvs = np.array(self.floats(uv_start, uv_count)).reshape(-1, 2)
        if kind == 2:
            vertices = np.column_stack((vertices.reshape(-1, 2), np.ones(count // 2)))
        else:
            weighted = []
            cursor = 0
            while cursor < len(vertices):
                influences = int(vertices[cursor])
                end = cursor + 1 + 4 * influences
                if influences <= 0 or end > count:
                    raise ValueError(f'Invalid bone weights at {offset}')
                weighted.append(vertices[cursor + 1:end].reshape(-1, 4))
                cursor = end
            vertices = weighted
        if len(vertices) != len(uvs) or len(triangles) and np.max(triangles) >= len(uvs):
            raise ValueError(f'Invalid vertex index or UV count at {offset}')
        return vertices, uvs, triangles

    def timeline(self, offset, slot_count):
        size, kind, count, target = self.shorts(offset, 4)
        cursor = offset + 8
        frames = []
        if kind == 1:  # A slot replaces / clears its attachment.
            for n in range(count):
                time = self.floats(cursor + n * 8, 1)[0]
                name = self.text(offset, self.shorts(cursor + n * 8 + 4, 1)[0])
                frames.append((time, name))
        elif kind == 7:  # This runtime stores the complete slot order at a draw-order key.
            for _ in range(count):
                time, length = struct.unpack_from('<fI', self.data, cursor)
                cursor += 8
                order = struct.unpack_from('<' + str(length) + 'i', self.data, cursor)
                cursor += length * 4
                if order and sorted(order) != list(range(slot_count)):
                    raise ValueError('Invalid animated slot order')
                frames.append((time, order))
            if cursor != offset + size:
                raise ValueError('Incomplete draw-order timeline')
        elif kind in (0, 2, 3, 4, 5, 10, 15):
            # Slot color; bone rotation, scale, translation and shear; IK and transform mixes.
            width = {0: 5, 2: 2, 3: 3, 4: 3, 5: 3, 10: 3, 15: 5}[kind]
            for n in range(count):
                time, *values = self.floats(cursor, width)
                if kind == 5:
                    values[1] = self.shorts(cursor + 8, 1)[0]
                cursor += width * 4
                curve, control = 0, ()
                if n < count - 1:
                    curve = self.shorts(cursor, 1)[0]
                    cursor += 4
                    if curve == 2:
                        control = self.floats(cursor, 4)
                        cursor += 16
                frames.append((time, np.asarray(values), curve, control))
            if cursor != offset + size:
                raise ValueError(f'Incomplete animation timeline type {kind} at {offset}')
        else:
            return None
        return kind, target, frames


def bezier_percent(x, control):
    left, right = 0., 1.
    x1, y1, x2, y2 = control
    for _ in range(12):
        t = (left + right) / 2
        q = 1 - t
        value = 3*q*q*t*x1 + 3*q*t*t*x2 + t**3
        if value < x:
            left = t
        else:
            right = t
    t = (left + right) / 2
    q = 1 - t
    return 3*q*q*t*y1 + 3*q*t*t*y2 + t**3


class Rig:
    def __init__(self, archive, name, wanted, *, folder=None):
        roots = [archive / 'port-assets' / sub for sub in ('additional', 'main')]
        if folder is None:
            folder = next((p for p in (r / 'gamedata/anim' / name for r in roots)
                           if (p / 'skeleton.bin').is_file()), None)
        if folder is None:
            raise FileNotFoundError(f'No extracted rig named {name}')
        self.regions = load_regions(folder, roots)
        reader = RigReader(folder / 'skeleton.bin')
        header = struct.unpack_from('<HHff8H', reader.data)
        offset, tag = header[:2]
        bones, ik, transform_constraints, slots, skins, events, clip_count, path_constraints = header[4:]
        if offset != 28 or tag not in (0, 305, 308):
            raise ValueError(f'Unknown rig header for {name}')
        self.bones, self.parents, self.flags, self.constraints = [], [], [], []
        ik_orders = []
        self.transforms = []
        self.slots, self.attachments, self.clips = [], {}, {}
        self.unsupported = set()
        for i in range(bones):
            _, parent, _, flags = reader.shorts(offset, 4)
            if parent != 65535 and parent >= i:
                raise ValueError('Out-of-order bone')
            # The high bit adds the two setup axis angles (radians) before the bone name.
            shear = reader.floats(offset + 32, 2) if flags & 0x8000 else (0., 0.)
            self.bones.append(reader.floats(offset + 8, 6) + shear)
            self.parents.append(-1 if parent == 65535 else parent)
            self.flags.append(flags & 0x7fff)
            offset = reader.next(offset)
        for _ in range(ik):
            _, _, target, bend = reader.shorts(offset, 4)
            mix = reader.floats(offset + 8, 1)[0]
            order, count = reader.shorts(offset + 12, 2)
            self.constraints.append((target, bend, mix, reader.shorts(offset + 16, count)))
            ik_orders.append(order)
            offset = reader.next(offset)
        # Animation tracks index the original list; solve the constraints in their authored order.
        self.ik_order = sorted(range(ik), key=ik_orders.__getitem__)
        for _ in range(slots):
            _, _, bone, attachment, _ = reader.shorts(offset, 5)
            self.slots.append((reader.text(offset, attachment), bone, np.asarray(reader.floats(offset + 12, 4))))
            offset = reader.next(offset)
        for skin_index in range(skins):
            _, _, attachment_count, _ = reader.shorts(offset, 4)
            offset = reader.next(offset)
            for _ in range(attachment_count):
                _, key, kind, _, texture, slot = reader.shorts(offset, 6)
                if skin_index == 0 and kind in (0, 2, 3):
                    region = reader.text(offset, texture)
                    if kind == 0:
                        x, y, sx, sy, rot, width, height, *color = reader.floats(offset + 12, 11)
                        half_w, half_h = width / 2, height / 2
                        corners = np.array([[-half_w,half_h,1], [half_w,half_h,1],
                                            [half_w,-half_h,1], [-half_w,-half_h,1]])
                        vertices = corners @ matrix(x, y, rot, sx, sy).T
                        uvs = np.array([[0,0],[1,0],[1,1],[0,1]])
                        triangles = np.array([[0,1,2],[0,2,3]])
                    else:
                        vertices, uvs, triangles = reader.mesh(offset, kind, key)
                        color = np.ones(4)
                    self.attachments[slot, reader.text(offset, key)] = Attachment(
                        kind, region, vertices, uvs, triangles, np.asarray(color))
                offset = reader.next(offset)
        for _ in range(events):
            offset = reader.next(offset)
        # Path definitions precede the transform constraints and animation headers.
        for _ in range(path_constraints):
            offset = reader.next(offset)
        if path_constraints:
            self.unsupported.add('path constraint')
        for _ in range(transform_constraints):
            _, _, order, count, target, space = reader.shorts(offset, 6)
            angle, x, y, _, _, _, *mix = reader.floats(offset+12,10)
            constrained = reader.shorts(offset+52,count)
            self.transforms.append((target, constrained, np.array((x,y,1)), angle, mix, space, order))
            offset = reader.next(offset)
        self.transform_order = sorted(range(transform_constraints), key=lambda i: self.transforms[i][-1])
        for _ in range(clip_count):
            _, name_offset, _, _, _, track_count = reader.shorts(offset, 6)
            clip = reader.text(offset, name_offset).lower()
            duration = reader.floats(offset + 4, 1)[0]
            offset = reader.next(offset)
            tracks = []
            for _ in range(track_count):
                if clip in wanted:
                    track = reader.timeline(offset, slots)
                    if track is not None:
                        tracks.append(track)
                    else:
                        kind = reader.shorts(offset + 2, 1)[0]
                        if kind != 8:  # Game events / sounds are separate from the rendered figure.
                            self.unsupported.add(f'{clip} timeline {kind}')
                offset = reader.next(offset)
            if clip in wanted:
                self.clips[clip] = duration, tracks
        if offset != len(reader.data):
            raise ValueError(f'Unconsumed rig bytes for {name}')

    def world_matrices(self, bones):
        worlds = []
        for i, (_, x, y, rotation, sx, sy, shx, shy) in enumerate(bones):
            local = matrix(x, y, rotation, sx, sy, shx, shy)
            parent_index = self.parents[i]
            if parent_index < 0:
                worlds.append(local)
                continue
            parent = worlds[parent_index]
            world = parent @ local
            flag = self.flags[i]
            if flag in (0, 1, 6):
                transform = parent[:2, :2]
                angle = math.degrees(math.atan2(transform[1, 0], transform[0, 0]))
                inherited = (np.eye(2) if flag == 0 else
                             matrix(0, 0, -angle)[:2, :2] @ transform if flag == 1 else
                             matrix(0, 0, angle)[:2, :2])
                world[:2, :2] = inherited @ local[:2, :2]
            worlds.append(world)
        return worlds

    def apply_transforms(self, worlds, mixes):
        for index in self.transform_order:
            target, constrained, offset, angle, _, space, _ = self.transforms[index]
            rotation, translation, scale, shear = mixes[index]
            if space or scale or shear:
                self.unsupported.add('local or scale/shear transform constraint')
                continue
            if not rotation and not translation:
                continue
            parent = worlds[target]
            direction = math.atan2(parent[1, 0], parent[0, 0])
            direction += angle if np.linalg.det(parent[:2, :2]) >= 0 else -angle
            destination = (parent @ offset)[:2]
            for i in constrained:
                w = worlds[i]
                current_direction = math.atan2(w[1, 0], w[0, 0])
                turn = (direction - current_direction + math.pi) % (2*math.pi) - math.pi
                pivot = w[:2,2].copy()
                transform = matrix(0, 0, math.degrees(turn * rotation))
                transform[:2,2] = pivot + (destination - pivot)*translation - transform[:2,:2] @ pivot
                moved = {i}
                for child, parent_id in enumerate(self.parents):
                    if parent_id in moved:
                        moved.add(child)
                for child in moved:
                    worlds[child] = transform @ worlds[child]

    def apply_ik(self, bones, constraints):
        worlds = self.world_matrices(bones)
        for index in self.ik_order:
            target, bend, mix, links = constraints[index]
            if mix <= 0 or not links:
                continue
            first = links[0]
            ancestor = self.parents[first]
            direction = worlds[target][:2, 2] - worlds[first][:2, 2]
            if ancestor >= 0:
                parent_axes = worlds[ancestor][:2, :2]
                if abs(np.linalg.det(parent_axes)) < 1e-10:
                    continue
                direction = np.linalg.solve(parent_axes, direction)
            dx, dy = direction
            if len(links) == 1:
                if math.hypot(dx, dy) > 1e-8 and bones[first, 4] != 0:
                    angle = math.degrees(math.atan2(dy, dx)) + (180 if bones[first, 4] < 0 else 0)
                    bones[first, 3] += trim_rotation(angle - bones[first, 3]) * mix
                    worlds = self.world_matrices(bones)
                continue
            second = links[1]
            second_origin = bones[second, 1:3] * bones[first, 4:6]
            a = np.linalg.norm(second_origin)
            b = bones[second, 0] * abs(bones[first, 4] * bones[second, 4])
            if min(a, b) < .01:
                continue
            elbow = math.acos(float(np.clip((dx*dx + dy*dy - a*a - b*b) / (2*a*b), -1, 1)))
            elbow *= 1 if bend else -1
            base = math.atan2(dy, dx) - math.atan2(b * math.sin(elbow), a + b * math.cos(elbow))
            offset = math.atan2(second_origin[1], second_origin[0])
            for index, rotation in ((first,base-offset), (second,elbow+offset)):
                bones[index, 3] += trim_rotation(math.degrees(rotation) - bones[index, 3]) * mix
            worlds = self.world_matrices(bones)
        return worlds

    def pose(self, clip, time, *, allow_empty=False, excluded_slots=frozenset()):
        bones = np.array(self.bones)
        colors = [s[2].copy() for s in self.slots]
        attachments = [s[0] for s in self.slots]
        order = range(len(self.slots))
        constraints = list(self.constraints)
        mixes = [definition[4] for definition in self.transforms]
        for kind, target, frames in self.clips[clip][1]:
            if not frames or time < frames[0][0]:
                continue
            index = next((i for i in range(len(frames)-1) if frames[i+1][0] > time), len(frames)-1)
            if kind in (1, 7):
                value = frames[index][1]
                if kind == 1:
                    attachments[target] = value
                else:
                    order = value or range(len(self.slots))
                continue
            start, value, curve, control = frames[index]
            if index + 1 < len(frames) and curve != 1:
                end, following, _, _ = frames[index+1]
                fraction = (time - start) / (end - start)
                if curve == 2:
                    fraction = bezier_percent(fraction, control)
                delta = following - value
                value = value + (trim_rotation(delta) if kind == 2 else delta) * fraction
            if kind == 0:
                colors[target] = value
            elif kind == 2:
                bones[target,3] += value[0]
            elif kind == 3:
                bones[target,4:6] *= value
            elif kind == 4:
                bones[target,1:3] += value
            elif kind == 5:
                endpoint, _, _, links = constraints[target]
                constraints[target] = endpoint, frames[index][1][1], value[0], links
            elif kind == 10:
                bones[target,6:8] += value
            elif kind == 15:
                mixes[target] = value
        worlds = self.apply_ik(bones, constraints)
        self.apply_transforms(worlds, mixes)
        draws = []
        for slot in order:
            if slot in excluded_slots:
                continue
            attachment = self.attachments.get((slot, attachments[slot]))
            if attachment is None or colors[slot][3] < .008:
                continue
            pixels = self.regions.get(attachment.texture)
            if pixels is None:
                self.unsupported.add('missing region ' + str(attachment.texture))
                continue
            if attachment.kind == 3:
                points = np.array([sum(worlds[int(index)] @ np.array((x, y, 1)) * weight
                                       for index, x, y, weight in group) for group in attachment.vertices])
            else:
                points = attachment.vertices @ worlds[self.slots[slot][1]].T
            vertices = points[:, :2] / points[:, 2, None]
            vertices[:, 1] *= -1
            draws.append(Draw(vertices, attachment.uvs, attachment.triangles, pixels,
                              colors[slot] * attachment.color))
        if not draws and not allow_empty:
            raise ValueError(f'No visible attachments for {clip} at {time:.3f}')
        return draws
