local L0_134592, L7_134599 = require, "utils.common"
L0_134592 = L0_134592(L7_134599)
L7_134599 = require
local L7_134599, L2_134594 = L7_134599("model.commands.base"), "model.commands.base"
L2_134594 = require
local L2_134594, L3_134595 = L2_134594("model.defs"), "model.defs"
L3_134595 = require
local L3_134595, L4_134596 = L3_134595("model.hero"), "model.hero"
L4_134596 = require
L4_134596 = L4_134596("model.constants")
local L5_134597 = L0_134592.class, L7_134599
local L5_134597, L6_134598 = L5_134597(L7_134599), L7_134599
L6_134598 = {}
L6_134598.user_id = {type = "string"}
L6_134598.place_id = {
  type = "id",
  table = "islands_map"
}
L6_134598.attacked_at = {type = "number"}
L5_134597.arguments_def = L6_134598

function L6_134598(A0_134600, A1_134601)
  local L3_134602 = L5_134597.baseclass._init, A0_134600, "select_attack_mine"
  local L4_134603 = A0_134600, "select_attack_mine", A1_134601
  L3_134602(L4_134603, "select_attack_mine", A1_134601)
  local L5_134604 = "select_attack_mine"
end

L5_134597._init = L6_134598

function L6_134598(A0_134605, A1_134606)
  local L2_134607
  L2_134607 = L4_134596.currency
  L2_134607 = L2_134607.gold
  local L3_134608 = A1_134606.model.islands:get_level_def()
  L3_134608 = L3_134608.select_mine_cost
  A0_134605.currency = L2_134607
  A0_134605.spent_currency = L3_134608
  local L4_134609 = A1_134606.ds.user.spend_currency, A1_134606.ds.user, L2_134607
  local L7_134612 = A1_134606.ds.user, L2_134607, L3_134608, A0_134605
  L4_134609(L7_134612, L2_134607, L3_134608, A0_134605)
  local L8_134613 = L2_134607
  L4_134609 = A1_134606.ds
  L4_134609 = L4_134609.islands
  L7_134612 = L4_134609.attack
  L8_134613 = A0_134605.args
  L8_134613 = L8_134613.user_id
  L7_134612.uid = L8_134613
  L7_134612 = L4_134609.attack
  L8_134613 = A0_134605.args
  L8_134613 = L8_134613.place_id
  L7_134612.place_id = L8_134613
  L7_134612 = L4_134609.attack
  L8_134613 = A0_134605.args
  L8_134613 = L8_134613.attacked_at
  L7_134612.start_at = L8_134613
  L7_134612 = A1_134606.ds
  L7_134612 = L7_134612.islands_heroes
  L8_134613 = L7_134612
  L7_134612 = L7_134612.clear_units
  L7_134612(L8_134613)
end

L5_134597.execute_impl = L6_134598
return L5_134597
