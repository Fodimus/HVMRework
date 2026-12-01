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
L4_1 = "model.chest_drop"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_campaign_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.chapter_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.level = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L2_1.chapters
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.chapter_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L3_2 = A0_2.throw
    L4_2 = "wrong chapter_id"
    L3_2(L4_2)
  end
  L3_2 = L2_2.levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.args
  L4_2 = L4_2.level
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    L4_2 = A0_2.throw
    L5_2 = "wrong level"
    L4_2(L5_2)
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.stages
  L5_2 = L4_2
  L4_2 = L4_2.get_chest_level
  L6_2 = A0_2.args
  L6_2 = L6_2.chapter_id
  L7_2 = A0_2.args
  L7_2 = L7_2.level
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 < 0 then
    L5_2 = A0_2.throw
    L6_2 = "invalid state"
    L5_2(L6_2)
  end
  L5_2 = L3_2.chest_type
  L6_2 = {}
  L6_2.type = L5_2
  L6_2.level = L4_2
  L6_2.mechanics = "campaign"
  L7_2 = {}
  L7_2.type = L5_2
  L7_2.level = L4_2
  A0_2.chest = L7_2
  L7_2 = L3_1.generate
  L8_2 = A1_2
  L9_2 = L6_2
  L10_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = A0_2.rewards
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A0_2
    L13_2 = A0_2.add_item
    L15_2 = A1_2
    L16_2 = L12_2
    L17_2 = {}
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
  L8_2 = A1_2.ds
  L8_2 = L8_2.stages
  L9_2 = L8_2
  L8_2 = L8_2.set_chest_opened
  L10_2 = A0_2.args
  L10_2 = L10_2.chapter_id
  L11_2 = A0_2.args
  L11_2 = L11_2.level
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.emmit_quest_event
  L10_2 = "event_campaign_chest_open"
  L8_2(L9_2, L10_2)
end

L4_1.execute_impl = L5_1
return L4_1
