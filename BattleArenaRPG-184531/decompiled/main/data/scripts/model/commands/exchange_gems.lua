local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.time"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "boolean"
L6_1.is_multi = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "exchange_gems"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.exec_time
  L3_2 = 1
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.iron_bank
  L5_2 = L4_2
  L4_2 = L4_2.get_chances_amount_for_mult
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.args
  L5_2 = L5_2.is_multi
  if L5_2 then
    L5_2 = assert
    L6_2 = L4_2
    L5_2(L6_2)
    L3_2 = L4_2
  end
  L5_2 = assert
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.iron_bank
  L7_2 = L6_2
  L6_2 = L6_2.get_available_chances
  L8_2 = L2_2
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  if L3_2 > L5_2 then
    L6_2 = A0_2.throw
    L7_2 = "not enough chances left"
    L6_2(L7_2)
  end
  L6_2 = A1_2.ds
  L6_2 = L6_2.user
  L6_2 = L6_2.iron_bank
  L7_2 = L6_2
  L6_2 = L6_2.get_current_level
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.iron_bank
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L7_2 = L7_2.price
  L8_2 = A1_2.data_storage
  L9_2 = L8_2
  L8_2 = L8_2.get
  L10_2 = "user"
  L11_2 = "resources"
  L12_2 = "gems"
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = L7_2 * L3_2
  if L8_2 < L9_2 then
    L9_2 = A0_2.throw
    L10_2 = "not enough gems"
    L9_2(L10_2)
  end
  L9_2 = {}
  A0_2.stat = L9_2
  L9_2 = 0
  L10_2 = 1
  L11_2 = L3_2
  L12_2 = 1
  for L13_2 = L10_2, L11_2, L12_2 do
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L14_2 = L14_2.iron_bank
    L15_2 = L14_2
    L14_2 = L14_2.do_exchange
    L16_2 = L2_2
    L17_2 = A1_2.rand
    L14_2, L15_2 = L14_2(L15_2, L16_2, L17_2)
    L16_2 = A0_2.stat
    L17_2 = {}
    L17_2.gems = L7_2
    L17_2.gold = L14_2
    L17_2.crit = L15_2
    L16_2[L13_2] = L17_2
    L16_2 = A0_2.add_stat_resources
    L17_2 = A0_2.add_stat_resources
    L17_2 = L17_2.gold
    if not L17_2 then
      L17_2 = 0
    end
    L17_2 = L17_2 + L14_2
    L16_2.gold = L17_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.emmit_quest_event
  L12_2 = "event_exchange_gems"
  L10_2(L11_2, L12_2)
end

L5_1.execute_impl = L6_1
return L5_1
