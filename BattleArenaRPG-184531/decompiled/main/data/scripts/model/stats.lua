local L0_166541, L4_166545 = require, "utils.common"
L0_166541 = L0_166541(L4_166545)
L4_166545 = require
local L4_166545, L2_166543 = L4_166545("model.defs"), "model.defs"
L2_166543 = require
local L2_166543, L3_166544 = L2_166543("model.constants"), "model.constants"
L3_166544 = {}

function L3_166544.get_guaranteed_chest_drop_def(A0_166546, A1_166547, A2_166548)
  local L3_166549 = A1_166547, "_"
  local L4_166550 = "_", A2_166548
  L3_166549 = L3_166549 .. L4_166550 .. A2_166548
  L4_166550 = L1_166542.guaranteed_drops
  L4_166550 = L4_166550.by_mechanic_chest
  L4_166550 = L4_166550[L3_166549]
  if not L4_166550 then
    return
  end
  local L5_166551 = L3_166549, "_open"
  L5_166551 = L5_166551 .. "_open"
  local L6_166552, L7_166553 = A0_166546.get, A0_166546, L5_166551
  local L6_166552, L8_166554 = L6_166552(L7_166553, L5_166551), L5_166551
  L6_166552 = L6_166552 or 0
  L6_166552 = L6_166552 + 1
  L7_166553 = L4_166550.chests
  L7_166553 = L7_166553.by_num
  L7_166553 = L7_166553[L6_166552]
  return L7_166553
end

function L3_166544.on_chest_opened(A0_166555, A1_166556, A2_166557, A3_166558)
  local L4_166559 = A1_166556, "_"
  L4_166559 = L4_166559 .. "_" .. A2_166557
  local L5_166560 = L4_166559, "_open"
  L5_166560 = L5_166560 .. "_open"
  local L6_166561, L7_166562 = A0_166555.set, A0_166555, L5_166560
  local L8_166563 = L5_166560
  local L10_166565 = A0_166555.get, A0_166555, L5_166560
  local L10_166565, L11_166566 = L10_166565(A0_166555, L5_166560), A0_166555
  L10_166565 = L10_166565 + 1
  L6_166561(L7_166562, L8_166563, L10_166565)
end

function L3_166544.need_count_friends(A0_166567, A1_166568)
  local L5_166570 = A0_166567.is_valid_key, A0_166567, "friends_" .. A1_166568
  return L5_166570(A0_166567, "friends_" .. A1_166568)
end

return L3_166544
