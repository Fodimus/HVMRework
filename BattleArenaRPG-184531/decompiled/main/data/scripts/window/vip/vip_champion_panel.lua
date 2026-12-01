local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.time"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  A0_2._modal = A1_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/vip_shop/champion_privileges.layout"
  L7_2 = ""
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L9_2 = A2_2
    L8_2 = A2_2.findWidget
    L10_2 = "_Main"
    L8_2 = L8_2(L9_2, L10_2)
  end
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.vip_gui = L4_2
  A0_2._root = A2_2
  A0_2._time = 1
  L4_2 = A0_2._root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "champion_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/vip/champion_back.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L4_2 = L7_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2._root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.popup = L4_2
  L4_2 = A0_2._root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "champion_timer_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_timer_click
    L2_3 = L4_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2._root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "champion_main"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.setup_button_click
  L7_2 = L5_2
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_privilege_wnd
    L2_3 = L5_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A0_2._root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "champion_info"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.setup_button_click
  L8_2 = L6_2
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_privilege_wnd
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "champion_upgrade"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_1.setup_button_click
  L9_2 = L7_2
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_buy_wnd
    L2_3 = L7_2
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = L3_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.champion_privileges
  L9_2 = L8_2
  L8_2 = L8_2.get_level_count
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2._root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "levels_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = {}
  A0_2._items = L10_2
  L10_2 = 0
  L11_2 = 1
  L12_2 = L8_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L14_2 ~= L8_2
    L16_2 = {}
    L17_2 = L2_1.champion_privilege_levels
    L17_2 = L17_2.by_level_sorted
    L17_2 = L17_2[L14_2]
    L16_2.def = L17_2
    if L15_2 then
      L17_2 = "ui/vip_shop/champion_level.layout"
      if L17_2 then
        goto lbl_109
      end
    end
    L17_2 = "ui/vip_shop/champion_level_final.layout"
    ::lbl_109::
    L18_2 = MyGUI
    L18_2 = L18_2.LayoutManager
    L18_2 = L18_2.getInstancePtr
    L18_2 = L18_2()
    L19_2 = L18_2
    L18_2 = L18_2.loadLayout
    L20_2 = L17_2
    L21_2 = ""
    L22_2 = L9_2
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L18_2 = L18_2[1]
    L16_2.star = L18_2
    L18_2 = L16_2.star
    L19_2 = {}
    if L15_2 then
      L20_2 = 0
      if L20_2 then
        goto lbl_128
      end
    end
    L20_2 = 5
    ::lbl_128::
    L20_2 = L10_2 + L20_2
    L21_2 = -2
    L19_2[1] = L20_2
    L19_2[2] = L21_2
    L18_2.position = L19_2
    L18_2 = L16_2.star
    L19_2 = L18_2
    L18_2 = L18_2.findWidget
    L20_2 = "champion_level"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L16_2.def
    L19_2 = L19_2.level
    L18_2.caption = L19_2
    L10_2 = L10_2 + 34
    if L15_2 then
      L19_2 = L9_2
      L18_2 = L9_2.createWidget
      L20_2 = "MultistateWidget"
      L21_2 = "champion_gold_arrow"
      L22_2 = MyGUI
      L22_2 = L22_2.IntCoord
      L23_2 = L10_2
      L24_2 = 10
      L25_2 = 9
      L26_2 = 12
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L23_2 = MyGUI
      L23_2 = L23_2.Align
      L23_2 = L23_2()
      L24_2 = ""
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
      L16_2.arrow = L18_2
      L10_2 = L10_2 + 6
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = A0_2._items
    L20_2 = L16_2
    L18_2(L19_2, L20_2)
  end
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L4_2 = L2_2
  L3_2 = L2_2.get_current_level
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_level_count
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.get_current_upgrade_params
  L7_2 = L1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L3_2 == L4_2 then
    L7_2 = A0_2._root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "champion_title"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["champion_privilege.name"]
    L9_2 = "!"
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
  else
    L7_2 = A0_2._root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "champion_title"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["champion_privilege.wnd_header"]
    L9_2.level = L5_2
    L9_2.gems = L6_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.caption = L8_2
  end
  L7_2 = A0_2._root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "champion_upgrade"
  L7_2 = L7_2(L8_2, L9_2)
  if L3_2 == L4_2 then
    L8_2 = TRSTR
    L8_2 = L8_2["champion_privilege.btn_prolong"]
    L7_2.caption = L8_2
  elseif 0 < L3_2 then
    L8_2 = TRSTR
    L8_2 = L8_2["champion_privilege.btn_upgrade"]
    L7_2.caption = L8_2
  else
    L8_2 = TRSTR
    L8_2 = L8_2["champion_privilege.btn_get"]
    L7_2.caption = L8_2
  end
  L8_2 = ipairs
  L9_2 = A0_2._items
  if not L9_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.def
    L13_2 = L13_2.level
    if L13_2 == L3_2 then
      L13_2 = L12_2.star
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "champion_star"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.multistate = 1
      L13_2 = L12_2.star
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "champion_glow"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L13_2 = L12_2.star
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "champion_level"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L13_2 = L12_2.star
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "champion_level"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = "#ffffff"
      L15_2 = L12_2.def
      L15_2 = L15_2.level
      L14_2 = L14_2 .. L15_2
      L13_2.caption = L14_2
      L13_2 = L12_2.arrow
      if L13_2 then
        L13_2 = L12_2.arrow
        L13_2.multistate = 1
      end
    else
      L13_2 = L12_2.def
      L13_2 = L13_2.level
      if L3_2 > L13_2 then
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_star"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.multistate = 2
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_glow"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.visible = false
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_level"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.visible = false
        L13_2 = L12_2.arrow
        if L13_2 then
          L13_2 = L12_2.arrow
          L13_2.multistate = 1
        end
      else
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_star"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.multistate = 0
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_glow"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.visible = false
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_level"
        L13_2 = L13_2(L14_2, L15_2)
        L13_2.visible = true
        L13_2 = L12_2.star
        L14_2 = L13_2
        L13_2 = L13_2.findWidget
        L15_2 = "champion_level"
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = "#a87e25"
        L15_2 = L12_2.def
        L15_2 = L15_2.level
        L14_2 = L14_2 .. L15_2
        L13_2.caption = L14_2
        L13_2 = L12_2.arrow
        if L13_2 then
          L13_2 = L12_2.arrow
          L13_2.multistate = 0
        end
      end
    end
  end
  L8_2 = L3_1.instance
  L8_2 = L8_2.available
  L9_2 = L8_2
  L8_2 = L8_2.has_champion_privileges_sale
  L10_2 = L1_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "notification"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.visible = L8_2
end

L8_1.refresh = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    L2_2 = A0_2._time
    L2_2 = L2_2 - 1
    A0_2._time = L2_2
    L2_2 = L3_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.champion_privileges
    L3_2 = L3_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L5_2 = L2_2
    L4_2 = L2_2.get_end_at
    L4_2 = L4_2(L5_2)
    L5_2 = L4_2 - L3_2
    L6_2 = A0_2._root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "champion_timer_panel"
    L6_2 = L6_2(L7_2, L8_2)
    if L5_2 < 0 then
      L7_2 = L6_2.visible
      if L7_2 then
        L8_2 = A0_2
        L7_2 = A0_2.refresh
        L7_2(L8_2)
      end
      L6_2.visible = false
    else
      L6_2.visible = true
      L7_2 = A0_2._root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "champion_timer"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L5_1.timediff_tostring
      L9_2 = L5_2
      L8_2 = L8_2(L9_2)
      L7_2.caption = L8_2
    end
  end
end

L8_1.update = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["champion_privilege.timer_hint1"]
  L7_2 = L5_1.timediff_tostring
  L9_2 = L2_2
  L8_2 = L2_2.get_end_at
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 - L3_2
  L7_2 = L7_2(L8_2)
  L5_2.time = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.popup
  L6_2 = L5_2
  L5_2 = L5_2.show_on_widget
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L8_1.on_timer_click = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.vip.champion_info_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L8_1.show_privilege_wnd = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.vip.buy_privilege_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L8_1.show_buy_wnd = L9_1
return L8_1
