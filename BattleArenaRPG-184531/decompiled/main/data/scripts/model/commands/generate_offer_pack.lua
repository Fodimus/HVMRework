local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "string"
L6_1.table = "actions"
L6_1.key = "name"
L5_1.action_name = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "generate_offer_pack"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  if 9 <= L3_2 then
    L3_2 = pairs
    L4_2 = A1_2.ds
    L4_2 = L4_2.offer_shop
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.item_in_hero_pack
      if L8_2 ~= 0 then
        L2_2[L8_2] = 1
      end
    end
  end
  L3_2 = ipairs
  L4_2 = L3_1.offer_pack_items
  L4_2 = L4_2.by_action_name_sorted
  L5_2 = A0_2.args
  L5_2 = L5_2.action_name
  L4_2 = L4_2[L5_2]
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A1_2.ds
    L8_2 = L8_2.offer_shop
    L9_2 = L7_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = ipairs
    L10_2 = L8_2.def
    L10_2 = L10_2.special_rewards
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L13_2.type
      L15_2 = L2_1.offer_pack_reward_type
      L15_2 = L15_2.item_quality
      if L14_2 == L15_2 then
        L15_2 = L8_2
        L14_2 = L8_2.need_regenerate_item
        L16_2 = A1_2.exec_time
        L14_2 = L14_2(L15_2, L16_2)
        if L14_2 then
          L15_2 = L8_2
          L14_2 = L8_2.generate_item_in_hero_pack
          L16_2 = L13_2.id
          L17_2 = L2_2
          L18_2 = A1_2.exec_time
          L14_2(L15_2, L16_2, L17_2, L18_2)
        end
      end
    end
  end
end

L4_1.execute_impl = L5_1
return L4_1
