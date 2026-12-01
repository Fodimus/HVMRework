local L0_75608 = require, "model.defs"
local L0_75608, L1_75609 = L0_75608("model.defs"), "model.defs"
L1_75609 = require
local L1_75609, L2_75610 = L1_75609("utils.common"), "utils.common"
L2_75610 = require
local L2_75610, L3_75611 = L2_75610("ui.modal_base"), "ui.modal_base"
L3_75611 = require
local L3_75611, L4_75612 = L3_75611("ui.item_cell"), "ui.item_cell"
L4_75612 = require
L4_75612 = L4_75612("model.constants")
local L5_75613 = L1_75609.class, L2_75610
local L5_75613, L6_75614 = L5_75613(L2_75610), L2_75610
L5_75613.name = "vk_gift_anonce"

function L6_75614(A0_75615)
  L5_75613.baseclass._init(A0_75615)
  local L2_75616 = L5_75613.baseclass._init
  A0_75615.layout = "ui/alerts/vk_gift_anonce.layout"
end

L5_75613._init = L6_75614

function L6_75614(A0_75617)
  L5_75613.baseclass.on_show(A0_75617)
  local L1_75618 = A0_75617.root.findWidget, A0_75617.root, "text"
  L1_75618 = L1_75618(A0_75617.root, "text")
  L1_75618.caption = TRSTR["vk.register_mail.anonce"]
  local L2_75619 = A0_75617.root.findWidget, A0_75617.root, "item1"
  L2_75619 = L2_75619(A0_75617.root, "item1")
  local L3_75620, L4_75621 = A0_75617.root.findWidget, A0_75617.root, "item2"
  L3_75620 = L3_75620(L4_75621, "item2")
  L4_75621 = L3_75611.resource_cell
  L4_75621(L2_75619, {
    amount = L0_75608.settings.reward_vk_gems,
    resource_name = L4_75612.reward_type._tostring[L4_75612.reward_type.gems]
  })
  L4_75621 = L3_75611.resource_cell
  local L5_75622 = L3_75620, {
    amount = L0_75608.settings.reward_vk_money
  }
  local L8_75625 = {
    amount = L0_75608.settings.reward_vk_money
  }, L4_75612.reward_type._tostring[L4_75612.reward_type.money]
  L8_75625.resource_name = L4_75612.reward_type._tostring[L4_75612.reward_type.money]
  L4_75621(L5_75622, L8_75625)
end

L5_75613.on_show = L6_75614

function L6_75614(A0_75626)
  A0_75626:close()
end

L5_75613.on_ok_MouseButtonClick = L6_75614

function L6_75614(A0_75627)
  L5_75613.baseclass.on_close(A0_75627)
  local L2_75628 = L5_75613.baseclass.on_close
end

L5_75613.on_close = L6_75614
return L5_75613
