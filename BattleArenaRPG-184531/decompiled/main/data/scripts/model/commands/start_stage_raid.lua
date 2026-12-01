local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.shop"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands.set_stage_battle_result"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.stage_id = L8_1
L8_1 = {}
L8_1.type = "number"
L7_1.amount = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_stage_raid"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = assert
  L4_2 = L2_1.stage_rewards
  L4_2 = L4_2.by_id
  L5_2 = A0_2.args
  L5_2 = L5_2.stage_id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L3_2.rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A1_2
    L9_2 = A1_2.random
    L11_2 = 0
    L12_2 = 100
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L8_2.probe
    if L9_2 <= L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = {}
      L12_2 = L8_2.id
      L11_2.id = L12_2
      L12_2 = L8_2.type
      L11_2.type = L12_2
      L12_2 = L8_2.amount
      L11_2.amount = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end

L6_1.generate_loot = L7_1

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L5_1.apply_actions
  L5_2 = A1_2
  L6_2 = A2_2.def
  L7_2 = A3_2
  L8_2 = A3_2.exec_time
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.apply_actions = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L3_2 = A1_2.rand
  L5_2 = A2_2
  L4_2 = A2_2.get_money_loot
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.apply_exp_modifiers
  L6_2 = A1_2
  L8_2 = A2_2
  L7_2 = A2_2.get_team_exp_reward
  L9_2 = A1_2
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2 = L7_2(L8_2, L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
  L6_2 = L0_1.copy_list
  L7_2 = L2_1.items
  L7_2 = L7_2.by_category
  L8_2 = L4_1.item_category_types
  L8_2 = L8_2.exp
  L7_2 = L7_2[L8_2]
  L6_2 = L6_2(L7_2)
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.exp
    L3_3 = A1_3.exp
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.get_hero_exp_reward
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = math
    L14_2 = L14_2.floor
    L15_2 = L13_2.exp
    L15_2 = L7_2 / L15_2
    L14_2 = L14_2(L15_2)
    if 0 < L14_2 then
      L15_2 = L13_2.exp
      L15_2 = L14_2 * L15_2
      L7_2 = L7_2 - L15_2
      L15_2 = {}
      L16_2 = L13_2.id
      L15_2.id = L16_2
      L16_2 = L4_1.reward_type
      L16_2 = L16_2.item
      L15_2.type = L16_2
      L15_2.amount = L14_2
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L8_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L9_2 = {}
  A0_2.stat = L9_2
  L9_2 = 1
  L10_2 = A0_2.args
  L10_2 = L10_2.amount
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = {}
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L15_2 = L14_2
    L14_2 = L14_2.add_team_exp
    L16_2 = L5_2
    L17_2 = A0_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L13_2.exp = L14_2
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L14_2 = L14_2.team
    L14_2 = L14_2.level
    L13_2.level = L14_2
    L13_2.money = L4_2
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L15_2 = L14_2
    L14_2 = L14_2.add_gold
    L16_2 = L4_2
    L17_2 = A0_2
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = A0_2
    L14_2 = A0_2.generate_loot
    L16_2 = A1_2.rand
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = A0_2
    L15_2 = A0_2.apply_actions
    L17_2 = L14_2
    L18_2 = A2_2
    L19_2 = A1_2
    L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = ipairs
    L16_2 = L14_2
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = log
      L20_2 = L20_2.debug
      L21_2 = "loot item"
      L22_2 = L0_1.tostring
      L23_2 = L19_2
      L22_2, L23_2, L24_2, L25_2, L26_2 = L22_2(L23_2)
      L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      L21_2 = A0_2
      L20_2 = A0_2.add_item
      L22_2 = A1_2
      L23_2 = L19_2
      L24_2 = {}
      L20_2(L21_2, L22_2, L23_2, L24_2)
    end
    L13_2.loot = L14_2
    L15_2 = {}
    L16_2 = ipairs
    L17_2 = L8_2
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L0_1.copy
      L22_2 = L20_2
      L21_2 = L21_2(L22_2)
      L22_2 = table
      L22_2 = L22_2.insert
      L23_2 = L15_2
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
      L23_2 = A0_2
      L22_2 = A0_2.add_item
      L24_2 = A1_2
      L25_2 = L21_2
      L26_2 = {}
      L22_2(L23_2, L24_2, L25_2, L26_2)
    end
    L13_2.bonus = L15_2
    L16_2 = table
    L16_2 = L16_2.insert
    L17_2 = A0_2.stat
    L18_2 = L13_2
    L16_2(L17_2, L18_2)
  end
end

L6_1.generate_rewards = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.assert
  L3_2 = L2_1.stages
  L3_2 = L3_2.by_id
  L4_2 = A0_2.args
  L4_2 = L4_2.stage_id
  L3_2 = L3_2[L4_2]
  L4_2 = "unknown stage_id"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.amount
  if L3_2 < 1 then
    L3_2 = A0_2.throw
    L4_2 = "amount must be greater zero"
    L3_2(L4_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.stages
  L4_2 = L2_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  A0_2.dnt_show_spent = L4_2
  L4_2 = A0_2.dnt_show_spent
  L4_2.energy = true
  L4_2 = {}
  A0_2.negative_lock = L4_2
  L4_2 = A0_2.negative_lock
  L4_2.energy = true
  L4_2 = A0_2.assert
  L6_2 = L3_2
  L5_2 = L3_2.is_available
  L5_2 = L5_2(L6_2)
  L6_2 = "stage unavailable"
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.assert
  L5_2 = L3_2.stars
  L5_2 = L5_2 == 3
  L6_2 = "try to raid without 3 stars"
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level_settings
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.amount
  if 1 < L5_2 then
    L5_2 = L4_2.raid_multiple
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "multiple raid locked by vip level"
      L5_2(L6_2)
    end
  end
  L5_2 = nil
  L6_2 = L2_2.max_day_starts
  if not L6_2 then
    L6_2 = 0
  end
  if L6_2 ~= 0 then
    L7_2 = L3_2
    L6_2 = L3_2.get_day_starts
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A0_2.args
    L7_2 = L7_2.amount
    L5_2 = L6_2 + L7_2
    L6_2 = L2_2.max_day_starts
    if L5_2 > L6_2 then
      L6_2 = A0_2.throw
      L7_2 = "day starts limit reached"
      L6_2(L7_2)
    end
  end
  L7_2 = L3_2
  L6_2 = L3_2.get_energy_cost
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.args
  L7_2 = L7_2.amount
  L6_2 = L6_2 * L7_2
  L7_2 = A1_2.ds
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_energy
  L9_2 = A1_2.exec_time
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  if L6_2 > L7_2 then
    L9_2 = A0_2.throw
    L10_2 = "not enougth energy"
    L9_2(L10_2)
  end
  A0_2.spent_energy = L6_2
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.spend_energy
  L11_2 = L6_2
  L12_2 = A1_2.exec_time
  L13_2 = A0_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = L3_2
  L9_2 = L3_2.set_day_starts
  L11_2 = L5_2
  L12_2 = A1_2.exec_time
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2
  L9_2 = A0_2.generate_rewards
  L11_2 = A1_2
  L12_2 = L3_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = 1
  L10_2 = A0_2.args
  L10_2 = L10_2.amount
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L3_1.check_special_shop_available
    L14_2 = A1_2
    L15_2 = L2_2
    L13_2(L14_2, L15_2)
  end
  L9_2 = 1
  L10_2 = A0_2.args
  L10_2 = L10_2.amount
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L5_1.emmit_win_quest_events
    L14_2 = A0_2
    L15_2 = A1_2
    L16_2 = L2_2.id
    L13_2(L14_2, L15_2, L16_2)
  end
  L9_2 = L5_1.emmit_complete_events
  L10_2 = A1_2
  L11_2 = A0_2.args
  L11_2 = L11_2.amount
  if not L11_2 then
    L11_2 = 1
  end
  L12_2 = L2_2.id
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.args
  L9_2 = L9_2.amount
  if not L9_2 then
    L9_2 = 1
  end
  L10_2 = L2_2.level
  if L10_2 == 2 then
    L10_2 = A1_2.ds
    L10_2 = L10_2.user
    L10_2 = L10_2.stats
    L11_2 = A1_2.ds
    L11_2 = L11_2.user
    L11_2 = L11_2.stats
    L11_2 = L11_2.stages_complete_hard
    L11_2 = L11_2 + L9_2
    L10_2.stages_complete_hard = L11_2
  else
    L10_2 = L2_2.level
    if L10_2 == 3 then
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.stats
      L11_2 = A1_2.ds
      L11_2 = L11_2.user
      L11_2 = L11_2.stats
      L11_2 = L11_2.stages_complete_expert
      L11_2 = L11_2 + L9_2
      L10_2.stages_complete_expert = L11_2
    else
      L10_2 = A1_2.ds
      L10_2 = L10_2.user
      L10_2 = L10_2.stats
      L11_2 = A1_2.ds
      L11_2 = L11_2.user
      L11_2 = L11_2.stats
      L11_2 = L11_2.stages_complete_normal
      L11_2 = L11_2 + L9_2
      L10_2.stages_complete_normal = L11_2
    end
  end
end

L6_1.execute_impl = L7_1
return L6_1
