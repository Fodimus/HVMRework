local L0_76699, L5_76704 = require, "utils.common"
L0_76699 = L0_76699(L5_76704)
L5_76704 = require
local L5_76704, L2_76701 = L5_76704("battle.utils"), "battle.utils"
L2_76701 = require
L2_76701 = L2_76701("battle.entity")
local L3_76702 = L0_76699.class, L2_76701
local L3_76702, L4_76703 = L3_76702(L2_76701), L2_76701
L4_76703 = Sandbox
L4_76703 = L4_76703.Vector2f

function L3_76702._init(A0_76705, A1_76706, A2_76707, A3_76708)
  L3_76702.baseclass._init(A0_76705)
  A0_76705._config = A2_76707
  local L4_76709 = A0_76705.root:GetTransformModificator()
  A0_76705.pos_transform = L4_76709
  L4_76709 = A1_76706
  A0_76705.skeleton = A0_76705:load_skeleton(L4_76709)
  if A0_76705.skeleton:has_animation("Start") then
    A0_76705.skeleton.controller:StartAnimation("Start", 1)
    A0_76705.skeleton.controller:AddAnimation("Loop", 0)
  else
    A0_76705.skeleton.controller:StartAnimation("Loop", 0)
  end
  A0_76705.object_scale = L1_76700.default_skelet_scale * (A2_76707.scale or 1)
  A0_76705.object_transform.Scale = A0_76705.object_scale
  local L5_76710 = A3_76708.convert_to_battle_coord, A3_76708, A2_76707.position
  L5_76710 = L5_76710(A3_76708, A2_76707.position)
  local L8_76713 = L4_76703(L5_76710[1], L5_76710[2])
  A0_76705.position = L8_76713
  L8_76713 = A2_76707.position
  L8_76713 = L8_76713[3]
  L8_76713 = L8_76713 or 0
  A0_76705.height = L8_76713
  A0_76705.direction = 1
  A0_76705._alive = 0
  L8_76713 = A2_76707.next
  A0_76705._on_finish = L8_76713
  L8_76713 = A0_76705.update_position
  L8_76713(A0_76705)
  local L7_76712 = A0_76705
end

function L3_76702.destroy(A0_76714, A1_76715)
  local L3_76716 = L3_76702.baseclass.destroy, A0_76714, A1_76715
  L3_76716(A0_76714, A1_76715)
  local L4_76717 = A0_76714
end

function L3_76702.move(A0_76718, A1_76719, A2_76720)
  A1_76719 = A0_76718.battle:convert_to_battle_coord(A1_76719)
  A0_76718._target_position = Sandbox.Vector2f(A1_76719[1], A1_76719[2])
  A0_76718._target_height = A1_76719[3] or A0_76718.height
  A0_76718._target_move = 0
  A0_76718._begin_position = A0_76718.position
  A0_76718._begin_height = A0_76718.height
  local L6_76724 = Sandbox.Vector3f(A0_76718._target_position.x, A0_76718._target_position.y, A0_76718._target_height), Sandbox.Vector3f, A0_76718._begin_position.x, A0_76718._begin_position.y, A0_76718._begin_height
  local L7_76725 = Sandbox.Vector3f(A0_76718._begin_position.x, A0_76718._begin_position.y, A0_76718._begin_height)
  L6_76724 = L6_76724 - L7_76725
  L7_76725 = L6_76724
  L6_76724 = L6_76724.length
  L6_76724 = L6_76724(L7_76725)
  L6_76724 = L6_76724 / A2_76720
  A0_76718._move_time = L6_76724
  L6_76724 = A0_76718._move_time
  if 0 < L6_76724 then
    L6_76724 = A0_76718._target_position
    L6_76724 = L6_76724.x
    L7_76725 = A0_76718._begin_position
    L7_76725 = L7_76725.x
    if L6_76724 > L7_76725 then
      A0_76718.direction = 1
    else
      L6_76724 = A0_76718._target_position
      L6_76724 = L6_76724.x
      L7_76725 = A0_76718._begin_position
      L7_76725 = L7_76725.x
      if L6_76724 < L7_76725 then
        A0_76718.direction = -1
      end
    end
    L7_76725 = A0_76718
    L6_76724 = A0_76718.set_dir
    L6_76724(L7_76725, A0_76718.direction)
    local L5_76723 = A0_76718.direction
    repeat
      do break end -- pseudo-goto
      A0_76718._target_position = nil
    until true
  end
end

function L3_76702.set_angle_from_move(A0_76726)
  local L1_76727, L2_76728, L3_76729
  L1_76727 = A0_76726._target_height
  L2_76728 = A0_76726._begin_height
  L1_76727 = L1_76727 - L2_76728
  L2_76728 = A0_76726._target_position
  L2_76728 = L2_76728.y
  L3_76729 = A0_76726._begin_position
  L3_76729 = L3_76729.y
  L2_76728 = L2_76728 - L3_76729
  L3_76729 = A0_76726._target_position
  L3_76729 = L3_76729.x
  L3_76729 = L3_76729 - A0_76726._begin_position.x
  local L4_76730 = math.atan2, -L1_76727
  local L5_76731 = -L1_76727 + L2_76728 * L1_76700.deepProjectionY, L1_76700.deepProjectionX
  local L4_76730, L6_76732 = L4_76730(L5_76731, L3_76729 + L2_76728 * L1_76700.deepProjectionX), L3_76729 + L2_76728 * L1_76700.deepProjectionX
  L5_76731 = A0_76726.pos_transform
  L6_76732 = L0_76699.iif
  local L7_76733 = L3_76729 < 0, math
  local L8_76734 = math.pi, 0
  local L6_76732, L9_76735 = L6_76732(L7_76733, L8_76734, 0), 0
  L6_76732 = L4_76730 + L6_76732
  L5_76731.Angle = L6_76732
end

function L3_76702.make_alive(A0_76736, A1_76737)
  A0_76736._alive = A1_76737
end

function L3_76702.put_to_battle(A0_76738, A1_76739)
  local L2_76740
  L2_76740 = A0_76738._config
  L2_76740 = L2_76740.layer
  if L2_76740 then
    A1_76739:get_layer(L2_76740):AddObject(A0_76738.root)
  else
    local L3_76741, L4_76742 = A1_76739.scene.AddObject, A1_76739.scene, A0_76738.root
    L3_76741(L4_76742, A0_76738.root)
    local L5_76743 = A0_76738.root
  end
  A0_76738.battle = A1_76739
end

function L3_76702.update(A0_76744, A1_76745)
  L3_76702.baseclass.update(A0_76744, A1_76745)
  A0_76744._alive = A0_76744._alive - A1_76745
  if A0_76744._target_position then
    A0_76744.position = A0_76744._begin_position * (1 - A0_76744._target_move / A0_76744._move_time) + A0_76744._target_position * (A0_76744._target_move / A0_76744._move_time)
    A0_76744.height = A0_76744._begin_height * (1 - A0_76744._target_move / A0_76744._move_time) + A0_76744._target_height * (A0_76744._target_move / A0_76744._move_time)
    A0_76744._target_move = A0_76744._target_move + A1_76745
    local L4_76748 = A0_76744._target_move / A0_76744._move_time
    if A0_76744._target_move > A0_76744._move_time then
      A0_76744._target_position = nil
    end
  end
  L4_76748 = A0_76744.root
  L4_76748.Order = A0_76744.position.y
  L4_76748 = A0_76744.update_position
  L4_76748(A0_76744)
  L4_76748 = A0_76744._target_position
  if not L4_76748 then
    L4_76748 = A0_76744._alive
    if L4_76748 < 0 then
      L4_76748 = A0_76744._on_finish
      if L4_76748 then
        L4_76748 = A0_76744._on_finish
        L4_76748()
        A0_76744._on_finish = nil
      end
      L4_76748 = A0_76744.terminate
      L4_76748(A0_76744)
      local L3_76747 = A0_76744
    end
  end
end

function L3_76702.terminate(A0_76749)
  local L1_76750
  A0_76749.terminated = true
end

function L3_76702.start_animation(A0_76751, A1_76752, A2_76753)
  local L3_76754, L4_76755, L5_76756
  L3_76754 = A0_76751.skeleton
  L3_76754 = L3_76754.controller
  L4_76755 = L3_76754
  L3_76754 = L3_76754.StartAnimation
  L5_76756 = A1_76752
  local L7_76757 = L0_76699.iif, A2_76753, 0
  local L8_76758 = A2_76753, 0, 1
  local L7_76757, L8_76758, L9_76759 = L7_76757(L8_76758, 0, 1)
  L3_76754(L4_76755, L5_76756, L7_76757, L8_76758, L9_76759, L7_76757(L8_76758, 0, 1))
end

function L3_76702.add_animation(A0_76760, A1_76761, A2_76762)
  local L3_76763, L4_76764, L5_76765
  L3_76763 = A0_76760.skeleton
  L3_76763 = L3_76763.controller
  L4_76764 = L3_76763
  L3_76763 = L3_76763.AddAnimation
  L5_76765 = A1_76761
  local L7_76766 = L0_76699.iif, A2_76762, 0
  local L8_76767 = A2_76762, 0, 1
  local L7_76766, L8_76767, L9_76768 = L7_76766(L8_76767, 0, 1)
  L3_76763(L4_76764, L5_76765, L7_76766, L8_76767, L9_76768, L7_76766(L8_76767, 0, 1))
end

function L3_76702.delete_mix(A0_76769, A1_76770, A2_76771)
  A0_76769.skeleton.data:SetMix(A1_76770, A2_76771, 0)
  local L4_76772 = A0_76769.skeleton.data.SetMix, A0_76769.skeleton.data, A2_76771
  local L5_76773 = A0_76769.skeleton.data, A2_76771, A1_76770
  local L6_76774 = A2_76771, A1_76770, 0
  L4_76772(L5_76773, L6_76774, A1_76770, 0)
  local L7_76775 = A1_76770
end

return L3_76702
