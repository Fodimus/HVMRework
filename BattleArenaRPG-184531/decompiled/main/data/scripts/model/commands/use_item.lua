local L0_140153, L6_140159 = require, "utils.common"
L0_140153 = L0_140153(L6_140159)
L6_140159 = require
local L6_140159, L2_140155 = L6_140159("model.commands.base"), "model.commands.base"
L2_140155 = require
local L2_140155, L3_140156 = L2_140155("model.defs"), "model.defs"
L3_140156 = require
L3_140156 = L3_140156("model.hero")
local L4_140157 = L0_140153.class, L6_140159
local L4_140157, L5_140158 = L4_140157(L6_140159), L6_140159
L5_140158 = {}
L5_140158.hero_id = {type = "number"}
L5_140158.equipment_position_id = {type = "number", optional = true}
L5_140158.item_id = {type = "number", optional = true}
L5_140158.item_count = {type = "number", optional = true}
L4_140157.arguments_def = L5_140158

function L5_140158(A0_140160, A1_140161)
  local L3_140162 = L4_140157.baseclass._init, A0_140160, "use_item"
  local L4_140163 = A0_140160, "use_item", A1_140161
  L3_140162(L4_140163, "use_item", A1_140161)
  local L5_140164 = "use_item"
end

L4_140157._init = L5_140158

function L5_140158(A0_140165, A1_140166, A2_140167)
  local L3_140168, L4_140169, L5_140170
  L3_140168 = A0_140165.ds
  local L3_140168, L6_140171 = L3_140168.heroes, nil
  L3_140168 = L3_140168[A1_140166]
  L4_140169 = L3_140168.level
  L5_140170 = L3_140168.rank
  L6_140171 = L1_140154.assert
  L6_140171 = L6_140171(L1_140154.assert(L2_140155.hero_equipment_slots.by_id[A1_140166], "not found slots for " .. A1_140166).ranks[L5_140170], "not found rank " .. L5_140170 .. " for " .. A1_140166)
  L6_140171 = L6_140171["equip" .. A2_140167 .. "_id"]
  if A0_140165.ds.inventory:get_items_count(L6_140171) <= 0 then
    L1_140154.throw("should not do anything as there is no item in inventory")
  end
  local L7_140172, L8_140173 = L3_140168:dump(), L3_140168
  L8_140173 = L7_140172.equip
  L8_140173 = L8_140173[A2_140167]
  L8_140173 = L8_140173.id
  if L8_140173 ~= 0 then
    local L9_140174 = log.error, type
    L9_140174(type(L8_140173), L0_140153.tostring(L8_140173))
    L9_140174 = L1_140154.throw
    L9_140174("should not do anything as there as slot already occupied")
  end
  L9_140174 = assert
  L9_140174 = L9_140174(L2_140155.items.by_id[L6_140171], "equiped unknown item id: " .. L6_140171)
  if L5_140170 < assert(L9_140174.min_rank, "not found min_rank for " .. L6_140171) then
    L1_140154.throw("should not do anything as rank requirement was not met")
  end
  local L13_140178 = assert, L9_140174.level, "not found level for " .. L6_140171
  L13_140178 = L13_140178(L9_140174.level, "not found level for " .. L6_140171)
  if L4_140169 < L13_140178 then
    L13_140178 = L1_140154.throw
    L13_140178("should not do anything as level requirement was not met")
  end
  L13_140178 = "equip"
  L13_140178 = L13_140178 .. A2_140167 .. "_id"
  L3_140168[L13_140178] = L6_140171
  L13_140178 = A0_140165.ds
  L13_140178 = L13_140178.inventory
  L13_140178 = L13_140178.subtract_item
  local L11_140176 = L13_140178, L6_140171
  L13_140178(L11_140176, L6_140171)
  local L12_140177 = L6_140171
  return L6_140171
end

L4_140157.apply_item = L5_140158

function L5_140158(A0_140179, A1_140180)
  local L2_140181
  L2_140181 = A0_140179.args
  L2_140181 = L2_140181.hero_id
  local L3_140182 = A0_140179.assert, L2_140155.units
  L3_140182(L2_140155.units.by_id[L2_140181], "unknown hero_id", {hero_id = L2_140181})
  L3_140182 = A0_140179.args
  L3_140182 = L3_140182.equipment_position_id
  if type(L3_140182) == "nil" and type(A0_140179.args.item_id) == "nil" then
    local L4_140183 = A0_140179.throw, "should not do anything as equipment_position_id and item_id is missed"
    L4_140183("should not do anything as equipment_position_id and item_id is missed")
  end
  L4_140183 = L3_140156.check_hero_exist
  L4_140183(A1_140180, L2_140181)
  L4_140183 = require
  local L4_140183, L5_140184 = L4_140183("utils.unit_utils"), "utils.unit_utils"
  L5_140184 = A1_140180.ds
  L5_140184 = L5_140184.heroes
  L5_140184 = L5_140184[L2_140181]
  local L6_140185 = L4_140183.get_team_power, {
    L5_140184:dump()
  }
  L6_140185 = L6_140185({
    L5_140184:dump()
  })
  if L3_140182 and L3_140182 ~= 0 then
    A0_140179.assert(type(A0_140179.args.item_id) == "nil")
    A0_140179.item_id = L4_140157.apply_item(A1_140180, L2_140181, L3_140182)
  else
    A0_140179.assert(type(A0_140179.args.item_id) == "number")
    if not A0_140179.args.item_count or A0_140179.args.item_count == 0 then
    end
    A0_140179.added_exp = A1_140180.ds.heroes[A0_140179.args.hero_id]:add_exp(L2_140155.items.by_id[A0_140179.args.item_id].exp * 1, A0_140179)
    local L11_140190 = L2_140155.items.by_id[A0_140179.args.item_id], 1, A1_140180.ds.inventory.subtract_item, A1_140180.ds.inventory, A0_140179.args.item_id, 1
    local L12_140191 = 1, A1_140180.ds.inventory:subtract_item(A0_140179.args.item_id, 1)
    A0_140179.item_id = A0_140179.args.item_id
  end
  L11_140190 = L4_140183.get_team_power
  L12_140191 = {
    L5_140184:dump()
  }
  L11_140190 = L11_140190(L12_140191)
  L12_140191 = A1_140180.ds
  L12_140191 = L12_140191.user
  L12_140191 = L12_140191.update_team_power
  local L9_140188 = L12_140191, L11_140190 - L6_140185
  L12_140191(L9_140188, L11_140190 - L6_140185)
  local L10_140189 = L11_140190 - L6_140185
end

L4_140157.execute_impl = L5_140158
return L4_140157
