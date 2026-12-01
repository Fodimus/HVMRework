local L0_85309, L4_85313 = require, "utils.common"
L0_85309 = L0_85309(L4_85313)
L4_85313 = require
local L4_85313, L2_85311 = L4_85313("client.context"), "client.context"
L2_85311 = require
local L2_85311, L3_85312 = L2_85311("model.defs"), "model.defs"
L3_85312 = L0_85309.class
local L5_85314 = require("client.actions.action_with_btn")
L3_85312 = L3_85312(L5_85314, require("client.actions.action_with_btn"))
L3_85312.main_btn_layout = "ui/main/action_icon.layout"
L3_85312.priority = 0.1

function L5_85314(A0_85315)
  local L2_85316 = L3_85312.baseclass._init, A0_85315, "tree_days_offer"
  L2_85316(A0_85315, "tree_days_offer")
  local L3_85317 = A0_85315
end

L3_85312._init = L5_85314

function L5_85314(A0_85318)
  local L1_85319 = A0_85318:get()
  local L2_85320 = L1_85319.active
  if L1_85319.active then
    L2_85320 = require
    L2_85320 = L2_85320("window.actions.tree_days_offer_window")
    local L3_85321 = L2_85320()
    L3_85321:show()
    local L4_85322, L5_85323 = L3_85321.show, L3_85321
  end
end

L3_85312.on_click = L5_85314

function L5_85314(A0_85324)
  local L1_85325
  L1_85325 = L1_85310.instance
  local L4_85328, L5_85329 = L3_85312.baseclass, nil
  L4_85328 = L4_85328.get
  L5_85329 = A0_85324
  L4_85328 = L4_85328(L5_85329)
  L5_85329 = L1_85325.model
  L5_85329 = L5_85329.actions
  L5_85329 = L5_85329.tree_days_offer
  if not L4_85328.active then
    return L4_85328
  end
  local L6_85330, L7_85331 = L5_85329.daily_reward_available, L5_85329
  L6_85330 = L6_85330(L7_85331, L1_85325:server_time())
  L4_85328.need_notification = L6_85330
  return L4_85328
end

L3_85312.get = L5_85314

function L5_85314(A0_85332)
  local L1_85333, L2_85334 = A0_85332:get(), A0_85332
  L2_85334 = L1_85333.active
  return L2_85334
end

L3_85312.need_show_btn = L5_85314
return L3_85312
