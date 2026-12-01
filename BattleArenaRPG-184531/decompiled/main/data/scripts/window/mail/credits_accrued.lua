local L0_268728 = require, "utils.common"
local L0_268728, L1_268729 = L0_268728("utils.common"), "utils.common"
L1_268729 = require
local L1_268729, L2_268730 = L1_268729("ui.modal_base"), "ui.modal_base"
L2_268730 = require
local L2_268730, L3_268731 = L2_268730("client.context"), "client.context"
L3_268731 = require
local L3_268731, L4_268732 = L3_268731("ui.utils"), "ui.utils"
L4_268732 = require
local L4_268732, L5_268733 = L4_268732("model.commands"), "model.commands"
L5_268733 = require
L5_268733 = L5_268733("ui.string")
local L6_268734 = L0_268728.class, L1_268729
local L6_268734, L7_268735 = L6_268734(L1_268729), L1_268729
L6_268734.name = "credits_accrued_modal"
L6_268734.parent_visible = true

function L7_268735(A0_268736, A1_268737)
  L6_268734.baseclass._init(A0_268736)
  local L3_268738 = L6_268734.baseclass._init
  A0_268736.layout = "ui/mail_events/credits_accrued.layout"
  L3_268738 = A1_268737.credits
  A0_268736._credits = L3_268738
  L3_268738 = A1_268737.mail_id
  A0_268736._mail_id = L3_268738
end

L6_268734._init = L7_268735

function L7_268735(A0_268739)
  L6_268734.baseclass.on_show(A0_268739)
  local L1_268740 = A0_268739.root.findWidget, A0_268739.root, "balance"
  L1_268740 = L1_268740(A0_268739.root, "balance")
  local L6_268745 = TRSTR["iap.credits.accrued"] .. " " .. L5_268733.int_to_string(A0_268739._credits or 0) .. " " .. TRSTR.icon_credits
  L1_268740.caption = L6_268745
  L6_268745 = L3_268731.setup_button_click
  local L4_268743 = A0_268739.root.findWidget, A0_268739.root, "btn_ok"
  local L4_268743, L5_268744 = L4_268743(A0_268739.root, "btn_ok"), A0_268739.root
  
  function L5_268744()
    A0_268739:close()
    local L1_268746 = A0_268739.close
  end
  
  L6_268745(L4_268743, L5_268744)
end

L6_268734.on_show = L7_268735

function L7_268735(A0_268747)
  if A0_268747._mail_id then
    local L1_268748 = L4_268732.remove_mail({
      mail_id = A0_268747._mail_id
    }), L2_268730.instance
    local L3_268750 = L2_268730.instance.execute, L2_268730.instance, L1_268748
    L3_268750(L2_268730.instance, L1_268748)
    local L4_268751 = L2_268730.instance
  end
  L1_268748 = require
  L3_268750 = "client.iap_credits_platform"
  L1_268748 = L1_268748(L3_268750)
  L3_268750 = L1_268748.restore_payments
  L3_268750()
end

L6_268734.on_close = L7_268735
return L6_268734
