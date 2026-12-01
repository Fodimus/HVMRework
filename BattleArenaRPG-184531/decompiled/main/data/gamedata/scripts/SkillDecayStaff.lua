local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.5

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = {}
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFrozenHeart_epic_6_Sp1_Field
  L4_2.def = L5_2
  L5_2 = {}
  L6_2 = L3_2.stage_rect
  L6_2 = L6_2.maxX
  L6_2 = L6_2 * 0.5
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.origin = L5_2
  L5_2 = {}
  L6_2 = 2
  L7_2 = 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.scale = L5_2
  L4_2.z = -1
  L5_2 = L3_2.delegate
  if L5_2 then
    L5_2 = L3_2.delegate
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.damage_type
  L6_2 = L6_2.holy
  L5_2.damage_type = L6_2
  L5_2.field = "hp"
  L5_2.source = L2_2
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.amount = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.search_camp_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_boss = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.do_damage
    L14_2 = L11_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = common
    L12_2 = L12_2.wraptable
    L13_2 = assert
    L14_2 = A0_2.def
    L14_2 = L14_2.skill
    L14_2 = L14_2.buff
    L13_2 = L13_2(L14_2)
    L14_2 = {}
    L16_2 = A0_2
    L15_2 = A0_2.get_arg0
    L15_2 = L15_2(L16_2)
    L14_2.time = L15_2
    L15_2 = L11_2.attribs
    L15_2 = L15_2.PHYSICAL_ARMOR
    L15_2 = -L15_2
    L16_2 = L0_1
    L15_2 = L15_2 * L16_2
    L14_2.PHYSICAL_ARMOR = L15_2
    L15_2 = L11_2.attribs
    L15_2 = L15_2.MAGIC_RESISTANCE
    L15_2 = -L15_2
    L16_2 = L0_1
    L15_2 = L15_2 * L16_2
    L14_2.MAGIC_RESISTANCE = L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = L12_2
    L15_2 = L11_2
    L16_2 = L2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L15_2 = A0_2
    L14_2 = A0_2.apply_buff
    L16_2 = L11_2
    L17_2 = L13_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroFrozenHeart_epic_6_Sp1_Field
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.apply_start_change
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
