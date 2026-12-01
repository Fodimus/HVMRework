local L0_226216 = require, "utils.common"
local L0_226216, L1_226217 = L0_226216("utils.common"), "utils.common"
L1_226217 = require
local L1_226217, L2_226218 = L1_226217("client.context"), "client.context"
L2_226218 = require
local L2_226218, L3_226219 = L2_226218("ui.modal_base"), "ui.modal_base"
L3_226219 = require
local L3_226219, L4_226220 = L3_226219("ui.string"), "ui.string"
L4_226220 = require
local L4_226220, L5_226221 = L4_226220("ui.popup"), "ui.popup"
L5_226221 = require
L5_226221 = L5_226221("ui.message_box")
local L6_226222 = L0_226216.class, L2_226218
local L6_226222, L7_226223 = L6_226222(L2_226218), L2_226218
L6_226222.parent_visible = true
L6_226222.name = "bastion_cancel_alert"

function L7_226223(A0_226224, A1_226225)
  L6_226222.baseclass._init(A0_226224)
  local L3_226226 = L6_226222.baseclass._init
  A0_226224.layout = "ui/bastion/cancel_alert.layout"
  A0_226224.data = A1_226225
end

L6_226222._init = L7_226223

function L7_226223(A0_226227)
  L6_226222.baseclass.on_show(A0_226227)
  A0_226227:setup_res_panel()
  local L1_226228, L2_226229 = A0_226227.root.findSkinWidget, A0_226227.root, "Button"
  local L1_226228, L3_226230 = L1_226228(L2_226229, "Button"), "Button"
  L1_226228.visible = false
end

L6_226222.on_show = L7_226223

function L7_226223(A0_226231)
  local L1_226232 = A0_226231.root.findWidget, A0_226231.root, "reward_label"
  L1_226232 = L1_226232(A0_226231.root, "reward_label")
  local L2_226233 = "icon_", A0_226231.data
  L2_226233 = L2_226233 .. A0_226231.data.join_type
  local L3_226234 = TRSTR["tournament_canceled.alert.text_reward"], " "
  local L4_226235 = " ", L3_226219.int_to_string
  local L5_226236 = L3_226219.int_to_string(A0_226231.data.join_cost), TRSTR
  local L3_226234, L6_226237 = L3_226234 .. L4_226235 .. L5_226236 .. TRSTR[L2_226233], TRSTR[L2_226233]
  L1_226232.caption = L3_226234
end

L6_226222.setup_res_panel = L7_226223

function L7_226223(A0_226238)
  local L1_226239, L2_226240, L3_226241 = A0_226238.start_thread, A0_226238, function()
    local L0_226242, L1_226243 = L1_226217.instance.bastion:cancel_request()
    if L0_226242 then
      A0_226238.accept = true
      L1_226217.instance:force_checker("new_mail")
    else
      local L4_226246 = L5_226221.show
      L4_226246({
        text = TRSTR["bastion_canceled.alert.active_now"]
      })
    end
    L4_226246 = A0_226238
    L4_226246 = L4_226246.close
    L4_226246(L4_226246)
    local L3_226245 = L4_226246
  end
  L1_226239(L2_226240, L3_226241)
end

L6_226222.search_cancel = L7_226223

function L7_226223(A0_226247, A1_226248)
  A0_226247:close()
end

L6_226222.on_close_button_MouseButtonClick = L7_226223

function L7_226223(A0_226249, A1_226250)
  local L4_226253 = L4_226220.show
  L4_226253 = L4_226253({
    text = TRSTR["tournament_canceled.applying_command"]
  })
  A0_226249.popup = L4_226253
  L4_226253 = A0_226249.search_cancel
  L4_226253(A0_226249)
  local L3_226252 = A0_226249
end

L6_226222.on_cancel_button_MouseButtonClick = L7_226223

function L7_226223(A0_226254)
  if A0_226254.popup then
    A0_226254.popup:close()
    local L2_226255 = A0_226254.popup.close
  end
end

L6_226222.on_close = L7_226223
return L6_226222
