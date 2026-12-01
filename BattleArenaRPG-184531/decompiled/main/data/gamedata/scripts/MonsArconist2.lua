local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.dead_list
  if not L4_2 then
    L4_2 = {}
    A1_2.dead_list = L4_2
  end
  L4_2 = {}
  L4_2.unit = A2_2
  L5_2 = A2_2.battle
  L5_2 = L5_2.tick
  L4_2.death_time = L5_2
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2.dead_list
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = 8
  A1_2.target = nil
  L4_2 = A1_2.unit
  L4_2 = L4_2.dead_list
  if L4_2 then
    L4_2 = ipairs
    L5_2 = A1_2.unit
    L5_2 = L5_2.dead_list
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.unit
      L9_2 = L9_2.state
      L10_2 = Constants
      L10_2 = L10_2.unit_state
      L10_2 = L10_2.dead
      if L9_2 == L10_2 then
        L9_2 = L8_2.unit
        L9_2 = L9_2.has_corpse
        if L9_2 then
          L9_2 = A1_2.unit
          L9_2 = L9_2.battle
          L9_2 = L9_2.tick
          L10_2 = L8_2.death_time
          L9_2 = L9_2 - L10_2
          L10_2 = A1_2.unit
          L10_2 = L10_2.battle
          L10_2 = L10_2.tick_interval
          L9_2 = L9_2 * L10_2
          if L3_2 > L9_2 then
            L9_2 = L8_2.unit
            A1_2.target = L9_2
          end
        end
      end
    end
  end
  L4_2 = A1_2.target
  return L4_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.target
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.take_effect_at
    L4_2 = A1_2.target
    L4_2 = L4_2.position
    L2_2(L3_2, L4_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.handle_unit_die_event_for_summon
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A2_2.has_corpse
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  A2_2.has_corpse = false
  L4_2 = pairs
  L5_2 = A1_2.unit
  L5_2 = L5_2.dead_list
  if not L5_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.unit
    if L9_2 == A2_2 then
      L9_2 = table
      L9_2 = L9_2.remove
      L10_2 = A1_2.unit
      L10_2 = L10_2.dead_list
      L11_2 = L7_2
      L9_2(L10_2, L11_2)
      break
    end
  end
  L4_2 = {}
  L4_2.id = 168
  L5_2 = A2_2.level
  L4_2.level = L5_2
  L5_2 = {}
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L5_2.estimate_skill = true
  L6_2 = A1_2.unit
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L4_2
  L9_2 = L6_2.self_camp
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2.direction
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.handle_unit_die_event
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.handle_unit_die_event = L8_2
  L8_2 = L6_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.summon_unit
  L10_2 = L7_2
  L11_2 = A2_2.position
  L12_2 = L6_2
  L13_2 = "Birth"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end

L5_1 = hero
L6_1 = override_method
L7_1 = hero
L7_1 = L7_1.handle_unit_die_event
L8_1 = L0_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.handle_unit_die_event = L6_1
L5_1 = hero
L6_1 = L5_1
L5_1 = L5_1.register_additional_unit
L7_1 = 168
L8_1 = {}
L9_1 = "Death"
L10_1 = "Damaged"
L11_1 = "Birth"
L12_1 = "atk"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L5_1(L6_1, L7_1, L8_1)
L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.MonsArconist2_atk2
if L5_1 then
  function L6_1()
    local L0_2, L1_2
    
    L0_2 = true
    return L0_2
  end
  
  L5_1.target_selector = L6_1
  L6_1 = override_method
  L7_1 = L5_1.select_target
  L8_1 = L1_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.select_target = L6_1
  L6_1 = override_method
  L7_1 = L5_1.on_attack_frame
  L8_1 = L2_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.on_attack_frame = L6_1
  L6_1 = override_method
  L7_1 = L5_1.take_effect_on
  L8_1 = L4_1
  L6_1 = L6_1(L7_1, L8_1)
  L5_1.take_effect_on = L6_1
end
