local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.hero_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.item_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.heroes_info.heroes_cell_base"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)
L6_1 = 74
L7_1 = "#969696"
L8_1 = "#91ff1c"
L9_1 = "#ffbc1c"
L10_1 = "#4BA5D3"

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2.window = A1_2
  A0_2.heroes = A2_2
  A0_2.widgetType = 1
  L3_2 = L6_1
  A0_2.size = L3_2
end

L5_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/heroes_info/hero_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.createWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1.createWidget = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.on_opened_hero_click
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1.on_hero_cell_click = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.model
  L4_2 = L5_1.baseclass
  L4_2 = L4_2.fill_hero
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
  L5_2 = L5_2.get_skill_update_for_hero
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
  L7_2 = A1_2
  L6_2 = A1_2.findSkinWidget
  L8_2 = "soulstone_sale"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A2_2.soulstone_sale
  L6_2.visible = L7_2
end

L5_1.fill_hero = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A2_2
  L3_2 = A2_2.get_equip_info
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = 6
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = "equip"
    L9_2 = L7_2
    L10_2 = "_id"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = L3_2[L8_2]
    L11_2 = A2_2
    L10_2 = A2_2.get_equip_id
    L12_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "item"
    L14_2 = L7_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L11_2
    L12_2 = L11_2.findWidget
    L14_2 = "plus"
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L11_2
    L13_2 = L11_2.findWidget
    L15_2 = "search"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L12_2.visible = false
    if L9_2 and L9_2 ~= 0 then
      L14_2 = L1_1.items
      L14_2 = L14_2.by_id
      L14_2 = L14_2[L9_2]
      L15_2 = L10_2 or L15_2
      if L10_2 == 0 or not L10_2 then
        L15_2 = L9_2
      end
      L16_2 = L3_1.fill_layout
      L17_2 = L11_2
      L18_2 = L15_2
      L19_2 = L10_2 == 0
      L16_2(L17_2, L18_2, L19_2)
      if L10_2 ~= 0 then
        goto lbl_114
      end
      L16_2 = A0_2.window
      L17_2 = L16_2
      L16_2 = L16_2.get_equip_info
      L18_2 = L9_2
      L16_2, L17_2, L18_2 = L16_2(L17_2, L18_2)
      L19_2 = L14_2.level
      L20_2 = A2_2.level
      L19_2 = L19_2 <= L20_2
      if not L19_2 then
        L18_2 = nil
      end
      if L16_2 or L17_2 or L18_2 then
        L20_2 = L9_1
        if (L16_2 or L17_2) and L19_2 then
          L20_2 = L8_1
        elseif L16_2 or L17_2 then
          L20_2 = L9_1
        elseif L18_2 then
          L20_2 = L10_1
        else
          L20_2 = L8_1
        end
        L21_2 = L16_2 or L21_2
        if not L16_2 then
          L21_2 = L17_2
        end
        L12_2.colour = L20_2
        L12_2.visible = L21_2
        L22_2 = not L21_2
        L13_2.visible = L22_2
        if L18_2 then
          L22_2 = 2
          if L22_2 then
            goto lbl_102
          end
        end
        L22_2 = 0
        ::lbl_102::
        L13_2.multistate = L22_2
      else
        L12_2.visible = false
        L13_2.visible = true
        L13_2.multistate = 0
      end
    else
      L14_2 = log
      L14_2 = L14_2.error
      L15_2 = "invalid equip id"
      L16_2 = L7_2
      L17_2 = L9_2
      L14_2(L15_2, L16_2, L17_2)
    end
    ::lbl_114::
  end
end

L5_1.update_item_cells = L11_1
return L5_1
