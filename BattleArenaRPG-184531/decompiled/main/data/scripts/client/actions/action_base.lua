local L0_82664, L5_82669 = require, "client.actions.special_actions_goto"
L0_82664 = L0_82664(L5_82669)
L5_82669 = require
local L5_82669, L2_82666 = L5_82669("client.context"), "client.context"
L2_82666 = require
local L2_82666, L3_82667 = L2_82666("utils.common"), "utils.common"
L3_82667 = require
L3_82667 = L3_82667("model.defs")
local L4_82668 = L2_82666.class()

function L4_82668._init(A0_82670, A1_82671)
  A0_82670._name = A1_82671
end

function L4_82668.on_click(A0_82672)
end

function L4_82668.on_action_click(A0_82673, A1_82674, A2_82675)
  local L5_82676 = A0_82673.on_click, A0_82673, A1_82674, A2_82675
  L5_82676(A0_82673, A1_82674, A2_82675)
  local L6_82677 = A0_82673
end

function L4_82668.get(A0_82678)
  local L1_82679
  L1_82679 = L1_82665.instance
  L1_82679 = L1_82679.model
  L1_82679 = L1_82679.actions
  L1_82679 = L1_82679.get
  L1_82679 = L1_82679(L1_82679, A0_82678._name, L1_82665.instance:server_time())
  if not L1_82679 or not L1_82679.def then
    local L2_82680 = log.error, "invalid action"
    L2_82680("invalid action", A0_82678._name)
    return L1_82679
  end
  L2_82680 = L1_82679.def
  L2_82680 = L2_82680.icon
  L1_82679.icon = L2_82680
  L2_82680 = L1_82679.sale_def
  if L2_82680 then
    L2_82680 = L1_82679.sale_def
    L2_82680 = L2_82680.item_id
    if L2_82680 and 0 < L2_82680 then
      local L3_82681 = L1_82665.instance:server_time()
      local L4_82682 = L3_82667.get_hero_with_stone, L3_82667, L2_82680
      L4_82682 = L4_82682(L3_82667, L2_82680)
      local L5_82683 = L3_82667.get_unit_icon, L3_82667, L4_82682.id
      L5_82683 = L5_82683(L3_82667, L4_82682.id, L3_82681)
      local L6_82684 = "avatar/", L5_82683
      local L7_82685 = L5_82683, ".jpg"
      local L6_82684, L8_82686 = L6_82684 .. L7_82685 .. ".jpg", ".jpg"
      L1_82679.icon = L6_82684
    end
  end
  return L1_82679
end

function L4_82668.get_def(A0_82687)
  local L1_82688, L2_82689
  L1_82688 = L3_82667.actions
  L1_82688 = L1_82688.by_name
  L2_82689 = A0_82687._name
  L1_82688 = L1_82688[L2_82689]
  return L1_82688
end

function L4_82668.need_show_btn(A0_82690)
  return false
end

return L4_82668
