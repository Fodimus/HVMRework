local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.hero_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.pet_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.titan_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.units_controller"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L7_1
  L5_2 = L2_2
  L4_2 = L2_2.loadLayout
  L6_2 = "ui/fight_stat/popup.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.root = L3_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A2_2.hero
  if not L3_2 then
    return
  end
  L4_2 = A2_2.killer
  L5_2 = A2_2.is_my
  if L5_2 then
    L5_2 = "hero_cell_left"
    if L5_2 then
      goto lbl_13
    end
  end
  L5_2 = "hero_cell_right"
  ::lbl_13::
  L6_2 = A2_2.is_my
  if L6_2 then
    L6_2 = "hero_cell_right"
    if L6_2 then
      goto lbl_20
    end
  end
  L6_2 = "hero_cell_left"
  ::lbl_20::
  if L4_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "content_base"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "content_no_killer"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.setup_hero
    L11_2 = L8_2
    L12_2 = L3_2
    L13_2 = A2_2.soul_icon
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L4_2.unit_type
    L11_2 = L5_1.unit_type
    L11_2 = L11_2.pet
    L10_2 = L10_2 == L11_2
    L11_2 = L4_2.unit_type
    L12_2 = L5_1.unit_type
    L12_2 = L12_2.titan
    L11_2 = L11_2 == L12_2
    L12_2 = nil
    if L10_2 then
      L12_2 = L3_1
      L14_2 = L9_2
      L13_2 = L9_2.changeWidgetSkin
      L15_2 = "nx_new_fight_stat_pet_cell"
      L13_2(L14_2, L15_2)
    elseif L11_2 then
      L12_2 = L4_1
      L14_2 = L9_2
      L13_2 = L9_2.changeWidgetSkin
      L15_2 = "nx_new_fight_stat_titan_cell"
      L13_2(L14_2, L15_2)
    else
      L12_2 = L1_1
      L14_2 = L9_2
      L13_2 = L9_2.changeWidgetSkin
      L15_2 = "nx_new_fight_stat_hero_cell"
      L13_2(L14_2, L15_2)
    end
    L13_2 = L12_2.fill_layout
    L14_2 = L9_2
    L15_2 = L4_2
    L16_2 = {}
    L16_2.mirror = false
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = L12_2.set_alive
    L14_2 = L9_2
    L13_2(L14_2)
    L14_2 = L9_2
    L13_2 = L9_2.findSkinWidget
    L15_2 = "soul"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  else
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "content_no_killer"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "content_base"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "hero_cell"
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = A0_2
    L9_2 = A0_2.setup_hero
    L11_2 = L8_2
    L12_2 = L3_2
    L13_2 = A2_2.soul_icon
    L9_2(L10_2, L11_2, L12_2, L13_2)
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.show_on_widget
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L8_1.show = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A2_2.unit_type
  L5_2 = L5_1.unit_type
  L5_2 = L5_2.pet
  L4_2 = L4_2 == L5_2
  L5_2 = A2_2.unit_type
  L6_2 = L5_1.unit_type
  L6_2 = L6_2.titan
  L5_2 = L5_2 == L6_2
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.changeWidgetSkin
    L8_2 = "nx_new_fight_stat_pet_cell"
    L6_2(L7_2, L8_2)
  elseif L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.changeWidgetSkin
    L8_2 = "nx_new_fight_stat_titan_cell"
    L6_2(L7_2, L8_2)
  else
    L7_2 = A1_2
    L6_2 = A1_2.changeWidgetSkin
    L8_2 = "nx_new_fight_stat_hero_cell"
    L6_2(L7_2, L8_2)
  end
  L6_2 = L6_1.fill_layout
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = {}
  L9_2.mirror = false
  L10_2 = nil
  L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "hero_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findSkinWidget
    L8_2 = "hero_icon"
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = A2_2.is_dead
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.findSkinWidget
    L9_2 = "hero_frame"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "#555555"
    L9_2 = shaders
    L9_2 = L9_2.grayscaled
    L6_2.shader = L9_2
    L6_2.colour = L8_2
    if L5_2 then
      L9_2 = L2_1.titan_rank_to_color
      L10_2 = A2_2.rank
      L9_2 = L9_2(L10_2)
      if L9_2 then
        goto lbl_66
      end
    end
    L9_2 = L2_1.rank_to_color
    L10_2 = A2_2.rank
    L9_2 = L9_2(L10_2)
    ::lbl_66::
    L7_2.colour = L9_2
    L10_2 = A1_2
    L9_2 = A1_2.findSkinWidget
    L11_2 = "soul"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = true
    if A3_2 then
      L10_2 = A1_2
      L9_2 = A1_2.findSkinWidget
      L11_2 = "soul"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.image = A3_2
    end
  else
    L7_2 = "#ffffff"
    L6_2.shader = nil
    L6_2.colour = L7_2
    L9_2 = A1_2
    L8_2 = A1_2.findSkinWidget
    L10_2 = "soul"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
end

L8_1.setup_hero = L9_1
return L8_1
