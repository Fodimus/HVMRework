local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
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
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.origin_buff
  if L2_2 then
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.relic_affected
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.relic_affected
      L3_2 = A1_2.unit
      L2_2 = L2_2[L3_2]
      if not L2_2 then
        L2_2 = A1_2.origin_buff
        L2_2 = L2_2.relic_affected
        L3_2 = A1_2.unit
        L2_2[L3_2] = true
      end
    end
    L2_2 = A1_2.origin_buff
    L2_2 = L2_2.affected_unit
    if L2_2 then
      L2_2 = A1_2.origin_buff
      L2_2 = L2_2.affected_unit
      L3_2 = A1_2.unit
      L2_2[L3_2] = A1_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.affected_unit
  L3_2 = pairs
  L4_2 = L2_2 or L4_2
  if not L2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L6_2
    L8_2 = L6_2.remove_buff
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A1_2.caster
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = 0
      L5_2 = pairs
      L6_2 = A1_2.relic_affected
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2 in L5_2, L6_2, L7_2 do
        L4_2 = L4_2 + 1
      end
      if 0 < L4_2 then
        L5_2 = A1_2.source_relic
        L7_2 = L5_2
        L6_2 = L5_2.get_arg0
        L6_2 = L6_2(L7_2)
        L6_2 = L4_2 * L6_2
        L8_2 = L5_2
        L7_2 = L5_2.do_heal
        L9_2 = L3_2
        L10_2 = L6_2
        L11_2 = "hp"
        L7_2(L8_2, L9_2, L10_2, L11_2)
        L8_2 = L3_2
        L7_2 = L3_2.add_effect
        L9_2 = {}
        L10_2 = Defs
        L10_2 = L10_2.effects
        L10_2 = L10_2.by_name
        L10_2 = L10_2.HeroTauren_health
        L9_2.def = L10_2
        L9_2.external = true
        L9_2.loop_off = true
        L7_2(L8_2, L9_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.caster
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.caster
  L5_2 = L5_2.opp_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A1_2.caster
    if L6_2 == L7_2 then
    else
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.caster
      L9_2 = L9_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if L7_2 < L8_2 then
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if not L8_2 then
          L8_2 = Buff
          L8_2 = L8_2.create
          L9_2 = A1_2.debuff
          L10_2 = L6_2
          L11_2 = A1_2.unit
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L8_2.origin_buff = A1_2
          L9_2 = override_method
          L10_2 = L8_2.on_added
          L11_2 = L2_1
          L9_2 = L9_2(L10_2, L11_2)
          L8_2.on_added = L9_2
          L9_2 = override_method
          L10_2 = L8_2.on_removed
          L11_2 = L1_1
          L9_2 = L9_2(L10_2, L11_2)
          L8_2.on_removed = L9_2
          L10_2 = L6_2
          L9_2 = L6_2.add_buff
          L11_2 = L8_2
          L12_2 = A1_2.unit
          L9_2(L10_2, L11_2, L12_2)
        end
      else
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[L6_2]
        if L8_2 then
          L9_2 = L6_2
          L8_2 = L6_2.remove_buff
          L10_2 = A1_2.affected_unit
          L10_2 = L10_2[L6_2]
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[2]
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = {}
  L4_2.affected_unit = L5_2
  L5_2 = {}
  L4_2.relic_affected = L5_2
  L4_2.attack_timer = 0
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[4]
  L4_2.aoe = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2.debuff = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed_damage
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed_damage = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L5_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L4_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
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
  L5_2 = L5_2.HeroBard_epic_1_sp1_goal_big
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroTauren_health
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
L10_1 = L10_1.update
L11_1 = L0_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
