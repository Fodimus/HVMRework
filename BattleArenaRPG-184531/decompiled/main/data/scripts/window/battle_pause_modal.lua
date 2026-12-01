local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.pet_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.battle"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.titan_cell"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "battle_pause"

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L10_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.model = A1_2
  A0_2.allow_cancel = A2_2
  A0_2.layout = "ui/battle/pause_window.layout"
  L3_2 = {}
  A0_2.heroes = L3_2
  L3_2 = nil
  L4_2 = ipairs
  L6_2 = A1_2
  L5_2 = A1_2.get_player_info_list
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L6_1.unit_type
    L10_2 = L10_2.pet
    if L9_2 ~= L10_2 then
      L9_2 = L0_1.copy
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L11_2 = A1_2
      L10_2 = A1_2.get_unit
      L12_2 = L9_2.unit_id
      L13_2 = A1_2.player_camp
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L2_1.units
      L11_2 = L11_2.by_id
      L12_2 = L9_2.id
      L11_2 = L11_2[L12_2]
      L9_2.def = L11_2
      if not L10_2 then
        L9_2.is_dead = true
      else
        L12_2 = L10_2
        L11_2 = L10_2.is_alive
        L11_2 = L11_2(L12_2)
        L11_2 = not L11_2
        L9_2.is_dead = L11_2
        L12_2 = L10_2
        L11_2 = L10_2.get_hp_percent
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 / 100
        L9_2.hp = L11_2
        L12_2 = L10_2
        L11_2 = L10_2.get_mp_percent
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 / 100
        L9_2.mp = L11_2
      end
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = A0_2.heroes
      L13_2 = 1
      L14_2 = L9_2
      L11_2(L12_2, L13_2, L14_2)
    else
      L9_2 = L0_1.copy
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L11_2 = A1_2
      L10_2 = A1_2.get_unit
      L12_2 = L9_2.unit_id
      L13_2 = A1_2.player_camp
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L2_1.units
      L11_2 = L11_2.by_id
      L12_2 = L9_2.id
      L11_2 = L11_2[L12_2]
      L9_2.def = L11_2
      if not L10_2 then
        L9_2.is_dead = true
      else
        L9_2.is_dead = false
        L12_2 = L10_2
        L11_2 = L10_2.get_hp_percent
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 / 100
        L9_2.hp = L11_2
        L12_2 = L10_2
        L11_2 = L10_2.get_mp_percent
        L11_2 = L11_2(L12_2)
        L11_2 = L11_2 / 100
        L9_2.mp = L11_2
      end
      L3_2 = L9_2
    end
  end
  if L3_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.heroes
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L8_1.sort_hero_list
  L5_2 = A0_2.heroes
  L4_2(L5_2)
end

L10_1._init = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = A0_2.allow_cancel
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "retire"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.stateSelected = false
  end
  L2_2 = A0_2
  L1_2 = A0_2.setup_pause_window
  L1_2(L2_2)
end

L10_1.on_show = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.pause_fill_heroes
  L1_2(L2_2)
end

L10_1.setup_pause_window = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = {}
  A0_2.units_layouts = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_widget"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "ui/hero_cell/battle_pause_hero.layout"
  L3_2 = A0_2.heroes
  L4_2 = L0_1.filter
  L5_2 = L3_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.is_hidden
    L1_3 = not L1_3
    return L1_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = L2_2
  L7_2 = ""
  L8_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = L1_2.width
  L6_2 = L4_2.width
  L7_2 = #L3_2
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / 2
  L6_2 = false
  L7_2 = #L3_2
  L8_2 = 1
  L9_2 = -1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    L12_2 = L11_2.def
    L12_2 = L12_2.unit_type
    L13_2 = L6_1.unit_type
    L13_2 = L13_2.pet
    L12_2 = L12_2 == L13_2
    L13_2 = L11_2.def
    L13_2 = L13_2.unit_type
    L14_2 = L6_1.unit_type
    L14_2 = L14_2.titan
    L13_2 = L13_2 == L14_2
    L14_2 = L4_2 or L14_2
    if not L4_2 then
      L14_2 = MyGUI
      L14_2 = L14_2.LayoutManager
      L14_2 = L14_2.getInstancePtr
      L14_2 = L14_2()
      L15_2 = L14_2
      L14_2 = L14_2.loadLayout
      L16_2 = L2_2
      L17_2 = ""
      L18_2 = L1_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L14_2 = L14_2[1]
    end
    L15_2 = A0_2.units_layouts
    L15_2[L10_2] = L14_2
    L4_2 = nil
    L15_2 = L14_2.position
    L16_2 = L15_2.left
    L5_2 = L5_2 + L16_2
    L15_2.left = L5_2
    L14_2.position = L15_2
    L16_2 = L14_2.width
    L5_2 = L5_2 + L16_2
    L16_2 = L3_1.get_mp_progress
    L17_2 = L14_2
    L18_2 = L11_2
    L16_2 = L16_2(L17_2, L18_2)
    if L12_2 then
      L18_2 = L14_2
      L17_2 = L14_2.findWidget
      L19_2 = "hero_cell"
      L17_2 = L17_2(L18_2, L19_2)
      L19_2 = L17_2
      L18_2 = L17_2.findWidget
      L20_2 = "hero_icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2
      L18_2 = L18_2.changeWidgetSkin
      L20_2 = "pet_cell_mask_62"
      L18_2(L19_2, L20_2)
      L19_2 = L17_2
      L18_2 = L17_2.findWidget
      L20_2 = "hero_frame"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2
      L18_2 = L18_2.changeWidgetSkin
      L20_2 = "pet_cell_frame_build_62"
      L18_2(L19_2, L20_2)
      L18_2 = L7_1.fill_layout
      L19_2 = L14_2
      L20_2 = L11_2
      L21_2 = {}
      L22_2 = L11_2.is_dead
      L21_2.disabled = L22_2
      L18_2(L19_2, L20_2, L21_2)
      L19_2 = L14_2
      L18_2 = L14_2.findWidget
      L20_2 = "skill_icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L4_1.get_pet_base_icon
      L20_2 = L11_2.def
      L20_2 = L20_2.id
      L21_2 = L11_2.def
      L21_2 = L21_2.basic_skill_id
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.image = L19_2
      L19_2 = L16_2
      L18_2 = L16_2.set_value
      L20_2 = L11_2.mp
      L18_2(L19_2, L20_2)
      L19_2 = L16_2
      L18_2 = L16_2.force
      L18_2(L19_2)
    elseif L13_2 then
      L18_2 = L14_2
      L17_2 = L14_2.findWidget
      L19_2 = "hero_cell"
      L17_2 = L17_2(L18_2, L19_2)
      L19_2 = L17_2
      L18_2 = L17_2.findWidget
      L20_2 = "hero_icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2
      L18_2 = L18_2.changeWidgetSkin
      L20_2 = "titan_cell_mask_62"
      L18_2(L19_2, L20_2)
      L19_2 = L17_2
      L18_2 = L17_2.findWidget
      L20_2 = "hero_frame"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L18_2
      L18_2 = L18_2.changeWidgetSkin
      L20_2 = "titan_cell_frame_build_62"
      L18_2(L19_2, L20_2)
      L18_2 = L9_1.fill_layout
      L19_2 = L14_2
      L20_2 = L11_2
      L21_2 = {}
      L22_2 = L11_2.is_dead
      L21_2.disabled = L22_2
      L18_2(L19_2, L20_2, L21_2)
      L19_2 = L14_2
      L18_2 = L14_2.findWidget
      L20_2 = "skill_icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = L4_1.get_ult_icon_for_hero
      L20_2 = L11_2.def
      L20_2 = L20_2.id
      L19_2 = L19_2(L20_2)
      L18_2.image = L19_2
      L18_2 = L11_2.is_dead
      if not L18_2 then
        L18_2 = L9_1.get_hp_progress
        L19_2 = L14_2
        L18_2 = L18_2(L19_2)
        L19_2 = L11_2.hp
        L19_2 = L19_2 * 100
        L18_2.value = L19_2
        L20_2 = L18_2
        L19_2 = L18_2.force
        L19_2(L20_2)
        L20_2 = L16_2
        L19_2 = L16_2.set_value
        L21_2 = L11_2.mp
        L19_2(L20_2, L21_2)
        L20_2 = L16_2
        L19_2 = L16_2.force
        L19_2(L20_2)
        L6_2 = true
      else
        L18_2 = L9_1.set_dead
        L19_2 = L14_2
        L18_2(L19_2)
      end
    else
      L17_2 = L3_1.fill_layout
      L18_2 = L14_2
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L11_2.is_dead
      L20_2.disabled = L21_2
      L17_2(L18_2, L19_2, L20_2)
      L18_2 = L14_2
      L17_2 = L14_2.findWidget
      L19_2 = "skill_icon"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L4_1.get_ult_icon_for_hero
      L19_2 = L11_2.def
      L19_2 = L19_2.id
      L18_2 = L18_2(L19_2)
      L17_2.image = L18_2
      L17_2 = L11_2.is_dead
      if not L17_2 then
        L17_2 = L3_1.get_hp_progress
        L18_2 = L14_2
        L17_2 = L17_2(L18_2)
        L18_2 = L11_2.hp
        L18_2 = L18_2 * 100
        L17_2.value = L18_2
        L19_2 = L17_2
        L18_2 = L17_2.force
        L18_2(L19_2)
        L19_2 = L16_2
        L18_2 = L16_2.set_value
        L20_2 = L11_2.mp
        L18_2(L19_2, L20_2)
        L19_2 = L16_2
        L18_2 = L16_2.force
        L18_2(L19_2)
        L6_2 = true
      else
        L17_2 = L3_1.set_dead
        L18_2 = L14_2
        L17_2(L18_2)
      end
    end
  end
  if not L6_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "retire"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.enabled = false
  end
end

L10_1.pause_fill_heroes = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.continue = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_continue_MouseButtonClick = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.allow_cancel
  if not L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2["notification.spaceport_hard_retire"]
    L2_2 = A0_2.notification_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = (...)
    L5_2 = L1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    A0_2.continue = false
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L10_1.on_retire_MouseButtonClick = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  A0_2.continue = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L10_1.on_window_close_pressed = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L11_1
return L10_1
