local L0_180614, L7_180621 = require, "utils.common"
L0_180614 = L0_180614(L7_180621)
L7_180621 = require
local L7_180621, L2_180616 = L7_180621("ui.scene_notification_popup"), "ui.scene_notification_popup"
L2_180616 = require
local L2_180616, L3_180617 = L2_180616("model.constants"), "model.constants"
L3_180617 = require
local L3_180617, L4_180618 = L3_180617("client.context"), "client.context"
L4_180618 = require
local L4_180618, L5_180619 = L4_180618("ui.message_box"), "ui.message_box"
L5_180619 = require
L5_180619 = L5_180619("model.defs")
local L6_180620 = L0_180614.class()

function L6_180620._init(A0_180622, A1_180623)
  A0_180622._widget = A1_180623
  local L4_180626 = L1_180615, MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/guild_popup.layout"
  local L5_180627 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/common/guild_popup.layout", ""
  local L6_180628 = MyGUI.LayoutManager.getInstancePtr(), "ui/common/guild_popup.layout", "", A0_180622._widget
  local L5_180627, L7_180629 = L5_180627(L6_180628, "ui/common/guild_popup.layout", "", A0_180622._widget), "ui/common/guild_popup.layout"
  L5_180627 = L5_180627[1]
  L4_180626 = L4_180626(L5_180627)
  A0_180622._popup = L4_180626
  L4_180626 = A0_180622._popup
  L5_180627 = L5_180619.settings
  L5_180627 = L5_180627.scene_popup_show_timer
  L4_180626.duration = L5_180627
  L4_180626 = A0_180622._popup
  L4_180626 = L4_180626.widget
  L5_180627 = L4_180626
  L4_180626 = L4_180626.eventMouseButtonClick
  
  function L6_180628()
    A0_180622:on_click()
    local L1_180630 = A0_180622.on_click
  end
  
  L4_180626(L5_180627, L6_180628)
  L4_180626 = L3_180617.instance
  L4_180626 = L4_180626.chat_popup
  A0_180622.guild_controller = L4_180626
  L4_180626 = L3_180617.instance
  L4_180626 = L4_180626.tournament
  L5_180627 = L4_180626
  L4_180626 = L4_180626.get_popup_controller
  L4_180626 = L4_180626(L5_180627)
  A0_180622.tournament_controller = L4_180626
end

function L6_180620.on_click(A0_180631)
  local L1_180632
  L1_180632 = nil
  if A0_180631.mechanics then
    L1_180632 = A0_180631.mechanics .. "_controller"
  end
  A0_180631._popup:hide()
  if L1_180632 and A0_180631[L1_180632] then
    local L2_180633, L3_180634 = A0_180631[L1_180632].on_click_action, A0_180631[L1_180632], A0_180631.type
    L2_180633(L3_180634, A0_180631.type)
    local L4_180635 = A0_180631.type
  end
end

function L6_180620.destroy(A0_180636)
  A0_180636._popup:close()
  local L2_180637 = A0_180636._popup.close
end

function L6_180620.setup_size(A0_180638, A1_180639)
  local L2_180640, L9_180647, L10_180648 = A0_180638.getUserString, A0_180638, "OriginSize"
  L2_180640 = L2_180640(L9_180647, L10_180648)
  if L2_180640 then
    L2_180640 = {L9_180647, L10_180648}
    L9_180647 = MyGUI
    L9_180647 = L9_180647.IntSize
    L9_180647 = L9_180647.parse
    L10_180648 = A0_180638.getUserString
    L10_180648 = L10_180648(A0_180638, "OriginSize")
    L9_180647 = L9_180647(L10_180648, L10_180648(A0_180638, "OriginSize"))
    L9_180647 = L9_180647.width
    L10_180648 = MyGUI
    L10_180648 = L10_180648.IntSize
    L10_180648 = L10_180648.parse
    L10_180648 = L10_180648(A0_180638:getUserString("OriginSize"))
    L10_180648 = L10_180648.height
    A0_180638.size = L2_180640
  end
  L2_180640 = MyGUI
  L2_180640 = L2_180640.IntSize
  L2_180640 = L2_180640.parse
  L10_180648 = A0_180638
  L9_180647 = A0_180638.getUserString
  L9_180647, L10_180648 = L9_180647(L10_180648, "MaxSize")
  L2_180640 = L2_180640(L9_180647, L10_180648, L9_180647(L10_180648, "MaxSize"))
  L2_180640 = L2_180640.height
  L10_180648 = A0_180638
  L9_180647 = A0_180638.findWidget
  L9_180647 = L9_180647(L10_180648, "name")
  L9_180647 = L9_180647.size
  L9_180647 = L9_180647.height
  L10_180648 = A0_180638.findWidget
  local L5_180643 = A0_180638, "content"
  L10_180648 = L10_180648(L5_180643, "content")
  L10_180648 = L10_180648.position
  L10_180648 = L10_180648.top
  L5_180643 = A0_180638.size
  L5_180643 = L5_180643.height
  local L6_180644, L7_180645 = A0_180638.findWidget, A0_180638, "description"
  local L6_180644, L8_180646 = L6_180644(L7_180645, "description"), "description"
  L6_180644.caption = A1_180639
  L7_180645 = L6_180644.textSize
  L7_180645 = L7_180645.height
  while true do
    L8_180646 = L5_180643 - L10_180648
    L8_180646 = L8_180646 - L9_180647
    if not (L7_180645 > L8_180646 and L2_180640 >= L5_180643) then
      break
    end
    L5_180643 = L5_180643 + 10
  end
  L8_180646 = {
    A0_180638.size.width,
    L5_180643
  }
  A0_180638.size = L8_180646
end

function L6_180620.show(A0_180649, A1_180650)
  A0_180649.mechanics = A1_180650.mechanics
  A0_180649.type = A1_180650.type
  log.info("[scene-popup]", "show")
  local L2_180651, L3_180652 = A0_180649._popup.findWidget, A0_180649._popup, "guild_popup"
  L2_180651 = L2_180651(L3_180652, "guild_popup")
  L3_180652 = {
    (application.size.width - L2_180651.width) / 2,
    0
  }
  A0_180649.setup_size(L2_180651, A1_180650.description_text)
  local L4_180653, L5_180654 = A0_180649._popup.show, A0_180649._popup, L3_180652
  local L6_180655 = L3_180652, {
    description = A1_180650.description_text,
    name = A1_180650.name
  }
  local L8_180657 = {
    description = A1_180650.description_text,
    name = A1_180650.name
  }
  L4_180653(L5_180654, L6_180655, L8_180657)
  L4_180653 = true
  return L4_180653
end

function L6_180620.recheck(A0_180658)
  A0_180658.guild_controller:recheck()
  A0_180658.tournament_controller:recheck()
  local L2_180659 = A0_180658.tournament_controller.recheck
end

function L6_180620.hide(A0_180660)
  A0_180660._popup:hide()
  local L2_180661 = A0_180660._popup.hide
end

function L6_180620.close(A0_180662)
  A0_180662:destroy()
end

function L6_180620.extend(A0_180663, A1_180664)
  local L2_180665 = assert, A0_180663
  L2_180665(A0_180663)
  L2_180665 = assert
  L2_180665(A1_180664)
  local L3_180666 = A1_180664
  
  function L2_180665(A0_180667, ...)
    A1_180664.present(A0_180667, ...)
    A0_180667.scene_popup = require("scenes.scene_popup")(A0_180667.gui)
    A0_180667.scene_popup:recheck()
    local L1_180668, L2_180669 = A0_180667.scene_popup.recheck, A0_180667.scene_popup
  end
  
  A0_180663.present = L2_180665
  
  function L2_180665(A0_180670)
    if A1_180664.discard then
      A1_180664.discard(A0_180670)
    elseif A1_180664.baseclass.discard then
      A1_180664.baseclass.discard(A0_180670)
    end
    if A0_180670.scene_popup then
      A0_180670.scene_popup:close()
      local L1_180671, L2_180672 = A0_180670.scene_popup.close, A0_180670.scene_popup
      A0_180670.scene_popup = nil
    end
  end
  
  A0_180663.discard = L2_180665
  
  function L2_180665(A0_180673)
    if A1_180664.on_modals_changed then
      A1_180664.on_modals_changed(A0_180673)
    elseif A1_180664.baseclass.on_modals_changed then
      A1_180664.baseclass.on_modals_changed(A0_180673)
    end
    if A0_180673.scene_popup then
      A0_180673.scene_popup:recheck()
      local L1_180674, L2_180675 = A0_180673.scene_popup.recheck, A0_180673.scene_popup
    end
  end
  
  A0_180663.on_modals_changed = L2_180665
  
  function L2_180665(A0_180676, ...)
    A1_180664.update(A0_180663, ...)
    A0_180663.scene_popup._popup:update()
    local L1_180677, L2_180678 = A0_180663.scene_popup._popup.update, A0_180663.scene_popup._popup
  end
  
  A0_180663.update = L2_180665
end

return L6_180620
