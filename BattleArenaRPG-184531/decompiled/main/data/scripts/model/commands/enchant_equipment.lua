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
L4_1 = "model.hero_equip_class"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.hero"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.hero_id = L7_1
L7_1 = {}
L7_1.type = "number"
L6_1.equipment_position_id = L7_1
L7_1 = {}
L7_1.type = "table"
L6_1.items_to_use = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "enchant_equipment"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.args
  L3_2 = L3_2.equipment_position_id
  L4_2 = A0_2.args
  L4_2 = L4_2.items_to_use
  L5_2 = L4_1.check_hero_exist
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2(L6_2, L7_2)
  L5_2 = A1_2.ds
  L5_2 = L5_2.heroes
  L5_2 = L5_2[L2_2]
  L6_2 = require
  L7_2 = "utils.unit_utils"
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.get_team_power
  L8_2 = {}
  L10_2 = L5_2
  L9_2 = L5_2.dump
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L9_2(L10_2)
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
  L8_2[13] = L21_2
  L8_2[14] = L22_2
  L7_2 = L7_2(L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.get_equip_id
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 == 0 then
    L9_2 = A0_2.throw
    L10_2 = "should not do anything as there is no item on given position"
    L9_2(L10_2)
  end
  L9_2 = A0_2.assert
  L10_2 = L2_1.items
  L10_2 = L10_2.by_id
  L10_2 = L10_2[L8_2]
  L11_2 = "unknown item equped "
  L12_2 = L8_2
  L11_2 = L11_2 .. L12_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2.quality
  if L10_2 == 1 then
    L10_2 = A0_2.throw
    L11_2 = "should not do anything as white item cannot be enchanted"
    L10_2(L11_2)
  end
  L10_2 = L2_1.enchant_levels
  L10_2 = L10_2.by_id
  L11_2 = L9_2.quality
  L10_2 = L10_2[L11_2]
  L11_2 = 0
  L12_2 = 1
  L13_2 = #L4_2
  L14_2 = 1
  for L15_2 = L12_2, L13_2, L14_2 do
    L16_2 = L2_1.items
    L16_2 = L16_2.by_id
    L17_2 = L4_2[L15_2]
    L17_2 = L17_2.id
    L16_2 = L16_2[L17_2]
    L17_2 = L16_2.enhance_value
    L18_2 = L4_2[L15_2]
    L18_2 = L18_2.c
    L17_2 = L17_2 * L18_2
    L11_2 = L11_2 + L17_2
  end
  L13_2 = L5_2
  L12_2 = L5_2.get_equip_exp
  L14_2 = L3_2
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L5_2
  L13_2 = L5_2.get_equip_level
  L15_2 = L3_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L3_1.getTotalExp
  L15_2 = L8_2
  L14_2 = L14_2(L15_2)
  if L12_2 >= L14_2 then
    L15_2 = A0_2.throw
    L16_2 = "should not do anything as item already completely enchanted"
    L15_2(L16_2)
  end
  L15_2 = L12_2 + L11_2
  if L14_2 < L15_2 then
    L11_2 = L14_2 - L12_2
  end
  L15_2 = 1
  L16_2 = #L4_2
  L17_2 = 1
  for L18_2 = L15_2, L16_2, L17_2 do
    L19_2 = A1_2.ds
    L19_2 = L19_2.inventory
    L20_2 = L19_2
    L19_2 = L19_2.subtract_item
    L21_2 = L4_2[L18_2]
    L21_2 = L21_2.id
    L22_2 = L4_2[L18_2]
    L22_2 = L22_2.c
    L19_2(L20_2, L21_2, L22_2)
  end
  L15_2 = L3_1.getEnchantCost
  L16_2 = L8_2
  L15_2 = L15_2(L16_2)
  L16_2 = L15_2 * L11_2
  L17_2 = A1_2.ds
  L17_2 = L17_2.user
  L18_2 = L17_2
  L17_2 = L17_2.spend_gold
  L19_2 = L16_2
  L20_2 = A0_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L5_2
  L17_2 = L5_2.set_equip_exp
  L19_2 = L3_2
  L20_2 = L12_2 + L11_2
  L17_2(L18_2, L19_2, L20_2)
  L18_2 = L5_2
  L17_2 = L5_2.get_equip_level
  L19_2 = L3_2
  L17_2 = L17_2(L18_2, L19_2)
  if L13_2 < L17_2 then
    L18_2 = L6_2.get_team_power
    L19_2 = {}
    L21_2 = L5_2
    L20_2 = L5_2.dump
    L20_2, L21_2, L22_2 = L20_2(L21_2)
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L19_2[3] = L22_2
    L18_2 = L18_2(L19_2)
    L19_2 = A1_2.ds
    L19_2 = L19_2.user
    L20_2 = L19_2
    L19_2 = L19_2.update_team_power
    L21_2 = L18_2 - L7_2
    L19_2(L20_2, L21_2)
    L20_2 = A0_2
    L19_2 = A0_2.emmit_quest_event
    L21_2 = "event_enchant_equipment"
    L19_2(L20_2, L21_2)
    if 5 <= L17_2 then
      L19_2 = A1_2.ds
      L19_2 = L19_2.user
      L19_2 = L19_2.stats
      L20_2 = A1_2.ds
      L20_2 = L20_2.user
      L20_2 = L20_2.stats
      L20_2 = L20_2.enchant_five_star
      L20_2 = L20_2 + 1
      L19_2.enchant_five_star = L20_2
    end
  end
end

L5_1.execute_impl = L6_1
return L5_1
