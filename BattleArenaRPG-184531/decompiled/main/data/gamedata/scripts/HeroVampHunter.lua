local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 662
L1_1 = 663
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_sp1_bats"
L3_1.HeroVampHunter = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_sp1_bats"
L3_1.HeroVampHunter_rare_1 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_1_sp1_bats"
L3_1.HeroVampHunter_epic_1 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_2_sp1_bats"
L3_1.HeroVampHunter_epic_2 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_3_sp1_bats"
L3_1.HeroVampHunter_epic_3 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_heroic_1_sp1_bats"
L3_1.HeroVampHunter_heroic_1 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_4_sp1_bats"
L3_1.HeroVampHunter_epic_4 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_5_sp1_bats"
L3_1.HeroVampHunter_epic_5 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_6_sp1_bats"
L3_1.HeroVampHunter_epic_6 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_7_sp1_bats"
L3_1.HeroVampHunter_epic_7 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_7_sp1_bats"
L3_1.HeroVampHunter_epic_8 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_heroic_2_sp1_bats"
L3_1.HeroVampHunter_heroic_2 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_9_sp1_bats"
L3_1.HeroVampHunter_epic_9 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_5_sp1_bats"
L3_1.HeroVampHunter_epic_10 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_2_sp1_bats"
L3_1.HeroVampHunter_epic_11 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_7_sp1_bats"
L3_1.HeroVampHunter_epic_12 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_sp1_bats"
L3_1.HeroVampHunter_epic_13 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_heroic_3_sp1_bats"
L3_1.HeroVampHunter_heroic_3 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_sp1_bats"
L3_1.HeroVampHunter_epic_14 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_heroic_3_sp1_bats"
L3_1.HeroVampHunter_epic_15 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_6_sp1_bats"
L3_1.HeroVampHunter_epic_16 = L4_1
L4_1 = {}
L4_1.sp1_bats = "HeroVampHunter_epic_7_sp1_bats"
L3_1.HeroVampHunter_epic_17 = L4_1

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L7_2 = L6_2.def
    L7_2 = L7_2.skelet
    L8_2 = L6_2.skills
    L8_2 = L8_2.HeroVampHunter_pasv2
    L9_2 = A1_2.def
    L9_2 = L9_2.base_value
    if L8_2 then
      L10_2 = L8_2.def
      L10_2 = L10_2.base_value
      L9_2 = L9_2 + L10_2
    end
    L10_2 = common
    L10_2 = L10_2.wraptable
    L11_2 = Defs
    L11_2 = L11_2.buffs
    L11_2 = L11_2.by_id
    L12_2 = L1_1
    L11_2 = L11_2[L12_2]
    L12_2 = {}
    L13_2 = -L9_2
    L12_2.HEALTH_SUPPLY = L13_2
    L13_2 = L3_1[L7_2]
    L13_2 = L13_2.sp1_bats
    L12_2.effect_name = L13_2
    L13_2 = Defs
    L13_2 = L13_2.effects
    L13_2 = L13_2.by_name
    L14_2 = L3_1[L7_2]
    L14_2 = L14_2.sp1_bats
    L13_2 = L13_2[L14_2]
    L12_2.effect = L13_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = L10_2
    L13_2 = A2_2
    L14_2 = L6_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = A2_2
    L12_2 = A2_2.add_buff
    L14_2 = L11_2
    L15_2 = L6_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2.hp
  L5_2 = A2_2.attribs
  L5_2 = L5_2.HEAL_MOD
  L5_2 = L5_2 + 1
  L5_2 = A0_2 * L5_2
  L4_2 = L4_2 + L5_2
  L5_2 = A2_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 - L5_2
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = L4_2
  L7_2 = A2_2.attribs
  L7_2 = L7_2.HP
  L7_2 = L7_2 * A1_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L5_2
  if 0 < L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L0_1
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L7_2.shield_value = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = A2_2
  L5_2 = A2_2.take_heal
  L7_2 = A0_2
  L8_2 = "hp"
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L5_2 = L5_2 * 0.01
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroVampHunter_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
    L8_2 = L3_2
    L7_2 = L3_2.get_affected_camp
    L9_2 = L3_2.opp_camp
    L9_2 = -L9_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L5_1
      L14_2 = L4_2
      L15_2 = L5_2
      L16_2 = L12_2
      L17_2 = L3_2
      L13_2(L14_2, L15_2, L16_2, L17_2)
    end
  else
    L7_2 = L5_1
    L8_2 = L4_2
    L9_2 = L5_2
    L10_2 = L3_2
    L11_2 = L3_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L2_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L7_2 = A2_2.direction
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A1_2.trigger_passive = true
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.trigger_passive
  if L3_2 then
    A1_2.trigger_passive = nil
    L4_2 = A1_2
    L3_2 = A1_2.check_alive_ally
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      return
    end
    L4_2 = A1_2.skills
    L4_2 = L4_2.HeroVampHunter_pasv
    L6_2 = A1_2
    L5_2 = A1_2.get_affected_camp
    L8_2 = L4_2
    L7_2 = L4_2.affected_camp
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L7_2(L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L6_2 = #L5_2
    if L6_2 < 1 then
      return
    end
    L7_2 = A1_2.battle
    L7_2 = L7_2.rand
    L8_2 = L4_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L9_2 = math
    L9_2 = L9_2.min
    L10_2 = L8_2
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = 1
    L11_2 = L9_2
    L12_2 = 1
    for L13_2 = L10_2, L11_2, L12_2 do
      L15_2 = L7_2
      L14_2 = L7_2.random
      L16_2 = 1
      L17_2 = #L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L15_2 = L5_2[L14_2]
      L16_2 = Buff
      L16_2 = L16_2.create
      L17_2 = L4_2.buff_def
      L18_2 = L15_2
      L19_2 = A1_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L18_2 = L15_2
      L17_2 = L15_2.add_buff
      L19_2 = L16_2
      L20_2 = A1_2
      L17_2(L18_2, L19_2, L20_2)
      L17_2 = table
      L17_2 = L17_2.remove
      L18_2 = L5_2
      L19_2 = L14_2
      L17_2(L18_2, L19_2)
    end
  end
end

L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroVampHunter_ult
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L3_1[L14_1]
  L14_1 = L14_1.sp1_bats
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = L1_1
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_buff
  L13_1 = L0_1
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L4_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L6_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroVampHunter_atk2
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroVampHunter_pasv
if L12_1 then
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_delay_damage
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_delay_damage = L14_1
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_die
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
end
