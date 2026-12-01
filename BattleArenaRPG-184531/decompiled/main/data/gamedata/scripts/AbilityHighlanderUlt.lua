local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    L5_2 = A1_2.attack_counter
    if 2 <= L5_2 and L5_2 <= 8 then
      L6_2 = A1_2.skill_need_cast
      L7_2 = L6_2
      L6_2 = L6_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
      if L5_2 == 8 then
        L6_2 = 10002
        L7_2 = Defs
        L7_2 = L7_2.buffs
        L7_2 = L7_2.by_id
        L7_2 = L7_2[L6_2]
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = A2_2
        L11_2 = L4_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = A2_2
        L9_2 = A2_2.add_buff
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2(L10_2, L11_2, L12_2)
      end
    elseif L5_2 == 1 then
      L7_2 = A2_2
      L6_2 = A2_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.HeroHighlander_sp1_lighting
      L8_2.def = L9_2
      L6_2(L7_2, L8_2)
      L6_2 = A1_2.skill_need_cast
      L7_2 = L6_2
      L6_2 = L6_2.take_effect_on
      L8_2 = A2_2
      L6_2(L7_2, L8_2)
      L6_2 = A2_2.mp
      if L6_2 then
        L6_2 = A2_2.mp
        if 0 < L6_2 then
          L6_2 = A1_2.skill_need_cast
          L6_2 = L6_2.def
          L6_2 = L6_2.script_args
          L6_2 = L6_2[1]
          L8_2 = A2_2
          L7_2 = A2_2.take_damage
          L9_2 = {}
          L9_2.amount = L6_2
          L10_2 = Constants
          L10_2 = L10_2.damage_type
          L10_2 = L10_2.holy
          L9_2.damage_type = L10_2
          L9_2.field = "mp"
          L9_2.source = L4_2
          L7_2(L8_2, L9_2)
        end
      end
      L6_2 = 237
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = L4_2
      L11_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = L4_2
      L9_2 = L4_2.add_buff
      L11_2 = L8_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
    end
    if L5_2 == 8 and A2_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_alive
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        L6_2 = 10001
        L7_2 = Defs
        L7_2 = L7_2.buffs
        L7_2 = L7_2.by_id
        L7_2 = L7_2[L6_2]
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = L4_2
        L11_2 = L4_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = L4_2
        L9_2 = L4_2.add_buff
        L11_2 = L8_2
        L12_2 = L4_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.origin_target
  A1_2.target = L2_2
  L2_2 = A1_2.target
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.target
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L6_2 = L4_2
  L5_2 = L4_2.is_alive
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = {}
  L6_2 = A1_2.unit
  L6_2 = L6_2.opp_camp
  L5_2.affected_camp = L6_2
  L5_2.interval = 0.3
  L5_2.time = 4
  L6_2 = {}
  L7_2 = L4_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L5_2.origin_target = L4_2
  L6_2 = {}
  L7_2 = A1_2._skill_def
  L7_2 = L7_2.aoe_radius
  L6_2.aoe = L7_2
  L6_2.attack_counter = 0
  L6_2.skill_need_cast = A1_2
  L7_2 = L0_1.create
  L8_2 = A1_2.unit
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L8_2 = override_method
  L9_2 = L7_2.take_effect_at
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_at = L8_2
  L8_2 = override_method
  L9_2 = L7_2.select_target
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.select_target = L8_2
  L8_2 = A1_2.unit
  L8_2 = L8_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  A1_2.phase_list = L3_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.def
    L3_2 = L3_2.skelet
  end
  L4_2 = "ability"
  L5_2 = {}
  L5_2.action_name = L4_2
  L6_2 = Defs
  L7_2 = L6_2
  L6_2 = L6_2.get_animations_info
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.anim
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.duration
    L5_2.duration = L7_2
    L7_2 = {}
    L8_2 = ipairs
    L9_2 = L6_2.events
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = {}
      L14_2 = L12_2.time
      L14_2 = L14_2 - 0.5
      L13_2.time = L14_2
      L13_2.type = "attack"
      L14_2 = L12_2.x
      L13_2.x = L14_2
      L14_2 = L12_2.y
      L13_2.y = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L7_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
    L5_2.event_list = L7_2
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A1_2.phase_list
    L10_2 = L5_2
    L8_2(L9_2, L10_2)
  else
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "not found animation info for "
    L9_2 = L3_2
    L10_2 = "#"
    L11_2 = L4_2
    L12_2 = " for skill "
    L13_2 = A1_2.def
    L13_2 = L13_2.id
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L7_2(L8_2)
  end
end

L6_1 = ability
L7_1 = L6_1
L6_1 = L6_1.register_additional_buff
L8_1 = 10001
L6_1(L7_1, L8_1)
L6_1 = ability
L7_1 = L6_1
L6_1 = L6_1.register_additional_effect
L8_1 = Defs
L8_1 = L8_1.effects
L8_1 = L8_1.by_name
L8_1 = L8_1.HeroHighlander_sp1_lighting
L6_1(L7_1, L8_1)
L6_1 = ability
L7_1 = override_method
L8_1 = ability
L8_1 = L8_1.take_effect_at
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.take_effect_at = L7_1
L6_1 = ability
L7_1 = override_method
L8_1 = ability
L8_1 = L8_1.build_phase_list
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.build_phase_list = L7_1
