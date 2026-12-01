local L0_131609, L5_131614 = require, "utils.common"
L0_131609 = L0_131609(L5_131614)
L5_131614 = require
local L5_131614, L2_131611 = L5_131614("model.commands.base"), "model.commands.base"
L2_131611 = require
L2_131611 = L2_131611("model.defs")
local L3_131612 = L0_131609.class, L5_131614
local L3_131612, L4_131613 = L3_131612(L5_131614), L5_131614
L4_131613 = {}
L4_131613.level = {type = "number"}
L3_131612.arguments_def = L4_131613

function L4_131613(A0_131615, A1_131616)
  local L3_131617 = L3_131612.baseclass._init, A0_131615, "generate_spaceport_map"
  local L4_131618 = A0_131615, "generate_spaceport_map", A1_131616
  L3_131617(L4_131618, "generate_spaceport_map", A1_131616)
  local L5_131619 = "generate_spaceport_map"
end

L3_131612._init = L4_131613

function L4_131613(A0_131620, A1_131621)
  local L2_131622
  L2_131622 = A1_131621.ds
  L2_131622 = L2_131622.user
  L2_131622 = L2_131622.spaceport
  if L2_131622:get_max_level() < A0_131620.args.level then
    A0_131620.throw("locked spaceport level")
  end
  if not A1_131621.ds.user:check_area_unlock("spaceport") then
    A0_131620.throw("spaceport locked")
  end
  if L2_131622.last_map_generated ~= 0 then
    A0_131620.throw("already generated")
  end
  L2_131622.last_map_generated = A1_131621.exec_time
  A1_131621.ds.spaceport_map:create_map(A0_131620.args.level)
  A1_131621.data_storage:remove_key("spaceport_heroes")
  A1_131621.data_storage:remove_key("mercenaries", "spaceport")
  local L6_131626 = A1_131621.data_storage.remove_key
  L6_131626 = A1_131621.ds
  L6_131626 = L6_131626.user
  L6_131626 = L6_131626.pvp_arena
  L6_131626 = L6_131626.get_current_league_level
  local L4_131624 = L6_131626, A1_131621.exec_time
  local L6_131626, L4_131624, L5_131625 = L6_131626(L4_131624, A1_131621.exec_time)
  L2_131622.chest_level = L4_131624
end

L3_131612.execute_impl = L4_131613
return L3_131612
