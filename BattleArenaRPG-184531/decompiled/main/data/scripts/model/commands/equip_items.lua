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
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands.use_item"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands.craft_item"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.hero_id = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "equip_items"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  if L2_2 < 100 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[equip_items] dont use in tutor"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = A0_2.assert
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  L5_2 = "unknown hero_id"
  L6_2 = {}
  L6_2.hero_id = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_1.check_hero_exist
  L4_2 = A1_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  A0_2.equip_items = L3_2
  L3_2 = A1_2.ds
  L3_2 = L3_2.heroes
  L3_2 = L3_2[L2_2]
  L5_2 = L3_2
  L4_2 = L3_2.dump
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.rank
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = L2_1.hero_equipment_slots
  L6_2 = L6_2.by_id
  L7_2 = L4_2.id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.ranks
  L6_2 = L6_2[L5_2]
  L7_2 = require
  L8_2 = "utils.unit_utils"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.get_team_power
  L9_2 = {}
  L10_2 = L4_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  if L6_2 then
    L9_2 = 1
    L10_2 = 6
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L4_2.equip
      L13_2 = L13_2[L12_2]
      if not L13_2 then
        L13_2 = {}
        L13_2.id = 0
      end
      L14_2 = L13_2.id
      if L14_2 == 0 then
        L14_2 = "equip"
        L15_2 = L12_2
        L16_2 = "_id"
        L14_2 = L14_2 .. L15_2 .. L16_2
        L15_2 = L6_2[L14_2]
        L16_2 = L2_1.items
        L16_2 = L16_2.by_id
        L16_2 = L16_2[L15_2]
        L17_2 = L4_2.level
        L18_2 = L16_2.level
        if L17_2 >= L18_2 then
          L17_2 = {}
          L17_2.id = L15_2
          L17_2.position = L12_2
          L18_2 = A1_2.ds
          L18_2 = L18_2.inventory
          L19_2 = L18_2
          L18_2 = L18_2.get_items_count
          L20_2 = L15_2 or L20_2
          if not L15_2 then
            L20_2 = 0
          end
          L18_2 = L18_2(L19_2, L20_2)
          L18_2 = 0 < L18_2
          L19_2 = A1_2.ds
          L19_2 = L19_2.inventory
          L20_2 = L19_2
          L19_2 = L19_2.get_craft_item_available_recursive
          L21_2 = L15_2
          L19_2 = L19_2(L20_2, L21_2)
          if L18_2 then
            L21_2 = A0_2
            L20_2 = A0_2.equip_item
            L22_2 = A1_2
            L23_2 = L17_2
            L20_2(L21_2, L22_2, L23_2)
          elseif L19_2 then
            L20_2 = A1_2.model
            L20_2 = L20_2.inventory
            L21_2 = L20_2
            L20_2 = L20_2.get_craft_order_recursive_sorted
            L22_2 = L15_2
            L23_2 = 1
            L20_2, L21_2, L22_2, L23_2 = L20_2(L21_2, L22_2, L23_2)
            L24_2 = A1_2.ds
            L24_2 = L24_2.user
            L24_2 = L24_2.resources
            L24_2 = L24_2.gold
            if L20_2 and L21_2 <= L24_2 then
              L26_2 = A0_2
              L25_2 = A0_2.craft_item
              L27_2 = A1_2
              L28_2 = L23_2
              L25_2(L26_2, L27_2, L28_2)
              L26_2 = A0_2
              L25_2 = A0_2.equip_item
              L27_2 = A1_2
              L28_2 = L17_2
              L25_2(L26_2, L27_2, L28_2)
            end
          end
        end
      end
    end
  else
    L9_2 = log
    L9_2 = L9_2.error
    L10_2 = "not found quip slots for"
    L11_2 = L2_2
    L12_2 = L5_2
    L9_2(L10_2, L11_2, L12_2)
    return
  end
  L9_2 = L7_2.get_team_power
  L10_2 = {}
  L12_2 = L3_2
  L11_2 = L3_2.dump
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L11_2(L12_2)
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L10_2[5] = L15_2
  L10_2[6] = L16_2
  L10_2[7] = L17_2
  L10_2[8] = L18_2
  L10_2[9] = L19_2
  L10_2[10] = L20_2
  L10_2[11] = L21_2
  L10_2[12] = L22_2
  L10_2[13] = L23_2
  L10_2[14] = L24_2
  L10_2[15] = L25_2
  L10_2[16] = L26_2
  L10_2[17] = L27_2
  L10_2[18] = L28_2
  L9_2 = L9_2(L10_2)
  L10_2 = A1_2.ds
  L10_2 = L10_2.user
  L11_2 = L10_2
  L10_2 = L10_2.update_team_power
  L12_2 = L9_2 - L8_2
  L10_2(L11_2, L12_2)
end

L6_1.execute_impl = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = ipairs
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.item_id
    L9_2 = L7_2.count
    if not L9_2 then
      L9_2 = 1
    end
    L10_2 = L5_1.craft
    L11_2 = A1_2
    L12_2 = L8_2
    L13_2 = L9_2
    L14_2 = A0_2
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

L6_1.craft_item = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.args
  L3_2 = L3_2.hero_id
  L4_2 = A2_2.position
  L5_2 = L4_1.apply_item
  L6_2 = A1_2
  L7_2 = L3_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A0_2.equip_items
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

L6_1.equip_item = L7_1
return L6_1
