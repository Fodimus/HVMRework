local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = 3
L3_1 = {}
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_rare_1 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_1 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame_skin_206"
L3_1.HeroOrcette_epic_2 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_3 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_4 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_5 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_6 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame_skin_206"
L3_1.HeroOrcette_heroic_1 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame_skin_206"
L3_1.HeroOrcette_epic_7 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_8 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_9 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_10 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_11 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_12 = L4_1
L4_1 = {}
L4_1.pasv_fire = "HeroPunisher_flame"
L3_1.HeroOrcette_epic_13 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroOrcette_pasv2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.buff_def
    L6_2 = {}
    L7_2 = L3_1[L2_2]
    L7_2 = L7_2.pasv_fire
    L6_2.effect_name = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.pasv_fire
    L7_2 = L7_2[L8_2]
    L6_2.effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.buff_def = L4_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L5_2 = A1_2.unit
    L5_2 = L5_2.skills
    L5_2 = L5_2.HeroOrcette_pasv2
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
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

function L7_1(A0_2, A1_2)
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

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = L2_1
  if L6_2 > L7_2 then
    L7_2 = L4_2.battle
    L7_2 = L7_2.rand
    L8_2 = 1
    L9_2 = L2_1
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = L7_2
      L12_2 = L7_2.random
      L14_2 = 1
      L15_2 = #L5_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = L5_2[L12_2]
      A1_2.target = L13_2
      L13_2 = A0_2
      L14_2 = A1_2
      L13_2(L14_2)
      L13_2 = table
      L13_2 = L13_2.remove
      L14_2 = L5_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  else
    L7_2 = ipairs
    L8_2 = L5_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      A1_2.target = L11_2
      L12_2 = A0_2
      L13_2 = A1_2
      L12_2(L13_2)
    end
    L7_2 = L2_1
    L7_2 = L7_2 - L6_2
    L8_2 = L4_2.battle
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
      L14_2 = L5_2[L13_2]
      A1_2.target = L14_2
      L14_2 = A0_2
      L15_2 = A1_2
      L14_2(L15_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.mul
  if not L6_2 then
    L6_2 = 1
  end
  L4_2 = L4_2 * L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.direction
  L6_2 = L4_2.position
  L7_2 = {}
  L8_2 = L4_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.foreach_alive_unit
  L11_2 = A1_2
  L10_2 = A1_2.affected_camp
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L11_2 in L8_2, L9_2, L10_2 do
    if L11_2 == L4_2 then
    else
      L12_2 = Engine
      L12_2 = L12_2.vec_sub
      L13_2 = L11_2.position
      L14_2 = L6_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L12_2[1]
      L13_2 = L13_2 * L5_2
      L12_2[1] = L13_2
      L13_2 = A1_2.test_point_in_shape
      L14_2 = L12_2
      L16_2 = A1_2
      L15_2 = A1_2.is_manual_aoe
      L15_2, L16_2 = L15_2(L16_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L7_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      end
    end
  end
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L7_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.position
    L2_3 = L2_3[1]
    L3_3 = L5_2
    L2_3 = L2_3 * L3_3
    L3_3 = A1_3.position
    L3_3 = L3_3[1]
    L4_3 = L5_2
    L3_3 = L3_3 * L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = 1
  L9_2 = #L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    A1_2.mul = L11_2
    L13_2 = A1_2
    L12_2 = A1_2.take_effect_on
    L14_2 = L7_2[L11_2]
    L12_2(L13_2, L14_2)
  end
  A1_2.mul = nil
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L4_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroOrcette_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = L0_1
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.start
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.start = L12_1
  L12_1 = override_method
  L13_1 = L11_1.finish
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.finish = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroOrcette_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroOrcette_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.power
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.power = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroOrcette_pasv2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L3_1[L18_1]
  L18_1 = L18_1.pasv_fire
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L11_1.take_effect_on
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L11_1.take_effect_on = L15_1
end
