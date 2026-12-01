local L0_140392, L6_140398 = require, "utils.common"
L0_140392 = L0_140392(L6_140398)
L6_140398 = require
local L6_140398, L2_140394 = L6_140398("model.commands.base"), "model.commands.base"
L2_140394 = require
local L2_140394, L3_140395 = L2_140394("model.defs"), "model.defs"
L3_140395 = require
L3_140395 = L3_140395("model.titan")
local L4_140396 = L0_140392.class, L6_140398
local L4_140396, L5_140397 = L4_140396(L6_140398), L6_140398
L5_140397 = {}
L5_140397.hero_id = {type = "number"}
L5_140397.equipment_position_id = {type = "number", optional = true}
L5_140397.item_id = {type = "number", optional = true}
L5_140397.item_count = {type = "number", optional = true}
L4_140396.arguments_def = L5_140397

function L5_140397(A0_140399, A1_140400)
  local L3_140401 = L4_140396.baseclass._init, A0_140399, "use_titan_item"
  local L4_140402 = A0_140399, "use_titan_item", A1_140400
  L3_140401(L4_140402, "use_titan_item", A1_140400)
  local L5_140403 = "use_titan_item"
end

L4_140396._init = L5_140397

function L5_140397(A0_140404, A1_140405)
  local L2_140406
  L2_140406 = A0_140404.args
  L2_140406 = L2_140406.hero_id
  local L3_140407 = A0_140404.assert, L2_140394.units
  L3_140407(L2_140394.units.by_id[L2_140406], "unknown titan_id", {titan_id = L2_140406})
  L3_140407 = A0_140404.args
  L3_140407 = L3_140407.equipment_position_id
  if type(L3_140407) == "nil" and type(A0_140404.args.item_id) == "nil" then
    local L4_140408 = A0_140404.throw, "should not do anything as equipment_position_id and item_id is missed"
    L4_140408("should not do anything as equipment_position_id and item_id is missed")
  end
  L4_140408 = L3_140395.check_exist
  L4_140408(A1_140405, L2_140406)
  L4_140408 = require
  local L4_140408, L5_140409 = L4_140408("utils.unit_utils"), "utils.unit_utils"
  L5_140409 = A1_140405.ds
  L5_140409 = L5_140409.titans
  L5_140409 = L5_140409[L2_140406]
  local L6_140410 = L4_140408.get_team_power, {
    L5_140409:dump()
  }
  L6_140410 = L6_140410({
    L5_140409:dump()
  })
  if L3_140407 and L3_140407 ~= 0 then
    A0_140404.assert(type(A0_140404.args.item_id) == "nil")
    A0_140404:equip_item(A1_140405)
  else
    A0_140404.assert(type(A0_140404.args.item_id) == "number")
    A0_140404:apply_exp_item(A1_140405)
  end
  local L7_140411 = L4_140408.get_team_power, {
    L5_140409:dump()
  }
  L7_140411 = L7_140411({
    L5_140409:dump()
  })
  local L8_140412, L9_140413 = A1_140405.ds.user.update_team_power, A1_140405.ds.user, L7_140411 - L6_140410
  L8_140412(L9_140413, L7_140411 - L6_140410)
  local L10_140414 = L7_140411 - L6_140410
end

L4_140396.execute_impl = L5_140397

function L5_140397(A0_140415, A1_140416)
  local L2_140417, L3_140418, L4_140419
  L2_140417 = A0_140415.args
  L2_140417 = L2_140417.hero_id
  L3_140418 = L2_140394.items
  L3_140418 = L3_140418.by_id
  L4_140419 = A0_140415.args
  L4_140419 = L4_140419.item_id
  L3_140418 = L3_140418[L4_140419]
  L4_140419 = A0_140415.args
  L4_140419 = L4_140419.item_count
  if not L4_140419 or L4_140419 == 0 then
    L4_140419 = 1
  end
  A0_140415.added_exp = A1_140416.ds.titans[L2_140417]:add_exp(L3_140418.exp * L4_140419, A0_140415)
  A1_140416.ds.inventory:subtract_item(A0_140415.args.item_id, L4_140419)
  A0_140415.item_id = A0_140415.args.item_id
  local L5_140420, L6_140421 = A0_140415.emmit_quest_event, A0_140415, "spend_titan_exp"
  local L7_140422 = "spend_titan_exp", {count = L4_140419}
  L5_140420(L6_140421, L7_140422, {count = L4_140419})
  local L8_140423 = {count = L4_140419}
end

L4_140396.apply_exp_item = L5_140397

function L5_140397(A0_140424, A1_140425)
  local L2_140426, L3_140427, L4_140428, L5_140429, L6_140430
  L2_140426 = A0_140424.args
  L2_140426 = L2_140426.hero_id
  L3_140427 = A0_140424.args
  L3_140427 = L3_140427.equipment_position_id
  L4_140428 = A1_140425.ds
  L4_140428 = L4_140428.titans
  L4_140428 = L4_140428[L2_140426]
  L5_140429 = L4_140428.level
  L6_140430 = L4_140428.rank
  local L7_140431 = L4_140428:get_equip_info()
  local L8_140432 = "equip", L3_140427
  local L9_140433 = L3_140427, "_id"
  L8_140432 = L8_140432 .. L9_140433 .. "_id"
  L9_140433 = L1_140393.assert
  L9_140433 = L9_140433(L7_140431[L8_140432], "not found slot item for " .. L2_140426, L8_140432)
  if A1_140425.ds.inventory:get_titans_items_count(L9_140433) <= 0 then
    A0_140424.throw("should not do anything as there is no item in inventory")
  end
  local L10_140434 = L4_140428.get_curr_equip_id, L4_140428, L3_140427
  L10_140434 = L10_140434(L4_140428, L3_140427)
  if L10_140434 then
    local L11_140435 = A0_140424.throw, "should not do anything as there as slot already occupied"
    L11_140435("should not do anything as there as slot already occupied")
  end
  L11_140435 = assert
  L11_140435 = L11_140435(L2_140394.titans_items.by_id[L9_140433], "equiped unknown item id: " .. L9_140433)
  if L6_140430 < assert(L11_140435.min_rank, "not found min_rank for " .. L9_140433) then
    A0_140424.throw("should not do anything as rank requirement was not met")
  end
  if L5_140429 < assert(L11_140435.level, "not found level for " .. L9_140433) then
    A0_140424.throw("should not do anything as level requirement was not met")
  end
  L4_140428:equip_item(L3_140427, L9_140433)
  local L12_140436, L13_140437 = A1_140425.ds.inventory.subtract_titans_item, A1_140425.ds.inventory, A0_140424
  local L14_140438 = A0_140424, L9_140433
  L12_140436(L13_140437, L14_140438, L9_140433)
  local L15_140439 = L9_140433
  A0_140424.item_id = L9_140433
end

L4_140396.equip_item = L5_140397
return L4_140396
