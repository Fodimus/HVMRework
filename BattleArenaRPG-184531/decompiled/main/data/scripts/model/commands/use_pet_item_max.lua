local L0_140245, L7_140252 = require, "utils.common"
L0_140245 = L0_140245(L7_140252)
L7_140252 = require
local L7_140252, L2_140247 = L7_140252("model.commands.base"), "model.commands.base"
L2_140247 = require
local L2_140247, L3_140248 = L2_140247("model.defs"), "model.defs"
L3_140248 = require
local L3_140248, L4_140249 = L3_140248("model.constants"), "model.constants"
L4_140249 = require
L4_140249 = L4_140249("model.pet")
local L5_140250 = L0_140245.class, L7_140252
local L5_140250, L6_140251 = L5_140250(L7_140252), L7_140252
L6_140251 = {}
L6_140251.pet_id = {type = "number"}
L6_140251.slot_id = {type = "number"}
L5_140250.arguments_def = L6_140251

function L6_140251(A0_140253, A1_140254)
  local L3_140255 = L5_140250.baseclass._init, A0_140253, "use_pet_item_max"
  local L4_140256 = A0_140253, "use_pet_item_max", A1_140254
  L3_140255(L4_140256, "use_pet_item_max", A1_140254)
  local L5_140257 = "use_pet_item_max"
end

L5_140250._init = L6_140251

function L6_140251(A0_140258, A1_140259)
  local L2_140260, L3_140261
  L2_140260 = A0_140258.args
  L2_140260 = L2_140260.pet_id
  L3_140261 = A0_140258.args
  L3_140261 = L3_140261.slot_id
  local L4_140262 = A0_140258.assert, L2_140247.units
  L4_140262(L2_140247.units.by_id[L2_140260], "unknown pet_id", {pet_id = L2_140260})
  L4_140262 = L4_140249.check_pet_exist
  L4_140262(A1_140259, L2_140260)
  L4_140262 = A1_140259.ds
  L4_140262 = L4_140262.pets
  L4_140262 = L4_140262[L2_140260]
  local L5_140263 = L4_140262.get_equip_id, L4_140262, L3_140261
  L5_140263 = L5_140263(L4_140262, L3_140261)
  if L5_140263 == 0 then
    local L6_140264 = A0_140258.throw, "should not do anything as there is no item on given position"
    L6_140264("should not do anything as there is no item on given position")
  end
  L6_140264 = L2_140247.pets_slots
  L6_140264 = L6_140264.by_id
  L6_140264 = L6_140264[L5_140263]
  if L6_140264.level > L4_140262.level then
    A0_140258.throw("need up level")
  end
  local L7_140265 = L4_140262.get_equip_exp, L4_140262, L3_140261
  L7_140265 = L7_140265(L4_140262, L3_140261)
  local L8_140266, L9_140267 = L4_140262.get_equip_level, L4_140262, L3_140261
  L8_140266 = L8_140266(L9_140267, L3_140261)
  L9_140267 = L6_140264.need_value
  if L7_140265 >= L9_140267 then
    local L10_140268 = A0_140258.throw, "should not do anything as item already completely enchanted"
    L10_140268("should not do anything as item already completely enchanted")
    local L11_140269 = "should not do anything as item already completely enchanted"
  end
  L10_140268 = L9_140267 - L7_140265
  L11_140269 = L6_140264.gem_price
  A1_140259.ds.user:spend_gems(L11_140269 * L10_140268, A0_140258)
  local L12_140270 = require("utils.unit_utils").get_team_power, {
    L4_140262:dump()
  }
  L12_140270 = L12_140270({
    L4_140262:dump()
  })
  L4_140262:update_slot(L3_140261, L10_140268)
  local L13_140271 = L4_140262.get_equip_level, L4_140262, L3_140261
  L13_140271 = L13_140271(L4_140262, L3_140261)
  if L8_140266 < L13_140271 then
    local L14_140272 = require("utils.unit_utils").get_team_power, {
      L4_140262:dump()
    }
    L14_140272 = L14_140272({
      L4_140262:dump()
    })
    local L15_140273, L16_140274 = A1_140259.ds.user.update_team_power, A1_140259.ds.user, L14_140272 - L12_140270
    L15_140273(L16_140274, L14_140272 - L12_140270)
    local L17_140275 = L14_140272 - L12_140270
  end
end

L5_140250.execute_impl = L6_140251
return L5_140250
