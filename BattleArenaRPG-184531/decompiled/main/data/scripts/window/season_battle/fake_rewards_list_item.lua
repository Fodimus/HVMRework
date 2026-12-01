local L0_282601 = require, "utils.common"
local L0_282601, L1_282602 = L0_282601("utils.common"), "utils.common"
L1_282602 = require
local L1_282602, L2_282603 = L1_282602("client.context"), "client.context"
L2_282603 = require
local L2_282603, L3_282604 = L2_282603("ui.string"), "ui.string"
L3_282604 = require
local L3_282604, L4_282605 = L3_282604("ui.rewards_fill"), "ui.rewards_fill"
L4_282605 = require
local L4_282605, L5_282606 = L4_282605("ui.utils"), "ui.utils"
L5_282606 = require
L5_282606 = L5_282606("window.season_battle.rewards_list_item")
local L6_282607 = L0_282601.class, L5_282606
local L6_282607, L7_282608 = L6_282607(L5_282606), L5_282606

function L7_282608(A0_282609, A1_282610, A2_282611)
  local L4_282612 = L6_282607.baseclass._init, A0_282609, A1_282610
  local L5_282613 = A0_282609, A1_282610, A2_282611
  L4_282612(L5_282613, A1_282610, A2_282611)
  local L6_282614 = A1_282610
  A0_282609.layout = "ui/season_battle/rewards_list_fake_item.layout"
end

L6_282607._init = L7_282608

function L7_282608(A0_282615, A1_282616)
  local L5_282620 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_282615.layout, "", A1_282616
  local L5_282620, L6_282621 = L5_282620(MyGUI.LayoutManager.getInstancePtr(), A0_282615.layout, "", A1_282616), MyGUI.LayoutManager.getInstancePtr()
  L5_282620 = L5_282620[1]
  A0_282615.widget = L5_282620
  L5_282620 = A0_282615.widget
  L6_282621 = L5_282620
  L5_282620 = L5_282620.findWidget
  L5_282620 = L5_282620(L6_282621, "cell_area")
  L6_282621 = L4_282605.setup_button_click
  local L4_282619 = L5_282620, function()
    local L0_282622, L1_282623 = A0_282615.window.fake_reward_popup.show, A0_282615.window.fake_reward_popup, A0_282615.widget
    local L3_282625 = A0_282615.widget.findWidget, A0_282615.widget, "reward_container"
    local L3_282625, L4_282626 = L3_282625(A0_282615.widget, "reward_container"), A0_282615.widget
    L4_282626 = A0_282615.info
    L0_282622(L1_282623, L3_282625, L4_282626)
  end
  L6_282621(L4_282619, function()
    local L0_282622, L1_282623 = A0_282615.window.fake_reward_popup.show, A0_282615.window.fake_reward_popup, A0_282615.widget
    local L3_282625 = A0_282615.widget.findWidget, A0_282615.widget, "reward_container"
    local L3_282625, L4_282626 = L3_282625(A0_282615.widget, "reward_container"), A0_282615.widget
    L4_282626 = A0_282615.info
    L0_282622(L1_282623, L3_282625, L4_282626)
  end)
  L6_282621 = A0_282615.widget
  return L6_282621
end

L6_282607.createWidget = L7_282608

function L7_282608(A0_282627, A1_282628)
  local L2_282629 = A1_282628.findWidget, A1_282628, "title"
  L2_282629 = L2_282629(A1_282628, "title")
  local L3_282630 = A1_282628.findWidget, A1_282628, "reward_container"
  L3_282630 = L3_282630(A1_282628, "reward_container")
  local L4_282631 = A1_282628.findWidget, A1_282628, "pass"
  L4_282631 = L4_282631(A1_282628, "pass")
  local L5_282632, L6_282633 = A1_282628.findWidget, A1_282628, "reward_descr_lbl"
  L5_282632 = L5_282632(L6_282633, "reward_descr_lbl")
  L6_282633 = L1_282602.instance
  local L7_282634, L8_282635 = L6_282633.model.season_battle_safe:get_progress_target(), L6_282633.model.season_battle_safe
  L8_282635 = L0_282601.format
  local L13_282640 = {
    TRSTR["perks." .. A0_282627.info.name .. ".description"]
  }, TRSTR, "perks." .. A0_282627.info.name .. ".description"
  L13_282640.progress_count = L2_282603.int_to_string(L7_282634)
  L8_282635 = L8_282635(L13_282640)
  L5_282632.caption = L8_282635
  L8_282635 = {}
  L8_282635.template = "medium"
  L13_282640 = A0_282627.info
  L13_282640 = L13_282640.amount
  L13_282640 = L13_282640 or 1
  L8_282635.amount = L13_282640
  L13_282640 = A0_282627.get_pass_image
  L13_282640 = L13_282640(A0_282627, A0_282627.info)
  L4_282631.image = L13_282640
  L13_282640 = TRSTR
  L13_282640 = L13_282640["perks." .. A0_282627.info.name .. ".title"]
  L2_282629.caption = L13_282640
  L13_282640 = L3_282630.destroyAllChilds
  L13_282640(L3_282630)
  L13_282640 = L3_282604.fill_season_reward
  local L10_282637 = L3_282630, A0_282627.info
  local L11_282638 = A0_282627.info, L8_282635
  L13_282640(L10_282637, L11_282638, L8_282635)
  local L12_282639 = L8_282635
end

L6_282607.updateWidget = L7_282608
return L6_282607
