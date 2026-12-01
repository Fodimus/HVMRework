local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.5

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    return L3_2
  end
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2
  if not A2_2 then
    return
  end
  L3_2 = A1_2.need_taunt
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  L3_2 = false
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.need_taunt = true
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_taunt = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A0_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L8_2 = A0_2
    L7_2 = A0_2.get_arg0
    L7_2 = L7_2(L8_2)
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = L6_2
    L10_2 = {}
    L11_2 = L4_2.attribs
    L11_2 = L11_2.PHYSICAL_ARMOR
    L11_2 = -L11_2
    L11_2 = L11_2 * L7_2
    L11_2 = L11_2 * 0.01
    L10_2.PHYSICAL_ARMOR = L11_2
    L11_2 = L4_2.attribs
    L11_2 = L11_2.MAGIC_RESISTANCE
    L11_2 = -L11_2
    L11_2 = L11_2 * L7_2
    L11_2 = L11_2 * 0.01
    L10_2.MAGIC_RESISTANCE = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L6_2
    L10_2 = L4_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = override_method
    L10_2 = L8_2.on_removed
    L11_2 = L5_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_removed = L9_2
    L9_2 = override_method
    L10_2 = L8_2.on_added
    L11_2 = L4_1
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.on_added = L9_2
    L10_2 = L4_2
    L9_2 = L4_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
    L9_2 = override_method
    L10_2 = L2_2.is_force_target
    L11_2 = L3_1
    L9_2 = L9_2(L10_2, L11_2)
    L4_2.is_force_target = L9_2
    L10_2 = L4_2
    L9_2 = L4_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.HeroTitan_sp3_explosion
    L11_2.def = L12_2
    L11_2.external = true
    L9_2(L10_2, L11_2)
  end
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroTitan_sp3_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L2_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
