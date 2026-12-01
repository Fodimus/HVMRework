local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "number"
L4_1.old_quest_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "replace_bingo_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L5_2 = A1_2.exec_time
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.bingo_titans_quests
    L5_2 = L3_2
    L4_2 = L3_2.get
    L6_2 = A0_2.args
    L6_2 = L6_2.old_quest_id
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = L4_2.difficulty
      if L5_2 ~= 0 then
        goto lbl_25
      end
    end
    L5_2 = A0_2.throw
    L6_2 = "No quest matches provided id: "
    L7_2 = L4_2.id
    L6_2 = L6_2 .. L7_2
    L5_2(L6_2)
    ::lbl_25::
    L5_2 = A1_2.ds
    L5_2 = L5_2.actions
    L5_2 = L5_2.bingo_titans
    L6_2 = L5_2
    L5_2 = L5_2.get_paid_reset_price
    L7_2 = A1_2
    L8_2 = A1_2.exec_time
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = A1_2.data_storage
    L7_2 = L6_2
    L6_2 = L6_2.get
    L8_2 = "user"
    L9_2 = "resources"
    L10_2 = "gems"
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    if L5_2 and L5_2 <= L6_2 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.actions
      L7_2 = L7_2.bingo_titans
      L8_2 = L7_2
      L7_2 = L7_2.get_random_seed
      L9_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = L3_2
      L8_2 = L3_2.get_quest_for_replace
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L10_2 = L3_2
        L9_2 = L3_2.get
        L11_2 = L8_2.id
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = L4_2.difficulty
        L11_2 = L4_2.position
        L13_2 = L4_2
        L12_2 = L4_2.stop
        L12_2(L13_2)
        L13_2 = L9_2
        L12_2 = L9_2.start
        L14_2 = L10_2
        L15_2 = L11_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = log
        L12_2 = L12_2.info
        L13_2 = "Refreshed quest"
        L14_2 = L4_2.id
        L15_2 = "to"
        L16_2 = L9_2.id
        L12_2(L13_2, L14_2, L15_2, L16_2)
        L12_2 = A1_2.ds
        L12_2 = L12_2.user
        L13_2 = L12_2
        L12_2 = L12_2.spend_currency
        L14_2 = L2_1.currency
        L14_2 = L14_2.gems
        L15_2 = L5_2
        L16_2 = A0_2
        L12_2(L13_2, L14_2, L15_2, L16_2)
        L13_2 = A0_2
        L12_2 = A0_2.emmit_stat_event
        L14_2 = "spent"
        L15_2 = {}
        L16_2 = "bingo_titans_refresh"
        L17_2 = L4_2.id
        L15_2.k1 = L17_2
        L15_2.k2 = L10_2
        L17_2 = A1_2.ds
        L17_2 = L17_2.user
        L17_2 = L17_2.resources
        L17_2 = L17_2.gems
        L15_2.value = L17_2
        L15_2.count = L5_2
        L15_2.type = "gems"
        L15_2[1] = L16_2
        L12_2(L13_2, L14_2, L15_2)
        L12_2 = A1_2.ds
        L12_2 = L12_2.actions
        L12_2 = L12_2.bingo_titans
        L13_2 = L12_2
        L12_2 = L12_2.do_reset_quest
        L14_2 = A1_2
        L15_2 = A1_2.exec_time
        L12_2(L13_2, L14_2, L15_2)
      else
        L9_2 = log
        L9_2 = L9_2.error
        L10_2 = "Failed to find replacement for quest"
        L11_2 = L4_2.id
        L9_2(L10_2, L11_2)
      end
    elseif not L5_2 then
      L7_2 = A0_2.throw
      L8_2 = "paid refresh not available"
      L7_2(L8_2)
    elseif L5_2 > L6_2 then
      L7_2 = A0_2.throw
      L8_2 = "not enough gems"
      L7_2(L8_2)
    end
  end
end

L3_1.execute_impl = L4_1
return L3_1
