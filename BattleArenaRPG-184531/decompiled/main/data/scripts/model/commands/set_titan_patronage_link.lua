local L0_136559, L7_136566 = require, "utils.common"
L0_136559 = L0_136559(L7_136566)
L7_136566 = require
local L7_136566, L2_136561 = L7_136566("model.commands.base"), "model.commands.base"
L2_136561 = require
local L2_136561, L3_136562 = L2_136561("model.titan"), "model.titan"
L3_136562 = require
local L3_136562, L4_136563 = L3_136562("model.hero"), "model.hero"
L4_136563 = require
L4_136563 = L4_136563("model.defs")
local L5_136564 = L0_136559.class, L7_136566
local L5_136564, L6_136565 = L5_136564(L7_136566), L7_136566
L6_136565 = {}
L6_136565.titan_id = {type = "number"}
L6_136565.unit_id = {type = "number"}
L6_136565.delete = {type = "boolean"}
L5_136564.arguments_def = L6_136565

function L6_136565(A0_136567, A1_136568)
  local L3_136569 = L5_136564.baseclass._init, A0_136567, "set_titan_patronage_link"
  local L4_136570 = A0_136567, "set_titan_patronage_link", A1_136568
  L3_136569(L4_136570, "set_titan_patronage_link", A1_136568)
  local L5_136571 = "set_titan_patronage_link"
end

L5_136564._init = L6_136565

function L6_136565(A0_136572, A1_136573)
  local L2_136574
  L2_136574 = A0_136572.args
  local L2_136574, L3_136575, L8_136580, L9_136581 = L2_136574.titan_id, nil, nil, nil
  L3_136575 = L2_136561.check_exist
  L8_136580 = A1_136573
  L9_136581 = L2_136574
  L3_136575(L8_136580, L9_136581)
  L3_136575 = A1_136573.ds
  L3_136575 = L3_136575.titans
  L3_136575 = L3_136575[L2_136574]
  L9_136581 = L3_136575
  L8_136580 = L3_136575.check_patronage
  L8_136580, L9_136581 = L8_136580(L9_136581)
  if not L8_136580 or not L9_136581 then
    local L6_136578 = A0_136572.throw, "connection skill locked"
    L6_136578("connection skill locked")
    local L7_136579 = "connection skill locked"
  end
  L6_136578 = {}
  L7_136579 = {}
  local L10_136582 = A0_136572.args.unit_id, A1_136573.ds.heroes[A0_136572.args.unit_id], L3_136575:get_patronage_units()
  if A0_136572.args.delete then
    A0_136572.remove_connect = L7_136579
  else
    local L11_136583 = A1_136573.ds.heroes[A0_136572.args.unit_id], L3_136575:get_patronage_units(), L3_136575:get_max_linked_heroes()
    if L3_136575:get_max_linked_heroes() < #L3_136575:get_patronage_units() + #L6_136578 then
    end
    local L12_136584, L13_136585 = L3_136575:get_patronage_units(), L3_136575:get_max_linked_heroes(), L3_136575.set_patronage, L3_136575, L6_136578
    local L14_136586 = L3_136575.set_patronage, L3_136575, L6_136578, A0_136572
    L14_136586(L3_136575, L6_136578, A0_136572)
    local L15_136587 = L3_136575
    A0_136572.new_connect = L6_136578
  end
end

L5_136564.execute_impl = L6_136565
return L5_136564
