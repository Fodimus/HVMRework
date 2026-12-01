local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands.base"
L3_1 = L3_1(L4_1)
L4_1 = L3_1.throw
L5_1 = L3_1.assert
L6_1 = L0_1.class
L6_1 = L6_1()

function L7_1(A0_2, A1_2, A2_2)
  A0_2.ctx = A1_2
  A0_2.cmd = A2_2
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L3_2 = "shop_"
  L4_2 = A1_2
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_next_refresh_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L3_2 = L3_2 - L4_2
  return L3_2
end

L6_1.get_markets_cooldowns = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.exec_time
  L2_2 = A0_2.ctx
  L2_2 = L2_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "user"
  L5_2 = "stats"
  L6_2 = "vip_level"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = L2_1.energy_points_purchase_count
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_energy_reset_times
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 + 1
  L6_2 = L1_1.pricing_system
  L6_2 = L6_2.by_times
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.energy
  L7_2 = L3_2.buy_energy_max
  if L5_2 > L7_2 then
    L7_2 = L4_1
    L8_2 = "should not do anything as already used all attempts for energy"
    L7_2(L8_2)
  end
  L7_2 = A0_2.ctx
  L7_2 = L7_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_gems
  L9_2 = L6_2
  L10_2 = A0_2.cmd
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.ctx
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L8_2 = L7_2
  L7_2 = L7_2.get
  L9_2 = "purchase_double_energy"
  L10_2 = L1_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L7_2.mul
  L9_2 = A0_2.ctx
  L9_2 = L9_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.add_energy
  L11_2 = L4_2 * L8_2
  L12_2 = A0_2.ctx
  L12_2 = L12_2.exec_time
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.ctx
  L9_2 = L9_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.reset_energy
  L11_2 = L1_2
  L12_2 = L5_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = true
  L10_2 = L2_1.currency
  L10_2 = L10_2.gems
  L11_2 = L6_2
  return L9_2, L10_2, L11_2
end

L6_1.buy_energy_point = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.skill_points_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_skillpoints_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.buy_skillpoints_cd_reset
  if L4_2 > L5_2 then
    L5_2 = L4_1
    L6_2 = "should not do anything as already used all attempts for energy"
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.add_skillpoints
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.skillpoints_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.skillpoints_last_reset_at = L6_2
  L5_2 = A0_2.ctx
  L6_2 = L5_2
  L5_2 = L5_2.emmit_event
  L7_2 = {}
  L7_2.name = "buy_points"
  L7_2.type = "skillpoints"
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_skill_point = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.islands_settings
  L1_2 = L1_2.attackpoints_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_attackpoints_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.attackpoints_resets
  if L4_2 > L5_2 then
    L6_2 = L4_1
    L7_2 = "should not do anything as already used all attempts for attackpoints"
    L6_2(L7_2)
  end
  L7_2 = L2_2
  L6_2 = L2_2.add_attackpoints
  L8_2 = L1_2
  L9_2 = A0_2.ctx
  L9_2 = L9_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2
  L6_2 = L2_2.spend_gems
  L8_2 = L3_2
  L9_2 = A0_2.cmd
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L2_2.stats
  L7_2 = L4_2 + 1
  L6_2.attackpoints_reset_times = L7_2
  L6_2 = L2_2.stats
  L7_2 = A0_2.ctx
  L7_2 = L7_2.exec_time
  L6_2.attackpoints_last_reset_at = L7_2
  L6_2 = true
  L7_2 = L2_1.currency
  L7_2 = L7_2.gems
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L6_1.buy_attackpoints = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.guild_boss_settings
  L1_2 = L1_2.attackpoints_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_boss_attackpoints_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_boss_attackpoints
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.boss_attackpoints_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.boss_attackpoints_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_boss_attackpoints = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.treasure_settings
  L1_2 = L1_2.attempts_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.treasure
  L4_2 = L2_2
  L3_2 = L2_2.get_attempts_info
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.cost
  L5_2 = L3_2.purchase_cnt
  L7_2 = L2_2
  L6_2 = L2_2.add_attempts
  L8_2 = L1_2
  L9_2 = A0_2.ctx
  L9_2 = L9_2.exec_time
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.ctx
  L6_2 = L6_2.ds
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.spend_gems
  L8_2 = L4_2
  L9_2 = A0_2.cmd
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L2_2.state
  L7_2 = L5_2 + 1
  L6_2.attempts_buy_times = L7_2
  L6_2 = L2_2.state
  L7_2 = A0_2.ctx
  L7_2 = L7_2.exec_time
  L6_2.attempts_last_buy_at = L7_2
  L6_2 = true
  L7_2 = L2_1.currency
  L7_2 = L7_2.gems
  L8_2 = L4_2
  return L6_2, L7_2, L8_2
end

L6_1.buy_treasure_attempts = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.exec_time
  L2_2 = A0_2.ctx
  L2_2 = L2_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "user"
  L5_2 = "stats"
  L6_2 = "vip_level"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  L4_2 = L1_1.pets_settings
  L4_2 = L4_2.assignments_keys_purchase_count
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_assignments_keys_reset_times
  L7_2 = L1_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2 + 1
  L6_2 = L1_1.pricing_system
  L6_2 = L6_2.by_times
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.assignments_keys
  L7_2 = L3_2.buy_assignments_keys_max
  if L5_2 > L7_2 then
    L7_2 = L4_1
    L8_2 = "should not do anything as already used all attempts for energy"
    L7_2(L8_2)
  end
  L7_2 = A0_2.ctx
  L7_2 = L7_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_gems
  L9_2 = L6_2
  L10_2 = A0_2.cmd
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.ctx
  L7_2 = L7_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.add_assignments_keys
  L9_2 = L4_2
  L10_2 = L1_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = A0_2.ctx
  L7_2 = L7_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.reset_assignments_keys
  L9_2 = L1_2
  L10_2 = L5_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = true
  L8_2 = L2_1.currency
  L8_2 = L8_2.assignments_keys
  L9_2 = L6_2
  return L7_2, L8_2, L9_2
end

L6_1.buy_assignments_keys_point = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.exec_time
  L2_2 = L1_1.hike_event_settings
  L2_2 = L2_2.hike_tickets_purchase_count
  L3_2 = A0_2.ctx
  L3_2 = L3_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_hike_tickets_reset_times
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2 + 1
  L4_2 = L1_1.pricing_system
  L4_2 = L4_2.by_times
  L4_2 = L4_2[L3_2]
  L4_2 = L4_2.hike_tickets
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_gems
  L7_2 = L4_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.add_hike_tickets
  L7_2 = L2_2
  L8_2 = L1_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.reset_hike_tickets
  L7_2 = L1_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.hike_tickets
  L7_2 = L4_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_hike_tickets_point = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.eq_arena_settings
  L1_2 = L1_2.attacks_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_arena_attacks_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_arena_attack
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.arena_attacks_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.arena_attacks_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_arena_attack = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.titans_arena_settings
  L1_2 = L1_2.attacks_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_titans_arena_attack_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_titans_arena_attack
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.titans_arena_attack_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.titans_arena_attack_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_titans_arena_attack = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.titans_arena
  L3_2 = L1_2
  L2_2 = L1_2.need_update_souls_road
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.update_souls_time
  L4_2 = A0_2.ctx
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = true
  L3_2 = nil
  L4_2 = nil
  return L2_2, L3_2, L4_2
end

L6_1.reset_titans_arena_souls_road = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.twiste_choose
  L3_2 = L1_2
  L2_2 = L1_2.free_ticket_ready
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.get_free_tickets_count
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.add_tickets
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.update_ticket_time
  L5_2 = A0_2.ctx
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.cmd
  L3_2 = L3_2.rewards
  if not L3_2 then
    L3_2 = A0_2.cmd
    L4_2 = {}
    L3_2.rewards = L4_2
  end
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.cmd
  L4_2 = L4_2.rewards
  L5_2 = {}
  L6_2 = L2_1.extra_reward_type
  L6_2 = L6_2.twiste_tickets
  L5_2.type = L6_2
  L5_2.amount = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  L4_2 = nil
  L5_2 = nil
  return L3_2, L4_2, L5_2
end

L6_1.take_twiste_choose_free_ticket = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.titans_settings
  L1_2 = L1_2.attacks_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_titan_attack_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_titan_attack
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.cmd
  L6_2 = L5_2
  L5_2 = L5_2.emmit_quest_event
  L7_2 = "event_buy_titan_attack"
  L8_2 = {}
  L8_2.count = L1_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.titan_attack_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.titan_attack_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_titan_attack = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.hero_event_settings
  L1_2 = L1_2.attacks_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_he_attack_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_he_attack
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.he_attack_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.he_attack_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_he_attack = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = "buy_"
  L3_2 = A0_2
  L4_2 = "_point"
  L2_2 = L2_2 .. L3_2 .. L4_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.ctx
    L1_3 = L1_3.exec_time
    L2_3 = A0_3.ctx
    L2_3 = L2_3.ds
    L2_3 = L2_3.user
    L2_3 = L2_3.stats
    L2_3 = L2_3.vip_level
    L3_3 = L1_1.vip_levels
    L3_3 = L3_3.by_level
    L3_3 = L3_3[L2_3]
    L4_3 = A0_3.ctx
    L4_3 = L4_3.ds
    L4_3 = L4_3.user
    L5_3 = "get_"
    L6_3 = A0_2
    L7_3 = "_reset_times"
    L5_3 = L5_3 .. L6_3 .. L7_3
    L5_3 = L4_3[L5_3]
    L6_3 = L4_3
    L7_3 = L1_3
    L5_3 = L5_3(L6_3, L7_3)
    L5_3 = L5_3 + 1
    L6_3 = L1_1.pricing_system
    L6_3 = L6_3.by_times
    L6_3 = L6_3[L5_3]
    L7_3 = A0_2
    L8_3 = "_price"
    L7_3 = L7_3 .. L8_3
    L6_3 = L6_3[L7_3]
    L7_3 = L1_1.pricing_system
    L7_3 = L7_3.by_times
    L7_3 = L7_3[L5_3]
    L8_3 = A0_2
    L7_3 = L7_3[L8_3]
    L8_3 = "buy_"
    L9_3 = A0_2
    L10_3 = "_max"
    L8_3 = L8_3 .. L9_3 .. L10_3
    L8_3 = L3_3[L8_3]
    if L5_3 > L8_3 then
      L8_3 = L4_1
      L9_3 = "should not do anything as already used all attempts for "
      L10_3 = string
      L10_3 = L10_3.gsub
      L11_3 = A0_2
      L12_3 = "_"
      L13_3 = " "
      L10_3 = L10_3(L11_3, L12_3, L13_3)
      L9_3 = L9_3 .. L10_3
      L8_3(L9_3)
    end
    L8_3 = "spend_"
    L9_3 = A1_2
    L8_3 = L8_3 .. L9_3
    L8_3 = L4_3[L8_3]
    L9_3 = L4_3
    L10_3 = L6_3
    L11_3 = A0_3.cmd
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = "add_"
    L9_3 = A0_2
    L8_3 = L8_3 .. L9_3
    L8_3 = L4_3[L8_3]
    L9_3 = L4_3
    L10_3 = L7_3
    L11_3 = A0_3.cmd
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = "reset_"
    L9_3 = A0_2
    L8_3 = L8_3 .. L9_3
    L8_3 = L4_3[L8_3]
    L9_3 = L4_3
    L10_3 = L1_3
    L11_3 = L5_3
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = A0_3.ctx
    L9_3 = L8_3
    L8_3 = L8_3.emmit_event
    L10_3 = {}
    L10_3.name = "buy_points"
    L11_3 = A0_2
    L10_3.type = L11_3
    L8_3(L9_3, L10_3)
    L8_3 = true
    L9_3 = L2_1.currency
    L10_3 = A1_2
    L9_3 = L9_3[L10_3]
    L10_3 = L6_3
    return L8_3, L9_3, L10_3
  end
  
  L6_1[L2_2] = L3_2
end

L8_1 = L7_1
L9_1 = "relic_coins"
L10_1 = "gems"
L8_1(L9_1, L10_1)
L8_1 = L7_1
L9_1 = "elixir"
L10_1 = "gems"
L8_1(L9_1, L10_1)
L8_1 = L7_1
L9_1 = "tournament_tickets"
L10_1 = "gems"
L8_1(L9_1, L10_1)
L8_1 = L7_1
L9_1 = "bastion_tickets"
L10_1 = "gems"
L8_1(L9_1, L10_1)

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.exec_time
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L3_2 = L5_1
  L4_2 = A0_2.exercise_id
  L5_2 = "nil exercise_id"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.ctx
  L4_2 = L4_2.ds
  L4_2 = L4_2.special_stages
  L6_2 = L4_2
  L5_2 = L4_2.get_exercises_reset_times
  L7_2 = L1_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L5_2 = L5_2 + 1
  L7_2 = L2_2
  L6_2 = L2_2.get_vip_level_settings
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.buy_exercises_daily_limit
  if L5_2 > L6_2 then
    L6_2 = L4_1
    L7_2 = "should not do anything as already used all attempts for exercises_daily_limit"
    L6_2(L7_2)
  end
  L6_2 = L1_1.pricing_system
  L6_2 = L6_2.by_times
  L6_2 = L6_2[L5_2]
  L6_2 = L6_2.exercises_daily_limit
  L8_2 = L2_2
  L7_2 = L2_2.spend_gems
  L9_2 = L6_2
  L10_2 = A0_2.cmd
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = L4_2[L3_2]
  L8_2 = L7_2
  L7_2 = L7_2.set_day_starts
  L9_2 = 0
  L10_2 = L1_2
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2
  L7_2 = L4_2.reset_exercises
  L9_2 = L5_2
  L10_2 = L1_2
  L11_2 = L3_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = true
  L8_2 = L2_1.currency
  L8_2 = L8_2.gems
  L9_2 = L6_2
  return L7_2, L8_2, L9_2
end

L6_1.buy_exercises_daily_limit = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.paragon
  L3_2 = L1_2
  L2_2 = L1_2.get_paid_resets
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_1.pricing_system
  L3_2 = L3_2.by_times
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.paragon_restart
  L4_2 = A0_2.ctx
  L4_2 = L4_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "need more gems"
    L5_2(L6_2)
  end
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L1_2.info
  L6_2 = L2_2 + 1
  L5_2.paid_restarts = L6_2
  L5_2 = L1_2.info
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.paid_at = L6_2
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.paragon
  L6_2 = L5_2
  L5_2 = L5_2.add_bought_resets
  L7_2 = 1
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_paragon_restart = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.max_dungeon_restart
  if L4_2 >= L5_2 then
    L6_2 = L4_1
    L7_2 = "should not do anything as already used all attempts for dungeon restart"
    L6_2(L7_2)
  end
  L7_2 = L1_2
  L6_2 = L1_2.spend_gems
  L8_2 = L3_2
  L9_2 = A0_2.cmd
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2
  L6_2 = L2_2.reset
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L6_2(L7_2, L8_2)
  L6_2 = true
  L7_2 = L2_1.currency
  L7_2 = L7_2.gems
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L6_1.dungeon_restart = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.collection
  L3_2 = A0_2.ctx
  L3_2 = L3_2.exec_time
  L4_2 = L1_2.stats
  L4_2 = L4_2.collection_cards_last_reset_at
  if L3_2 < L4_2 then
    L4_2 = L1_2.stats
    L3_2 = L4_2.collection_cards_last_reset_at
  end
  L5_2 = L1_2
  L4_2 = L1_2.get_collection_cards_reset_cost
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L7_2 = L1_2
  L6_2 = L1_2.spend_gems
  L8_2 = L4_2
  L9_2 = A0_2.cmd
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L2_2
  L6_2 = L2_2.generate_cards_drop
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L9_2 = A0_2.ctx
  L9_2 = L9_2.rand
  L11_2 = L2_2
  L10_2 = L2_2.get_pack_cards_count
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L7_2 = L5_1
  L8_2 = #L6_2
  L8_2 = 0 < L8_2
  L9_2 = "collection cards absent"
  L7_2(L8_2, L9_2)
  L7_2 = A0_2.cmd
  L7_2.rewards = L6_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.cmd
    L13_2 = L12_2
    L12_2 = L12_2.add_item
    L14_2 = A0_2.ctx
    L15_2 = L11_2
    L16_2 = {}
    L12_2(L13_2, L14_2, L15_2, L16_2)
  end
  L7_2 = L1_2.stats
  L8_2 = L5_2 + 1
  L7_2.collection_cards_reset_times = L8_2
  L7_2 = L1_2.stats
  L7_2.collection_cards_last_reset_at = L3_2
  L7_2 = true
  L8_2 = L2_1.currency
  L8_2 = L8_2.gems
  L9_2 = L4_2
  return L7_2, L8_2, L9_2
end

L6_1.buy_collection_cards = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.arena_battle_cooldown
  L3_2 = "grand_arena"
  return L1_2(L2_2, L3_2)
end

L6_1.grand_arena_battle_cooldown = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.arena_daily_limit
  L3_2 = "grand_arena"
  return L1_2(L2_2, L3_2)
end

L6_1.grand_arena_daily_limit = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L5_1
  L3_2 = A0_2.ctx
  L3_2 = L3_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "spaceport"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_resets
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_lost_resets
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L5_1
  L5_2 = 0 < L3_2
  L6_2 = "cannot restart spaceport anymore today"
  L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L4_2 = L1_2.get_bonus_resets
  L4_2 = L4_2(L5_2)
  if 0 < L4_2 then
    L6_2 = L1_2
    L5_2 = L1_2.add_bonus_resets
    L7_2 = -1
    L5_2(L6_2, L7_2)
  else
    L2_2 = L2_2 + 1
  end
  L5_2 = A0_2.ctx
  L5_2 = L5_2.ds
  L5_2 = L5_2.spaceport_stages
  L6_2 = pairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.opponent_uid
    L12_2 = A0_2.ctx
    L12_2 = L12_2.data_storage
    L13_2 = L12_2
    L12_2 = L12_2.remove_key
    L14_2 = "spaceport_opponent_"
    L15_2 = tostring
    L16_2 = L11_2
    L15_2 = L15_2(L16_2)
    L14_2 = L14_2 .. L15_2
    L12_2(L13_2, L14_2)
  end
  L6_2 = A0_2.ctx
  L6_2 = L6_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.remove_key
  L8_2 = "spaceport_stages"
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.ctx
  L6_2 = L6_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.remove_key
  L8_2 = "spaceport_heroes"
  L6_2(L7_2, L8_2)
  L1_2.completed = 0
  L1_2.restart_times = L2_2
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L7_2 = L1_2.last_restart_at
  if L6_2 > L7_2 then
    L6_2 = A0_2.ctx
    L6_2 = L6_2.exec_time
    L1_2.last_restart_at = L6_2
  end
  L1_2.last_map_generated = 0
  L7_2 = L1_2
  L6_2 = L1_2.update_last_action_time
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L6_2(L7_2, L8_2)
  L6_2 = true
  return L6_2
end

L6_1.spaceport_restart = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L5_1
  L3_2 = A0_2.ctx
  L3_2 = L3_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "spaceport"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_paid_reset_count
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2 + 1
  L3_2 = A0_2.ctx
  L3_2 = L3_2.data_storage
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "user"
  L6_2 = "stats"
  L7_2 = "vip_level"
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = L1_1.vip_levels
  L4_2 = L4_2.by_level
  L4_2 = L4_2[L3_2]
  L5_2 = L4_2.max_spaceport_refreshes
  if L2_2 > L5_2 then
    L5_2 = L4_1
    L6_2 = "should not do anything as already used all attempts for spaceport buy restart"
    L5_2(L6_2)
  end
  L5_2 = L1_1.pricing_system
  L5_2 = L5_2.by_times
  L5_2 = L5_2[L2_2]
  L5_2 = L5_2.spaceport_reset
  L6_2 = A0_2.ctx
  L6_2 = L6_2.data_storage
  L7_2 = L6_2
  L6_2 = L6_2.get
  L8_2 = "user"
  L9_2 = "resources"
  L10_2 = "gems"
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  if L5_2 > L6_2 then
    L7_2 = L4_1
    L8_2 = "should not do anything as not enough gems for spaceport buy restart"
    L7_2(L8_2)
  end
  L7_2 = A0_2.ctx
  L7_2 = L7_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.spend_gems
  L9_2 = L5_2
  L10_2 = A0_2.cmd
  L7_2(L8_2, L9_2, L10_2)
  L1_2.paid_resets = L2_2
  L7_2 = A0_2.ctx
  L7_2 = L7_2.exec_time
  L8_2 = L1_2.last_reset_at
  if L7_2 > L8_2 then
    L7_2 = A0_2.ctx
    L7_2 = L7_2.exec_time
    L1_2.last_reset_at = L7_2
  end
  L8_2 = L1_2
  L7_2 = L1_2.update_last_action_time
  L9_2 = A0_2.ctx
  L9_2 = L9_2.exec_time
  L7_2(L8_2, L9_2)
  L7_2 = true
  L8_2 = L2_1.currency
  L8_2 = L8_2.gems
  L9_2 = L5_2
  return L7_2, L8_2, L9_2
end

L6_1.spaceport_reset = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L5_1
  L3_2 = A0_2.ctx
  L3_2 = L3_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "spaceport"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.reset_perk
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.update_last_action_time
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2(L3_2, L4_2)
  L2_2 = true
  return L2_2
end

L6_1.spaceport_reset_perk = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.relic_cube
  L2_2 = A0_2.ctx
  L2_2 = L2_2.exec_time
  L4_2 = L1_2
  L3_2 = L1_2.get_active
  L5_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_1.relic_cube_state
  L6_2 = L6_2.craft
  if L4_2 ~= L6_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L5_2 - L2_2
  if L6_2 < 0 then
    L7_2 = false
    return L7_2
  end
  L8_2 = L1_2
  L7_2 = L1_2.get_force_price
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.ctx
  L8_2 = L8_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.spend_gems
  L10_2 = L7_2
  L11_2 = A0_2.cmd
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L1_2
  L8_2 = L1_2.force_craft
  L10_2 = L3_2
  L8_2(L9_2, L10_2)
  L8_2 = true
  L9_2 = L2_1.currency
  L9_2 = L9_2.gems
  L10_2 = L7_2
  return L8_2, L9_2, L10_2
end

L6_1.relic_cube_force = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.assignments
  L2_2 = L5_1
  L4_2 = L1_2
  L3_2 = L1_2.is_unlocked
  L3_2 = L3_2(L4_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.need_reset
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = L4_1
    L3_2 = "cant update assignments by time"
    L2_2(L3_2)
  end
  L3_2 = L1_2
  L2_2 = L1_2.reset_tasks
  L4_2 = A0_2.ctx
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_2
  L2_2 = L1_2.generate_tasks
  L4_2 = A0_2.ctx
  L2_2(L3_2, L4_2)
  L2_2 = true
  return L2_2
end

L6_1.assignments_update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.hike_assignments
  L2_2 = L5_1
  L4_2 = L1_2
  L3_2 = L1_2.is_unlocked
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.need_reset
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = L4_1
    L3_2 = "cant update assignments by time"
    L2_2(L3_2)
  end
  L3_2 = L1_2
  L2_2 = L1_2.reset_tasks
  L4_2 = A0_2.ctx
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_2
  L2_2 = L1_2.generate_tasks
  L4_2 = A0_2.ctx
  L2_2(L3_2, L4_2)
  L2_2 = true
  return L2_2
end

L6_1.hikes_update = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.titans_pve
  L4_2 = L2_2
  L3_2 = L2_2.get_units_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.need_reset
  L7_2 = A0_2.ctx
  L7_2 = L7_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.update_units_reset
    L7_2 = A0_2.ctx
    L8_2 = A0_2.ctx
    L8_2 = L8_2.exec_time
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = A0_2.ctx
    L5_2 = L5_2.ds
    L5_2 = L5_2.titans_pve_heroes
    L6_2 = L5_2
    L5_2 = L5_2.reset
    L5_2(L6_2)
  end
  L6_2 = L2_2
  L5_2 = L2_2.add_units_resets
  L7_2 = A0_2.ctx
  L7_2 = L7_2.exec_time
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.titans_pve_reset = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.hero_event
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_energy
  L7_2 = L3_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L9_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L2_2
  L5_2 = L2_2.do_reset
  L7_2 = A0_2.ctx
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.energy
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.do_he_restart = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.hero_event_enemy_map
  L3_2 = L1_2
  L2_2 = L1_2.get_next_map_level
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = L4_1
    L4_2 = "max level for map"
    L3_2(L4_2)
  end
  L4_2 = L1_2
  L3_2 = L1_2.get_last_point
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.is_completed
  if not L5_2 then
    L5_2 = L4_1
    L6_2 = "map not finished"
    L5_2(L6_2)
  end
  L6_2 = L1_2
  L5_2 = L1_2.generate_maps
  L7_2 = A0_2.ctx
  L8_2 = L2_2
  L9_2 = false
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L1_2
  L5_2 = L1_2.on_point_complete
  L7_2 = A0_2.ctx
  L8_2 = 1
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  L6_2 = nil
  L7_2 = 0
  return L5_2, L6_2, L7_2
end

L6_1.do_he_upgrade_map = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.hero_event_used_units
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.do_reset
  L7_2 = A0_2.ctx
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.do_he_reset_used_units = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.depths_chaos_used_units
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.do_reset
  L7_2 = A0_2.ctx
  L5_2(L6_2, L7_2)
  L5_2 = true
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.do_depths_chaos_reset_used_units = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L6_2 = false
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_depths_chaos_attack
  L7_2 = L3_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L9_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = L2_2
  L5_2 = L2_2.do_reset
  L7_2 = A0_2.ctx
  L8_2 = false
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.energy
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.do_depths_chaos_restart = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.user
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.depths_chaos
  L4_2 = L2_2
  L3_2 = L2_2.get_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L6_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.do_reset
  L7_2 = A0_2.ctx
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = true
  L6_2 = L2_1.reward_type
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.do_depths_chaos_restart_by_gems = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.depths_chaos_map
  L2_2 = L1_2
  L1_2 = L1_2.do_next_stage
  L3_2 = A0_2.ctx
  L1_2(L2_2, L3_2)
  L1_2 = true
  L2_2 = nil
  L3_2 = 0
  return L1_2, L2_2, L3_2
end

L6_1.do_depths_chaos_continue = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1.depths_chaos_settings
  L1_2 = L1_2.attacks_purchase_count
  L2_2 = A0_2.ctx
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L4_2 = L2_2
  L3_2 = L2_2.get_depths_chaos_attack_reset_cost
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_depths_chaos_attack
  L7_2 = L1_2
  L8_2 = A0_2.ctx
  L8_2 = L8_2.exec_time
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = L2_2
  L5_2 = L2_2.spend_gems
  L7_2 = L3_2
  L8_2 = A0_2.cmd
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L2_2.stats
  L6_2 = L4_2 + 1
  L5_2.depths_chaos_attack_reset_times = L6_2
  L5_2 = L2_2.stats
  L6_2 = A0_2.ctx
  L6_2 = L6_2.exec_time
  L5_2.depths_chaos_attack_last_reset_at = L6_2
  L5_2 = true
  L6_2 = L2_1.currency
  L6_2 = L6_2.gems
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L6_1.buy_depths_chaos_attack = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.ctx
  L1_2 = L1_2.ds
  L1_2 = L1_2.paragon
  L2_2 = L5_1
  L4_2 = L1_2
  L3_2 = L1_2.is_started
  L3_2 = L3_2(L4_2)
  L4_2 = "paragon not started"
  L2_2(L3_2, L4_2)
  L2_2 = L5_1
  L4_2 = L1_2
  L3_2 = L1_2.has_dead_units
  L3_2 = L3_2(L4_2)
  L4_2 = "no dead heroes"
  L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_units_reset_cost
  L4_2 = A0_2.ctx
  L4_2 = L4_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L5_1
  L4_2 = L2_2 or L4_2
  L4_2 = L2_2 and 0 <= L2_2
  L5_2 = "invalid reset cost"
  L3_2(L4_2, L5_2)
  L3_2 = L5_1
  L4_2 = A0_2.ctx
  L4_2 = L4_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  L4_2 = L2_2 <= L4_2
  L5_2 = "need more gems"
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.ctx
  L3_2 = L3_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.spend_gems
  L5_2 = L2_2
  L6_2 = A0_2.cmd
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = pairs
  L4_2 = A0_2.ctx
  L4_2 = L4_2.ds
  L4_2 = L4_2.paragon_heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 == 1 then
      L7_2.is_dead = 0
      L7_2.is_defend = 0
      L7_2.hp_percent = 100
      L7_2.mp_percent = 0
    end
  end
  L4_2 = L1_2
  L3_2 = L1_2.add_units_reset
  L5_2 = A0_2.ctx
  L5_2 = L5_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = true
  L4_2 = L2_1.currency
  L4_2 = L4_2.gems
  L5_2 = L2_2
  return L3_2, L4_2, L5_2
end

L6_1.paragon_heroes_reset = L8_1
L8_1 = {}
L9_1 = L6_1.grand_arena_battle_cooldown
L8_1.grand_arena_battle = L9_1
L9_1 = L6_1.grand_arena_daily_limit
L8_1.grand_arena_daily_limit = L9_1
L9_1 = L6_1.buy_energy_point
L8_1.energy_point = L9_1
L9_1 = L6_1.buy_skill_point
L8_1.improve_skill = L9_1
L9_1 = L6_1.buy_relic_coins_point
L8_1.relic_coins_point = L9_1
L9_1 = L6_1.spaceport_restart
L8_1.spaceport_restart = L9_1
L9_1 = L6_1.spaceport_reset
L8_1.spaceport_reset = L9_1
L9_1 = L6_1.spaceport_reset_perk
L8_1.spaceport_reset_perk = L9_1
L9_1 = L6_1.buy_exercises_daily_limit
L8_1.exercises_limits = L9_1
L9_1 = L6_1.relic_cube_force
L8_1.relic_cube_force = L9_1
L9_1 = L6_1.buy_attackpoints
L8_1.attackpoints_buy = L9_1
L9_1 = L6_1.buy_elixir_point
L8_1.elixir_point = L9_1
L9_1 = L6_1.buy_tournament_tickets_point
L8_1.tournament_tickets_point = L9_1
L9_1 = L6_1.dungeon_restart
L8_1.dungeon_restart = L9_1
L9_1 = L6_1.buy_collection_cards
L8_1.collection_cards_buy = L9_1
L9_1 = L6_1.buy_boss_attackpoints
L8_1.boss_attackpoints_buy = L9_1
L9_1 = L6_1.assignments_update
L8_1.assignments_update = L9_1
L9_1 = L6_1.hikes_update
L8_1.hikes_update = L9_1
L9_1 = L6_1.buy_assignments_keys_point
L8_1.assignments_keys_point = L9_1
L9_1 = L6_1.buy_hike_tickets_point
L8_1.hike_tickets_point = L9_1
L9_1 = L6_1.buy_treasure_attempts
L8_1.treasure_attempts_buy = L9_1
L9_1 = L6_1.buy_bastion_tickets_point
L8_1.bastion_tickets_point = L9_1
L9_1 = L6_1.buy_arena_attack
L8_1.arena_attack_buy = L9_1
L9_1 = L6_1.titans_pve_reset
L8_1.titans_pve_reset = L9_1
L9_1 = L6_1.buy_titan_attack
L8_1.titan_attack_buy = L9_1
L9_1 = L6_1.buy_he_attack
L8_1.he_attack_buy = L9_1
L9_1 = L6_1.do_he_restart
L8_1.he_restart = L9_1
L9_1 = L6_1.do_he_upgrade_map
L8_1.he_upgrade = L9_1
L9_1 = L6_1.do_he_reset_used_units
L8_1.he_used_units_reset = L9_1
L9_1 = L6_1.buy_paragon_restart
L8_1.paragon_restart_buy = L9_1
L9_1 = L6_1.buy_titans_arena_attack
L8_1.titans_arena_attack_buy = L9_1
L9_1 = L6_1.reset_titans_arena_souls_road
L8_1.titans_arena_souls_reset = L9_1
L9_1 = L6_1.take_twiste_choose_free_ticket
L8_1.twiste_choose_free_ticket = L9_1
L9_1 = L6_1.do_depths_chaos_restart
L8_1.depths_chaos_restart = L9_1
L9_1 = L6_1.do_depths_chaos_restart_by_gems
L8_1.depths_chaos_gems_restart = L9_1
L9_1 = L6_1.do_depths_chaos_continue
L8_1.depths_chaos_continue = L9_1
L9_1 = L6_1.buy_depths_chaos_attack
L8_1.depths_chaos_attack_buy = L9_1
L9_1 = L6_1.do_depths_chaos_reset_used_units
L8_1.depths_chaos_used_units_reset = L9_1
L9_1 = L6_1.paragon_heroes_reset
L8_1.paragon_heroes_reset = L9_1
L9_1 = {}
L10_1 = L6_1.get_markets_cooldowns
L9_1.market_shop = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.type
  L3_2 = A1_2.category
  A0_2.type = L2_2
  L4_2 = A1_2.exercise_id
  if L4_2 then
    L4_2 = A1_2.exercise_id
    A0_2.exercise_id = L4_2
  end
  L4_2 = L3_2
  L5_2 = "_"
  L6_2 = L2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = L8_1[L4_2]
  if not L4_2 then
    L5_2 = error
    L6_2 = "unknown cooldown "
    L7_2 = tostring
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L8_2 = "_"
    L9_2 = tostring
    L10_2 = L2_2
    L9_2 = L9_2(L10_2)
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L5_2(L6_2)
  end
  L5_2 = L4_2
  L6_2 = A0_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  if not L5_2 then
    L8_2 = error
    L9_2 = L3_2
    L10_2 = " "
    L11_2 = L2_2
    L12_2 = " cooldown cannot be removed manually"
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    L8_2(L9_2)
  end
  L8_2 = L6_2
  L9_2 = L7_2
  return L8_2, L9_2
end

L6_1.reset_cooldown = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1
  L4_2 = A1_2
  L5_2 = "_"
  L6_2 = A2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L4_2 = L9_1[L4_2]
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = "no info about cooldown"
  L3_2(L4_2, L5_2)
end

L6_1.get_cooldown = L10_1
return L6_1
