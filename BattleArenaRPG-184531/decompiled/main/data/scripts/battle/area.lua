local L0_75629 = require, "utils.common"
local L0_75629, L1_75630 = L0_75629("utils.common"), "utils.common"
L1_75630 = require
local L1_75630, L2_75631 = L1_75630("battle.utils"), "battle.utils"
L2_75631 = require
local L2_75631, L3_75632 = L2_75631("battle.entity"), "battle.entity"
L3_75632 = require
L3_75632 = L3_75632("battle.hp_bar_area")
local L4_75633 = L0_75629.class, L2_75631
local L4_75633, L5_75634 = L4_75633(L2_75631), L2_75631
L5_75634 = Sandbox
L5_75634 = L5_75634.Vector2f

function L4_75633._init(A0_75638, A1_75639)
  local L2_75640 = L4_75633.baseclass._init, A0_75638
  L2_75640(A0_75638, A1_75639.unit.battle)
  A0_75638.model = A1_75639
  L2_75640 = A1_75639.effect
  local L3_75641 = A0_75638.root:GetTransformModificator()
  A0_75638.pos_transform = L3_75641
  L3_75641 = L2_75640
  local L4_75642 = A0_75638.load_skeleton, A0_75638, L3_75641
  L4_75642 = L4_75642(A0_75638, L3_75641)
  A0_75638.skeleton = L4_75642
  L4_75642 = A0_75638.skeleton
  L4_75642 = L4_75642.controller
  if A0_75638.skeleton:has_animation("Start") then
    L4_75642:StartAnimation("Start", 1)
    if A0_75638.skeleton:has_animation("Loop") then
      L4_75642:AddAnimation("Loop", 0)
    end
  else
    L4_75642:StartAnimation("Loop", 0)
    local L8_75646 = L4_75642.StartAnimation
  end
  L8_75646 = L5_75634
  L8_75646 = L8_75646(A1_75639.position[1], A1_75639.position[2])
  A0_75638.position = L8_75646
  L8_75646 = L5_75634
  L8_75646 = L8_75646(A1_75639.velocity[1], A1_75639.velocity[2])
  A0_75638.velocity = L8_75646
  L8_75646 = A0_75638.update_position
  L8_75646(A0_75638)
  L8_75646 = A1_75639.unit
  L8_75646 = L8_75646.battle
  L8_75646 = L8_75646.tick
  A0_75638.tick = L8_75646
  L8_75646 = A1_75639.effect_scale
  L8_75646 = L8_75646 or L1_75630.default_skelet_scale
  A0_75638.scale = L8_75646
  L8_75646 = A0_75638.pos_transform
  L8_75646.Scale = A0_75638.scale
  L8_75646 = A0_75638.root
  L8_75646.Order = A1_75639.z or 0
  L8_75646 = A1_75639.reflection
  A0_75638.reflection = L8_75646
  L8_75646 = A0_75638.reflection
  if L8_75646 then
    L8_75646 = A0_75638.object_transform
    L8_75646.ScaleX = -A0_75638.object_transform.ScaleX
  end
  L8_75646 = A0_75638.model
  L8_75646 = L8_75646.area_hp
  if L8_75646 then
    L8_75646 = L3_75632
    local L6_75644 = A0_75638.model.is_player, A0_75638.model
    local L8_75646, L7_75645 = L8_75646(L6_75644, A0_75638.model), A0_75638.model
    A0_75638.hp_bar = L8_75646
  end
end

function L4_75633.destroy(A0_75647, A1_75648)
  if A0_75647.hp_bar then
    A0_75647.hp_bar._container:RemoveFromScene()
    A0_75647.hp_bar._container:Clear()
    A0_75647.hp_bar = nil
  end
  local L2_75649 = L4_75633.baseclass.destroy, A0_75647
  local L3_75650 = A0_75647, A1_75648
  L2_75649(L3_75650, A1_75648)
  local L4_75651 = A1_75648
end

function L4_75633.start_animation(A0_75652, A1_75653, A2_75654)
  local L3_75655, L4_75656, L5_75657
  L3_75655 = A0_75652.model
  L3_75655 = L3_75655.frozen_model
  if not L3_75655 then
    L3_75655 = A0_75652.model
    L3_75655 = L3_75655.terminated
    if not L3_75655 then
      goto lbl_11
    end
  end
  do return end
  goto lbl_21
  ::lbl_11::
  L3_75655 = A0_75652.skeleton
  L3_75655 = L3_75655.controller
  L4_75656 = L3_75655
  L3_75655 = L3_75655.StartAnimation
  L5_75657 = A1_75653
  local L7_75658 = L0_75629.iif, A2_75654, 0
  local L8_75659 = A2_75654, 0, 1
  local L7_75658, L8_75659, L9_75660 = L7_75658(L8_75659, 0, 1)
  L3_75655(L4_75656, L5_75657, L7_75658, L8_75659, L9_75660, L7_75658(L8_75659, 0, 1))
  ::lbl_21::
end

function L4_75633.update(A0_75661, A1_75662)
  A0_75661.is_terminated = A0_75661.model.terminated
  if A0_75661.model.frozen_model or A0_75661.model.terminated then
    L4_75633.baseclass.update(A0_75661, 0, A1_75662)
    return
  end
  local L2_75663 = L4_75633.baseclass.update, A0_75661
  L2_75663(A0_75661, A1_75662)
  L2_75663 = A0_75661.model
  L2_75663 = L2_75663.unit
  L2_75663 = L2_75663.battle
  L2_75663 = L2_75663.tick
  if A0_75661.tick == L2_75663 then
    A0_75661.position.x = A0_75661.position.x + A0_75661.velocity.x * A1_75662
    A0_75661.position.y = A0_75661.position.y + A0_75661.velocity.y * A1_75662
  else
    A0_75661.position = L5_75634(A0_75661.model.position[1], A0_75661.model.position[2])
    A0_75661.velocity = L5_75634(A0_75661.model.velocity[1], A0_75661.model.velocity[2])
  end
  A0_75661.tick = L2_75663
  if A0_75661.skeleton and A0_75661.skeleton.controller.IsComplete then
    A0_75661.is_terminated = true
  end
  if A0_75661.velocity.y ~= 0 then
    A0_75661.root.Order = A0_75661.position.y
  end
  A0_75661:set_dir(A0_75661.velocity.x)
  A0_75661:update_position()
  local L3_75664, L4_75665 = A0_75661.update_hp_bar, A0_75661, A1_75662
  L3_75664(L4_75665, A1_75662)
  local L5_75666 = A1_75662
end

function L4_75633.do_action(A0_75667, A1_75668, A2_75669)
  local L5_75670 = A0_75667.start_animation, A0_75667, A1_75668, A2_75669
  L5_75670(A0_75667, A1_75668, A2_75669)
  local L6_75671 = A0_75667
end

function L4_75633.put_to_battle(A0_75672, A1_75673)
  L4_75633.baseclass.put_to_battle(A0_75672, A1_75673)
  if A0_75672.hp_bar and A0_75672.hp_bar._container then
    local L3_75674 = A1_75673.scene.AddObject, A1_75673.scene, A0_75672.hp_bar
    L3_75674(A1_75673.scene, A0_75672.hp_bar._container)
    local L4_75675 = A1_75673.scene
  end
end

function L4_75633.update_hp_bar(A0_75676, A1_75677)
  local L2_75678, L3_75679
  L2_75678 = A0_75676.hp_bar
  local L8_75684, L9_75685
  if not L2_75678 then
    return
  end
  if L2_75678 then
    L3_75679 = L2_75678._position
    if L3_75679 then
      L3_75679 = A0_75676.model
      L9_75685 = L2_75678
      L8_75684 = L2_75678.update_hp
      local L6_75682 = L3_75679.area_hp / L3_75679.max_hp, A1_75677
      L8_75684(L9_75685, L6_75682, A1_75677)
      local L7_75683 = A1_75677
      L8_75684 = A0_75676.pos_transform
      L8_75684 = L8_75684.TranslateX
      L9_75685 = A0_75676.pos_transform
      L9_75685 = L9_75685.TranslateY
      L7_75683 = L2_75678
      L6_75682 = L2_75678.update_pos
      local L10_75686, L11_75687 = L8_75684, L9_75685
      L6_75682(L7_75683, L10_75686, L11_75687, A0_75676:update_hp_position())
    end
  end
end

local L6_75635 = L5_75634, 0
local L7_75636 = 0, 0
local L6_75635, L8_75637 = L6_75635(L7_75636, 0), 0

function L7_75636(A0_75688, A1_75689)
  if not A0_75688.skeleton or not A0_75688.skeleton.object then
    return L5_75634(0, 0)
  end
  local L2_75690 = A0_75688.skeleton.object.GetSlot, A0_75688.skeleton.object, A1_75689
  L2_75690 = L2_75690(A0_75688.skeleton.object, A1_75689)
  if not L2_75690 then
    local L3_75691 = L5_75634, 0
    local L4_75692 = 0, 0
    return L3_75691(L4_75692, 0)
  end
  L3_75691 = A0_75688.root
  L4_75692 = L3_75691
  L3_75691 = L3_75691.GlobalToLocal
  return L3_75691(L4_75692, L2_75690:LocalToGlobal(L6_75635))
end

L4_75633.get_slot_pos = L7_75636

function L7_75636(A0_75693)
  local L1_75694, L2_75695 = A0_75693.get_slot_pos, A0_75693, "effects_top"
  local L1_75694, L3_75696 = L1_75694(L2_75695, "effects_top"), "effects_top"
  L2_75695 = A0_75693.scale
  L3_75696 = L1_75694.y
  L3_75696 = L3_75696 + 2
  L3_75696 = L3_75696 * L2_75695
  L1_75694.y = L3_75696
  L3_75696 = L1_75694.x
  L3_75696 = L3_75696 * L2_75695
  L1_75694.x = L3_75696
  return L1_75694
end

L4_75633.update_hp_position = L7_75636

function L7_75636(A0_75697)
  if A0_75697._wait_terminate then
    return false
  end
  if A0_75697.hp_bar then
    A0_75697.hp_bar._container:RemoveFromScene()
    A0_75697.hp_bar._container:Clear()
    local L1_75698 = A0_75697.hp_bar._container.Clear
    A0_75697.hp_bar = nil
  end
  L1_75698 = A0_75697.skeleton
  L1_75698 = L1_75698.controller
  if A0_75697.skeleton:has_animation("End") then
    local L2_75699, L3_75700 = L1_75698.StartAnimation, L1_75698, "End"
    local L4_75701 = "End", 1
    L2_75699(L3_75700, L4_75701, 1)
    local L5_75702 = 1
    A0_75697._show_end = true
    
    function L2_75699()
      local L0_75703, L1_75704
      A0_75697._show_end = nil
      A0_75697._wait_terminate = true
    end
    
    L1_75698.OnEnd = L2_75699
  end
  L2_75699 = true
  return L2_75699
end

L4_75633.show_end_anim = L7_75636
return L4_75633
