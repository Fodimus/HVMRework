local L0_300709 = require, "utils.common"
local L0_300709, L1_300710 = L0_300709("utils.common"), "utils.common"
L1_300710 = require
local L1_300710, L2_300711 = L1_300710("client.context"), "client.context"
L2_300711 = require
local L2_300711, L3_300712 = L2_300711("ui.modal_base"), "ui.modal_base"
L3_300712 = require
local L3_300712, L4_300713 = L3_300712("ui.string"), "ui.string"
L4_300713 = require
local L4_300713, L5_300714 = L4_300713("ui.popup"), "ui.popup"
L5_300714 = require
L5_300714 = L5_300714("ui.message_box")
local L6_300715 = L0_300709.class, L2_300711
local L6_300715, L7_300716 = L6_300715(L2_300711), L2_300711
L6_300715.parent_visible = true
L6_300715.name = "tournament_cancel_alert"

function L7_300716(A0_300717, A1_300718, A2_300719)
  L6_300715.baseclass._init(A0_300717)
  local L4_300720 = L6_300715.baseclass._init
  A0_300717.layout = "ui/tournament/tournament_cancel_alert.layout"
  A0_300717.data = A1_300718
  A0_300717.type_to_currency = A2_300719
end

L6_300715._init = L7_300716

function L7_300716(A0_300721)
  L6_300715.baseclass.on_show(A0_300721)
  A0_300721:setup_res_panel()
  local L1_300722, L2_300723 = A0_300721.root.findSkinWidget, A0_300721.root, "Button"
  local L1_300722, L3_300724 = L1_300722(L2_300723, "Button"), "Button"
  L1_300722.visible = false
end

L6_300715.on_show = L7_300716

function L7_300716(A0_300725)
  local L1_300726 = A0_300725.root.findWidget, A0_300725.root, "reward_label"
  L1_300726 = L1_300726(A0_300725.root, "reward_label")
  local L2_300727 = "icon_", A0_300725.type_to_currency
  L2_300727 = L2_300727 .. A0_300725.type_to_currency[A0_300725.data.type]
  local L3_300728 = TRSTR["tournament_canceled.alert.text_reward"], " "
  local L4_300729 = " ", L3_300712.int_to_string
  local L5_300730 = L3_300712.int_to_string(A0_300725.data.join_cost), TRSTR
  local L3_300728, L6_300731 = L3_300728 .. L4_300729 .. L5_300730 .. TRSTR[L2_300727], TRSTR[L2_300727]
  L1_300726.caption = L3_300728
end

L6_300715.setup_res_panel = L7_300716

function L7_300716(A0_300732)
  local L1_300733, L2_300734, L3_300735 = A0_300732.start_thread, A0_300732, function()
    local L0_300736, L1_300737 = L1_300710.instance.tournament:cancel_request()
    if L0_300736 then
      L1_300710.instance:force_checker("new_mail")
      A0_300732.accept = true
      L1_300710.instance.tournament:send_cancel_stat()
    else
      local L4_300740 = L5_300714.show
      L4_300740({
        text = TRSTR["tournament_canceled.alert.active_now"]
      })
    end
    L4_300740 = A0_300732
    L4_300740 = L4_300740.close
    L4_300740(L4_300740)
    local L3_300739 = L4_300740
  end
  L1_300733(L2_300734, L3_300735)
end

L6_300715.tournament_cancel = L7_300716

function L7_300716(A0_300741, A1_300742)
  A0_300741:close()
end

L6_300715.on_close_button_MouseButtonClick = L7_300716

function L7_300716(A0_300743, A1_300744)
  local L4_300747 = L4_300713.show
  L4_300747 = L4_300747({
    text = TRSTR["tournament_canceled.applying_command"]
  })
  A0_300743.popup = L4_300747
  L4_300747 = A0_300743.tournament_cancel
  L4_300747(A0_300743)
  local L3_300746 = A0_300743
end

L6_300715.on_cancel_button_MouseButtonClick = L7_300716

function L7_300716(A0_300748)
  if A0_300748.popup then
    A0_300748.popup:close()
    local L2_300749 = A0_300748.popup.close
  end
end

L6_300715.on_close = L7_300716
return L6_300715
