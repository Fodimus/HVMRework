local L0_164695, L4_164699 = require, "model.constants"
L0_164695 = L0_164695(L4_164699)
L4_164699 = require
local L4_164699, L2_164697 = L4_164699("utils.common"), "utils.common"
L2_164697 = require
local L2_164697, L3_164698 = L2_164697("model.defs"), "model.defs"
L3_164698 = L4_164699.class
local L5_164700 = require("model.shop.shop_item")
L3_164698 = L3_164698(L5_164700, require("model.shop.shop_item"))

function L5_164700(A0_164701)
  local L1_164702 = L2_164697.relics.by_id[A0_164701:get_id()]
  if not L2_164697.relics.by_id[A0_164701:get_id()] then
    L1_164702 = error
    local L4_164705 = "unknown relic in shop ", A0_164701:get_id()
    L4_164705 = L4_164705 .. A0_164701:get_id()
    L1_164702 = L1_164702(L4_164705)
  end
  return L1_164702
end

L3_164698.get_def = L5_164700

function L5_164700(A0_164706)
  local L2_164707 = tostring(A0_164706.tag)
  if L2_164707 ~= "0" then
    return L2_164707
  end
end

L3_164698.get_tag = L5_164700

function L5_164700(A0_164708, A1_164709)
  local L2_164710
  L2_164710 = {}
  local L3_164711 = table.insert, L2_164710
  local L4_164712 = L2_164710, {
    type = L0_164695.reward_type.relic,
    id = A0_164708:get_id(),
    amount = A1_164709
  }
  local L7_164714 = {
    type = L0_164695.reward_type.relic,
    id = A0_164708:get_id(),
    amount = A1_164709
  }, A0_164708:get_tag()
  L7_164714.tag = A0_164708:get_tag()
  L3_164711(L4_164712, L7_164714)
  return L2_164710
end

L3_164698._get_rewards = L5_164700
return L3_164698
