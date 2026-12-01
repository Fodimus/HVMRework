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
L4_1 = "model.titan"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.hero_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.slot_id = L6_1
L6_1 = {}
L6_1.type = "table"
L6_1.optional = true
L5_1.items_to_use = L6_1
L6_1 = {}
L6_1.type = "table"
L6_1.optional = true
L5_1.levels_items = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "titan_update_item"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.args
  L2_2 = L2_2.items_to_use
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_stars
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.args
    L2_2 = L2_2.levels_items
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_level
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.throw
      L3_2 = "wrong arguments"
      L2_2(L3_2)
    end
  end
end

L4_1.execute_impl = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.slot_id
  L4_2 = A0_2.args
  L4_2 = L4_2.items_to_use
  L5_2 = L3_1.check_exist
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.titans
  L5_2 = L5_2[L2_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_curr_equip_id
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "should not do anything as there is no item on given position"
    L7_2(L8_2)
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_equip_star
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_equip_max_star
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 >= L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "should not do anything, is max"
    L9_2(L10_2)
  end
  L9_2 = L2_1.titans_items
  L9_2 = L9_2.by_id
  L9_2 = L9_2[L6_2]
  L10_2 = L9_2.fragment_id
  L11_2 = 0
  L12_2 = ipairs
  L13_2 = L4_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L2_1.titans_items
    L17_2 = L17_2.by_id
    L18_2 = L16_2.id
    L17_2 = L17_2[L18_2]
    L18_2 = L17_2.enhance_value
    L19_2 = L16_2.c
    L18_2 = L18_2 * L19_2
    L11_2 = L11_2 + L18_2
    L18_2 = L17_2.id
    if L18_2 ~= L10_2 then
      L18_2 = A0_2.throw
      L19_2 = "wrong fragment"
      L18_2(L19_2)
    end
  end
  L13_2 = L5_2
  L12_2 = L5_2.get_equip_star_exp
  L14_2 = L3_2
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L5_2
  L13_2 = L5_2.get_equip_star_max_exp
  L15_2 = L3_2
  L13_2 = L13_2(L14_2, L15_2)
  if L12_2 >= L13_2 then
    L14_2 = log
    L14_2 = L14_2.error
    L15_2 = "should not do anything as item already completely enchanted"
    L14_2(L15_2)
    L15_2 = L5_2
    L14_2 = L5_2.try_update_equip_star
    L16_2 = L3_2
    L14_2(L15_2, L16_2)
    return
  end
  L14_2 = L12_2 + L11_2
  if L13_2 < L14_2 then
    L11_2 = L13_2 - L12_2
  end
  L14_2 = require
  L15_2 = "utils.unit_utils"
  L14_2 = L14_2(L15_2)
  L15_2 = L14_2.get_team_power
  L16_2 = {}
  L18_2 = L5_2
  L17_2 = L5_2.dump
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L17_2(L18_2)
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L16_2[3] = L19_2
  L16_2[4] = L20_2
  L16_2[5] = L21_2
  L16_2[6] = L22_2
  L16_2[7] = L23_2
  L16_2[8] = L24_2
  L16_2[9] = L25_2
  L15_2 = L15_2(L16_2)
  L16_2 = ipairs
  L17_2 = L4_2
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = A1_2.ds
    L21_2 = L21_2.inventory
    L22_2 = L21_2
    L21_2 = L21_2.subtract_titans_item
    L23_2 = A0_2
    L24_2 = L20_2.id
    L25_2 = L20_2.c
    L21_2(L22_2, L23_2, L24_2, L25_2)
  end
  L17_2 = L5_2
  L16_2 = L5_2.cacl_star_update_price
  L18_2 = L3_2
  L19_2 = L11_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = A1_2.ds
  L17_2 = L17_2.user
  L18_2 = L17_2
  L17_2 = L17_2.spend_gold
  L19_2 = L16_2
  L20_2 = A0_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L5_2
  L17_2 = L5_2.update_equip_star
  L19_2 = L3_2
  L20_2 = L12_2 + L11_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L5_2
  L17_2 = L5_2.get_equip_star
  L19_2 = L3_2
  L17_2 = L17_2(L18_2, L19_2)
  if L7_2 < L17_2 then
    L18_2 = L14_2.get_team_power
    L19_2 = {}
    L21_2 = L5_2
    L20_2 = L5_2.dump
    L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L20_2(L21_2)
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L19_2[3] = L22_2
    L19_2[4] = L23_2
    L19_2[5] = L24_2
    L19_2[6] = L25_2
    L18_2 = L18_2(L19_2)
    L19_2 = A1_2.ds
    L19_2 = L19_2.user
    L20_2 = L19_2
    L19_2 = L19_2.update_team_power
    L21_2 = L18_2 - L15_2
    L19_2(L20_2, L21_2)
    L20_2 = A0_2
    L19_2 = A0_2.emmit_quest_event
    L21_2 = "upgrade_titan_item_stars"
    L22_2 = {}
    L23_2 = L17_2 - L7_2
    L22_2.count = L23_2
    L19_2(L20_2, L21_2, L22_2)
  end
end

L4_1.update_stars = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.slot_id
  L4_2 = A0_2.args
  L4_2 = L4_2.levels_items
  L5_2 = L3_1.check_exist
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.titans
  L5_2 = L5_2[L2_2]
  L7_2 = L5_2
  L6_2 = L5_2.get_curr_equip_id
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "should not do anything as there is no item on given position"
    L7_2(L8_2)
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_equip_level
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_equip_max_level
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 >= L8_2 then
    L9_2 = A0_2.throw
    L10_2 = "should not do anything, is max"
    L9_2(L10_2)
  end
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = L4_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L2_1.items
    L15_2 = L15_2.by_id
    L16_2 = L14_2.id
    L15_2 = L15_2[L16_2]
    L16_2 = L15_2.enhance_value
    L17_2 = L14_2.c
    L16_2 = L16_2 * L17_2
    L9_2 = L9_2 + L16_2
  end
  L11_2 = L5_2
  L10_2 = L5_2.get_equip_level_exp
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L5_2
  L11_2 = L5_2.get_equip_level_max_exp
  L13_2 = L3_2
  L11_2 = L11_2(L12_2, L13_2)
  if L10_2 >= L11_2 then
    L12_2 = log
    L12_2 = L12_2.error
    L13_2 = "should not do anything as item already completely enchanted"
    L12_2(L13_2)
    L13_2 = L5_2
    L12_2 = L5_2.try_update_equip_level
    L14_2 = L3_2
    L12_2(L13_2, L14_2)
    return
  end
  L12_2 = L10_2 + L9_2
  if L11_2 < L12_2 then
    L9_2 = L11_2 - L10_2
  end
  L12_2 = require
  L13_2 = "utils.unit_utils"
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2.get_team_power
  L14_2 = {}
  L16_2 = L5_2
  L15_2 = L5_2.dump
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L15_2(L16_2)
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L14_2[4] = L18_2
  L14_2[5] = L19_2
  L14_2[6] = L20_2
  L14_2[7] = L21_2
  L14_2[8] = L22_2
  L14_2[9] = L23_2
  L13_2 = L13_2(L14_2)
  L14_2 = ipairs
  L15_2 = L4_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = A1_2.ds
    L19_2 = L19_2.inventory
    L20_2 = L19_2
    L19_2 = L19_2.subtract_item
    L21_2 = L18_2.id
    L22_2 = L18_2.c
    L19_2(L20_2, L21_2, L22_2)
    L20_2 = A0_2
    L19_2 = A0_2.emmit_quest_event
    L21_2 = "spend_titan_spark"
    L22_2 = {}
    L23_2 = L18_2.c
    L22_2.count = L23_2
    L19_2(L20_2, L21_2, L22_2)
  end
  L15_2 = L5_2
  L14_2 = L5_2.cacl_level_update_price
  L16_2 = L3_2
  L17_2 = L9_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = A1_2.ds
  L15_2 = L15_2.user
  L16_2 = L15_2
  L15_2 = L15_2.spend_gold
  L17_2 = L14_2
  L18_2 = A0_2
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L5_2
  L15_2 = L5_2.update_equip_level
  L17_2 = L3_2
  L18_2 = L10_2 + L9_2
  L15_2(L16_2, L17_2, L18_2)
  L16_2 = L5_2
  L15_2 = L5_2.get_equip_level
  L17_2 = L3_2
  L15_2 = L15_2(L16_2, L17_2)
  if L7_2 < L15_2 then
    L16_2 = L12_2.get_team_power
    L17_2 = {}
    L19_2 = L5_2
    L18_2 = L5_2.dump
    L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L18_2(L19_2)
    L17_2[1] = L18_2
    L17_2[2] = L19_2
    L17_2[3] = L20_2
    L17_2[4] = L21_2
    L17_2[5] = L22_2
    L17_2[6] = L23_2
    L16_2 = L16_2(L17_2)
    L17_2 = A1_2.ds
    L17_2 = L17_2.user
    L18_2 = L17_2
    L17_2 = L17_2.update_team_power
    L19_2 = L16_2 - L13_2
    L17_2(L18_2, L19_2)
    L18_2 = A0_2
    L17_2 = A0_2.emmit_quest_event
    L19_2 = "upgrade_titan_item_level"
    L20_2 = {}
    L21_2 = L15_2 - L7_2
    L20_2.count = L21_2
    L17_2(L18_2, L19_2, L20_2)
  end
end

L4_1.update_level = L5_1
return L4_1
