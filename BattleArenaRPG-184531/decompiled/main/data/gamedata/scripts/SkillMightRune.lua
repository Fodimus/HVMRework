local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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

function L1_1(A0_2, A1_2)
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
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.source_relic
  if L2_2 then
    L2_2 = A1_2.source_relic
    L3_2 = A1_2.source_relic
    L3_2 = L3_2.stolen_magic_pow
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = math
    L4_2 = L4_2.abs
    L5_2 = A1_2.def
    L5_2 = L5_2.MAGIC_STRENGTH
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 + L4_2
    L2_2.stolen_magic_pow = L3_2
    L2_2 = A1_2.source_relic
    L3_2 = A1_2.source_relic
    L3_2 = L3_2.stolen_phis_pow
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = math
    L4_2 = L4_2.abs
    L5_2 = A1_2.def
    L5_2 = L5_2.PHYSICAL_DAMAGE
    L4_2 = L4_2(L5_2)
    L3_2 = L3_2 + L4_2
    L2_2.stolen_phis_pow = L3_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.self_camp
  L5_2 = -L5_2
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.attribs
    L9_2 = L9_2.PHYSICAL_DAMAGE
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 * 0.01
    L10_2 = L8_2.attribs
    L10_2 = L10_2.MAGIC_STRENGTH
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2 = L10_2 * L11_2
    L10_2 = L10_2 * 0.01
    L11_2 = common
    L11_2 = L11_2.wraptable
    L12_2 = assert
    L13_2 = A0_2.def
    L13_2 = L13_2.skill
    L13_2 = L13_2.buff
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L14_2 = -L9_2
    L13_2.PHYSICAL_DAMAGE = L14_2
    L14_2 = -L10_2
    L13_2.MAGIC_STRENGTH = L14_2
    L14_2 = Defs
    L14_2 = L14_2.effects
    L14_2 = L14_2.by_name
    L14_2 = L14_2.Vampire_aura
    L13_2.effect = L14_2
    L13_2.effect_name = "Vampire_aura"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = Buff
    L12_2 = L12_2.create
    L13_2 = L11_2
    L14_2 = L8_2
    L15_2 = L2_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L12_2.source_relic = A0_2
    L13_2 = override_method
    L14_2 = L12_2.on_added
    L15_2 = L2_1
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.on_added = L13_2
    L14_2 = L8_2
    L13_2 = L8_2.add_buff
    L15_2 = L12_2
    L16_2 = L2_2
    L13_2(L14_2, L15_2, L16_2)
  end
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L6_2 = {}
  L7_2 = A0_2.stolen_phis_pow
  if not L7_2 then
    L7_2 = 0
  end
  L6_2.PHYSICAL_DAMAGE = L7_2
  L7_2 = A0_2.stolen_magic_pow
  if not L7_2 then
    L7_2 = 0
  end
  L6_2.MAGIC_STRENGTH = L7_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.Lightning_sp2
  L6_2.effect = L7_2
  L6_2.effect_name = "Lightning_sp2"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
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
  L5_2 = L5_2.Vampire_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Lightning_sp2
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
L8_1 = L1_1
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
