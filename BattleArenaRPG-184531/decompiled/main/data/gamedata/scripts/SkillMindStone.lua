local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 20
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)
L2_1 = 4116
L3_1 = 70

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  L5_2 = A1_2.charm_buff_target
  if L5_2 then
    A1_2.update_all_time = false
    L5_2 = A1_2.unit
    L6_2 = A1_2.charm_buff_target
    A1_2.charm_buff_target = nil
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      return
    end
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = A1_2.def
    L8_2 = L8_2.skill
    L8_2 = L8_2.buff
    L9_2 = {}
    L11_2 = A1_2
    L10_2 = A1_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2.time = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L6_2
    L11_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L7_2.time
    L8_2.timer = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.add_buff
    L11_2 = L8_2
    L12_2 = L5_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_relic
  L3_2 = A1_2.unit
  L2_2.charm_buff_target = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L4_2 = #L3_2
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = common
  L6_2 = L6_2.filter
  L7_2 = L3_2
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.def
    L1_3 = L1_3.role
    L2_3 = Constants
    L2_3 = L2_3.unit_role
    L2_3 = L2_3.killer
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L6_2(L7_2, L8_2)
  if L3_2 then
    L6_2 = #L3_2
    if 0 < L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.get_random_target
      L8_2 = L3_2
      L6_2, L7_2 = L6_2(L7_2, L8_2)
      L5_2 = L7_2
      L4_2 = L6_2
    end
  end
  if not L4_2 then
    return
  end
  L6_2 = L1_1.create
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L2_1
  L7_2 = L7_2[L8_2]
  L8_2 = L4_2
  L9_2 = L2_2
  L10_2 = L3_1
  L11_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2.source_relic = A0_2
  L7_2 = override_method
  L8_2 = L6_2.on_removed
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.on_removed = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L2_2
  L7_2(L8_2, L9_2, L10_2)
  A0_2.update_all_time = true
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
  L5_2 = L5_2.ForestPriestess_spheres_blue
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroHeartbreaker_heart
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
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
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
