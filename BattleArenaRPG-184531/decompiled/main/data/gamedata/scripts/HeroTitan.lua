local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = {}
L1_1 = {}
L1_1.lightning = "HeroTitan_sp3_explosion"
L0_1.HeroTitan = L1_1
L1_1 = {}
L1_1.lightning = "HeroTitan_epic_1_sp3_explosion"
L0_1.HeroTitan_epic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroTitan_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.lightning
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.lightning
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L4_2 = A1_2.skill_field
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.affected_buff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 and 0 < L4_2 then
    L5_2 = L3_2.affected_buff_list
    L6_2 = A1_2.unit
    L7_2 = L4_2 - 1
    L5_2[L6_2] = L7_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L4_2 = A1_2.skill_field
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.affected_buff_list
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.affected_buff_list
  L6_2 = A1_2.unit
  L7_2 = L4_2 + 1
  L5_2[L6_2] = L7_2
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A2_2.skills
  L4_2 = L4_2[A0_2]
  L5_2 = L4_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = L4_2.affected_buff_list
  L6_2 = L6_2[A3_2]
  if not L6_2 then
    L6_2 = 0
  end
  if L5_2 > L6_2 then
    L7_2 = 306
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L7_2]
    L10_2 = {}
    L10_2.PHYSICAL_ARMOR = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = A3_2
    L12_2 = A2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2.skill_field = A0_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L2_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L3_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L11_2 = A3_2
    L10_2 = A3_2.add_buff
    L12_2 = L9_2
    L13_2 = A2_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.position
  L6_2 = L4_2.skills
  L6_2 = L6_2.HeroTitan_pasv2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  if L6_2 then
    L8_2 = L6_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2 = L7_2 + L8_2
  end
  L8_2 = A1_2.unit
  L9_2 = L8_2
  L8_2 = L8_2.get_affected_camp
  L11_2 = A1_2
  L10_2 = A1_2.affected_camp
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L9_2 = ipairs
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = Engine
    L14_2 = L14_2.calc_distance_sq
    L15_2 = L13_2.position
    L16_2 = L5_2
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2 ^ 0.5
    L15_2 = A1_2.def
    L15_2 = L15_2.aoe_radius
    if L14_2 < L15_2 then
      if L13_2 == L4_2 then
        L15_2 = L4_1
        L16_2 = "HeroTitan_ult"
        L17_2 = L7_2
        L18_2 = L4_2
        L19_2 = L13_2
        L15_2(L16_2, L17_2, L18_2, L19_2)
      else
        L15_2 = L13_2.self_camp
        L16_2 = L4_2.opp_camp
        if L15_2 == L16_2 then
          L16_2 = A1_2
          L15_2 = A1_2.take_effect_on
          L17_2 = L13_2
          L15_2(L16_2, L17_2)
        elseif L6_2 then
          L15_2 = L4_1
          L16_2 = "HeroTitan_pasv2"
          L17_2 = L7_2
          L18_2 = L4_2
          L19_2 = L13_2
          L15_2(L16_2, L17_2, L18_2, L19_2)
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroTitan_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.take_heal
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = "hp"
  L9_2 = L4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroTitan_ult
L9_1 = {}
L8_1.affected_buff_list = L9_1
L9_1 = override_method
L10_1 = L8_1.take_effect_at
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.take_effect_at = L9_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroTitan_atk2
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroTitan_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.lightning
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroTitan_pasv2
if L11_1 then
  L12_1 = {}
  L11_1.affected_buff_list = L12_1
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 306
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L8_1.power
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L8_1.power = L12_1
end
