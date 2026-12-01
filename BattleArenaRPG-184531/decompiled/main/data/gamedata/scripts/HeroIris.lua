local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroSorceress_sp1_goal"
L1_1.sp2_goal = "HeroKiller_sp3_goal"
L1_1.sp3_goal = "HeroBlond_epic_3_sp2_goal"
L0_1.HeroIris = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSorceress_epic_8_sp1_goal"
L1_1.sp2_goal = "HeroKiller_sp3_goal"
L1_1.sp3_goal = "HeroBlond_epic_3_sp2_goal"
L0_1.HeroIris_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSorceress_epic_8_sp1_goal"
L1_1.sp2_goal = "HeroKiller_epic_1_sp3_goal"
L1_1.sp3_goal = "HeroBlond_epic_3_sp2_goal"
L0_1.HeroIris_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSorceress_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroKiller_epic_3_sp3_goal"
L1_1.sp3_goal = "HeroBlond_epic_3_sp2_goal"
L0_1.HeroIris_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSorceress_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroKiller_epic_3_sp3_goal"
L1_1.sp3_goal = "HeroBlond_epic_1_sp2_goal"
L0_1.HeroIris_epic_4 = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L5_2 = Defs
    L5_2 = L5_2.effects
    L5_2 = L5_2.by_name
    L5_2 = L5_2.heal_plus
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L8_2.def = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroIris_pasv2
    if L6_2 then
      L7_2 = L6_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[1]
      L7_2 = L4_2 + L7_2
      L8_2 = L6_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[3]
      L4_2 = L7_2 * L8_2
    end
    L8_2 = A2_2
    L7_2 = A2_2.take_heal
    L9_2 = L4_2
    L10_2 = "hp"
    L11_2 = L3_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroIris_pasv2
  if not L5_2 then
    return
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L8_2 = L4_2.self_camp
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = #L6_2
  if L7_2 < 1 then
    return
  end
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = math
  L9_2 = L9_2.min
  L10_2 = L5_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[2]
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = L9_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L15_2 = L8_2
    L14_2 = L8_2.random
    L16_2 = 1
    L17_2 = #L6_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L6_2[L14_2]
    L17_2 = L5_2
    L16_2 = L5_2.create_buff
    L18_2 = L15_2
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L15_2
    L17_2 = L15_2.add_buff
    L19_2 = L16_2
    L20_2 = L4_2
    L17_2(L18_2, L19_2, L20_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 0
  L3_2 = 7
  L4_2 = 1.2
  L5_2 = 1
  L6_2 = 1
  L7_2 = A1_2.buff_def
  L7_2 = L7_2.shield_value
  L7_2 = L7_2 * L3_2
  L8_2 = A1_2.buff_def
  L8_2 = L8_2.shield_type
  L9_2 = Constants
  L9_2 = L9_2.shield_type
  L9_2 = L9_2.all
  if L8_2 == L9_2 then
    L7_2 = L7_2 * L4_2
  else
    L9_2 = Constants
    L9_2 = L9_2.shield_type
    L9_2 = L9_2.phisical
    if L8_2 == L9_2 then
      L7_2 = L7_2 * L6_2
    else
      L9_2 = Constants
      L9_2 = L9_2.shield_type
      L9_2 = L9_2.magic
      if L8_2 == L9_2 then
        L7_2 = L7_2 * L5_2
      end
    end
  end
  L2_2 = L2_2 + L7_2
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroIris_atk3
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A1_2.shield
  if L4_2 < 0 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.foreach_alive_unit
    L6_2 = A1_2.affected_camp
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L9_2 = L7_2
      L8_2 = L7_2.take_heal
      L10_2 = L3_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L11_2 = "hp"
      L12_2 = L2_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.heal_plus
      L8_2.def = L9_2
      L8_2.external = true
      L10_2 = L7_2
      L9_2 = L7_2.add_effect
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroIris_atk3
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L3_2.affected_camp = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  return L3_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = pairs
  L7_2 = A1_2.affected_unit
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L9_2
    L11_2 = L9_2.remove_buff
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 == L4_2 then
      L11_2 = table
      L11_2 = L11_2.remove
      L12_2 = L5_2
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      break
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.take_effect_on
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L5_2[L11_2]
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroIris_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroIris_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroIris_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroIris_atk3
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
end

L10_1 = hero
L11_1 = override_method
L12_1 = hero
L12_1 = L12_1.reset
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.reset = L11_1
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroIris_ult
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.heal_plus
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.take_effect_at
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_at = L11_1
  L11_1 = override_method
  L12_1 = L10_1.take_effect_on
  L13_1 = L1_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.take_effect_on = L11_1
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.sp1_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroIris_atk2
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp2_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroIris_atk3
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp3_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = {}
  L12_1.affected_unit = L13_1
  L13_1 = override_method
  L14_1 = L12_1.gs_by_buff
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.gs_by_buff = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.create_buff
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.create_buff = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroIris_pasv2
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.HeroBladesKing_ult
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L10_1.power
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L10_1.power = L14_1
end
