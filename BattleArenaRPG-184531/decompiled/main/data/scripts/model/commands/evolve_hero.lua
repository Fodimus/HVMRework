local L0_131108, L9_131117 = require, "utils.common"
L0_131108 = L0_131108(L9_131117)
L9_131117 = require
local L9_131117, L2_131110 = L9_131117("model.commands.base"), "model.commands.base"
L2_131110 = require
local L2_131110, L3_131111 = L2_131110("model.defs"), "model.defs"
L3_131111 = require
local L3_131111, L4_131112 = L3_131111("model.hero"), "model.hero"
L4_131112 = require
local L4_131112, L5_131113 = L4_131112("model.pet"), "model.pet"
L5_131113 = require
local L5_131113, L6_131114 = L5_131113("model.titan"), "model.titan"
L6_131114 = require
L6_131114 = L6_131114("model.constants")
local L7_131115 = L0_131108.class, L9_131117
local L7_131115, L8_131116 = L7_131115(L9_131117), L9_131117
L8_131116 = {}
L8_131116.hero_id = {type = "number"}
L7_131115.arguments_def = L8_131116

function L8_131116(A0_131118, A1_131119)
  local L3_131120 = L7_131115.baseclass._init, A0_131118, "evolve_hero"
  local L4_131121 = A0_131118, "evolve_hero", A1_131119
  L3_131120(L4_131121, "evolve_hero", A1_131119)
  local L5_131122 = "evolve_hero"
end

L7_131115._init = L8_131116

function L8_131116(A0_131123, A1_131124)
  local L2_131125, L3_131126
  L2_131125 = A0_131123.args
  L2_131125 = L2_131125.hero_id
  L3_131126 = L2_131110.units
  L3_131126 = L3_131126.by_id
  L3_131126 = L3_131126[L2_131125]
  if L3_131126.unit_type == L6_131114.unit_type.hero then
    A0_131123:evolve_hero_unit(A1_131124)
  elseif L3_131126.unit_type == L6_131114.unit_type.pet then
    A0_131123:evolve_pet_unit(A1_131124)
  elseif L3_131126.unit_type == L6_131114.unit_type.titan then
    local L4_131127, L5_131128 = A0_131123.evolve_titan_unit, A0_131123, A1_131124
    L4_131127(L5_131128, A1_131124)
    local L6_131129 = A1_131124
  end
end

L7_131115.execute_impl = L8_131116

function L8_131116(A0_131130, A1_131131)
  local L2_131132, L3_131133
  L2_131132 = A0_131130.args
  L2_131132 = L2_131132.hero_id
  L3_131133 = A1_131131.ds
  L3_131133 = L3_131133.heroes
  L3_131133 = L3_131133[L2_131132]
  L3_131111.check_hero_exist(A1_131131, L2_131132)
  local L4_131134 = A0_131130.assert
  local L5_131135 = L3_131133:get_stone_item_def(), "should not do anything as there is no soul stone in config for that hero"
  L4_131134 = L4_131134(L5_131135, "should not do anything as there is no soul stone in config for that hero")
  L5_131135 = L4_131134.id
  local L6_131136 = A1_131131.data_storage.get, A1_131131.data_storage, "heroes"
  L6_131136 = L6_131136(A1_131131.data_storage, "heroes", L2_131132, "stars")
  if L6_131136 == 0 then
    A0_131130.throw("should not do anything as there is no info about heroes evolution")
  end
  if L6_131136 >= L6_131114.max_unit_stars then
    local L7_131137 = A0_131130.throw, "should not do anything hero at max evolution"
    L7_131137("should not do anything hero at max evolution")
  end
  L7_131137 = L2_131110.evolve_levels
  L7_131137 = L7_131137.by_id
  local L7_131137, L8_131138 = L7_131137[L6_131136 + 1], L6_131136 + 1
  L8_131138 = require
  L8_131138 = L8_131138("utils.unit_utils")
  local L9_131139 = L8_131138.get_team_power, {
    L3_131133:dump()
  }
  L9_131139 = L9_131139({
    L3_131133:dump()
  })
  A1_131131.data_storage:subtract("inventory", "items", L5_131135, L7_131137.upgrade_fragments)
  A1_131131.ds.user:spend_gold(L7_131137.upgrade_price, A0_131130)
  local L14_131144 = A1_131131.data_storage.add, A1_131131.data_storage, "heroes", L2_131132, "stars", 1
  L14_131144(A1_131131.data_storage, "heroes", L2_131132, "stars", 1)
  local L15_131145 = A1_131131.data_storage
  L14_131144 = L8_131138.get_team_power
  L15_131145 = {
    L3_131133:dump()
  }
  L14_131144 = L14_131144(L15_131145)
  L15_131145 = A1_131131.ds
  L15_131145 = L15_131145.user
  L15_131145 = L15_131145.update_team_power
  L15_131145(L15_131145, L14_131144 - L9_131139)
  L15_131145 = A0_131130.emmit_quest_event
  local L12_131142 = A0_131130, "event_evolve_hero"
  L15_131145(L12_131142, "event_evolve_hero")
  local L13_131143 = "event_evolve_hero"
  L15_131145 = A1_131131.ds
  L15_131145 = L15_131145.user
  L15_131145 = L15_131145.stats
  L12_131142 = A1_131131.ds
  L12_131142 = L12_131142.user
  L12_131142 = L12_131142.stats
  L12_131142 = L12_131142.heroes_evolved
  L12_131142 = L12_131142 + 1
  L15_131145.heroes_evolved = L12_131142
end

L7_131115.evolve_hero_unit = L8_131116

function L8_131116(A0_131146, A1_131147)
  local L2_131148, L3_131149
  L2_131148 = A0_131146.args
  L2_131148 = L2_131148.hero_id
  L3_131149 = A1_131147.ds
  L3_131149 = L3_131149.pets
  L3_131149 = L3_131149[L2_131148]
  L4_131112.check_pet_exist(A1_131147, L2_131148)
  local L4_131150 = A0_131146.assert
  L4_131150 = L4_131150(L3_131149:get_stone_item_id(), "no soul stone in config for that pet")
  local L5_131151 = A1_131147.data_storage.get, A1_131147.data_storage, "pets"
  L5_131151 = L5_131151(A1_131147.data_storage, "pets", L2_131148, "stars")
  if L5_131151 == 0 then
    A0_131146.throw("no info about pet evolution")
  end
  if L5_131151 >= L6_131114.max_pet_stars then
    local L6_131152 = A0_131146.throw, "should not do anything pet at max evolution"
    L6_131152("should not do anything pet at max evolution")
    local L7_131153 = "should not do anything pet at max evolution"
  end
  L6_131152 = L2_131110.pets_evolve_levels
  L6_131152 = L6_131152.by_id
  L7_131153 = L5_131151 + 1
  L6_131152 = L6_131152[L7_131153]
  L7_131153 = L6_131152.upgrade_fragments
  local L8_131154 = A1_131147.ds.inventory.get_items_count, A1_131147.ds.inventory, L4_131150
  L8_131154 = L8_131154(A1_131147.ds.inventory, L4_131150)
  if L7_131153 > L8_131154 then
    local L9_131155 = A0_131146.throw, "need more stone"
    L9_131155("need more stone")
  end
  L9_131155 = L6_131152.upgrade_price
  if L9_131155 > A1_131147.ds.user.resources.gold then
    A0_131146.throw("need more gold")
  end
  local L10_131156 = require("utils.unit_utils").get_team_power, {
    L3_131149:dump()
  }
  L10_131156 = L10_131156({
    L3_131149:dump()
  })
  A1_131147.data_storage:subtract("inventory", "items", L4_131150, L7_131153)
  A1_131147.ds.user:spend_gold(L9_131155, A0_131146)
  local L15_131161 = A1_131147.data_storage.add, A1_131147.data_storage, "pets", L2_131148, "stars", 1
  L15_131161(A1_131147.data_storage, "pets", L2_131148, "stars", 1)
  local L16_131162 = A1_131147.data_storage
  L15_131161 = require
  L16_131162 = "utils.unit_utils"
  L15_131161 = L15_131161(L16_131162)
  L15_131161 = L15_131161.get_team_power
  L16_131162 = {
    L3_131149:dump()
  }
  L15_131161 = L15_131161(L16_131162)
  L16_131162 = A1_131147.ds
  L16_131162 = L16_131162.user
  L16_131162 = L16_131162.update_team_power
  local L13_131159 = L16_131162, L15_131161 - L10_131156
  L16_131162(L13_131159, L15_131161 - L10_131156)
  local L14_131160 = L15_131161 - L10_131156
end

L7_131115.evolve_pet_unit = L8_131116

function L8_131116(A0_131163, A1_131164)
  local L2_131165, L3_131166
  L2_131165 = A0_131163.args
  L2_131165 = L2_131165.hero_id
  L3_131166 = A1_131164.ds
  L3_131166 = L3_131166.titans
  L3_131166 = L3_131166[L2_131165]
  L5_131113.check_exist(A1_131164, L2_131165)
  local L4_131167 = A0_131163.assert
  local L5_131168 = L3_131166:get_stone_item_id(), "no soul stone in config for that titan"
  L4_131167 = L4_131167(L5_131168, "no soul stone in config for that titan")
  L5_131168 = tonumber
  L5_131168 = L5_131168(L3_131166.stars)
  if L5_131168 == 0 then
    A0_131163.throw("no info about titan evolution")
  end
  if L5_131168 >= L6_131114.max_titan_stars then
    local L6_131169 = A0_131163.throw, "should not do anything titan at max evolution"
    L6_131169("should not do anything titan at max evolution")
    local L7_131170 = "should not do anything titan at max evolution"
  end
  L6_131169 = L2_131110.titans_evolve_levels
  L6_131169 = L6_131169.by_id
  L7_131170 = L5_131168 + 1
  L6_131169 = L6_131169[L7_131170]
  L7_131170 = L6_131169.upgrade_fragments
  local L8_131171 = A1_131164.ds.inventory.get_items_count, A1_131164.ds.inventory, L4_131167
  L8_131171 = L8_131171(A1_131164.ds.inventory, L4_131167)
  if L7_131170 > L8_131171 then
    local L9_131172 = A0_131163.throw, "need more stone"
    L9_131172("need more stone")
  end
  L9_131172 = L6_131169.upgrade_price
  if L9_131172 > A1_131164.ds.user.resources.gold then
    A0_131163.throw("need more gold")
  end
  local L10_131173 = require("utils.unit_utils").get_team_power, {
    L3_131166:dump()
  }
  L10_131173 = L10_131173({
    L3_131166:dump()
  })
  local L15_131178 = A1_131164.data_storage.subtract, A1_131164.data_storage, "inventory", "items", L4_131167, L7_131170
  L15_131178(A1_131164.data_storage, "inventory", "items", L4_131167, L7_131170)
  local L16_131179 = A1_131164.data_storage
  L15_131178 = A1_131164.ds
  L15_131178 = L15_131178.user
  L16_131179 = L15_131178
  L15_131178 = L15_131178.spend_gold
  L15_131178(L16_131179, L9_131172, A0_131163)
  L15_131178 = L5_131168 + 1
  L3_131166.stars = L15_131178
  L15_131178 = require
  L16_131179 = "utils.unit_utils"
  L15_131178 = L15_131178(L16_131179)
  L15_131178 = L15_131178.get_team_power
  L16_131179 = {
    L3_131166:dump()
  }
  L15_131178 = L15_131178(L16_131179)
  L16_131179 = A1_131164.ds
  L16_131179 = L16_131179.user
  L16_131179 = L16_131179.update_team_power
  local L13_131176 = L16_131179, L15_131178 - L10_131173
  L16_131179(L13_131176, L15_131178 - L10_131173)
  local L14_131177 = L15_131178 - L10_131173
end

L7_131115.evolve_titan_unit = L8_131116
return L7_131115
