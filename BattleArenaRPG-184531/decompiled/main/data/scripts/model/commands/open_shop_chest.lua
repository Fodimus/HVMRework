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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_shop_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L7_1 = {}
L7_1.type = "string"
L6_1.type = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.chest_num = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L2_1.chest_shops
  L2_2 = L2_2.by_type
  L3_2 = A0_2.args
  L3_2 = L3_2.type
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "wrong type"
    L3_2(L4_2)
  end
  L3_2 = L2_2.chests
  L3_2 = L3_2.by_num
  L4_2 = A0_2.args
  L4_2 = L4_2.chest_num
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong chest"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L6_2 = A1_2.exec_time
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 1
  L6_2 = L2_1.pvp_arena_leagues
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  if L6_2 then
    L7_2 = L6_2.chest_level
    L5_2 = L7_2 or L5_2
    if not L7_2 then
    end
  end
  L7_2 = L3_2.level_price
  L7_2 = L7_2[L5_2]
  L8_2 = L3_1.currency
  L8_2 = L8_2._tostring
  L9_2 = L3_2.currency
  L8_2 = L8_2[L9_2]
  L9_2 = A1_2.data_storage
  L10_2 = L9_2
  L9_2 = L9_2.get
  L11_2 = "user"
  L12_2 = "resources"
  L13_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  if L7_2 > L9_2 then
    L10_2 = A0_2.throw
    L11_2 = "not enough gems"
    L10_2(L11_2)
  end
  L10_2 = L3_2.chest_type
  L11_2 = A1_2.ds
  L11_2 = L11_2.shop_chests
  L12_2 = L10_2.id
  L11_2 = L11_2[L12_2]
  L13_2 = L11_2
  L12_2 = L11_2.is_available
  L14_2 = A1_2.exec_time
  L12_2 = L12_2(L13_2, L14_2)
  if not L12_2 then
    L12_2 = A0_2.throw
    L13_2 = "not available by vip"
    L12_2(L13_2)
  end
  L13_2 = L11_2
  L12_2 = L11_2.on_chest_opened
  L14_2 = A1_2.exec_time
  L12_2(L13_2, L14_2)
  L12_2 = L3_2.chest_type_name
  L13_2 = {}
  L13_2.type = L12_2
  L13_2.level = L5_2
  L13_2.mechanics = "shop_chest"
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L15_2 = L14_2
  L14_2 = L14_2.spend_currency
  L16_2 = L3_2.currency
  L17_2 = L7_2
  L18_2 = A0_2
  L14_2(L15_2, L16_2, L17_2, L18_2)
  A0_2.currency = L8_2
  A0_2.spent_currency = L7_2
  L14_2 = {}
  L14_2.type = L12_2
  L14_2.level = L5_2
  A0_2.chest = L14_2
  L14_2 = L4_1.generate
  L15_2 = A1_2
  L16_2 = L13_2
  L17_2 = A0_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = A0_2.args
  L15_2 = L15_2.type
  if L15_2 == "arena_coins" then
    L16_2 = A0_2
    L15_2 = A0_2.emmit_quest_event
    L17_2 = "event_pvp_arena_chest_open"
    L18_2 = {}
    L19_2 = L3_2.num
    L19_2 = 1000 * L19_2
    L18_2.id = L19_2
    L15_2(L16_2, L17_2, L18_2)
  end
  L16_2 = A0_2
  L15_2 = A0_2.add_chest_rewards
  L17_2 = A1_2
  L18_2 = L14_2
  L19_2 = L12_2
  L15_2(L16_2, L17_2, L18_2, L19_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.actions
  L15_2 = L15_2.fortune_action
  L16_2 = A0_2.args
  L16_2 = L16_2.type
  if L16_2 == "arena_coins" then
    L17_2 = L15_2
    L16_2 = L15_2.is_active_for_type
    L18_2 = "pvp_arena"
    L19_2 = A1_2.exec_time
    L16_2 = L16_2(L17_2, L18_2, L19_2)
    if L16_2 then
      L16_2 = A1_2.ds
      L16_2 = L16_2.fortune
      L17_2 = L16_2
      L16_2 = L16_2.get_reward_coins
      L18_2 = "pvp_arena"
      L19_2 = L3_2.chest_type_name
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      if L16_2 and 0 < L16_2 then
        L17_2 = A1_2.ds
        L17_2 = L17_2.fortune
        L18_2 = L17_2
        L17_2 = L17_2.have_pass
        L19_2 = A1_2.exec_time
        L17_2 = L17_2(L18_2, L19_2)
        if L17_2 then
          L18_2 = 2
          if L18_2 then
            goto lbl_144
          end
        end
        L18_2 = 1
        ::lbl_144::
        L19_2 = {}
        L20_2 = L3_1.reward_type
        L20_2 = L20_2.fortune_coins
        L19_2.type = L20_2
        L20_2 = L16_2 * L18_2
        L19_2.amount = L20_2
        L21_2 = A0_2
        L20_2 = A0_2.add_item
        L22_2 = A1_2
        L23_2 = L19_2
        L24_2 = {}
        L20_2(L21_2, L22_2, L23_2, L24_2)
        L20_2 = table
        L20_2 = L20_2.insert
        L21_2 = A0_2.rewards
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
      end
    end
  end
end

L5_1.execute_impl = L6_1
return L5_1
