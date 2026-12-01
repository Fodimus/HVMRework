local L0_164602, L4_164606 = require, "model.constants"
L0_164602 = L0_164602(L4_164606)
L4_164606 = require
local L4_164606, L2_164604 = L4_164606("utils.common"), "utils.common"
L2_164604 = require
local L2_164604, L3_164605 = L2_164604("model.defs"), "model.defs"
L3_164605 = L4_164606.class
local L5_164607 = require("model.shop.shop_item")
L3_164605 = L3_164605(L5_164607, require("model.shop.shop_item"))

function L5_164607(A0_164608)
  local L1_164609 = L2_164604.collection_cards.by_id[A0_164608:get_id()]
  if not L2_164604.collection_cards.by_id[A0_164608:get_id()] then
    L1_164609 = error
    local L4_164612 = "unknown item in collection shop ", A0_164608:get_id()
    L4_164612 = L4_164612 .. A0_164608:get_id()
    L1_164609 = L1_164609(L4_164612)
  end
  return L1_164609
end

L3_164605.get_def = L5_164607

function L5_164607(A0_164613, A1_164614)
  local L2_164615
  L2_164615 = {}
  local L3_164616 = table.insert, L2_164615
  local L4_164617 = L2_164615, {
    type = L0_164602.reward_type.collection_item
  }
  local L7_164619 = {
    type = L0_164602.reward_type.collection_item
  }, A0_164613:get_id()
  L7_164619.id = A0_164613:get_id()
  L7_164619.amount = A1_164614
  L3_164616(L4_164617, L7_164619)
  return L2_164615
end

L3_164605._get_rewards = L5_164607
return L3_164605
