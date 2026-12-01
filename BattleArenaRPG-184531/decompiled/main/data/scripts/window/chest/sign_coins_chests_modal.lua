local L0_232424 = require, "utils.common"
local L0_232424, L1_232425 = L0_232424("utils.common"), "utils.common"
L1_232425 = require
local L1_232425, L2_232426 = L1_232425("ui.string"), "ui.string"
L2_232426 = require
local L2_232426, L3_232427 = L2_232426("window.chest.coins_chests_modal"), "window.chest.coins_chests_modal"
L3_232427 = require
L3_232427 = L3_232427("window.chest.skin_coins_chest_opening_modal")
local L4_232428 = L0_232424.class, L2_232426
local L4_232428, L5_232429 = L4_232428(L2_232426), L2_232426
L4_232428.name = "sign_coins_chests"
L4_232428.show_sound = "tap_arsenal"

function L5_232429(A0_232430, A1_232431, A2_232432)
  local L4_232433 = L4_232428.baseclass._init, A0_232430, A1_232431
  local L5_232434 = A0_232430, A1_232431, A2_232432
  L4_232433(L5_232434, A1_232431, A2_232432)
  local L6_232435 = A1_232431
end

L4_232428._init = L5_232429

function L5_232429(A0_232436)
  L4_232428.baseclass.on_show(A0_232436)
  local L2_232437 = L4_232428.baseclass.on_show
end

L4_232428.on_show = L5_232429

function L5_232429(A0_232438, A1_232439)
  local L2_232440 = L1_232425.int_to_string(A1_232439), TRSTR
  local L2_232440, L3_232441 = L2_232440 .. TRSTR.icon_skin_coins, TRSTR.icon_skin_coins
  return L2_232440
end

L4_232428.get_garanted_text = L5_232429

function L5_232429(A0_232442, A1_232443, A2_232444, A3_232445)
  local L4_232446 = L3_232427, A1_232443
  local L4_232446, L7_232449 = L4_232446(A1_232443, A2_232444, A3_232445), A1_232443
  L7_232449 = L4_232446.show
  L7_232449(L4_232446)
  L7_232449 = L4_232446.wait_close
  L7_232449(L4_232446)
  local L6_232448 = L4_232446
end

L4_232428.show_opening_window = L5_232429
return L4_232428
