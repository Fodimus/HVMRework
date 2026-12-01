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
L5_1 = "model.pet"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.pet_id = L7_1
L7_1 = {}
L7_1.type = "number"
L7_1.optional = true
L6_1.slot_id = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.items_to_use = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "use_pet_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.args
  L2_2 = L2_2.pet_id
  L3_2 = A0_2.args
  L3_2 = L3_2.slot_id
  L4_2 = A0_2.args
  L4_2 = L4_2.items_to_use
  L5_2 = A1_2.ds
  L5_2 = L5_2.pets
  L5_2 = L5_2[L2_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_equip_id
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 == 0 then
    L7_2 = A0_2.throw
    L8_2 = "should not do anything as there is no item on given position"
    L7_2(L8_2)
  end
  L7_2 = L2_1.pets_slots
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L6_2]
  L8_2 = L7_2.level
  L9_2 = L5_2.level
  if L8_2 > L9_2 then
    L8_2 = A0_2.throw
    L9_2 = "need up level"
    L8_2(L9_2)
  end
  L8_2 = 0
  L9_2 = 1
  L10_2 = #L4_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = L4_2[L12_2]
    L14_2 = L13_2.type
    L15_2 = L3_1.reward_type
    L15_2 = L15_2.item
    if L14_2 == L15_2 then
      L14_2 = L2_1.items
      L14_2 = L14_2.by_id
      L15_2 = L4_2[L12_2]
      L15_2 = L15_2.id
      L14_2 = L14_2[L15_2]
      L15_2 = L14_2.category
      L16_2 = L3_1.item_category_types
      L16_2 = L16_2.pet_soul_stone
      if L15_2 ~= L16_2 then
        L15_2 = A0_2.throw
        L16_2 = "need enchant items"
        L15_2(L16_2)
      end
      L15_2 = L14_2.enhance_value
      L16_2 = L13_2.c
      L15_2 = L15_2 * L16_2
      L8_2 = L8_2 + L15_2
    else
      L14_2 = L13_2.type
      L15_2 = L3_1.reward_type
      L15_2 = L15_2.pet_fragments
      if L14_2 == L15_2 then
        L14_2 = L2_1.pets_settings
        L14_2 = L14_2.pet_fragments_enhance_value
        L15_2 = L13_2.c
        L14_2 = L14_2 * L15_2
        L8_2 = L8_2 + L14_2
      else
        L14_2 = A0_2.throw
        L15_2 = "wrong type items"
        L14_2(L15_2)
      end
    end
  end
  L10_2 = L5_2
  L9_2 = L5_2.get_equip_exp
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L5_2
  L10_2 = L5_2.get_equip_level
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.need_value
  if L9_2 >= L11_2 then
    L12_2 = A0_2.throw
    L13_2 = "should not do anything as item already completely enchanted"
    L12_2(L13_2)
  end
  L12_2 = L9_2 + L8_2
  if L11_2 < L12_2 then
    L8_2 = L11_2 - L9_2
  end
  L12_2 = 1
  L13_2 = #L4_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L4_2[L15_2]
    L16_2 = L16_2.type
    L17_2 = L3_1.reward_type
    L17_2 = L17_2.item
    if L16_2 == L17_2 then
      L16_2 = A1_2.ds
      L16_2 = L16_2.inventory
      L17_2 = L16_2
      L16_2 = L16_2.subtract_item
      L18_2 = L4_2[L15_2]
      L18_2 = L18_2.id
      L19_2 = L4_2[L15_2]
      L19_2 = L19_2.c
      L16_2(L17_2, L18_2, L19_2)
    else
      L16_2 = L4_2[L15_2]
      L16_2 = L16_2.type
      L17_2 = L3_1.reward_type
      L17_2 = L17_2.pet_fragments
      if L16_2 == L17_2 then
        L16_2 = A1_2.ds
        L16_2 = L16_2.user
        L17_2 = L16_2
        L16_2 = L16_2.spend_pet_fragments
        L18_2 = L4_2[L15_2]
        L18_2 = L18_2.c
        L19_2 = A0_2
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
  L12_2 = L7_2.price
  L13_2 = L12_2 * L8_2
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L15_2 = L14_2
  L14_2 = L14_2.spend_gold
  L16_2 = L13_2
  L17_2 = A0_2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L5_2
  L14_2 = L5_2.update_slot
  L16_2 = L3_2
  L17_2 = L8_2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = L5_2
  L14_2 = L5_2.get_equip_level
  L16_2 = L3_2
  L14_2 = L14_2(L15_2, L16_2)
  if L10_2 < L14_2 then
    L15_2 = true
    return L15_2
  end
end

L5_1.enchant_slot = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.args
  L2_2 = L2_2.pet_id
  L3_2 = A0_2.assert
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = "unknown pet_id"
  L6_2 = {}
  L6_2.pet_id = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.args
  L3_2 = L3_2.slot_id
  L4_2 = L4_1.check_pet_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.args
  L4_2 = L4_2.items_to_use
  L5_2 = #L4_2
  if L5_2 == 0 then
    L5_2 = A0_2.throw
    L6_2 = "can not apply zero items"
    L5_2(L6_2)
  end
  L5_2 = A1_2.ds
  L5_2 = L5_2.pets
  L5_2 = L5_2[L2_2]
  L6_2 = false
  L7_2 = require
  L8_2 = "utils.unit_utils"
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.get_team_power
  L8_2 = {}
  L10_2 = L5_2
  L9_2 = L5_2.dump
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L8_2[7] = L15_2
  L8_2[8] = L16_2
  L8_2[9] = L17_2
  L8_2[10] = L18_2
  L8_2[11] = L19_2
  L8_2[12] = L20_2
  L7_2 = L7_2(L8_2)
  if L3_2 then
    L9_2 = A0_2
    L8_2 = A0_2.enchant_slot
    L10_2 = A1_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2 = L8_2
  else
    L8_2 = 0
    L9_2 = L5_2.level
    L10_2 = ipairs
    L11_2 = L4_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L2_1.items
      L15_2 = L15_2.by_id
      L16_2 = L14_2.id
      L15_2 = L15_2[L16_2]
      L16_2 = L15_2.category
      L17_2 = L3_1.item_category_types
      L17_2 = L17_2.exp
      if L16_2 ~= L17_2 then
        L16_2 = A0_2.throw
        L17_2 = "must be pet exp item"
        L16_2(L17_2)
      end
      L16_2 = L14_2.c
      L18_2 = L5_2
      L17_2 = L5_2.add_exp
      L19_2 = L15_2.exp
      L19_2 = L19_2 * L16_2
      L20_2 = A0_2
      L17_2 = L17_2(L18_2, L19_2, L20_2)
      L8_2 = L8_2 + L17_2
      L17_2 = A1_2.ds
      L17_2 = L17_2.inventory
      L18_2 = L17_2
      L17_2 = L17_2.subtract_item
      L19_2 = L14_2.id
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    end
    A0_2.added_exp = L8_2
    L10_2 = L5_2.level
    L6_2 = L9_2 < L10_2
  end
  if L6_2 then
    L8_2 = require
    L9_2 = "utils.unit_utils"
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2.get_team_power
    L9_2 = {}
    L11_2 = L5_2
    L10_2 = L5_2.dump
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L10_2(L11_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    L9_2[7] = L16_2
    L9_2[8] = L17_2
    L9_2[9] = L18_2
    L9_2[10] = L19_2
    L9_2[11] = L20_2
    L8_2 = L8_2(L9_2)
    L9_2 = A1_2.ds
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.update_team_power
    L11_2 = L8_2 - L7_2
    L9_2(L10_2, L11_2)
  end
end

L5_1.execute_impl = L6_1
return L5_1
