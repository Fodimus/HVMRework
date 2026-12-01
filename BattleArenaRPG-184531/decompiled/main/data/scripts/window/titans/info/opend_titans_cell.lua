local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.titan_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.titans.info.cell_base"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L3_1
L4_1 = L4_1(L5_1)
L5_1 = 74
L6_1 = "#91ff1c"
L7_1 = "#ffbc1c"

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.window = A1_2
  A0_2.titans = A2_2
  A0_2.widgetType = 1
  L3_2 = L5_1
  A0_2.size = L3_2
end

L4_1._init = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/titans/open_titans_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.createWidget = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.on_opened_titan_click
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.on_titan_cell_click = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.model
  L4_2 = L4_1.baseclass
  L4_2 = L4_2.fill_titan
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.get_equip_available_for_hero
  L6_2 = A2_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_skill_update_for_unit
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

L4_1.fill_titan = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A2_2
  L3_2 = A2_2.get_equip
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = 3
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = L8_2.id
    L10_2 = L8_2.level
    L11_2 = L8_2.star
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "item"
    L15_2 = L7_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L12_2
    L13_2 = L12_2.findWidget
    L15_2 = "plus"
    L13_2 = L13_2(L14_2, L15_2)
    L15_2 = L12_2
    L14_2 = L12_2.findWidget
    L16_2 = "search"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.visible = false
    L13_2.visible = false
    if L9_2 and L9_2 ~= 0 then
      L15_2 = L1_1.titans_items
      L15_2 = L15_2.by_id
      L15_2 = L15_2[L9_2]
      L16_2 = L2_1.fill_item_slot
      L17_2 = L12_2
      L18_2 = {}
      L18_2.id = L9_2
      L18_2.level = L10_2
      L16_2(L17_2, L18_2)
      if L10_2 == 0 then
        L16_2 = A0_2.window
        L17_2 = L16_2
        L16_2 = L16_2.get_equip_info
        L18_2 = L9_2
        L16_2, L17_2 = L16_2(L17_2, L18_2)
        L18_2 = L15_2.level
        L19_2 = A2_2.level
        L18_2 = L18_2 <= L19_2
        if L16_2 or L17_2 then
          L19_2 = L7_1
          if (L16_2 or L17_2) and L18_2 then
            L19_2 = L6_1
          elseif L16_2 or L17_2 then
            L19_2 = L7_1
          else
            L19_2 = L6_1
          end
          L20_2 = L16_2 or L20_2
          if not L16_2 then
            L20_2 = L17_2
          end
          L13_2.colour = L19_2
          L13_2.visible = true
          L14_2.visible = false
          L14_2.multistate = 0
        else
          L13_2.visible = false
          L14_2.visible = false
          L14_2.multistate = 0
        end
      end
    else
      L15_2 = log
      L15_2 = L15_2.error
      L16_2 = "invalid equip id"
      L17_2 = L7_2
      L18_2 = L9_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
end

L4_1.update_item_cells = L8_1
return L4_1
