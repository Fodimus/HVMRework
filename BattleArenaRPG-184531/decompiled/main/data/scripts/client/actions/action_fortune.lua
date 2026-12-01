local L0_83633, L4_83637 = require, "utils.common"
L0_83633 = L0_83633(L4_83637)
L4_83637 = require
local L4_83637, L2_83635 = L4_83637("model.defs"), "model.defs"
L2_83635 = require
local L2_83635, L3_83636 = L2_83635("client.context"), "client.context"
L3_83636 = L0_83633.class
local L5_83638 = require("client.actions.action_base")
L3_83636 = L3_83636(L5_83638, require("client.actions.action_base"))
L3_83636.place_area = "right_actions"
L3_83636.main_btn_layout = "ui/main/fortune_icon.layout"
L5_83638 = L0_83633.class
local L6_83639 = require("client.actions.action_btn")
L5_83638 = L5_83638(L6_83639, require("client.actions.action_btn"))
L3_83636.btn = L5_83638
L3_83636.priority = 4
L3_83636.line = 1

function L5_83638(A0_83640)
  local L2_83641 = L3_83636.baseclass._init, A0_83640, "fortune_action"
  L2_83641(A0_83640, "fortune_action")
  local L3_83642 = A0_83640
end

L3_83636._init = L5_83638

function L5_83638(A0_83643)
  local L1_83644
  L1_83644 = L2_83635.instance
  local L2_83645 = A0_83643:get()
  if L2_83645.active then
    if L1_83644.model.actions.fortune_action:is_started(L1_83644:server_time()) then
      L3_83636.baseclass.on_action_click(A0_83643)
    end
  elseif L2_83645.last_finished_season then
    local L3_83646, L4_83647 = L1_83644.model.actions.fortune_action:get_my_league(), L1_83644.model.actions.fortune_action
    L4_83647 = require
    L4_83647 = L4_83647("window.actions.fortune.top_tab_prev")
    local L5_83648 = L4_83647, L2_83645.last_finished_season
    L5_83648 = L5_83648(L2_83645.last_finished_season, {league = L3_83646})
    L5_83648:show()
    local L6_83649, L7_83650 = L5_83648.show, L5_83648
  end
end

L3_83636.on_action_click = L5_83638

function L5_83638(A0_83651)
  local L1_83652, L2_83653 = A0_83651:get(), A0_83651
  L2_83653 = L1_83652.active
  if L2_83653 then
    L2_83653 = L2_83635.instance
    local L3_83654, L4_83655 = L2_83653:server_time(), L2_83653
    L4_83655 = L2_83653.model
    L4_83655 = L4_83655.actions
    L4_83655 = L4_83655.fortune_action
    local L5_83656 = L4_83655:is_started(L3_83654)
    if L4_83655:is_started(L3_83654) then
      L5_83656 = require
      L5_83656 = L5_83656("window.actions.fortune.fortune_modal")
      local L6_83657 = L5_83656()
      L6_83657:show()
      local L7_83658, L8_83659 = L6_83657.show, L6_83657
    end
  end
end

L3_83636.on_click = L5_83638

function L5_83638(A0_83660)
  local L3_83663, L4_83664, L8_83668 = L3_83636.baseclass.get, nil, nil
  L4_83664 = A0_83660
  L3_83663 = L3_83663(L4_83664)
  L4_83664 = L3_83663.def
  L4_83664 = L4_83664.id
  L8_83668 = L3_83663.def
  L8_83668 = L8_83668.special_text
  if L4_83664 and L8_83668 and L8_83668 ~= "" then
    L3_83663.override_title = TRSTR["action." .. L8_83668 .. ".title"]
    L3_83663.override_text = TRSTR["action." .. L8_83668 .. ".text"]
  end
  local L6_83666, L7_83667 = L2_83635.instance, L2_83635.instance.model.fortune, L2_83635.instance.model.fortune:get_coins()
  local L9_83669 = L2_83635.instance.model.fortune:get_coins()
  local L10_83670, L11_83671 = L7_83667:get_progress(L6_83666:server_time()), L7_83667.get_need_progress
  L11_83671 = L11_83671(L7_83667, L6_83666:server_time())
  L3_83663.need_notification = L7_83667.rewards.next_reward ~= 0 or L9_83669 >= L1_83634.fortune_settings.roll_price_coins or L10_83670 >= L11_83671
  return L3_83663
end

L3_83636.get = L5_83638

function L5_83638(A0_83672)
  local L1_83673, L2_83674 = A0_83672:get(), A0_83672
  L2_83674 = L1_83673.active
  return L2_83674
end

L3_83636.need_show_btn = L5_83638

function L5_83638(A0_83675, A1_83676)
  local L2_83677 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_83675.main_btn_layout
  L2_83677 = L2_83677(MyGUI.LayoutManager.getInstancePtr(), A0_83675.main_btn_layout, "", A1_83676)
  L2_83677 = L2_83677[1]
  local L3_83678 = L2_83677.findWidget, L2_83677, "image"
  L3_83678 = L3_83678(L2_83677, "image")
  local L4_83679 = A0_83675:get()
  L3_83678:eventMouseButtonClick(function()
    A0_83675:on_click()
    local L1_83686 = A0_83675.on_click
  end)
  local L8_83683 = L3_83678:findSkinWidget("icon"), application.resources:GetDelayedImage("gamedata/art/" .. L4_83679.icon)
  L8_83683.image = application.resources:GetDelayedImage("gamedata/art/" .. L4_83679.icon)
  L8_83683 = L3_83636.btn
  local L6_83681 = A0_83675, L2_83677
  local L8_83683, L7_83682 = L8_83683(L6_83681, L2_83677), L2_83677
  L7_83682 = L8_83683
  L6_83681 = L8_83683.update
  local L9_83684, L10_83685 = L4_83679, L2_83635.instance:server_time()
  L6_83681(L7_83682, L9_83684, L10_83685, L2_83635.instance:server_time())
  return L8_83683
end

L3_83636.create_gui_btn = L5_83638
return L3_83636
