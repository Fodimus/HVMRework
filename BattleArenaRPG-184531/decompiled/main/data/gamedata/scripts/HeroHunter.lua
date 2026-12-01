local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.curse_effect = "HeroHunter_curse"
L2_1.HeroHunter = L3_1
L3_1 = {}
L3_1.curse_effect = "HeroHunter_curse"
L2_1.HeroHunter_rare_1 = L3_1
L3_1 = {}
L3_1.curse_effect = "HeroHunter_epic_1_curse"
L2_1.HeroHunter_epic_1 = L3_1
L3_1 = {}
L3_1.curse_effect = "HeroHunter_curse"
L2_1.HeroHunter_epic_2 = L3_1
L3_1 = {}
L3_1.curse_effect = "HeroHunter_curse"
L2_1.HeroHunter_heroic_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHunter_pasv2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.curse_effect
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.curse_effect
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2.position
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.target
  L5_2 = L4_2
  L4_2 = L4_2.add_effect
  L6_2 = {}
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.HeroWilder_epic_2_sp2_goal
  L6_2.def = L7_2
  L6_2.external = true
  L4_2(L5_2, L6_2)
  A1_2.target = nil
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  if L4_2 then
    L8_2 = A1_2
    L7_2 = A1_2.check_level
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.remove_positive_buffs
      L7_2(L8_2)
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2)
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

function L7_1(A0_2, A1_2, A2_2, A3_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.target
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    if L4_2 then
      L6_2 = A1_2.unit
      L7_2 = L6_2
      L6_2 = L6_2.set_position_near_target
      L8_2 = L4_2
      L9_2 = -65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  else
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = A1_2.position
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  L6_2 = L6_2.HeroHunter_pasv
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
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroHunter_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroHunter_pasv2
  if L4_2 then
    L5_2 = A1_2.unit
    L7_2 = L5_2
    L6_2 = L5_2.get_affected_camp
    L9_2 = A1_2
    L8_2 = A1_2.affected_camp
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L8_2(L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L7_2 = #L6_2
    if L7_2 < 1 then
      return
    end
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = 3
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_2.battle
    L9_2 = L9_2.rand
    L10_2 = 1
    L11_2 = L8_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L15_2 = L9_2
      L14_2 = L9_2.random
      L16_2 = 1
      L17_2 = #L6_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L6_2[L14_2]
      L17_2 = L4_2
      L16_2 = L4_2.create_buff
      L18_2 = L15_2
      L16_2 = L16_2(L17_2, L18_2)
      L18_2 = L15_2
      L17_2 = L15_2.add_buff
      L19_2 = L16_2
      L20_2 = A1_2.unit
      L17_2(L18_2, L19_2, L20_2)
      L17_2 = table
      L17_2 = L17_2.remove
      L18_2 = L6_2
      L19_2 = L14_2
      L17_2(L18_2, L19_2)
    end
  end
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L3_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroHunter_atk2
if L13_1 then
  L14_1 = hero
  L15_1 = L14_1
  L14_1 = L14_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroWilder_epic_2_sp2_goal
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroHunter_atk3
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L0_1
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
  L15_1 = override_method
  L16_1 = L14_1.select_target
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.select_target = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroHunter_pasv
if L15_1 then
  if L13_1 then
    L16_1 = override_method
    L17_1 = L13_1.power
    L18_1 = L10_1
    L16_1 = L16_1(L17_1, L18_1)
    L13_1.power = L16_1
  end
  if L14_1 then
    L16_1 = override_method
    L17_1 = L14_1.power
    L18_1 = L10_1
    L16_1 = L16_1(L17_1, L18_1)
    L14_1.power = L16_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroHunter_ult
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroHunter_pasv2
if L16_1 and L17_1 then
  L19_1 = L16_1
  L18_1 = L16_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L2_1[L21_1]
  L21_1 = L21_1.curse_effect
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L16_1.take_effect_at
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L16_1.take_effect_at = L18_1
  L18_1 = override_method
  L19_1 = L16_1.power
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L16_1.power = L18_1
end
