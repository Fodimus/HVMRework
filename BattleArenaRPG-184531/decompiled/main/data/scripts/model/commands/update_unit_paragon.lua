local L0_139951, L9_139960 = require, "utils.common"
L0_139951 = L0_139951(L9_139960)
L9_139960 = require
local L9_139960, L2_139953 = L9_139960("model.commands.base"), "model.commands.base"
L2_139953 = require
local L2_139953, L3_139954 = L2_139953("model.constants"), "model.constants"
L3_139954 = require
local L3_139954, L4_139955 = L3_139954("model.defs"), "model.defs"
L4_139955 = require
local L4_139955, L5_139956 = L4_139955("model.hero"), "model.hero"
L5_139956 = require
local L5_139956, L6_139957 = L5_139956("model.pet"), "model.pet"
L6_139957 = require
L6_139957 = L6_139957("model.titan")
local L7_139958 = L0_139951.class, L9_139960
local L7_139958, L8_139959 = L7_139958(L9_139960), L9_139960
L8_139959 = {}
L8_139959.unit_id = {type = "number"}
L7_139958.arguments_def = L8_139959

function L8_139959(A0_139961, A1_139962)
  local L3_139963 = L7_139958.baseclass._init, A0_139961, "update_unit_paragon"
  local L4_139964 = A0_139961, "update_unit_paragon", A1_139962
  L3_139963(L4_139964, "update_unit_paragon", A1_139962)
  local L5_139965 = "update_unit_paragon"
end

L7_139958._init = L8_139959

function L8_139959(A0_139966, A1_139967)
  local L2_139968, L3_139969, L4_139970
  L2_139968 = A0_139966.args
  local L2_139968, L10_139976, L11_139977, L12_139978, L13_139979, L14_139980 = L2_139968.unit_id, nil, nil, nil, nil, nil
  L3_139969 = L3_139954.units
  L3_139969 = L3_139969.by_id
  L3_139969 = L3_139969[L2_139968]
  L4_139970 = nil
  L10_139976 = L3_139969.unit_type
  L11_139977 = L2_139953.unit_type
  L11_139977 = L11_139977.hero
  if L10_139976 == L11_139977 then
    L10_139976 = A1_139967.ds
    L10_139976 = L10_139976.heroes
    L4_139970 = L10_139976[L2_139968]
    L10_139976 = L4_139955.check_hero_exist
    L11_139977 = A1_139967
    L12_139978 = L2_139968
    L10_139976(L11_139977, L12_139978)
  else
    L10_139976 = L3_139969.unit_type
    L11_139977 = L2_139953.unit_type
    L11_139977 = L11_139977.pet
    if L10_139976 == L11_139977 then
      L10_139976 = A1_139967.ds
      L10_139976 = L10_139976.pets
      L4_139970 = L10_139976[L2_139968]
      L10_139976 = L5_139956.check_pet_exist
      L11_139977 = A1_139967
      L12_139978 = L2_139968
      L10_139976(L11_139977, L12_139978)
    else
      L10_139976 = L3_139969.unit_type
      L11_139977 = L2_139953.unit_type
      L11_139977 = L11_139977.titan
      if L10_139976 == L11_139977 then
        L10_139976 = A1_139967.ds
        L10_139976 = L10_139976.titans
        L4_139970 = L10_139976[L2_139968]
        L10_139976 = L6_139957.check_exist
        L11_139977 = A1_139967
        L12_139978 = L2_139968
        L10_139976(L11_139977, L12_139978)
      end
    end
  end
  L10_139976 = L3_139969.paragon_def
  if not L10_139976 then
    L11_139977 = A0_139966.throw
    L12_139978 = "def not found"
    L11_139977(L12_139978)
  end
  L11_139977 = L4_139970.paragon
  L12_139978 = L3_139954.paragon_upgrade
  L12_139978 = L12_139978.by_level
  L13_139979 = L11_139977 + 1
  L12_139978 = L12_139978[L13_139979]
  if not L12_139978 then
    L13_139979 = A0_139966.throw
    L14_139980 = "update_def not found"
    L13_139979(L14_139980)
  end
  L13_139979 = L4_139970.rank
  L14_139980 = L12_139978.rank
  if L13_139979 < L14_139980 then
    L13_139979 = A0_139966.throw
    L14_139980 = "need up unit rank"
    L13_139979(L14_139980)
  end
  L13_139979 = L12_139978.gold
  L14_139980 = L12_139978.paragon_mana
  if L13_139979 > A1_139967.ds.user.resources.gold or L14_139980 > A1_139967.ds.user.resources.paragon_mana or (L12_139978.paragon_mana2 or 0) > A1_139967.ds.user.resources.paragon_mana2 then
  end
  if 0 < (L12_139978.paragon_mana2 or 0) then
  end
  local L15_139981 = L12_139978.paragon_mana2 or 0, A1_139967.ds.user, A1_139967.ds.user.resources.gold, A1_139967.ds.user.resources.paragon_mana, A1_139967.ds.user.resources.paragon_mana2, require("utils.unit_utils").get_team_power, {
    L4_139970:dump()
  }
  local L16_139982 = A1_139967.ds.user, A1_139967.ds.user.resources.gold, A1_139967.ds.user.resources.paragon_mana, A1_139967.ds.user.resources.paragon_mana2, require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), require("utils.unit_utils").get_team_power, {
    L4_139970:dump()
  }
  local L17_139983, L18_139984 = A1_139967.ds.user.resources.gold, A1_139967.ds.user.resources.paragon_mana, A1_139967.ds.user.resources.paragon_mana2, require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), A0_139966.emmit_quest_event, A0_139966, "event_upgrade_unit_paragon"
  local L19_139985 = A1_139967.ds.user.resources.paragon_mana2, require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), A0_139966.emmit_quest_event, A0_139966, "event_upgrade_unit_paragon", {count = 1}
  local L20_139986 = require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), require("utils.unit_utils").get_team_power({
    L4_139970:dump()
  }), A0_139966:emmit_quest_event("event_upgrade_unit_paragon", {count = 1})
end

L7_139958.execute_impl = L8_139959
return L7_139958
