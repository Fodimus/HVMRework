local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.quest_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.difficulty = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "skip_bingo_quest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
    L5_2 = L2_2
    L4_2 = L2_2.get_difficulty_price
    L6_2 = A0_2.args
    L6_2 = L6_2.difficulty
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.get
    L7_2 = A0_2.args
    L7_2 = L7_2.quest_id
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L5_2.difficulty
      L7_2 = A0_2.args
      L7_2 = L7_2.difficulty
      if L6_2 == L7_2 then
        goto lbl_33
      end
    end
    L6_2 = A0_2.throw
    L7_2 = "No quest matches provided id: "
    L8_2 = A0_2.args
    L8_2 = L8_2.quest_id
    L7_2 = L7_2 .. L8_2
    L6_2(L7_2)
    do return end
    ::lbl_33::
    L7_2 = L5_2
    L6_2 = L5_2.get_state
    L6_2 = L6_2(L7_2)
    L7_2 = L3_1.quest_state
    L7_2 = L7_2.complete
    if L6_2 == L7_2 then
      L6_2 = A0_2.throw
      L7_2 = "Quest is already completed: "
      L8_2 = A0_2.args
      L8_2 = L8_2.quest_id
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
      return
    end
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.get_bingo_skip_info
    L8_2 = A1_2.exec_time
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2.current
    if L4_2 <= L7_2 then
      L7_2 = A1_2.ds
      L7_2 = L7_2.user
      L8_2 = L7_2
      L7_2 = L7_2.spend_bingo_skip
      L9_2 = L4_2
      L10_2 = A1_2.exec_time
      L11_2 = A0_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L8_2 = A0_2
      L7_2 = A0_2.emmit_stat_event
      L9_2 = "spent"
      L10_2 = {}
      L11_2 = "bingo_titans_skip"
      L12_2 = A0_2.args
      L12_2 = L12_2.quest_id
      L10_2.k1 = L12_2
      L12_2 = A0_2.args
      L12_2 = L12_2.difficulty
      L10_2.k2 = L12_2
      L12_2 = L6_2.current
      L10_2.value = L12_2
      L10_2.count = L4_2
      L10_2.type = "bingo_skip"
      L10_2[1] = L11_2
      L7_2(L8_2, L9_2, L10_2)
      L8_2 = L5_2
      L7_2 = L5_2.skip_quest
      L7_2(L8_2)
    else
      L7_2 = A0_2.throw
      L8_2 = "Not enough bingo_skips for this quest "
      L9_2 = A0_2.args
      L9_2 = L9_2.quest_id
      L8_2 = L8_2 .. L9_2
      L7_2(L8_2)
    end
  end
end

L4_1.execute_impl = L5_1
return L4_1
