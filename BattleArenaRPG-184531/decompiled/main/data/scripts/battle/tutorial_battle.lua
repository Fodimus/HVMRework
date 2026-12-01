local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = A0_2
  L4_2 = "original nil"
  L2_2(L3_2, L4_2)
  L2_2 = assert
  L3_2 = A1_2
  L4_2 = "new nil"
  L2_2(L3_2, L4_2)
  
  function L2_2(...)
    local L0_3, L1_3, L2_3
    L0_3 = A1_2
    L1_3 = A0_2
    L2_3 = ...
    return L0_3(L1_3, L2_3)
  end
  
  return L2_2
end

function L7_1(A0_2)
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
    L2_2 = L2_1.unit_state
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

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  A0_2.is_tutorial_unit = true
  
  function L1_2()
    local L0_3, L1_3
    L0_3 = L2_1.skill_target_select_type
    L0_3 = L0_3.none
    return L0_3
  end
  
  A0_2.get_manual_skill_select_type = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.process_ai
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.process_ai_disabled
    if L2_3 then
      return
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = ...
    L2_3(L3_3, L4_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.process_ai = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.update_skills
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A1_3.update_skills_disabled
    if L4_3 then
      return
    end
    L4_3 = A1_3.process_ai_disabled
    if L4_3 then
      A2_3 = 0
      A3_3 = 0
    end
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L7_3 = A3_3
    L4_3(L5_3, L6_3, L7_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.update_skills = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.ai_find_skill_to_cast
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.update_skills_disabled
    if L2_3 then
      L2_3 = nil
      return L2_3
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = ...
    return L2_3(L3_3, L4_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.ai_find_skill_to_cast = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.ai_find_skill_to_cast
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.update_skills_disabled
    if L2_3 then
      L2_3 = true
      return L2_3
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3 = ...
    return L2_3(L3_3, L4_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.disable_any_manual_casting = L1_2
  L1_2 = L6_1
  L2_2 = A0_2.search_target
  
  function L3_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = A1_3.predefined_targets
    if L2_3 then
      L2_3 = ipairs
      L3_3 = A1_3.predefined_targets
      L2_3, L3_3, L4_3 = L2_3(L3_3)
      for L5_3, L6_3 in L2_3, L3_3, L4_3 do
        L7_3 = A1_3.battle
        L8_3 = L7_3
        L7_3 = L7_3.foreach_alive_unit
        L9_3 = A1_3.opp_camp
        L7_3, L8_3, L9_3 = L7_3(L8_3, L9_3)
        for L10_3 in L7_3, L8_3, L9_3 do
          L11_3 = L10_3.proto
          L11_3 = L11_3.id
          if L11_3 == L6_3 then
            return L10_3
          end
        end
      end
    end
    L2_3 = A1_3.look_only_forward
    if L2_3 then
      L2_3 = math
      L2_3 = L2_3.huge
      L3_3 = nil
      L4_3 = A1_3.position
      L5_3 = A1_3.battle
      L6_3 = L5_3
      L5_3 = L5_3.foreach_alive_unit
      L7_3 = A1_3.opp_camp
      L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
      for L8_3 in L5_3, L6_3, L7_3 do
        if L8_3 ~= A1_3 then
          L9_3 = L8_3.buff_effects
          L9_3 = L9_3.untargetable
          if not L9_3 then
            L9_3 = math
            L9_3 = L9_3.abs
            L10_3 = L8_3.position
            L10_3 = L10_3[1]
            L11_3 = L4_3[1]
            L10_3 = L10_3 - L11_3
            L9_3 = L9_3(L10_3)
            if 0 < L9_3 and L2_3 > L9_3 then
              L2_3 = L9_3
              L3_3 = L8_3
            end
          end
        end
      end
      L5_3 = L3_3
      L6_3 = L2_3
      return L5_3, L6_3
    end
    L2_3 = A0_3
    L3_3 = A1_3
    L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3 = ...
    return L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
  end
  
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.search_target = L1_2
  L1_2 = A0_2.proto
  L1_2 = L1_2.range
  if L1_2 then
    L1_2 = A0_2.proto
    L1_2 = L1_2.range
    if 0 < L1_2 then
      L1_2 = L0_1.wraptable
      L2_2 = A0_2.def
      L3_2 = {}
      L4_2 = L0_1.wraptable
      L5_2 = A0_2.def
      L5_2 = L5_2.basic_skill
      L6_2 = {}
      L7_2 = A0_2.proto
      L7_2 = L7_2.range
      L6_2.max_range = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.basic_skill = L4_2
      L1_2 = L1_2(L2_2, L3_2)
      A0_2.def = L1_2
      L1_2 = A0_2.basic_skill
      L1_2 = L1_2.def
      L2_2 = A0_2.proto
      L2_2 = L2_2.range
      L1_2.max_range = L2_2
      L1_2 = A0_2.basic_skill
      L2_2 = A0_2.proto
      L2_2 = L2_2.range
      L1_2.max_range = L2_2
      L1_2 = A0_2.proto
      L1_2 = L1_2.range
      L1_2 = L1_2 - 5
      A0_2.attack_range = L1_2
    end
  end
  L1_2 = L7_1
  A0_2.interrupt_long_skill = L1_2
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.foreach_alive_unit
  L3_2 = L2_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L4_2.is_tutorial_unit
    if not L5_2 then
      L5_2 = L8_1
      L6_2 = L4_2
      L5_2(L6_2)
    end
    L6_2 = L4_2
    L5_2 = L4_2.is_monster
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A0_2._monsters_money
      L4_2.money = L5_2
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1
  L3_2 = A1_2.create_left_unit
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3
    L2_3, L3_3 = ...
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = L8_1
    L3_3 = L1_3
    L2_3(L3_3)
    return L1_3
  end
  
  L2_2 = L2_2(L3_2, L4_2)
  A1_2.create_left_unit = L2_2
  L2_2 = L9_1
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.setup_next
  if L2_2 then
    L2_2 = L6_1
    L3_2 = A1_2.setup_next
    
    function L4_2(A0_3, A1_3, ...)
      local L2_3, L3_3, L4_3
      L2_3 = A0_3
      L3_3 = A1_3
      L4_3 = ...
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = L9_1
      L4_3 = A1_3
      L3_3(L4_3)
      return L2_3
    end
    
    L2_2 = L2_2(L3_2, L4_2)
    A1_2.setup_next = L2_2
  end
  L2_2 = A1_2.hide_unit_info
  if L2_2 then
    L2_2 = L0_1.class
    L3_2 = require
    L4_2 = "battle.unit"
    L3_2, L4_2 = L3_2(L4_2)
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.unit_class = L2_2
    L2_2 = A0_2.unit_class
    
    function L3_2()
      local L0_3, L1_3
    end
    
    L2_2.create_hp_info = L3_2
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1._init = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.model
  L2_2._monsters_money = A1_2
  L2_2 = L9_1
  L3_2 = A0_2.model
  L2_2(L3_2)
end

L5_1.set_monsters_money = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit_class
  if L2_2 then
    L2_2 = A0_2.unit_class
    L3_2 = A1_2
    return L2_2(L3_2)
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.create_unit_object
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.create_unit_object = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._pause_level
  if not L1_2 then
    L1_2 = 0
  end
  L1_2 = L1_2 + 1
  A0_2._pause_level = L1_2
  L1_2 = A0_2._pause_level
  if L1_2 == 1 then
    L1_2 = A0_2.model
    L1_2 = L1_2.time
    A0_2._pause_time = L1_2
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L5_2 = L4_2.state
      L6_2 = L2_1.unit_state
      L6_2 = L6_2.move
      if L5_2 == L6_2 then
        L6_2 = L4_2
        L5_2 = L4_2.do_idle
        L5_2(L6_2)
      end
      L6_2 = L4_2
      L5_2 = L4_2.interrupt_long_skill
      L5_2(L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.is_alive
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L5_2 = L4_2.delegate
        L6_2 = L5_2
        L5_2 = L5_2.freeze
        L5_2(L6_2)
      end
      L4_2.process_ai_disabled = true
    end
    L2_2 = A0_2
    L1_2 = A0_2.freeze_begin
    L1_2(L2_2)
  end
end

L5_1.pause_battle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._pause_level
  if not L1_2 then
    L1_2 = error
    L2_2 = "_pause_level nil"
    L1_2(L2_2)
  end
  L1_2 = A0_2._pause_level
  L1_2 = L1_2 - 1
  A0_2._pause_level = L1_2
  L1_2 = A0_2._pause_level
  if L1_2 < 0 then
    L1_2 = error
    L2_2 = "_pause_level < 0"
    L1_2(L2_2)
  end
  L1_2 = A0_2._pause_level
  if L1_2 == 0 then
    A0_2._pause_level = nil
    L2_2 = A0_2
    L1_2 = A0_2.freeze_end
    L1_2(L2_2)
    L1_2 = A0_2.model
    L2_2 = L1_2
    L1_2 = L1_2.foreach_alive_unit
    L3_2 = L2_1.camp
    L3_2 = L3_2.both
    L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
    for L4_2 in L1_2, L2_2, L3_2 do
      L4_2.process_ai_disabled = nil
      L5_2 = L4_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.unfreeze
      L5_2(L6_2)
    end
  end
end

L5_1.resume_battle = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.do_tick
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._pause_level
  if L1_2 then
    L1_2 = A0_2._pause_level
    if 0 < L1_2 then
      L1_2 = A0_2.model
      L2_2 = A0_2._pause_time
      if not L2_2 then
        L2_2 = A0_2.model
        L2_2 = L2_2.time
      end
      L1_2.time = L2_2
    end
  end
end

L5_1.do_tick = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = L2_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L4_2.update_skills_disabled = true
  end
end

L5_1.block_attack = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = L2_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L4_2.update_skills_disabled = nil
  end
end

L5_1.unblock_attack = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.model
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = L2_1.camp
  L3_2 = L3_2.both
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L4_2.look_only_forward = true
  end
end

L5_1.look_only_forward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = require
  L3_2 = "battle.transition_wave"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.move_heroes_forward
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
end

L5_1.move_heroes_forward = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.background_anim_container = L1_2
  L1_2 = L4_1.create_delayed_container
  L2_2 = {}
  L3_2 = {}
  L4_2 = application
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = L4_2 / 2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  L5_2 = L5_2 / 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.pos = L3_2
  L1_2 = L1_2(L2_2)
  A0_2.background_top_anim_container = L1_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.create_background
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.background_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2.background_anim_container
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.align_top_to_background
  L1_2(L2_2)
end

L5_1.create_background = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L3_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = "/images/animations/"
  L6_2 = A1_2
  L7_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.skelet = L5_2
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = 1
  end
  L4_2.scale = L5_2
  L4_2.shared = true
  L3_2 = L3_2(L4_2)
  return L3_2
end

L5_1.get_background_anim = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.model
  L1_2 = L1_2.wave_def
  L1_2 = L1_2.anim_bg
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.load_background
  L3_2 = A0_2
  L2_2(L3_2)
  if not L1_2 or L1_2 == "" then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_background_anim
  L4_2 = L1_2
  L5_2 = "_back"
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.background_anim_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = L2_2.container
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.controller
  L4_2 = L3_2
  L3_2 = L3_2.StartAnimation
  L5_2 = "Loop"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = L2_2.controller
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_background_anim
  L5_2 = L1_2
  L6_2 = "_front"
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.background_top_anim_container
  L5_2 = L4_2
  L4_2 = L4_2.AddObject
  L6_2 = L3_2.container
  L7_2 = 2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L3_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Loop"
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
end

L5_1.load_background = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.background_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.background_top_anim_container
  L4_2 = L3_2
  L3_2 = L3_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.ScaleX
  if L4_2 == 0 then
    L4_2 = 1
    if L4_2 then
      goto lbl_17
    end
  end
  L4_2 = L1_2.ScaleX
  ::lbl_17::
  L5_2 = L1_2.ScaleY
  if L5_2 == 0 then
    L5_2 = 1
    if L5_2 then
      goto lbl_24
    end
  end
  L5_2 = L1_2.ScaleY
  ::lbl_24::
  L6_2 = L2_2.ScaleX
  L6_2 = L6_2 / L4_2
  L3_2.ScaleX = L6_2
  L6_2 = L2_2.ScaleY
  L6_2 = L6_2 / L5_2
  L3_2.ScaleY = L6_2
  L6_2 = L2_2.TranslateX
  L7_2 = L1_2.TranslateX
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 / L4_2
  L3_2.TranslateX = L6_2
  L6_2 = L2_2.TranslateY
  L7_2 = L1_2.TranslateY
  L6_2 = L6_2 - L7_2
  L6_2 = L6_2 / L5_2
  L3_2.TranslateY = L6_2
end

L5_1.align_top_to_background = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.align_top_to_background
  L1_2(L2_2)
end

L5_1.on_screen_resize = L10_1
return L5_1
