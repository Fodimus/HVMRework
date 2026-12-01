local L0_84594, L2_84596 = require, "utils.common"
L0_84594 = L0_84594(L2_84596)
L2_84596 = L0_84594.class
local L3_84597 = require("client.actions.action_with_btn")
L2_84596 = L2_84596(L3_84597, require("client.actions.action_with_btn"))
L2_84596.main_btn_layout = "ui/main/action_icon.layout"
L2_84596.priority = 5

function L3_84597(A0_84598)
  local L2_84599 = L1_84595.baseclass._init, A0_84598, "relic_sale"
  L2_84599(A0_84598, "relic_sale")
  local L3_84600 = A0_84598
end

L2_84596._init = L3_84597

function L3_84597(A0_84601)
  local L3_84604 = L1_84595.baseclass.get
  local L3_84604, L2_84603 = L3_84604(A0_84601), A0_84601
  L2_84603 = L3_84604.def
  L2_84603 = L2_84603.postfix
  L3_84604.override_title = TRSTR["relic_sale.title_" .. L2_84603]
  local L4_84605 = TRSTR, "relic_sale.descr_", L2_84603
  local L5_84606 = "relic_sale.descr_" .. L2_84603
  L4_84605 = L4_84605[L5_84606]
  L3_84604.override_text = L4_84605
  return L3_84604
end

L2_84596.get = L3_84597

function L3_84597(A0_84607)
  local L1_84608 = A0_84607:get()
  if L1_84608.active then
    local L2_84609 = require("window.actions.relic_sale.modal")()
    L2_84609:show()
    local L3_84610, L4_84611 = L2_84609.show, L2_84609
  end
end

L2_84596.on_click = L3_84597

function L3_84597(A0_84612)
  local L1_84613, L2_84614 = A0_84612:get(), A0_84612
  L2_84614 = L1_84613.active
  return L2_84614
end

L2_84596.need_show_btn = L3_84597
return L2_84596
