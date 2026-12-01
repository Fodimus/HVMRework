local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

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

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.caster
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.caster
  L5_2 = L5_2.self_camp
  L5_2 = -L5_2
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
          L9_2 = A1_2.timer
          L8_2.timer = L9_2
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

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  A0_2.update_all_time = false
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
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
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
  L4_2.attack_timer = 0
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2.aoe = L5_2
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2.debuff = L5_2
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
  L6_2 = L4_2.update
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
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
  L5_2 = L5_2.HeroAtaman_epic_1_sp3_area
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
L10_1 = L0_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
