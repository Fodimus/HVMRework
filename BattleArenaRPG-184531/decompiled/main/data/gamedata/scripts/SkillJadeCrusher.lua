local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)
L1_1 = 3001
L2_1 = 70
L3_1 = 6

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_relic
  L3_2 = A1_2.unit
  L2_2.stun_buff_target = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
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
  L3_2 = nil
  L4_2 = nil
  L5_2 = #L2_2
  if 0 < L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.get_random_target
    L7_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L4_2 = L6_2
    L3_2 = L5_2
  else
    L6_2 = A0_2
    L5_2 = A0_2.search_camp_targets
    L7_2 = L1_2.opp_camp
    L8_2 = {}
    L8_2.enchanted = true
    L8_2.is_boss = true
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    L4_2 = L7_2
    L3_2 = L6_2
  end
  if not L3_2 then
    return
  end
  L5_2 = L0_1.create
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L7_2 = L1_1
  L6_2 = L6_2[L7_2]
  L7_2 = L3_2
  L8_2 = L1_2
  L9_2 = L2_1
  L10_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2.source_relic = A0_2
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L1_2
  L6_2(L7_2, L8_2, L9_2)
  A0_2.in_action = true
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.stun_buff_target
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.stun_buff_target
    L4_2 = relic
    L4_2.stun_buff_target = nil
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      return
    end
    L5_2 = L3_2
    L4_2 = L3_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.Destroyer_laser_explosion
    L6_2.def = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L3_1
    L5_2 = L5_2[L6_2]
    L6_2 = L3_2
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = L3_2
    L5_2 = L3_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A1_2
    L5_2 = A1_2.remove_negative_buffs
    L5_2(L6_2)
    L5_2 = relic
    L6_2 = relic
    L6_2 = L6_2.triggered_counter
    L6_2 = L6_2 + 1
    L5_2.triggered_counter = L6_2
    L5_2 = relic
    L5_2.in_action = nil
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    A1_2.triggered_counter = 0
    A1_2.update_all_time = true
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L6_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A1_2.triggered_counter
    L6_2 = A1_2
    L5_2 = A1_2.get_arg0
    L5_2 = L5_2(L6_2)
    if not (L4_2 >= L5_2) then
      goto lbl_17
    end
  end
  A1_2.update_all_time = false
  do return end
  ::lbl_17::
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
    end
    else
      L4_2 = A1_2.active_in_battle
      if L4_2 then
        L4_2 = A1_2.in_action
        if not L4_2 then
          L4_2 = L5_1
          L5_2 = A1_2
          L4_2(L5_2)
        end
      end
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L5_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Destroyer_laser_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BossHeroShaman_ring
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.apply_start_change
L14_1 = L7_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.apply_start_change = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "apply"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
