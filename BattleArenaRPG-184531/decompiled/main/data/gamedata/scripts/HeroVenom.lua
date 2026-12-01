local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.poison_sp2 = "HeroExorcist_smoke"
L2_1.HeroVenom = L3_1
L3_1 = {}
L3_1.poison_sp2 = "HeroKerrigan_epic_4_Sp1_Smoke"
L2_1.HeroVenom_epic_1 = L3_1
L3_1 = {}
L3_1.poison_sp2 = "HeroExorcist_smoke"
L2_1.HeroVenom_epic_2 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVenom_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.poison_sp2
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.poison_sp2
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = 65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = A1_2.unit
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroVenom_pasv2
    if L7_2 then
      L8_2 = L7_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L6_2 = L6_2 + L8_2
    end
    L9_2 = L3_2
    L8_2 = L3_2.take_heal
    L10_2 = L6_2
    L11_2 = "hp"
    L12_2 = L3_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroVenom_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.self_camp
      L5_2 = A1_2.self_camp
      if L4_2 ~= L5_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroVenom_pasv
        L6_2 = A1_2
        L5_2 = A1_2.get_affected_camp
        L8_2 = L4_2
        L7_2 = L4_2.affected_camp
        L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
        L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        L6_2 = #L5_2
        if L6_2 < 1 then
          return
        end
        L7_2 = math
        L7_2 = L7_2.min
        L8_2 = L4_2.def
        L8_2 = L8_2.script_args
        L8_2 = L8_2[1]
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = A1_2.battle
        L8_2 = L8_2.rand
        L9_2 = 1
        L10_2 = L7_2
        L11_2 = 1
        for L12_2 = L9_2, L10_2, L11_2 do
          L14_2 = L8_2
          L13_2 = L8_2.random
          L15_2 = 1
          L16_2 = #L5_2
          L13_2 = L13_2(L14_2, L15_2, L16_2)
          L15_2 = L4_2
          L14_2 = L4_2.take_effect_on
          L16_2 = L5_2[L13_2]
          L17_2 = A1_2
          L14_2(L15_2, L16_2, L17_2)
          L14_2 = table
          L14_2 = L14_2.remove
          L15_2 = L5_2
          L16_2 = L13_2
          L14_2(L15_2, L16_2)
        end
      end
    end
  end
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L3_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroVenom_ult
L14_1 = L12_1
L13_1 = L12_1.register_additional_buff
L15_1 = L0_1
L13_1(L14_1, L15_1)
L13_1 = override_method
L14_1 = L12_1.start
L15_1 = L5_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.start = L13_1
L13_1 = override_method
L14_1 = L12_1.calc_events_multiplier
L15_1 = L4_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.calc_events_multiplier = L13_1
L13_1 = override_method
L14_1 = L12_1.finish
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.finish = L13_1
L13_1 = override_method
L14_1 = L12_1.take_effect_at
L15_1 = L8_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.take_effect_at = L13_1
L13_1 = override_method
L14_1 = L12_1.take_effect_on
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.take_effect_on = L13_1
L13_1 = override_method
L14_1 = L12_1.select_target
L15_1 = L7_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.select_target = L13_1
L13_1 = override_method
L14_1 = L12_1.power
L15_1 = L10_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.power = L13_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroVenom_atk2
if L13_1 then
  L14_1 = hero
  L15_1 = L14_1
  L14_1 = L14_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L2_1[L17_1]
  L17_1 = L17_1.poison_sp2
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroVenom_pasv
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.handle_unit_die_event
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.handle_unit_die_event = L16_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroVenom_pasv2
if L15_1 then
  L16_1 = override_method
  L17_1 = L12_1.power
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L12_1.power = L16_1
end
