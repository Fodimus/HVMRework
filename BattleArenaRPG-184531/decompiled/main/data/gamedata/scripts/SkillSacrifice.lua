local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 15
L1_1 = 4106
L2_1 = 4107

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.source_relic
  L4_2 = L3_2
  L3_2 = L3_2.search_camp_targets
  L5_2 = L2_2.self_camp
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
    if L8_2 ~= L2_2 then
      L10_2 = L8_2
      L9_2 = L8_2.remove_buff_by_id
      L11_2 = L2_1
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L6_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_buff_by_id
  L4_2 = L1_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = true
    if L2_2 then
      goto lbl_10
    end
  end
  L2_2 = false
  ::lbl_10::
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2.caster
  L6_2 = A1_2.source_relic
  L7_2 = L6_2
  L6_2 = L6_2.do_damage
  L8_2 = L5_2
  L9_2 = A4_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = 0
  return L6_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L2_2.attribs
  L6_2 = L6_2.PHYSICAL_ARMOR
  L6_2 = L6_2 * 0.01
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L5_2.PHYSICAL_ARMOR = L6_2
  L6_2 = L2_2.attribs
  L6_2 = L6_2.MAGIC_RESISTANCE
  L6_2 = L6_2 * 0.01
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 * L7_2
  L5_2.MAGIC_RESISTANCE = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = override_method
  L6_2 = L2_2.is_force_target
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L2_2.is_force_target = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.self_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_summoned = true
  L8_2.is_boss = true
  L9_2 = Constants
  L9_2 = L9_2.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = assert
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L2_1
  L7_2 = L7_2[L8_2]
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    if L11_2 ~= L2_2 then
      L12_2 = Buff
      L12_2 = L12_2.create
      L13_2 = L6_2
      L14_2 = L11_2
      L15_2 = L2_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L12_2.source_relic = A0_2
      L13_2 = override_method
      L14_2 = L12_2.on_damaged
      L15_2 = L7_1
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.on_damaged = L13_2
      L13_2 = override_method
      L14_2 = L12_2.is_conflict_invulnerable
      L15_2 = L4_1
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.is_conflict_invulnerable = L13_2
      L13_2 = override_method
      L14_2 = L12_2.is_conflict_invincible
      L15_2 = L4_1
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.is_conflict_invincible = L13_2
      L13_2 = L6_2.time
      L12_2.timer = L13_2
      L14_2 = L11_2
      L13_2 = L11_2.add_buff
      L15_2 = L12_2
      L16_2 = L2_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.spin_shields_blue
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.update
L13_1 = L3_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.update = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
