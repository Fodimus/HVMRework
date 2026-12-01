local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = 15

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.battle
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.HeroAnubis_Sp1_MagicSphere
    L3_2.def = L4_2
    L4_2 = {}
    L5_2 = L2_2.stage_rect
    L5_2 = L5_2.maxX
    L5_2 = L5_2 * 0.5
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.origin = L4_2
    L4_2 = L2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = {}
  L5_2 = Constants
  L5_2 = L5_2.damage_type
  L5_2 = L5_2.holy
  L4_2.damage_type = L5_2
  L4_2.field = "hp"
  L5_2 = A1_2.source
  L4_2.source = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.amount = L5_2
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A1_2
    L10_2 = A1_2.do_damage
    L12_2 = L9_2
    L13_2 = L4_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = common
      L11_2 = L11_2.is_element_in_table
      L12_2 = L9_2.def
      L12_2 = L12_2.tags
      L13_2 = "light"
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = assert
        L13_2 = A1_2.relic_def
        L13_2 = L13_2.skill
        L13_2 = L13_2.buff
        L12_2 = L12_2(L13_2)
        L13_2 = {}
        L14_2 = L9_2.attribs
        L14_2 = L14_2.PHYSICAL_ARMOR
        L14_2 = -L14_2
        L13_2.PHYSICAL_ARMOR = L14_2
        L14_2 = L9_2.attribs
        L14_2 = L14_2.MAGIC_RESISTANCE
        L14_2 = -L14_2
        L13_2.MAGIC_RESISTANCE = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L11_2
        L14_2 = L9_2
        L15_2 = A1_2.source
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = L9_2
        L13_2 = L9_2.add_buff
        L15_2 = L12_2
        L16_2 = A1_2.source
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroAnubis_Sp1_MagicSphere
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.update
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = he_relic
L5_1 = override_method
L6_1 = he_relic
L6_1 = L6_1.apply
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply = L5_1
