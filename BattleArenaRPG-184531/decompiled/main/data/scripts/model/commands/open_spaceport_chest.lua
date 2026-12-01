local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.opponent_idx = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_spaceport_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L3_2 = L2_2
  L2_2 = L2_2.get_final_chest
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.chest = L2_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L2_2 = L2_2.level
  L3_2 = L2_1.spaceport_levels
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = {}
  L5_2 = L3_1.reward_type
  L5_2 = L5_2.money
  L4_2.type = L5_2
  L5_2 = L3_2.bonus_gold
  L4_2.amount = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.add_item
  L7_2 = A1_2
  L8_2 = L4_2
  L9_2 = {}
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.rewards
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.generate
  L6_2 = A1_2
  L7_2 = A0_2.chest
  L8_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.spaceport
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L8_2 = L8_2.spaceport
  L9_2 = L8_2
  L8_2 = L8_2.get_max_level
  L8_2 = L8_2(L9_2)
  L9_2 = L2_2 + 1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.max_level = L7_2
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.spaceport
  L6_2.completed = 1
  L6_2 = A1_2.ds
  L6_2 = L6_2.waterfall_offer
  L7_2 = L6_2
  L6_2 = L6_2.try_start
  L8_2 = "spaceport"
  L9_2 = A1_2
  L10_2 = A0_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2
  L6_2 = A0_2.emmit_quest_event
  L8_2 = "open_spaceport_final_chest"
  L9_2 = {}
  L9_2.count = 1
  L6_2(L7_2, L8_2, L9_2)
end

L5_1.open_final_chest = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.spaceport
  L2_2 = L2_2.level
  L3_2 = A0_2.args
  L3_2 = L3_2.opponent_idx
  L4_2 = L2_1.spaceport_levels
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "no def for a given level"
    L5_2(L6_2)
  end
  if L3_2 == 0 then
    L5_2 = A1_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.spaceport
    L6_2 = L5_2
    L5_2 = L5_2.need_get_complete_reward
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "final chest not ready"
      L5_2(L6_2)
    end
    L6_2 = A0_2
    L5_2 = A0_2.open_final_chest
    L7_2 = A1_2
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = L4_2.opponents
  L5_2 = L5_2.by_opponent_id
  L5_2 = L5_2[L3_2]
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "no def for a given opponent number"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.spaceport_map
  L6_2 = L5_2
  L5_2 = L5_2.check_state
  L7_2 = L3_2
  L8_2 = L3_1.hex_state
  L8_2 = L8_2.reward_ready
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "wrong opponent state"
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.rewards = L5_2
  L5_2 = A1_2.ds
  L5_2 = L5_2.user
  L5_2 = L5_2.spaceport
  L6_2 = L5_2
  L5_2 = L5_2.get_chest
  L7_2 = L3_2
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2.chest = L5_2
  L5_2 = L4_1.generate
  L6_2 = A1_2
  L7_2 = A0_2.chest
  L8_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L3_1.reward_type
    L12_2 = L12_2.money
    if L11_2 == L12_2 then
      L11_2 = A1_2.ds
      L11_2 = L11_2.user
      L12_2 = L11_2
      L11_2 = L11_2.get_vip_level_settings
      L11_2 = L11_2(L12_2)
      L12_2 = L10_2.amount
      if not L12_2 then
        L12_2 = 1
      end
      L13_2 = L11_2.spaceport_money_bonus
      if not L13_2 then
        L13_2 = 0
      end
      L13_2 = L13_2 / 100
      L13_2 = 1 + L13_2
      L12_2 = L12_2 * L13_2
      L13_2 = A1_2.model
      L13_2 = L13_2.actions
      L14_2 = L13_2
      L13_2 = L13_2.get
      L15_2 = "spaceport_gold"
      L16_2 = A1_2.exec_time
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L13_2 = L13_2.mul
      L12_2 = L12_2 * L13_2
      L10_2.amount = L12_2
    else
      L11_2 = L10_2.type
      L12_2 = L3_1.reward_type
      L12_2 = L12_2.spaceport_coins
      if L11_2 == L12_2 then
        L11_2 = L10_2.amount
        if not L11_2 then
          L11_2 = 1
        end
        L12_2 = A1_2.model
        L12_2 = L12_2.actions
        L13_2 = L12_2
        L12_2 = L12_2.get
        L14_2 = "spaceport_coins"
        L15_2 = A1_2.exec_time
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L12_2 = L12_2.mul
        L11_2 = L11_2 * L12_2
        L10_2.amount = L11_2
      end
    end
    L12_2 = A0_2
    L11_2 = A0_2.add_item
    L13_2 = A1_2
    L14_2 = L10_2
    L15_2 = {}
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.rewards
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.spaceport_map
  L7_2 = L6_2
  L6_2 = L6_2.set_state
  L8_2 = L3_2
  L9_2 = L3_1.hex_state
  L9_2 = L9_2.conquered
  L6_2(L7_2, L8_2, L9_2)
end

L5_1.execute_impl = L6_1
return L5_1
