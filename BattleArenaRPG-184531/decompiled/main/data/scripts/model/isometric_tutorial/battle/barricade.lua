local L0_157438 = require, "utils.common"
local L0_157438, L1_157439 = L0_157438("utils.common"), "utils.common"
L1_157439 = require
local L1_157439, L2_157440 = L1_157439("model.isometric_battle.collectable"), "model.isometric_battle.collectable"
L2_157440 = require
L2_157440 = L2_157440("model.isometric_battle.gateway_point")
local L3_157441 = L0_157438.class, L1_157439
local L3_157441, L4_157442 = L3_157441(L1_157439), L1_157439
L4_157442 = L2_157440.set_in_map
L3_157441.set_in_map = L4_157442
L4_157442 = L2_157440.open
L3_157441.open = L4_157442
L4_157442 = L2_157440.set_block
L3_157441.set_block = L4_157442

function L4_157442(A0_157443, A1_157444, A2_157445)
  L3_157441.baseclass._init(A0_157443, A2_157445)
  local L5_157447 = L3_157441.baseclass._init
  A0_157443.battle = A1_157444
  L5_157447 = A0_157443.set_block
  L5_157447(A0_157443)
end

L3_157441._init = L4_157442

function L4_157442(A0_157448, A1_157449, A2_157450)
  local L5_157452 = L3_157441.baseclass.do_die, A0_157448, A1_157449, A2_157450
  L5_157452(A0_157448, A1_157449, A2_157450)
  local L6_157453 = A0_157448
  L6_157453 = A0_157448
  L5_157452 = A0_157448.open
  L5_157452(L6_157453)
end

L3_157441.do_die = L4_157442
return L3_157441
