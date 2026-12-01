local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = {}
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_sp3_explosion"
L0_1.HeroElf = L1_1
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_epic_1_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_epic_1_sp3_explosion"
L0_1.HeroElf_epic_1 = L1_1
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_sp3_explosion"
L0_1.HeroElf_epic_2 = L1_1
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_sp3_explosion"
L0_1.HeroElf_epic_3 = L1_1
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_sp3_explosion"
L0_1.HeroElf_epic_4 = L1_1
L1_1 = {}
L1_1.atk3_lightning = "animation_HeroElf_epic_5_sp3_lightning"
L1_1.atk3_explosion = "HeroElf_epic_5_sp3_explosion"
L0_1.HeroElf_epic_5 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroElf_atk3
  L3_2 = A1_2.def
  L3_2 = L3_2.skelet
  if L2_2 then
    L4_2 = L2_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L0_1[L3_2]
    L8_2 = L8_2.atk3_lightning
    L7_2.chain_effect = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L3_2]
    L9_2 = L9_2.atk3_explosion
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L3_2]
    L8_2 = L8_2.atk3_explosion
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A2_2
      L5_2 = A2_2.take_damage
      L7_2 = {}
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L7_2.amount = L8_2
      L8_2 = Constants
      L8_2 = L8_2.damage_type
      L8_2 = L8_2.holy
      L7_2.damage_type = L8_2
      L7_2.field = "mp"
      L7_2.source = L3_2
      L5_2(L6_2, L7_2)
      L5_2 = L3_2.skills
      L5_2 = L5_2.HeroElf_pasv2
      if L5_2 then
        L6_2 = A2_2.mp
        if L6_2 == 0 then
          L7_2 = A2_2
          L6_2 = A2_2.take_damage
          L8_2 = {}
          L9_2 = L5_2.def
          L9_2 = L9_2.base_value
          L8_2.amount = L9_2
          L9_2 = Constants
          L9_2 = L9_2.damage_type
          L9_2 = L9_2.magic
          L8_2.damage_type = L9_2
          L8_2.field = "hp"
          L8_2.source = L3_2
          L6_2(L7_2, L8_2)
        end
      end
    end
  else
    L5_2 = A2_2
    L4_2 = A2_2.take_heal
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L7_2 = "hp"
    L8_2 = L3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.rand
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = {}
  L6_2 = A1_2.unit
  L7_2 = L6_2
  L6_2 = L6_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L5_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = #L5_2
  if L2_2 > L7_2 then
    L2_2 = #L5_2
  end
  L7_2 = 1
  L8_2 = L2_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L3_2
    L11_2 = L3_2.random
    L13_2 = 1
    L14_2 = #L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L5_2[L11_2]
    L14_2 = A1_2
    L13_2 = A1_2.check_level
    L15_2 = L12_2
    L16_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    if L13_2 then
      L13_2 = L12_2.attribs
      L13_2 = L13_2.MP
      if not L13_2 then
        L13_2 = 0
      end
      L14_2 = L12_2.mp
      L16_2 = L12_2
      L15_2 = L12_2.set_mp
      L17_2 = L13_2
      L15_2(L16_2, L17_2)
      L15_2 = L12_2.mp
      L15_2 = L15_2 - L14_2
      if 1 <= L15_2 and L12_2 then
        L17_2 = L12_2
        L16_2 = L12_2.is_alive
        L16_2 = L16_2(L17_2)
        if L16_2 then
          L17_2 = L12_2
          L16_2 = L12_2.add_info_popup
          L18_2 = {}
          L18_2.field = "mp"
          L19_2 = math
          L19_2 = L19_2.modf
          L20_2 = L15_2
          L19_2 = L19_2(L20_2)
          L18_2.str = L19_2
          L16_2(L17_2, L18_2)
          L16_2 = {}
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L17_2 = L17_2.HeroCyberSoldier_epic2_Sp3_Charge
          L16_2.def = L17_2
          L16_2.external = true
          L16_2.loop_off = true
          L18_2 = L12_2
          L17_2 = L12_2.add_effect
          L19_2 = L16_2
          L17_2(L18_2, L19_2)
        end
      end
    end
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L5_2
    L15_2 = L11_2
    L13_2(L14_2, L15_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A1_2
    L7_2 = A1_2.create_chain
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = A1_2.unit
      L8_2 = L8_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.add_chain
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.start
      L8_2(L9_2)
    end
    L9_2 = A1_2
    L8_2 = A1_2.select_target
    L10_2 = nil
    L8_2(L9_2, L10_2)
  end
  L3_2 = {}
  A1_2.targeted_list = L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.targeted_list
  L6_2 = L6_2[A3_2]
  if L6_2 then
    L4_2 = L4_2 * 2
  end
  L6_2 = A1_2.targeted_list
  L6_2[A3_2] = true
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L0_1[L5_2]
  L5_2 = L5_2.atk3_lightning
  L3_2(L4_2, L5_2)
end

L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.reset
L10_1 = L1_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroElf_ult
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.take_effect_on
  L10_1 = L2_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_on = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroElf_atk2
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L11_1 = L11_1.HeroCyberSoldier_epic2_Sp3_Charge
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.do_attack
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.do_attack = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroElf_atk3
if L9_1 then
  L10_1 = {}
  L9_1.targeted_list = L10_1
  L10_1 = override_method
  L11_1 = L9_1.do_attack
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_attack = L10_1
  L10_1 = override_method
  L11_1 = L9_1.power
  L12_1 = L5_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.power = L10_1
  L10_1 = override_method
  L11_1 = L9_1.preload_resources
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.preload_resources = L10_1
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L0_1[L13_1]
  L13_1 = L13_1.atk3_explosion
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
