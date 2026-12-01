local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.tutorial_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.animation"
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
  local L1_2, L2_2, L3_2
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
            L9_3 = L8_3.position
            L9_3 = L9_3[1]
            L10_3 = L4_3[1]
            L9_3 = L9_3 - L10_3
            L10_3 = A1_3.direction
            L9_3 = L9_3 * L10_3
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
      L1_2 = A0_2.def
      L1_2 = L1_2.basic_skill
      L2_2 = A0_2.proto
      L2_2 = L2_2.range
      L1_2.max_range = L2_2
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L3_2(L4_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
    A0_2.unit_class = L2_2
    L2_2 = A0_2.unit_class
    
    function L3_2()
      local L0_3, L1_3
    end
    
    L2_2.create_hp_info = L3_2
  end
  L2_2 = {}
  L3_2 = {}
  L4_2 = -11300
  L5_2 = -3300
  L6_2 = -1400
  L7_2 = -1000
  L8_2 = -1500
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.offset_x = L3_2
  L3_2 = {}
  L4_2 = 0
  L5_2 = 50
  L6_2 = 0
  L7_2 = 0
  L8_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.offset_y = L3_2
  L3_2 = {}
  L4_2 = 7
  L5_2 = 2
  L6_2 = 2
  L7_2 = 2
  L8_2 = 2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.tiles = L3_2
  L3_2 = {}
  L2_2.container = L3_2
  L2_2.layer_road_idx = 2
  L3_2 = L3_1.tutorial_play_config
  L3_2 = L3_2.scroll_speed
  L2_2.scroll_speed = L3_2
  L3_2 = L3_1.tutorial_play_config
  L3_2 = L3_2.rotate_angle
  L2_2.rotate_angle = L3_2
  A0_2.bg_layers = L2_2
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
L10_1 = nil

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/tmp/"
  L6_2 = A0_2
  L7_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = L3_2.Texture
  L4_2.Filtered = true
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = L3_2.Width
  L7_2 = L7_2 * A1_2
  L8_2 = L3_2.Height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.Origin = L6_2
  L5_2 = 1
  L6_2 = A1_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = Sandbox
    L9_2 = L9_2.Sprite
    L9_2 = L9_2()
    L9_2.Image = L3_2
    if A2_2 and L8_2 == 1 then
      L10_2 = {}
      L11_2 = L3_2.Width
      L12_2 = L9_2.Pos
      L12_2 = L12_2.y
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L9_2.Pos = L10_2
      L10_2 = Sandbox
      L10_2 = L10_2.ContainerBlend
      L10_2 = L10_2()
      L12_2 = L10_2
      L11_2 = L10_2.AddObject
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L12_2 = L10_2
      L11_2 = L10_2.GetTransformModificator
      L11_2 = L11_2(L12_2)
      L12_2 = {}
      L13_2 = L3_2.Width
      L14_2 = L3_2.Height
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.Origin = L12_2
      L12_2 = L10_2
      L11_2 = L10_2.GetTransformModificator
      L11_2 = L11_2(L12_2)
      L11_2.ScaleX = -1
      L12_2 = L4_2
      L11_2 = L4_2.AddObject
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    else
      L10_2 = {}
      L11_2 = L3_2.Width
      L12_2 = L8_2 - 1
      L11_2 = L11_2 * L12_2
      L12_2 = L9_2.Pos
      L12_2 = L12_2.y
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L9_2.Pos = L10_2
      L11_2 = L4_2
      L10_2 = L4_2.AddObject
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L4_2
end

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.load_background
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_background_layers
  L1_2(L2_2)
end

L5_1.load_background = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = nil
  L2_2 = 5
  L3_2 = 2
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L11_1
    L7_2 = "bg_"
    L8_2 = L5_2
    L7_2 = L7_2 .. L8_2
    L8_2 = A0_2.bg_layers
    L8_2 = L8_2.tiles
    L8_2 = L8_2[L5_2]
    L9_2 = (L5_2 == 2 or L5_2 == 3) and L9_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L1_2 = L6_2
    L6_2 = A0_2.background_container
    L7_2 = L6_2
    L6_2 = L6_2.AddObject
    L8_2 = L1_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.bg_layers
    L6_2 = L6_2.container
    L6_2[L5_2] = L1_2
    L7_2 = L1_2
    L6_2 = L1_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = Sandbox
    L7_2 = L7_2.Vector2f
    L8_2 = A0_2.bg_layers
    L8_2 = L8_2.offset_x
    L8_2 = L8_2[L5_2]
    L9_2 = application
    L9_2 = L9_2.size
    L9_2 = L9_2.width
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - 568
    L9_2 = A0_2.bg_layers
    L9_2 = L9_2.offset_y
    L9_2 = L9_2[L5_2]
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.Translate = L7_2
  end
  L2_2 = L11_1
  L3_2 = "bg_2_1"
  L4_2 = 1
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.GetTransformModificator
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Vector2f
  L6_2 = L1_2
  L5_2 = L1_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.TranslateX
  L5_2 = L5_2 + 6478
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.width
  L5_2 = L5_2 + L6_2
  L5_2 = L5_2 - 568
  L6_2 = A0_2.bg_layers
  L6_2 = L6_2.offset_y
  L6_2 = L6_2[2]
  L6_2 = -L6_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.Translate = L4_2
  L5_2 = L1_2
  L4_2 = L1_2.AddObject
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.bg_layers
  L4_2.gate_container = L2_2
end

L5_1.load_background_layers = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/tmp/"
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Sandbox
  L3_2 = L3_2.ContainerShader
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.AddObject
  L6_2 = L11_1
  L7_2 = A1_2
  L8_2 = A0_2.bg_layers
  L8_2 = L8_2.tiles
  L8_2 = L8_2[1]
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = A0_2.background_container
  L4_2 = L4_2.Shader
  L3_2.Shader = L4_2
  L4_2 = A0_2.top_root
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.ContainerBlend
    L4_2 = L4_2()
    A0_2.top_root = L4_2
    L4_2 = A0_2.top_root
    L5_2 = L4_2
    L4_2 = L4_2.SetTransformModificator
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.GetTransformModificator
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L4_2 = A0_2.screen_scene
    L5_2 = L4_2
    L4_2 = L4_2.AddObject
    L6_2 = A0_2.top_root
    L4_2(L5_2, L6_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.GetTransformModificator
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L2_2.Width
  L7_2 = A0_2.bg_layers
  L7_2 = L7_2.tiles
  L7_2 = L7_2[1]
  L6_2 = L6_2 * L7_2
  L7_2 = L2_2.Height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Origin = L5_2
  L5_2 = A0_2.background_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.Scale
  L5_2 = L5_2 - 0.1
  L4_2.Scale = L5_2
  L5_2 = A0_2.bg_layers
  L5_2 = L5_2.offset_x
  L5_2 = L5_2[1]
  L4_2.TranslateX = L5_2
  L5_2 = L2_2.Height
  L5_2 = -L5_2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L5_2 = L5_2 + L6_2
  L4_2.TranslateY = L5_2
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerShader
  L5_2 = L5_2()
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L7_2 = Sandbox
  L7_2 = L7_2.Sprite
  L7_2 = L7_2()
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/tmp/bg_1_1.nxi"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.Image = L8_2
  L10_2 = L6_2
  L9_2 = L6_2.AddObject
  L11_2 = L7_2
  L9_2(L10_2, L11_2)
  L10_2 = L5_2
  L9_2 = L5_2.AddObject
  L11_2 = L6_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.background_container
  L9_2 = L9_2.Shader
  L5_2.Shader = L9_2
  L9_2 = A0_2.top_root
  L10_2 = L9_2
  L9_2 = L9_2.AddObject
  L11_2 = L5_2
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.bg_layers
  L9_2.top_gate_container = L5_2
  L10_2 = L5_2
  L9_2 = L5_2.GetTransformModificator
  L9_2 = L9_2(L10_2)
  L10_2 = A0_2.background_container
  L11_2 = L10_2
  L10_2 = L10_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2.Scale
  L10_2 = L10_2 + 0.1
  L9_2.Scale = L10_2
  L10_2 = A0_2.bg_layers
  L10_2 = L10_2.container
  L10_2 = L10_2[2]
  L11_2 = L10_2
  L10_2 = L10_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2.TranslateX
  L10_2 = L10_2 + 3313
  L11_2 = application
  L11_2 = L11_2.size
  L11_2 = L11_2.width
  L11_2 = L11_2 - 568
  L11_2 = L11_2 / 5
  L10_2 = L10_2 - L11_2
  L9_2.TranslateX = L10_2
  L10_2 = L8_2.Height
  L10_2 = -L10_2
  L11_2 = application
  L11_2 = L11_2.size
  L11_2 = L11_2.height
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 + 4
  L9_2.TranslateY = L10_2
  L10_2 = {}
  L11_2 = L8_2.Width
  L12_2 = L8_2.Height
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.Origin = L10_2
  L10_2 = A0_2.top_root
  L11_2 = L10_2
  L10_2 = L10_2.AddObject
  L12_2 = L3_2
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.bg_layers
  L10_2 = L10_2.container
  L10_2[1] = L3_2
  L3_2.Order = 100000
  L10_2 = A0_2.background_container
  L11_2 = L10_2
  L10_2 = L10_2.GetTransformModificator
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2.Scale
  L10_1 = L10_2
end

L5_1.load_additional_background = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.GetTransformModificator
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = A0_2.bg_layers
  L3_2 = L3_2.container
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.bg_layers
    L7_2 = L7_2.layer_road_idx
    L7_2 = L1_2 or L7_2
    if L5_2 ~= L7_2 or not L1_2 then
      L8_2 = L6_2
      L7_2 = L6_2.GetTransformModificator
      L7_2 = L7_2(L8_2)
    end
    L8_2 = L7_2.TranslateX
    L9_2 = A0_2.bg_layers
    L9_2 = L9_2.scroll_speed
    L9_2 = L9_2[L5_2]
    L8_2 = L8_2 - L9_2
    L7_2.TranslateX = L8_2
  end
end

L5_1.move_backgrounds = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.container
    L9_2 = L9_2[L7_2]
    L10_2 = L9_2
    L9_2 = L9_2.GetTransformModificator
    L9_2 = L9_2(L10_2)
    L10_2 = L9_2.Scale
    L11_2 = L9_2.TranslateX
    if A2_2 then
      L12_2 = A0_2.rotate_angle
      L12_2 = L12_2[L7_2]
      L12_2 = A2_2 * L12_2
      if L12_2 then
        goto lbl_20
      end
    end
    L12_2 = 0
    ::lbl_20::
    L13_2 = L9_2.Origin
    L13_2 = L13_2.x
    L14_2 = A0_2.container
    L14_2 = L14_2[L7_2]
    L15_2 = L14_2
    L14_2 = L14_2.GlobalToLocal
    L16_2 = {}
    L17_2 = application
    L17_2 = L17_2.size
    L17_2 = L17_2.width
    L17_2 = L17_2 / 2
    L18_2 = 0
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2.x
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 + L12_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = {}
    L17_2 = Sandbox
    L17_2 = L17_2.ControllerScale
    L18_2 = L9_2
    L17_2 = L17_2(L18_2)
    L16_2.Begin = L10_2
    L18_2 = L10_2 + L8_2
    L16_2.End = L18_2
    L16_2[1] = L17_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2
    L16_2 = {}
    L17_2 = Sandbox
    L17_2 = L17_2.ControllerTranslateX
    L18_2 = L9_2
    L17_2 = L17_2(L18_2)
    L16_2.Begin = L11_2
    L18_2 = L8_2 * L13_2
    L18_2 = L11_2 + L18_2
    L16_2.End = L18_2
    L16_2[1] = L17_2
    L14_2(L15_2, L16_2)
    if L7_2 == 2 then
      L14_2 = A0_2.top_gate_container
      L15_2 = L14_2
      L14_2 = L14_2.GetTransformModificator
      L14_2 = L14_2(L15_2)
      L15_2 = L14_2.Scale
      L16_2 = L14_2.TranslateX
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L3_2
      L19_2 = {}
      L20_2 = Sandbox
      L20_2 = L20_2.ControllerScale
      L21_2 = L14_2
      L20_2 = L20_2(L21_2)
      L19_2.Begin = L15_2
      L21_2 = A1_2[1]
      L21_2 = L15_2 + L21_2
      L19_2.End = L21_2
      L19_2[1] = L20_2
      L17_2(L18_2, L19_2)
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L3_2
      L19_2 = {}
      L20_2 = Sandbox
      L20_2 = L20_2.ControllerTranslateX
      L21_2 = L14_2
      L20_2 = L20_2(L21_2)
      L19_2.Begin = L16_2
      L21_2 = A1_2[1]
      L21_2 = L21_2 / 2
      L21_2 = L21_2 * L13_2
      L21_2 = L16_2 + L21_2
      L19_2.End = L21_2
      L19_2[1] = L20_2
      L17_2(L18_2, L19_2)
    end
  end
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.object_container
    L11_2 = L10_2
    L10_2 = L10_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = L10_2.TranslateX
    L12_2 = L10_2.TranslateY
    if A3_2 then
      L13_2 = application
      L13_2 = L13_2.size
      L13_2 = L13_2.width
      L13_2 = L13_2 - A3_2
      L13_2 = L13_2 / 2
      if L13_2 then
        goto lbl_24
      end
    end
    L13_2 = application
    L13_2 = L13_2.size
    L13_2 = L13_2.width
    L13_2 = L13_2 / 2
    ::lbl_24::
    L14_2 = L9_2.object_container
    L15_2 = L14_2
    L14_2 = L14_2.GlobalToLocal
    L16_2 = {}
    L17_2 = L13_2
    L18_2 = 0
    L16_2[1] = L17_2
    L16_2[2] = L18_2
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2.x
    L15_2 = L10_2.ScaleX
    if 0 < L15_2 then
      L15_2 = 1
      if L15_2 then
        goto lbl_39
      end
    end
    L15_2 = -1
    ::lbl_39::
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L4_2
    L18_2 = {}
    L19_2 = Sandbox
    L19_2 = L19_2.ControllerScaleX
    L20_2 = L10_2
    L19_2 = L19_2(L20_2)
    L20_2 = L10_2.ScaleX
    L18_2.Begin = L20_2
    L20_2 = L15_2 * A1_2
    L18_2.End = L20_2
    L18_2[1] = L19_2
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L4_2
    L18_2 = {}
    L19_2 = Sandbox
    L19_2 = L19_2.ControllerScaleY
    L20_2 = L10_2
    L19_2 = L19_2(L20_2)
    L20_2 = L10_2.ScaleY
    L18_2.Begin = L20_2
    L18_2.End = A1_2
    L18_2[1] = L19_2
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L4_2
    L18_2 = {}
    L19_2 = Sandbox
    L19_2 = L19_2.ControllerTranslateX
    L20_2 = L10_2
    L19_2 = L19_2(L20_2)
    L18_2.Begin = L11_2
    L20_2 = L14_2 * A2_2
    L20_2 = L20_2 * L15_2
    L20_2 = L11_2 - L20_2
    L18_2.End = L20_2
    L18_2[1] = L19_2
    L16_2(L17_2, L18_2)
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = L4_2
    L18_2 = {}
    L19_2 = Sandbox
    L19_2 = L19_2.ControllerTranslateY
    L20_2 = L10_2
    L19_2 = L19_2(L20_2)
    L18_2.Begin = L12_2
    L20_2 = L10_1
    L20_2 = L20_2 * 240
    L20_2 = L20_2 * A2_2
    L20_2 = L12_2 - L20_2
    L18_2.End = L20_2
    L18_2[1] = L19_2
    L16_2(L17_2, L18_2)
  end
  return L4_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L12_1
  L4_2 = A0_2.bg_layers
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L13_1
  L5_2 = A0_2.units
  L6_2 = A2_2
  L7_2 = A0_2.bg_layers
  L7_2 = L7_2.layer_road_idx
  L7_2 = A1_2[L7_2]
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L0_1.iconcat
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_1.build_sequency
  L7_2 = {}
  L8_2 = {}
  L9_2 = L5_2
  L10_2 = L3_1.tutorial_play_config
  L10_2 = L10_2.zoom_time
  L8_2.time = L10_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2.zoomed
    if not L0_3 then
      L0_3 = true
      if L0_3 then
        goto lbl_8
      end
    end
    L0_3 = false
    ::lbl_8::
    A0_2.zoomed = L0_3
  end
  
  L8_2.on_end = L10_2
  L8_2[1] = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  return L6_2
end

L5_1.zoom = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.bg_layers
  L4_2 = L4_2.rotate_angle
  L5_2 = A0_2.bg_layers
  L5_2 = L5_2.layer_road_idx
  L4_2 = L4_2[L5_2]
  L4_2 = A3_2 * L4_2
  L5_2 = L12_1
  L6_2 = A0_2.bg_layers
  L7_2 = A1_2
  L8_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L13_1
  L7_2 = A0_2.units
  L8_2 = A2_2
  L9_2 = A0_2.bg_layers
  L9_2 = L9_2.layer_road_idx
  L9_2 = A1_2[L9_2]
  L10_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = L0_1.iconcat
  L8_2 = L5_2
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_1.build_sequency
  L9_2 = {}
  L10_2 = {}
  L11_2 = L7_2
  L12_2 = L3_1.tutorial_play_config
  L12_2 = L12_2.rotate_time
  L10_2.time = L12_2
  
  function L12_2()
    local L0_3, L1_3
    L0_3 = A0_2.rotated
    if not L0_3 then
      L0_3 = true
      if L0_3 then
        goto lbl_8
      end
    end
    L0_3 = false
    ::lbl_8::
    A0_2.rotated = L0_3
  end
  
  L10_2.on_end = L12_2
  L10_2[1] = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  return L8_2
end

L5_1.rotate = L14_1
return L5_1
