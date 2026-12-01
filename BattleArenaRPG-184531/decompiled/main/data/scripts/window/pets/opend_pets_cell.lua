local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.pet_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.pets.pet_cell_base"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L6_1 = 74
L7_1 = "#91ff1c"
L8_1 = "#ffbc1c"

function L9_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.window = A1_2
  A0_2.pets = A2_2
  A0_2.widgetType = 1
  L3_2 = L6_1
  A0_2.size = L3_2
end

L5_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/pets/pets_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.createWidget = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.on_opened_pet_click
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.on_pet_cell_click = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.model
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.fill_pet
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.get_equip_available_for_hero
  L6_2 = A2_2.id
  L7_2 = false
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_skill_update_for_pet
  L7_2 = A2_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findSkinWidget
  L8_2 = "red_dot"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L4_2
  L7_2 = A1_2
  L6_2 = A1_2.findSkinWidget
  L8_2 = "array_up"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L4_2 and L7_2
  L6_2.visible = L7_2
  L6_2 = L2_1.fill_layout
  L8_2 = A1_2
  L7_2 = A1_2.findSkinWidget
  L9_2 = "hero_cell"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_item_cells
  L8_2 = A1_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_stones
  L8_2 = A1_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

L5_1.fill_pet = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = A2_2
    L7_2 = A2_2.get_equip_id
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A2_2
    L8_2 = A2_2.get_equip_level
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A1_2
    L9_2 = A1_2.findWidget
    L11_2 = "item"
    L12_2 = L6_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "plus"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L9_2
    L11_2 = L9_2.findWidget
    L13_2 = "search"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L10_2.visible = false
    if L7_2 and L7_2 ~= 0 then
      L12_2 = L1_1.pets_slots
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L7_2]
      L13_2 = L2_1.fill_pet_slot
      L14_2 = L9_2
      L15_2 = {}
      L15_2.id = L7_2
      L15_2.level = L8_2
      L13_2(L14_2, L15_2)
      if L8_2 ~= 0 then
        goto lbl_99
      end
      L13_2 = L3_1.instance
      L13_2 = L13_2.available
      L14_2 = L13_2
      L13_2 = L13_2.get_all_pets_stones
      L13_2 = L13_2(L14_2)
      L15_2 = A2_2
      L14_2 = A2_2.get_stone_item_id
      L14_2 = L14_2(L15_2)
      L15_2 = {}
      L16_2 = ipairs
      L17_2 = L13_2
      L16_2, L17_2, L18_2 = L16_2(L17_2)
      for L19_2, L20_2 in L16_2, L17_2, L18_2 do
        L21_2 = L20_2.stone_id
        if L21_2 ~= L14_2 then
          L21_2 = table
          L21_2 = L21_2.insert
          L22_2 = L15_2
          L23_2 = L20_2
          L21_2(L22_2, L23_2)
        end
      end
      L16_2 = L3_1.instance
      L16_2 = L16_2.model
      L16_2 = L16_2.user
      L16_2 = L16_2.resources
      L16_2 = L16_2.pet_fragments
      L17_2 = ipairs
      L18_2 = L15_2
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L21_2.amount
        L16_2 = L16_2 + L22_2
      end
      L17_2 = L12_2.level
      L18_2 = A2_2.level
      L17_2 = L17_2 <= L18_2
      L18_2 = L12_2.need_value
      if L16_2 >= L18_2 then
        if L17_2 then
          L18_2 = L7_1
          if L18_2 then
            goto lbl_88
          end
        end
        L18_2 = L8_1
        ::lbl_88::
        L10_2.colour = L18_2
        L10_2.visible = true
      else
        L10_2.visible = false
      end
    else
      L12_2 = log
      L12_2 = L12_2.error
      L13_2 = "invalid equip id"
      L14_2 = L6_2
      L15_2 = L7_2
      L12_2(L13_2, L14_2, L15_2)
    end
    ::lbl_99::
  end
end

L5_1.update_item_cells = L9_1
return L5_1
