local L0_84360, L4_84364 = require, "client.context"
L0_84360 = L0_84360(L4_84364)
L4_84364 = require
local L4_84364, L2_84362 = L4_84364("utils.common"), "utils.common"
L2_84362 = require
local L2_84362, L3_84363 = L2_84362("model.defs"), "model.defs"
L3_84363 = L4_84364.class
local L5_84365 = require("client.actions.action_with_btn")
L3_84363 = L3_84363(L5_84365, require("client.actions.action_with_btn"))
L3_84363.main_btn_layout = "ui/main/action_icon.layout"
L3_84363.priority = 0.2

function L5_84365(A0_84366)
  local L2_84367 = L3_84363.baseclass._init, A0_84366, "offer_return"
  L2_84367(A0_84366, "offer_return")
  local L3_84368 = A0_84366
end

L3_84363._init = L5_84365

function L5_84365(A0_84369)
  local L1_84370 = A0_84369:get()
  if L1_84370.active and L1_84370.end_at then
  else
    local L2_84371 = L1_84370.active
    if L1_84370.active then
      L2_84371 = require
      L2_84371 = L2_84371("window.offer_return.chest_offer_return")
      local L3_84372 = L2_84371()
      L3_84372:show()
      local L4_84373, L5_84374 = L3_84372.show, L3_84372
    end
  end
end

L3_84363.on_click = L5_84365

function L5_84365(A0_84375)
  local L1_84376, L2_84377 = A0_84375:get(), A0_84375
  L2_84377 = L1_84376.active
  return L2_84377
end

L3_84363.need_show_btn = L5_84365

function L5_84365(A0_84378, A1_84379)
  local L2_84380, L3_84381, L4_84382
  L2_84380 = L0_84360.instance
  L2_84380 = L2_84380.model
  L2_84380 = L2_84380.actions
  L3_84381 = A0_84378._name
  L2_84380 = L2_84380[L3_84381]
  L3_84381 = L2_84362.offer_return_params
  L3_84381 = L3_84381.by_id
  L4_84382 = L2_84380.offer_id
  L3_84381 = L3_84381[L4_84382]
  if L3_84381 then
    L4_84382 = L3_84381.offers
    L4_84382 = L4_84382.by_id
    L4_84382 = L4_84382[1]
    A1_84379:findWidget("bonus_panel").visible = true
    local L5_84383 = A1_84379.findWidget, A1_84379, "x_value"
    L5_84383 = L5_84383(A1_84379, "x_value")
    local L6_84384 = "x", L4_84382.donate
    local L6_84384, L7_84385 = L6_84384 .. L4_84382.donate.sale, L4_84382.donate.sale
    L5_84383.caption = L6_84384
  end
end

L3_84363.additional_gui_setup = L5_84365
return L3_84363
