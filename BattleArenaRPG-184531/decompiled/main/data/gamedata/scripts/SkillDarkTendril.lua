local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 30
L1_1 = 4099

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L14_2 = A6_2
  L15_2 = A7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L9_2 = A1_2.unit
  L11_2 = L9_2
  L10_2 = L9_2.get_buff_by_id
  L12_2 = L1_1
  L10_2 = L10_2(L11_2, L12_2)
  if L8_2 and L10_2 then
    L12_2 = L9_2
    L11_2 = L9_2.add_effect
    L13_2 = {}
    L14_2 = Defs
    L14_2 = L14_2.effects
    L14_2 = L14_2.by_name
    L14_2 = L14_2.HeroGolem_Sp1_Explosion
    L13_2.def = L14_2
    L13_2.external = true
    L11_2(L12_2, L13_2)
    L12_2 = L9_2
    L11_2 = L9_2.take_damage
    L13_2 = {}
    L14_2 = L10_2.triggered_damage
    L13_2.amount = L14_2
    L13_2.damage_type = A4_2
    L13_2.field = A5_2
    L13_2.source = L9_2
    L11_2(L12_2, L13_2)
  end
  return L8_2
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.unit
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
  L4_2 = nil
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L5_2 = L7_2
    L4_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.search_all_targets
    L8_2 = L2_2.opp_camp
    L9_2 = {}
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A0_2
    L7_2 = A0_2.get_random_target
    L9_2 = L6_2
    L7_2, L8_2 = L7_2(L8_2, L9_2)
    L5_2 = L8_2
    L4_2 = L7_2
  end
  if not L4_2 then
    return
  end
  L6_2 = L4_2.basic_skill
  if L6_2 then
    L6_2 = L4_2.basic_skill
    L7_2 = override_method
    L8_2 = L4_2.basic_skill
    L8_2 = L8_2.get_damage
    L9_2 = L3_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.get_damage = L7_2
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = assert
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L9_2 = L1_1
    L8_2 = L8_2[L9_2]
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L8_2.not_need_mod = true
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = L2_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = L6_2.time
    L7_2.timer = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.triggered_damage = L8_2
    L8_2 = override_method
    L9_2 = L7_2.is_conflict_invulnerable
    L10_2 = L4_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.is_conflict_invulnerable = L8_2
    L8_2 = override_method
    L9_2 = L7_2.is_conflict_invincible
    L10_2 = L4_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.is_conflict_invincible = L8_2
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = L2_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroGolem_Sp1_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMaltael_Sp2_Ring
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
