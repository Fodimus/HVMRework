local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_info_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "titans_chest_info_modal"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = assert
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.def = L2_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = L5_1.chest_types
  L4_2 = L4_2.by_type
  L5_2 = A1_2.chest_type_name
  L4_2 = L4_2[L5_2]
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/chest_info/window.layout"
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.titans_dock_chests
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L6_2 = L4_2
  L5_2 = L4_2.free_available
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = "open"
    if L5_2 then
      goto lbl_30
    end
  end
  L5_2 = "buy"
  ::lbl_30::
  A0_2.action = L5_2
  L5_2 = L2_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.league = L5_2
  L5_2 = L5_1.pvp_arena_leagues
  L5_2 = L5_2.by_id
  L6_2 = A0_2.league
  L5_2 = L5_2[L6_2]
  if L5_2 then
    L6_2 = L5_2.chest_level
    if L6_2 then
      goto lbl_48
    end
  end
  L6_2 = 1
  ::lbl_48::
  A0_2.level = L6_2
  L6_2 = A0_2.level
  if L6_2 < 1 then
    A0_2.level = 1
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_base_currency
  L6_2 = L6_2(L7_2)
  A0_2.currency = L6_2
  L6_2 = A0_2.action
  if L6_2 == "buy" then
    L7_2 = L4_2
    L6_2 = L4_2.get_price_by_currency
    L8_2 = L3_2
    L9_2 = A0_2.level
    L10_2 = A0_2.currency
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    A0_2.price = L6_2
    A0_2.time = 0
  end
  A0_2.chest_model = L4_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "accept"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L7_1.change_button_skin
  L3_2 = L1_2
  L4_2 = "nx_common_gray_green_button"
  L2_2(L3_2, L4_2)
end

L8_1.init_gui = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "lost_time"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "accept"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.action
  if L3_2 == "buy" then
    L3_2 = nil
    L4_2 = nil
    L5_2 = A0_2.currency
    L6_2 = L4_1.currency
    L6_2 = L6_2.none
    if L5_2 == L6_2 then
      L5_2 = A0_2.chest_model
      L6_2 = L5_2
      L5_2 = L5_2.get_chest_stat
      L7_2 = "advanced"
      L5_2 = L5_2(L6_2, L7_2)
      L3_2 = L5_2
      L5_2 = A0_2.price
      L5_2 = L3_2 >= L5_2
      L2_2.stateSelected = L5_2
      L5_2 = A0_2.price
      if L3_2 < L5_2 then
        L5_2 = L3_1.colors
        L5_2 = L5_2.insufficient
        if L5_2 then
          goto lbl_37
        end
      end
      L5_2 = ""
      ::lbl_37::
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["dungeon.chest_open.price"]
      L9_2 = L5_2
      L10_2 = A0_2.price
      L9_2 = L9_2 .. L10_2
      L7_2.price = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L1_2.caption = L6_2
      L6_2 = A0_2._advanced_icon
      if not L6_2 then
        L6_2 = A0_2.root
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = "price_item"
        L6_2 = L6_2(L7_2, L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.createWidget
        L9_2 = "ImageWidget"
        L10_2 = "ng_common_image_keep_aspect"
        L11_2 = MyGUI
        L11_2 = L11_2.IntCoord
        L12_2 = 0
        L13_2 = 3
        L14_2 = 18
        L15_2 = 18
        L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L12_2 = MyGUI
        L12_2 = L12_2.Align
        L12_2 = L12_2()
        L13_2 = ""
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
        A0_2._advanced_icon = L7_2
        L7_2 = A0_2._advanced_icon
        L8_2 = images
        L8_2 = L8_2.icons
        L8_2 = L8_2.icon_chest_titans_advanced
        L7_2.image = L8_2
        L7_2 = L7_1.center_widgets_in_container_h
        L8_2 = L6_2
        L9_2 = {}
        L10_2 = L1_2
        L11_2 = A0_2._advanced_icon
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L10_2 = 2
        L7_2(L8_2, L9_2, L10_2)
      end
    else
      L5_2 = L2_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L6_2 = L5_2
      L5_2 = L5_2.get_resource
      L7_2 = A0_2.currency
      L5_2 = L5_2(L6_2, L7_2)
      L3_2 = L5_2
      L5_2 = "#ffffff"
      L6_2 = TRSTR
      L7_2 = "icon_"
      L8_2 = L4_1.currency
      L8_2 = L8_2._tostring
      L9_2 = A0_2.currency
      L8_2 = L8_2[L9_2]
      L7_2 = L7_2 .. L8_2
      L6_2 = L6_2[L7_2]
      L4_2 = L5_2 .. L6_2
      L5_2 = A0_2.price
      L5_2 = L3_2 >= L5_2
      L2_2.stateSelected = L5_2
      L5_2 = A0_2.price
      if L3_2 < L5_2 then
        L5_2 = L3_1.colors
        L5_2 = L5_2.insufficient
        if L5_2 then
          goto lbl_116
        end
      end
      L5_2 = ""
      ::lbl_116::
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["chest_info.purchase_format"]
      L9_2 = L5_2
      L10_2 = L6_1.int_to_string
      L11_2 = A0_2.price
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L7_2.cost = L9_2
      L7_2.resource = L4_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L1_2.caption = L6_2
    end
  else
    L3_2 = A0_2.action
    if L3_2 == "open" then
      L2_2.stateSelected = true
      L3_2 = TRSTR
      L3_2 = L3_2["chest_info.available"]
      L1_2.caption = L3_2
    end
  end
end

L8_1.setup_window = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L2_2 = ""
    L3_2 = A0_2.currency
    L4_2 = L4_1.currency
    L4_2 = L4_2.none
    if L3_2 == L4_2 then
      L3_2 = TRSTR
      L2_2 = L3_2.need_more_titans_advanced_open
    else
      L3_2 = L4_1.currency
      L3_2 = L3_2._tostring
      L4_2 = A0_2.currency
      L3_2 = L3_2[L4_2]
      L4_2 = TRSTR
      L5_2 = "actions.need_more_"
      L6_2 = L3_2
      L5_2 = L5_2 .. L6_2
      L2_2 = L4_2[L5_2]
    end
    L4_2 = A0_2
    L3_2 = A0_2.show_baloon_popup
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
end

L8_1.on_accept_MouseButtonPressed = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  if not L2_2 then
    return
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.chest_model
    L4_2 = L3_2
    L3_2 = L3_2.free_available
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      A0_2.action = "open"
      A0_2.time = nil
      L4_2 = A0_2
      L3_2 = A0_2.setup_window
      L3_2(L4_2)
    end
  end
end

L8_1.update = L9_1
return L8_1
