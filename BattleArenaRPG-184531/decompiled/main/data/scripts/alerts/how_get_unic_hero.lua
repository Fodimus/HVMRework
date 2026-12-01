local L0_74979 = require, "utils.common"
local L0_74979, L1_74980 = L0_74979("utils.common"), "utils.common"
L1_74980 = require
local L1_74980, L2_74981 = L1_74980("alerts.how_get_legend_hero"), "alerts.how_get_legend_hero"
L2_74981 = require
local L2_74981, L3_74982 = L2_74981("client.context"), "client.context"
L3_74982 = require
local L3_74982, L4_74983 = L3_74982("ui.notification_popup"), "ui.notification_popup"
L4_74983 = require
L4_74983 = L4_74983("ui.hero_cell")
local L5_74984 = L0_74979.class, L1_74980
local L5_74984, L6_74985 = L5_74984(L1_74980), L1_74980
L5_74984.name = "how_get_unic_hero"

function L6_74985(A0_74986, A1_74987)
  local L3_74988 = L5_74984.baseclass._init, A0_74986, A1_74987
  L3_74988(A0_74986, A1_74987)
  local L4_74989 = A0_74986
  A0_74986.layout = "ui/alerts/how_get_unic_hero_window.layout"
end

L5_74984._init = L6_74985

function L6_74985(A0_74990)
  local L1_74991, L2_74992 = A0_74990.root.findWidget, A0_74990.root, "get_info"
  local L1_74991, L3_74993 = L1_74991(L2_74992, "get_info"), "get_info"
  L2_74992 = TRSTR
  L2_74992 = L2_74992["how_get.available_unic_format"]
  L1_74991.caption = L2_74992
end

L5_74984.setup_advices = L6_74985

function L6_74985(A0_74994)
  L5_74984.baseclass.baseclass.baseclass.on_show(A0_74994)
  local L1_74995 = L3_74982, MyGUI
  local L6_75000 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/common/notification_popup.layout", "", A0_74994.root)
  L6_75000 = L6_75000[1]
  L1_74995 = L1_74995(L6_75000)
  A0_74994.notification_popup = L1_74995
  L1_74995 = L2_74981.instance
  L1_74995 = L1_74995.model
  L1_74995 = L1_74995.heroes
  L6_75000 = A0_74994.hero
  L6_75000 = L6_75000.id
  L1_74995 = L1_74995[L6_75000]
  L6_75000 = L1_74995.is_unlocked
  L6_75000 = L6_75000(L1_74995)
  if L6_75000 then
    L6_75000 = L4_74983.fill_layout
    L6_75000(A0_74994.root:findWidget("hero_cell"), L1_74995)
  else
    L6_75000 = L4_74983.fill_reward
    L6_75000(A0_74994.root:findWidget("hero_cell"), A0_74994.hero.id)
  end
  L6_75000 = A0_74994.fill_progress
  L6_75000(A0_74994, L1_74995)
  L6_75000 = A0_74994.setup_stone
  L6_75000(A0_74994)
  L6_75000 = A0_74994.check_wnd_state
  L6_75000(A0_74994)
  L6_75000 = A0_74994._wnd_state
  if not L6_75000 then
    L6_75000 = A0_74994.setup_advices
    L6_75000(A0_74994)
    L6_75000 = A0_74994.fill_actions
    L6_75000(A0_74994)
    L6_75000 = A0_74994.actions
    if L6_75000 then
      L6_75000 = A0_74994.actions
      if 0 < L6_75000 then
        goto lbl_69
      end
    end
    L6_75000 = A0_74994.fill_drop_locked_events
    L6_75000(A0_74994, true)
  end
  ::lbl_69::
  L6_75000 = A0_74994.setup_soulstone_sale
  L6_75000(A0_74994)
  local L3_74997 = A0_74994
end

L5_74984.on_show = L6_74985

function L6_74985(A0_75001, A1_75002)
  A0_75001:fill_actions()
  A0_75001:setup_no_drop_advice(A1_75002)
  local L4_75003 = A0_75001.setup_no_drop_advice
end

L5_74984.fill_drop_locked_events = L6_74985

function L6_74985(A0_75004, A1_75005)
  if A0_75004.actions and A0_75004.actions > 0 then
    return
  end
  local L2_75006 = A0_75004.root.findWidget, A0_75004.root, "no_drop_block"
  L2_75006 = L2_75006(A0_75004.root, "no_drop_block")
  L2_75006.visible = true
  if A1_75005 then
    local L3_75007, L4_75008 = L2_75006.findWidget, L2_75006, "lable"
    local L3_75007, L5_75009 = L3_75007(L4_75008, "lable"), "lable"
    L4_75008 = TRSTR
    L4_75008 = L4_75008["how_to_get_unic_quantum.no_drop"]
    L3_75007.caption = L4_75008
  end
end

L5_74984.setup_no_drop_advice = L6_74985

function L6_74985(A0_75010, A1_75011)
  local L2_75012
  L2_75012 = not A1_75011
  local L3_75013 = A0_75010.root.findWidget, A0_75010.root, "no_drop_block"
  L3_75013 = L3_75013(A0_75010.root, "no_drop_block")
  L3_75013.visible = L2_75012
  L3_75013 = A0_75010.actions
  L3_75013 = L2_75012 or false
  local L4_75014 = A0_75010.root.findWidget, A0_75010.root, "advice_bg"
  L4_75014 = L4_75014(A0_75010.root, "advice_bg")
  if L4_75014.visible ~= L3_75013 then
    L4_75014.visible = L3_75013
    local L10_75020 = L4_75014.height * (L3_75013 and 1 or -1), A0_75010.resize_widget, A0_75010, A0_75010.root:findWidget("client_bg_right")
    A0_75010:resize_widget(A0_75010.root:findWidget("client_bg_right"), L10_75020)
    local L9_75019 = A0_75010.resize_widget
    L9_75019 = A0_75010.center_root
    L9_75019(A0_75010)
  end
  L10_75020 = L5_74984.baseclass
  L10_75020 = L10_75020.setup_soulstone_sale_scroll
  L9_75019 = A0_75010
  L10_75020(L9_75019, A1_75011)
  local L7_75017 = A1_75011
end

L5_74984.setup_soulstone_sale_scroll = L6_74985
return L5_74984
