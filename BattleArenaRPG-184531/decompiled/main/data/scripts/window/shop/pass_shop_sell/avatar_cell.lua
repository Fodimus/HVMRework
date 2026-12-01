local L0_285796 = require, "utils.common"
local L0_285796, L1_285797 = L0_285796("utils.common"), "utils.common"
L1_285797 = require
local L1_285797, L2_285798 = L1_285797("window.shop.pass_shop_sell.item_cell"), "window.shop.pass_shop_sell.item_cell"
L2_285798 = require
local L2_285798, L3_285799 = L2_285798("ui.utils"), "ui.utils"
L3_285799 = require
L3_285799 = L3_285799("client.context")
local L4_285800 = L0_285796.class, L1_285797
local L4_285800, L5_285801 = L4_285800(L1_285797), L1_285797
L4_285800._layout = "avatar_cell"

function L5_285801(A0_285802, A1_285803, A2_285804, A3_285805)
  local L5_285806 = L4_285800.baseclass._init, A0_285802, A1_285803
  local L6_285807 = A0_285802, A1_285803, A2_285804
  local L7_285808 = A1_285803, A2_285804, A3_285805
  L5_285806(L6_285807, L7_285808, A2_285804, A3_285805)
  local L8_285809 = A2_285804
end

L4_285800._init = L5_285801

function L5_285801(A0_285810, A1_285811)
  local L2_285812 = L4_285800.baseclass.baseclass.fill_layout, A0_285810
  local L3_285813 = A0_285810, A1_285811
  L2_285812(L3_285813, A1_285811)
  L2_285812 = A0_285810.layout
  L3_285813 = A0_285810.item
  A0_285810.disable_buy = nil
  A0_285810:level_disable_check(A1_285811)
  local L4_285814 = L3_285813:is_out_of_stock()
  L4_285814 = not A0_285810.disable_buy and not L4_285814
  local L5_285815 = L2_285812.findWidget, L2_285812, "button"
  L5_285815 = L5_285815(L2_285812, "button")
  L5_285815.enabled = L4_285814
  local L6_285816, L7_285817 = A0_285810.fill_cell_name, A0_285810, L4_285814
  L6_285816(L7_285817, L4_285814)
  L6_285816 = "#969696"
  L7_285817 = "#ffffff"
  local L8_285818 = L2_285812.findWidget, L2_285812, "item_container"
  L8_285818 = L8_285818(L2_285812, "item_container")
  local L9_285819 = L8_285818.findWidget, L8_285818, "icon"
  L9_285819 = L9_285819(L8_285818, "icon")
  local L10_285820 = L8_285818.findWidget, L8_285818, "frame"
  L10_285820 = L10_285820(L8_285818, "frame")
  L9_285819.image = L2_285798.get_avatar_image(L3_285813.tag)
  L10_285820.multistate = 1
  if not L4_285814 then
    L9_285819.shader = shaders.grayscaled
    L9_285819.colour = L6_285816
    L10_285820.colour = L6_285816
  else
    L9_285819.shader = nil
    L9_285819.colour = L7_285817
    L10_285820.colour = L7_285817
  end
  L8_285818:setUserString("drop_to", "avatars")
  L8_285818:setUserString("dnt_destroy", "true")
  A0_285810:fill_state_lables(L4_285814)
  A0_285810:check_remains_count(L4_285814)
  if L4_285814 then
    local L11_285821, L12_285822 = A0_285810.fill_price, A0_285810, L2_285812
    local L13_285823 = L2_285812, L3_285813
    L11_285821(L12_285822, L13_285823, L3_285813)
    local L14_285824 = L3_285813
  end
end

L4_285800.fill_layout = L5_285801

function L5_285801(A0_285825, A1_285826)
  local L2_285827, L3_285828 = A0_285825.layout.findWidget, A0_285825.layout, "name"
  local L2_285827, L4_285829 = L2_285827(L3_285828, "name"), "name"
  L3_285828 = TRSTR
  L3_285828 = L3_285828["season_battle.unique_avatar"]
  L2_285827.caption = L3_285828
end

L4_285800.fill_cell_name = L5_285801

function L5_285801(A0_285830, A1_285831)
  A0_285830.disable_buy = nil
  local L2_285832 = A0_285830.item:need_pass()
  if L2_285832 then
    local L7_285837 = L3_285799.instance, A0_285830.window:get_event_model(), A0_285830.window:get_event_model().has_pass, A0_285830.window:get_event_model(), L3_285799.instance:server_time(), L2_285832
    local L8_285838 = A0_285830.window:get_event_model()
    if not A0_285830.window:get_event_model():has_pass(L3_285799.instance:server_time(), L2_285832) then
      A0_285830.disable_buy = "need_pass"
    end
  end
  L7_285837 = A0_285830.disable_buy
  if not L7_285837 then
    L7_285837 = A0_285830.item
    L8_285838 = L7_285837
    L7_285837 = L7_285837.is_out_of_stock
    L7_285837, L8_285838 = L7_285837(L8_285838)
    if L7_285837 then
      A0_285830.disable_buy = L8_285838 or "sold"
    end
  end
end

L4_285800.level_disable_check = L5_285801

function L5_285801(A0_285839)
  if A0_285839.disable_buy and A0_285839.disable_buy == "in_inventory" then
    local L3_285842 = A0_285839.window.show_popup, A0_285839.window, A0_285839.layout, TRSTR
    L3_285842(A0_285839.window, A0_285839.layout, TRSTR["bastion.shop.sold"])
    local L4_285843 = A0_285839.window
    return
  end
  L3_285842 = L4_285800.baseclass
  L3_285842 = L3_285842.check_item_locked
  L4_285843 = A0_285839
  return L3_285842(L4_285843)
end

L4_285800.check_item_locked = L5_285801
return L4_285800
