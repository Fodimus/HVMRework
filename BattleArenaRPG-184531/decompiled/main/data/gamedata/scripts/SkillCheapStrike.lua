local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L4_2.source = L1_2
    L6_2 = A0_2
    L5_2 = A0_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2.amount = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.do_damage
    L7_2 = L3_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = math
      L5_2 = L5_2.abs
      L6_2 = L3_2.attribs
      L6_2 = L6_2.PHYSICAL_ARMOR
      L5_2 = L5_2(L6_2)
      L5_2 = L5_2 * 0.5
      L6_2 = math
      L6_2 = L6_2.abs
      L7_2 = L3_2.attribs
      L7_2 = L7_2.MAGIC_RESISTANCE
      L6_2 = L6_2(L7_2)
      L6_2 = L6_2 * 0.5
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = A0_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.buff
      L9_2 = {}
      L10_2 = -L5_2
      L9_2.PHYSICAL_ARMOR = L10_2
      L10_2 = -L6_2
      L9_2.MAGIC_RESISTANCE = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = L3_2
      L11_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = L3_2
      L9_2 = L3_2.add_buff
      L11_2 = L8_2
      L12_2 = L1_2
      L9_2(L10_2, L11_2, L12_2)
      L10_2 = L3_2
      L9_2 = L3_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroJackVlad_atk_explosion
      L11_2.def = L12_2
      L11_2.external = true
      L9_2(L10_2, L11_2)
    end
  end
end

function L2_1(A0_2, A1_2)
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
    L2_2 = relic
    L2_2.trigger_counter = 1
    return
  end
  L2_2 = relic
  L2_2 = L2_2.trigger_counter
  L3_2 = L0_1
  if L2_2 >= L3_2 then
    return
  end
  L2_2 = L1_1
  L3_2 = relic
  L2_2(L3_2)
  L2_2 = relic
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  L3_2 = L3_2 + 1
  L2_2.trigger_counter = L3_2
end

function L3_1(A0_2, A1_2)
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
    L6_2 = L2_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroJackVlad_atk_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.apply_start_change
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
