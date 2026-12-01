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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.drop_with_arena"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.rune_utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.collection_id = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "collection_take_reward"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.args
  L2_2 = L2_2.collection_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.collection
  L4_2 = L2_1.collections
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L6_2 = L3_2
  L5_2 = L3_2.is_action_active
  L7_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "collection action not active"
    L5_2(L6_2)
  end
  L6_2 = L3_2
  L5_2 = L3_2.is_donate_reward_avail
  L7_2 = L2_2
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "collection is not ready"
    L5_2(L6_2)
  end
  if not L4_2 then
    L5_2 = A0_2.throw
    L6_2 = "collection def absent"
    L5_2(L6_2)
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_collection_donate_reward
  L7_2 = A1_2.exec_time
  L8_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = {}
  A0_2.rewards = L6_2
  if L5_2 then
    L6_2 = A1_2.ds
    L6_2 = L6_2.user
    L7_2 = L6_2
    L6_2 = L6_2.get_chest_level
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L4_1
    L8_2 = {}
    L9_2 = A1_2.rand
    L8_2.rand = L9_2
    L8_2.level = L6_2
    L9_2 = A1_2.exec_time
    L8_2.at = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.ds
    L7_2._ds = L8_2
    L8_2 = L5_2.drop_type
    L9_2 = L3_1.drop_type
    L9_2 = L9_2.collection_item
    if L8_2 ~= L9_2 then
      L8_2 = L5_2.drop_type
      L9_2 = L3_1.drop_type
      L9_2 = L9_2.legend_soul_stone
      if L8_2 ~= L9_2 then
        goto lbl_81
      end
    end
    L8_2 = L5_2.reward_variants
    if not L8_2 then
      L8_2 = 1
    end
    L9_2 = 1
    L10_2 = L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L7_2
      L13_2 = L7_2.generate
      L15_2 = A0_2.rewards
      L16_2 = {}
      L17_2 = L5_2.drop_type
      L16_2.drop_type = L17_2
      L17_2 = L5_2.reward_amount
      L16_2.count = L17_2
      L13_2(L14_2, L15_2, L16_2)
    end
    goto lbl_142
    ::lbl_81::
    L8_2 = L5_2.drop_type
    L9_2 = L3_1.drop_type
    L9_2 = L9_2.rune_rnd
    if L8_2 == L9_2 then
      L8_2 = tonumber
      L9_2 = L5_2.reward_tag
      L8_2 = L8_2(L9_2)
      L9_2 = L5_1.get_rnd_runes
      L10_2 = A1_2
      L11_2 = L8_2
      L12_2 = L5_2.reward_amount
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = ipairs
      L11_2 = L9_2
      L10_2, L11_2, L12_2 = L10_2(L11_2)
      for L13_2, L14_2 in L10_2, L11_2, L12_2 do
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = A0_2.rewards
        L17_2 = {}
        L18_2 = L3_1.reward_type
        L18_2 = L18_2.rune
        L17_2.type = L18_2
        L18_2 = L14_2.id
        L17_2.id = L18_2
        L17_2.level = 1
        L18_2 = L14_2.amount
        L17_2.amount = L18_2
        L15_2(L16_2, L17_2)
      end
      L10_2 = L5_1.register_rnd_runes
      L11_2 = A0_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L8_2 = L3_1.extra_reward_type
      L9_2 = L3_1.drop_type
      L9_2 = L9_2._tostring
      L10_2 = L5_2.drop_type
      L9_2 = L9_2[L10_2]
      L8_2 = L8_2[L9_2]
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.rewards
      L11_2 = {}
      L11_2.type = L8_2
      L12_2 = L5_2.reward_id
      L11_2.id = L12_2
      L12_2 = L5_2.reward_amount
      L11_2.amount = L12_2
      L12_2 = L5_2.reward_tag
      if L12_2 ~= "" then
        L12_2 = L5_2.reward_tag
        if L12_2 then
          goto lbl_140
        end
      end
      L12_2 = nil
      ::lbl_140::
      L11_2.tag = L12_2
      L9_2(L10_2, L11_2)
    end
    ::lbl_142::
    L8_2 = ipairs
    L9_2 = A0_2.rewards
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L14_2 = A0_2
      L13_2 = A0_2.add_item
      L15_2 = A1_2
      L16_2 = L12_2
      L17_2 = {}
      L13_2(L14_2, L15_2, L16_2, L17_2)
    end
  end
  L7_2 = L3_2
  L6_2 = L3_2.take_donate_reward
  L8_2 = L2_2
  L6_2(L7_2, L8_2)
end

L6_1.execute_impl = L7_1
return L6_1
