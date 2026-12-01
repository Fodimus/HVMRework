local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "model.battle.unit"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.enable_ai
  if not L1_2 then
    L1_2 = nil
    return L1_2
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.process_ai
  L2_2 = A0_2
  return L1_2(L2_2)
end

L3_1.process_ai = L4_1

function L4_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L3_1.is_out_of_view = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.select_target
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._cut_target
    if L2_3 then
      L2_3 = print
      L3_3 = "select cut target"
      L2_3(L3_3)
      L2_3 = A0_3._cut_target
      A0_3.target = L2_3
      L2_3 = A0_3.target
      return L2_3
    end
    L2_3 = L2_2
    L3_3 = A0_3
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  A1_2.select_target = L3_2
  L3_2 = A1_2.create_projectile
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L3_2
    L2_3 = A0_3
    L3_3, L4_3 = ...
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if L1_3 then
      L2_3 = A0_3._cut_target
      if L2_3 then
        L2_3 = print
        L3_3 = "enable track cut target"
        L2_3(L3_3)
        L3_3 = L1_3
        L2_3 = L1_3.enable_track
        L4_3 = A0_3._cut_target
        L2_3(L3_3, L4_3)
      end
    end
    return L1_3
  end
  
  A1_2.create_projectile = L4_2
  L4_2 = A1_2.finish
  
  function L5_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = print
    L2_3 = "finish cut target"
    L1_3(L2_3)
    L1_3 = L4_2
    L2_3 = A0_3
    L3_3 = ...
    L1_3(L2_3, L3_3)
    A0_3._cut_target = nil
  end
  
  A1_2.finish = L5_2
  L5_2 = L3_1.baseclass
  L5_2 = L5_2.add_skill
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
end

L3_1.add_skill = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.state
    L2_2 = L1_1.unit_state
    L2_2 = L2_2.attack
    if L1_2 == L2_2 then
      L1_2 = A0_2.action_duration
      if 1 < L1_2 then
        L1_2 = A0_2.current_skill
        L2_2 = L1_2
        L1_2 = L1_2.interrupt
        L1_2(L2_2)
      end
    end
  end
end

L3_1.interrupt_long_skill = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = nil
  L4_2 = pairs
  L5_2 = A0_2.skills
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = type
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    if L9_2 == "string" then
      L9_2 = string
      L9_2 = L9_2.match
      L10_2 = L7_2
      L11_2 = ".+_(.+)"
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 and L9_2 == A1_2 then
        L3_2 = L8_2
        break
      end
    end
  end
  if not L3_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "not found skill"
    L6_2 = A1_2
    L7_2 = "for unit"
    L8_2 = A0_2.def
    L8_2 = L8_2.name
    L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = error
    L5_2 = "not found skill "
    L6_2 = A1_2
    L5_2 = L5_2 .. L6_2
    L4_2(L5_2)
  end
  L4_2 = A0_2.current_skill
  if L4_2 then
    L4_2 = A0_2.current_skill
    L5_2 = L4_2
    L4_2 = L4_2.interrupt
    L4_2(L5_2)
  end
  L4_2 = A2_2 or L4_2
  if A2_2 then
    L4_2 = A2_2.model
  end
  L3_2._cut_target = L4_2
  L4_2 = L3_2._cut_target
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.search_target
    L4_2 = L4_2(L5_2)
  end
  L5_2 = A0_2.manual_skill
  if L3_2 == L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_monster
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = A0_2.frozen_model
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.unfreeze
        L5_2(L6_2)
      end
      L6_2 = A0_2
      L5_2 = A0_2.cast_skill
      L7_2 = L3_2
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
      A0_2.manually_casting = true
      L5_2 = A0_2.battle
      L6_2 = L5_2
      L5_2 = L5_2.freeze
      L7_2 = A0_2.self_camp
      L5_2(L6_2, L7_2)
      L6_2 = A0_2
      L5_2 = A0_2.unfreeze
      L5_2(L6_2)
  end
  else
    L6_2 = A0_2
    L5_2 = A0_2.cast_skill
    L7_2 = L3_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.cast_skill
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L3_1.cast_scenario_skill = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L2_2 = L1_2
  L1_2 = L1_2.check_can_cast_manual_button_activate
  return L1_2(L2_2)
end

L3_1.check_can_cast_manual_button_activate = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  L1_2 = L1_2.need_hp_bar
  if L1_2 then
    L1_2 = L3_1.baseclass
    L1_2 = L1_2.get_hp_bar_visible
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L3_1.get_hp_bar_visible = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hp_bar_visible
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.get_hp_bar_force_hide
  L2_2 = A0_2
  return L1_2(L2_2)
end

L3_1.get_hp_bar_force_hide = L4_1
return L3_1
