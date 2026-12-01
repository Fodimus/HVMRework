local L0_82691, L4_82695 = require, "client.context"
L0_82691 = L0_82691(L4_82695)
L4_82695 = require
local L4_82695, L2_82693 = L4_82695("utils.common"), "utils.common"
L2_82693 = require
local L2_82693, L3_82694 = L2_82693("model.defs"), "model.defs"
L3_82694 = L4_82695.class
local L5_82696 = require("client.actions.action_base")
L3_82694 = L3_82694(L5_82696, require("client.actions.action_base"))
L3_82694.place_area = "right_actions"
L3_82694.main_btn_layout = "ui/main/tournament_icon.layout"
L5_82696 = L4_82695.class
local L6_82697 = require("client.actions.action_btn_bastion")
L5_82696 = L5_82696(L6_82697, require("client.actions.action_btn_bastion"))
L3_82694.btn = L5_82696
L3_82694.priority = 1
L3_82694.line = 2

function L5_82696(A0_82698)
  local L2_82699 = L3_82694.baseclass._init, A0_82698, "bastion"
  L2_82699(A0_82698, "bastion")
  local L3_82700 = A0_82698
end

L3_82694._init = L5_82696

function L5_82696(A0_82701)
  local L2_82702, L3_82703 = require("window.bastion.building_controller")(), require("window.bastion.building_controller")():on_bastion_click()
end

L3_82694.on_click = L5_82696

function L5_82696(A0_82704)
  local L1_82705 = L3_82694.baseclass.get, A0_82704
  local L1_82705, L2_82706 = L1_82705(A0_82704), A0_82704
  L2_82706 = L0_82691.instance
  local L3_82707, L4_82708 = L2_82706:server_time(), L2_82706
  L4_82708 = L2_82706.bastion
  local L5_82709 = L2_82706.get_user_profile_data, L2_82706, "last_bastion_season"
  L5_82709 = L5_82709(L2_82706, "last_bastion_season")
  local L6_82710, L7_82711 = L2_82693.get_bastion_season, L2_82693, L3_82707
  local L6_82710, L8_82712 = L6_82710(L7_82711, L3_82707), L3_82707
  L7_82711 = false
  L8_82712 = false
  if L4_82708:is_active() then
    L8_82712 = L4_82708:can_attack((L4_82708:get_active_phase()))
  else
    L7_82711 = L2_82706.model.bastion_road:has_avail_trophy_reward(L3_82707)
  end
  L1_82705.need_notification = L7_82711 or L8_82712 or not L5_82709 or L6_82710 and L5_82709 ~= L6_82710
  local L9_82713, L10_82714 = L4_82708.get_current_season_id, L4_82708, L3_82707
  L9_82713, L10_82714 = L9_82713(L10_82714, L3_82707)
  local L11_82715, L12_82716 = L2_82706.model.bastion.has_pass, L2_82706.model.bastion, L3_82707
  L11_82715 = L11_82715(L12_82716, L3_82707)
  if L11_82715 then
    L12_82716 = "gold"
    if L12_82716 then
      goto lbl_62
    end
  end
  L12_82716 = "common"
  ::lbl_62::
  if L10_82714 ~= "" then
    L10_82714 = "_" .. L10_82714
  end
  local L13_82717 = "bastion/icon_", L12_82716
  local L14_82718 = L12_82716, L10_82714
  local L15_82719 = L10_82714, ".nxi"
  local L13_82717, L16_82720 = L13_82717 .. L14_82718 .. L15_82719 .. ".nxi", ".nxi"
  L1_82705.icon = L13_82717
  return L1_82705
end

L3_82694.get = L5_82696

function L5_82696(A0_82721)
  local L1_82722
  L1_82722 = L0_82691.instance
  local L2_82723 = L1_82722:server_time()
  local L3_82724 = L1_82722.model.bastion:is_unlocked()
  local L4_82725, L5_82726 = L1_82722.model.actions.bastion.season_is_active, L1_82722.model.actions.bastion, L2_82723
  local L4_82725, L6_82727 = L3_82724 and L4_82725(L5_82726, L2_82723), L2_82723
  return L4_82725
end

L3_82694.need_show_btn = L5_82696

function L5_82696(A0_82728, A1_82729)
  local L2_82730 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_82728.main_btn_layout
  L2_82730 = L2_82730(MyGUI.LayoutManager.getInstancePtr(), A0_82728.main_btn_layout, "", A1_82729)
  L2_82730 = L2_82730[1]
  local L3_82731 = L2_82730.findWidget, L2_82730, "image"
  L3_82731 = L3_82731(L2_82730, "image")
  local L4_82732 = A0_82728:get()
  local L5_82733 = L3_82731.eventMouseButtonClick, L3_82731, function()
    A0_82728:on_click()
    local L1_82739 = A0_82728.on_click
  end
  L5_82733(L3_82731, function()
    A0_82728:on_click()
    local L1_82739 = A0_82728.on_click
  end)
  L5_82733 = L3_82694.btn
  L5_82733 = L5_82733(A0_82728, L2_82730)
  local L6_82734, L7_82735 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/main/tournament_icon_status_bubble.layout"
  local L8_82736 = "ui/main/tournament_icon_status_bubble.layout", ""
  L6_82734 = L6_82734(L7_82735, L8_82736, "", A1_82729)
  L6_82734 = L6_82734[1]
  L5_82733._status_bubble = L6_82734
  L7_82735 = L5_82733
  L6_82734 = L5_82733.update
  L8_82736 = L4_82732
  local L9_82737, L10_82738 = L0_82691.instance:server_time()
  L6_82734(L7_82735, L8_82736, L9_82737, L10_82738)
  return L5_82733
end

L3_82694.create_gui_btn = L5_82696
return L3_82694
