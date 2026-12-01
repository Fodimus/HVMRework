local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.base_hex_map"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L3_1.images_prefix = "images/scenes/expedition/"
L3_1.background_name = "exp_land"
L3_1.objects_name = "exp_object"
L4_1 = "#0080dc"
L5_1 = "#FF20FF"

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.build_grid
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.zones_view
  L1_2 = L1_2[0]
  L2_2 = L1_2.grid
  L3_2 = L4_1
  L2_2.Color = L3_2
  L2_2 = L1_2.object_ctr
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = L0_1.new
  L5_2 = {}
  L6_2 = Sandbox
  L6_2 = L6_2.Sprite
  L6_2 = L6_2()
  L7_2 = A0_2._delegate
  L8_2 = L7_2
  L7_2 = L7_2.get_badge_image
  L7_2 = L7_2(L8_2)
  L5_2.Image = L7_2
  L5_2[1] = L6_2
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
end

L3_1.build_grid = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = false
  L3_2 = A0_2._delegate
  L3_2 = L3_2.opponents
  L3_2 = #L3_2
  L4_2 = A1_2.id
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2.id
  L5_2 = A0_2._delegate
  L6_2 = L5_2
  L5_2 = L5_2.get_zone_state
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 == "empty" then
    L6_2 = A1_2.skeleton
    if L6_2 then
      L6_2 = A1_2.skeleton
      L7_2 = L6_2
      L6_2 = L6_2.stop
      L6_2(L7_2)
      A1_2.skeleton = nil
    end
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    L6_2 = A1_2.grid
    L6_2.Alpha = 0
    L6_2 = A1_2.object_ctr
    L6_2.Alpha = 0
  elseif L5_2 == "available" then
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    L6_2 = A1_2.skeleton
    if L6_2 then
      L6_2 = A1_2.skeleton
      L7_2 = L6_2
      L6_2 = L6_2.stop
      L6_2(L7_2)
      A1_2.skeleton = nil
    end
    L6_2 = A1_2.grid
    L7_2 = L5_1
    L6_2.Color = L7_2
    L6_2 = L2_1.play_skeleton_animation
    L7_2 = {}
    L7_2.skelet = "/images/scenes/spaceport/flag.nxa"
    L7_2.scale = 1
    L7_2.mix = 0
    L8_2 = A1_2.object_ctr
    L7_2.container = L8_2
    L8_2 = A0_2.thread
    L7_2.thread = L8_2
    L7_2.dnt_remove = true
    L8_2 = {}
    L9_2 = "Loop"
    L8_2[1] = L9_2
    L7_2.play = L8_2
    L6_2 = L6_2(L7_2)
    A1_2.skeleton = L6_2
    L2_2 = true
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = L0_1.new
    L9_2 = {}
    L10_2 = Sandbox
    L10_2 = L10_2.Sprite
    L10_2 = L10_2()
    L11_2 = A0_2._delegate
    L12_2 = L11_2
    L11_2 = L11_2.get_stat_attacks_image
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L9_2.Image = L11_2
    L9_2[1] = L10_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L6_2 = force
    if L6_2 then
      L6_2 = A1_2.grid
      L6_2.Alpha = 1
      L6_2 = A1_2.mask
      L6_2.Alpha = 1
      L6_2 = A1_2.object_ctr
      L6_2.Alpha = 1
    else
      L6_2 = A1_2.grid
      L6_2 = L6_2.Alpha
      L6_2 = L6_2 < 0.5
      A1_2.need_show = L6_2
      L6_2 = A1_2.object_ctr
      L7_2 = A1_2.grid
      L7_2 = L7_2.Alpha
      L6_2.Alpha = L7_2
    end
  elseif L5_2 == "locked" then
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    L6_2 = A1_2.skeleton
    if L6_2 then
      L6_2 = A1_2.skeleton
      L7_2 = L6_2
      L6_2 = L6_2.stop
      L6_2(L7_2)
      A1_2.skeleton = nil
    end
    L6_2 = A1_2.grid
    L7_2 = L5_1
    L6_2.Color = L7_2
    L6_2 = L2_1.play_skeleton_animation
    L7_2 = {}
    L7_2.skelet = "/images/animations/battle.nxa"
    L7_2.scale = 1
    L7_2.mix = 0
    L8_2 = A1_2.object_ctr
    L7_2.container = L8_2
    L8_2 = A0_2.thread
    L7_2.thread = L8_2
    L7_2.dnt_remove = true
    L8_2 = {}
    L9_2 = "Loop"
    L8_2[1] = L9_2
    L7_2.play = L8_2
    L6_2 = L6_2(L7_2)
    A1_2.skeleton = L6_2
    L2_2 = true
    L6_2 = A1_2.grid
    L6_2.Alpha = 1
    L6_2 = A1_2.mask
    L6_2.Alpha = 1
    L6_2 = A1_2.object_ctr
    L6_2.Alpha = 1
  elseif L5_2 == "conquered" then
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.Clear
    L6_2(L7_2)
    L6_2 = A1_2.object_ctr
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = L0_1.new
    L9_2 = {}
    L10_2 = Sandbox
    L10_2 = L10_2.Sprite
    L10_2 = L10_2()
    L11_2 = A0_2._delegate
    L12_2 = L11_2
    L11_2 = L11_2.get_defender_image
    L13_2 = L4_2
    L11_2 = L11_2(L12_2, L13_2)
    L9_2.Image = L11_2
    L9_2[1] = L10_2
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L2_2 = true
    L6_2 = A1_2.grid
    L7_2 = L4_1
    L6_2.Color = L7_2
    L6_2 = A1_2.object_ctr
    L7_2 = A1_2.grid
    L7_2 = L7_2.Alpha
    L6_2.Alpha = L7_2
    L6_2 = A1_2.skeleton
    if L6_2 then
      L6_2 = A1_2.skeleton
      L7_2 = L6_2
      L6_2 = L6_2.stop
      L6_2(L7_2)
      A1_2.skeleton = nil
    end
  end
  if L2_2 then
    L6_2 = A0_2.native_map
    L7_2 = L6_2
    L6_2 = L6_2.clear_zone
    L8_2 = A1_2.id
    L6_2(L7_2, L8_2)
  else
    L6_2 = A1_2.mask
    L6_2.Alpha = 0
  end
  L6_2 = A1_2.conquered
  if L6_2 then
    L6_2 = A0_2.native_map
    L7_2 = L6_2
    L6_2 = L6_2.set_conquered
    L8_2 = A1_2.id
    L9_2 = 0
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2.native_map
    L7_2 = L6_2
    L6_2 = L6_2.set_conquered
    L8_2 = A1_2.id
    L9_2 = A1_2.id
    L6_2(L7_2, L8_2, L9_2)
  end
  A1_2.order = L3_2
  L6_2 = A1_2.grid
  L6_2.Order = L3_2
end

L3_1.update_zone = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = A0_2.zones_view
  L2_2 = L2_2[0]
  if L2_2 then
    L3_2 = L2_2.vcenter
    L4_2 = A0_2.objects_c
    L5_2 = L4_2
    L4_2 = L4_2.LocalToGlobal
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2._container
    L6_2 = L5_2
    L5_2 = L5_2.GlobalToLocal
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2.x
    L6_2 = A0_2.bounds
    L1_2 = L5_2 - L6_2
  end
  L3_2 = A0_2.scale
  L1_2 = L1_2 * L3_2
  L3_2 = {}
  L4_2 = A0_2._container
  L4_2 = L4_2.ViewSize
  L4_2 = L4_2.w
  L4_2 = L4_2 / 2
  L4_2 = L1_2 - L4_2
  L3_2.x = L4_2
  L3_2.y = 0
  return L3_2
end

L3_1.get_default_scroll_pos = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.zones_view
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.object_ctr
    if L6_2 then
      L6_2 = L5_2.object_ctr
      L7_2 = L6_2
      L6_2 = L6_2.Clear
      L6_2(L7_2)
    end
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L3_1.discard = L6_1
return L3_1
