local L0_287439 = require, "utils.common"
local L0_287439, L1_287440 = L0_287439("utils.common"), "utils.common"
L1_287440 = require
local L1_287440, L2_287441 = L1_287440("client.context"), "client.context"
L2_287441 = require
local L2_287441, L3_287442 = L2_287441("ui.actions"), "ui.actions"
L3_287442 = require
L3_287442 = L3_287442("window.shop.shop_currency_modal")
local L4_287443 = L0_287439.class, L3_287442
local L4_287443, L5_287444 = L4_287443(L3_287442), L3_287442
L4_287443.name = "shop_islands_modal"

function L5_287444(A0_287445, A1_287446)
  local L3_287447 = L4_287443.baseclass._init, A0_287445, A1_287446
  L3_287447(A0_287445, A1_287446)
  local L4_287448 = A0_287445
end

L4_287443._init = L5_287444

function L5_287444(A0_287449, A1_287450)
  local L2_287451, L3_287452 = L1_287440.instance.model.islands:get_level(), L1_287440.instance.model.islands
  if A1_287450 > L2_287451 then
    L3_287452 = "need_tower_level"
    return L3_287452
  end
end

L4_287443.level_disable_check = L5_287444

function L5_287444(A0_287453)
  local L3_287456 = table.sort
  local L2_287455 = A0_287453.items, function(A0_287457, A1_287458)
    local L2_287459 = A0_287457.item:get_slot_id()
    local L3_287460 = A1_287458.item:get_slot_id()
    if L2_287459 == L3_287460 then
      local L4_287461 = A0_287457:get_group_priority()
      local L5_287462, L6_287463 = A1_287458:get_group_priority(), A1_287458
      L4_287461 = L4_287461 < L5_287462
      return L4_287461
    end
    L4_287461 = L2_287459 < L3_287460
    return L4_287461
  end
  L3_287456(L2_287455, function(A0_287457, A1_287458)
    local L2_287459 = A0_287457.item:get_slot_id()
    local L3_287460 = A1_287458.item:get_slot_id()
    if L2_287459 == L3_287460 then
      local L4_287461 = A0_287457:get_group_priority()
      local L5_287462, L6_287463 = A1_287458:get_group_priority(), A1_287458
      L4_287461 = L4_287461 < L5_287462
      return L4_287461
    end
    L4_287461 = L2_287459 < L3_287460
    return L4_287461
  end)
end

L4_287443.sort_items = L5_287444

function L5_287444(A0_287464)
  L2_287441.add_elixir()
end

L4_287443.on_add_currency_MouseButtonClick = L5_287444
return L4_287443
