local L0_286990 = require, "utils.common"
local L0_286990, L1_286991 = L0_286990("utils.common"), "utils.common"
L1_286991 = require
local L1_286991, L2_286992 = L1_286991("window.chest.chest_info_base_modal"), "window.chest.chest_info_base_modal"
L2_286992 = require
local L2_286992, L3_286993 = L2_286992("client.context"), "client.context"
L3_286993 = require
local L3_286993, L4_286994 = L3_286993("client.utils"), "client.utils"
L4_286994 = require
local L4_286994, L5_286995 = L4_286994("model.constants"), "model.constants"
L5_286995 = require
local L5_286995, L6_286996 = L5_286995("model.defs"), "model.defs"
L6_286996 = require
local L6_286996, L7_286997 = L6_286996("utils.animation"), "utils.animation"
L7_286997 = require
local L7_286997, L8_286998 = L7_286997("ui.message_box"), "ui.message_box"
L8_286998 = require
local L8_286998, L9_286999 = L8_286998("ui.item_cell"), "ui.item_cell"
L9_286999 = require
local L9_286999, L10_287000 = L9_286999("ui.string"), "ui.string"
L10_287000 = require
L10_287000 = L10_287000("ui.actions")
local L11_287001 = L0_286990.class, L1_286991
local L11_287001, L12_287002 = L11_287001(L1_286991), L1_286991
L11_287001.name = "shop_chest_info_modal"

function L12_287002(A0_287003, A1_287004, A2_287005)
  A0_287003.def = assert(A1_287004)
  local L3_287006 = L11_287001.baseclass._init, A0_287003
  L3_287006(A0_287003, A1_287004)
  A0_287003.layout = "ui/chest_info/window.layout"
  L3_287006 = L2_286992.instance
  local L4_287007 = L3_287006:server_time()
  A0_287003.action = "buy"
  A0_287003.price = A2_287005:get_price()
  A0_287003.currency = assert(A2_287005:get_currency())
  local L5_287008, L6_287009 = L2_286992.instance.model.user.pvp_arena.get_current_league_level, L2_286992.instance.model.user.pvp_arena, L4_287007
  local L5_287008, L6_287009, L7_287010 = L5_287008(L6_287009, L4_287007)
  A0_287003.level = L6_287009
  A0_287003.league = L5_287008
  A0_287003.time = 0
end

L11_287001._init = L12_287002

function L12_287002(A0_287011)
  local L1_287012, L2_287013 = A0_287011.root.findWidget, A0_287011.root, "lost_time"
  local L1_287012, L3_287014 = L1_287012(L2_287013, "lost_time"), "lost_time"
  L2_287013 = L2_286992.instance
  L2_287013 = L2_287013.model
  L2_287013 = L2_287013.user
  L2_287013 = L2_287013.resources
  L3_287014 = L4_286994.currency
  L3_287014 = L3_287014._tostring
  local L3_287014, L4_287015 = L3_287014[A0_287011.currency], A0_287011.currency
  L2_287013 = L2_287013[L3_287014]
  L3_287014 = A0_287011.price
  if L2_287013 < L3_287014 then
    L3_287014 = L3_286993.colors
    L3_287014 = L3_287014.insufficient
    if L3_287014 then
      goto lbl_22
    end
  end
  L3_287014 = ""
  ::lbl_22::
  L4_287015 = L0_286990.format
  local L6_287017 = {L11_287022}, TRSTR["chest_info.purchase_format"], L3_287014
  L6_287017.cost = L3_287014 .. L9_286999.int_to_string(A0_287011.price)
  local L11_287022 = TRSTR["chest_info.purchase_format"], "#ffffff", TRSTR, "icon_", L4_286994.currency._tostring[A0_287011.currency]
  L6_287017.resource = "#ffffff" .. TRSTR["icon_" .. L4_286994.currency._tostring[A0_287011.currency]]
  L4_287015 = L4_287015(L6_287017)
  L1_287012.caption = L4_287015
end

L11_287001.setup_window = L12_287002

function L12_287002(A0_287023, A1_287024)
  local L3_287025 = L11_287001.baseclass.update, A0_287023, A1_287024
  L3_287025(A0_287023, A1_287024)
  local L4_287026 = A0_287023
end

L11_287001.update = L12_287002

function L12_287002(A0_287027)
  local L1_287028, L2_287029, L3_287030, L4_287031
  L1_287028 = A0_287027.price
  L2_287029 = A0_287027.currency
  L3_287030 = L2_286992.instance
  L4_287031 = L4_286994.currency
  L4_287031 = L4_287031._tostring
  L4_287031 = L4_287031[L2_287029]
  if L1_287028 > L3_287030.model.user.resources[L4_287031] then
    L10_287000["need_more_" .. L4_287031]({cost = L1_287028})
    return
  end
  local L5_287032 = L11_287001.baseclass.on_accept_MouseButtonClick, A0_287027
  L5_287032(A0_287027)
  local L6_287033 = A0_287027
end

L11_287001.on_accept_MouseButtonClick = L12_287002
return L11_287001
