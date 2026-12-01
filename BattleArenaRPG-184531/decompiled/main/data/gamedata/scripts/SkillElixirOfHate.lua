local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = 0.75
L1_1 = 4104
L2_1 = 4103
L3_1 = 4105
L4_1 = 0.02

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L5_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L8_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ipairs
  L3_2 = A1_2.buff_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.def
    L7_2 = L7_2.id
    L8_2 = L2_1
    if L7_2 == L8_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A1_2.unit
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L3_1
  L8_2 = L8_2[L9_2]
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = A1_2.timer
  L8_2.time = L9_2
  L9_2 = A1_2.unit_base_phys_str
  L10_2 = L4_1
  L9_2 = L9_2 * L10_2
  L8_2.PHYSICAL_DAMAGE = L9_2
  L9_2 = A1_2.unit_base_mag_str
  L10_2 = L4_1
  L9_2 = L9_2 * L10_2
  L8_2.MAGIC_STRENGTH = L9_2
  L8_2.not_need_mod = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L5_2
  L10_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2.time
  L7_2.timer = L8_2
  L9_2 = L5_2
  L8_2 = L5_2.add_buff
  L10_2 = L7_2
  L11_2 = L5_2
  L8_2(L9_2, L10_2, L11_2)
  return A2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L2_1
  L6_2 = L6_2[L7_2]
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.time = L3_2
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L2_2
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L4_2.time
  L5_2.timer = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invulnerable
  L8_2 = L7_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invulnerable = L6_2
  L6_2 = override_method
  L7_2 = L5_2.is_conflict_invincible
  L8_2 = L7_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.is_conflict_invincible = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_damaged
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_damaged = L6_2
  L6_2 = L2_2.attribs
  L6_2 = L6_2.PHYSICAL_DAMAGE
  L5_2.unit_base_phys_str = L6_2
  L6_2 = L2_2.attribs
  L6_2 = L6_2.MAGIC_STRENGTH
  L5_2.unit_base_mag_str = L6_2
  L7_2 = L2_2
  L6_2 = L2_2.add_buff
  L8_2 = L5_2
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = override_method
  L7_2 = L2_2.is_force_target
  L8_2 = L8_1
  L6_2 = L6_2(L7_2, L8_2)
  L2_2.is_force_target = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.search_camp_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = false
  L9_2.is_boss = false
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = assert
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L10_2 = L1_1
  L9_2 = L9_2[L10_2]
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L9_2.not_need_mod = true
  L9_2.time = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = L7_2
    L15_2 = L12_2
    L16_2 = L2_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L7_2.time
    L13_2.timer = L14_2
    L15_2 = L12_2
    L14_2 = L12_2.add_buff
    L16_2 = L13_2
    L17_2 = L2_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Karma_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
end

L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.preload_resources
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.preload_resources = L13_1
L12_1 = relic
L13_1 = override_method
L14_1 = relic
L14_1 = L14_1.apply_start_change
L15_1 = L6_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.apply_start_change = L13_1
L12_1 = relic
L13_1 = {}
L14_1 = {}
L14_1.time = 0.5
L14_1.name = "wait"
L15_1 = {}
L15_1.time = 0
L15_1.name = "activate"
L15_1.on_start = L10_1
L13_1[1] = L14_1
L13_1[2] = L15_1
L12_1.stages = L13_1
