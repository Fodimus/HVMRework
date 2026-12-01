local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.tab_bar"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.guild.guild_random_tab"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.guild.guild_create_tab"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.guild.guild_search_tab"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.guild.guild_advertisement_tab"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "guild_join_modal"
L7_1.need_keyboard = true

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/guild/join_window.layout"
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = "random"
  end
  A0_2.currentTab = L2_2
  L2_2 = {}
  A0_2.tabs = L2_2
  L2_2 = A0_2.tabs
  L3_2 = L3_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.random = L3_2
  L2_2 = A0_2.tabs
  L3_2 = L4_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.create = L3_2
  L2_2 = A0_2.tabs
  L3_2 = L6_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.advertisement = L3_2
  L2_2 = A0_2.tabs
  L3_2 = L5_1
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L2_2.search = L3_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = assert
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L4_2
    L10_2 = "_tab_content"
    L9_2 = L9_2 .. L10_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2, L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    L5_2.root = L6_2
    L6_2 = L5_2.on_show
    L5_2.old_on_show = L6_2
    
    function L6_2()
      local L0_3, L1_3, L2_3
      L0_3 = L5_2
      L1_3 = L0_3
      L0_3 = L0_3.old_on_show
      L2_3 = L5_2.root
      L0_3(L1_3, L2_3)
    end
    
    L5_2.on_show = L6_2
  end
  L1_2 = A0_2.currentTab
  if not L1_2 then
    A0_2.currentTab = "random"
  end
  L1_2 = L2_1
  L2_2 = A0_2
  L3_2 = "tabs_panel"
  L4_2 = A0_2.tabs
  L5_2 = A0_2.currentTab
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2)
  A0_2.tab_bar = L1_2
  L1_2 = A0_2.tab_bar
  L2_2 = L1_2
  L1_2 = L1_2.update_notifications
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2.currentTab = A1_2
  L2_2 = pairs
  L3_2 = A0_2.tabs
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.currentTab
    L7_2 = L6_2 == L7_2
    L8_2 = L6_2.root
    L8_2.visible = L7_2
  end
  L2_2 = A0_2.currentTab
  L2_2 = L2_2.on_show_tab
  if L2_2 then
    L2_2 = A0_2.currentTab
    L3_2 = L2_2
    L2_2 = L2_2.on_show_tab
    L2_2(L3_2)
  end
  L2_2 = true
  return L2_2
end

L7_1.on_tab_change = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.currentTab
  L1_2 = L1_2.on_show_tab
  if L1_2 then
    L1_2 = A0_2.currentTab
    L2_2 = L1_2
    L1_2 = L1_2.on_show_tab
    L1_2(L2_2)
  else
    L1_2 = A0_2.currentTab
    L1_2 = L1_2.on_show
    if L1_2 then
      L1_2 = A0_2.currentTab
      L2_2 = L1_2
      L1_2 = L1_2.on_show
      L1_2(L2_2)
    end
  end
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L7_1.on_close_MouseButtonClick = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = A0_2.tabs
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_window_close
    L6_2(L7_2)
  end
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_close = L8_1
return L7_1
