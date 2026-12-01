local L0_139664, L5_139669 = require, "utils.common"
L0_139664 = L0_139664(L5_139669)
L5_139669 = require
local L5_139669, L2_139666 = L5_139669("model.commands.base"), "model.commands.base"
L2_139666 = require
L2_139666 = L2_139666("model.defs")
local L3_139667 = L0_139664.class, L5_139669
local L3_139667, L4_139668 = L3_139667(L5_139669), L5_139669
L4_139668 = {}
L4_139668.season_id = {type = "number"}
L4_139668.fame_from = {type = "number", optional = true}
L4_139668.fame_to = {type = "number", optional = true}
L3_139667.arguments_def = L4_139668

function L4_139668(A0_139670, A1_139671)
  local L3_139672 = L3_139667.baseclass._init, A0_139670, "trophy_road_start"
  local L4_139673 = A0_139670, "trophy_road_start", A1_139671
  L3_139672(L4_139673, "trophy_road_start", A1_139671)
  local L5_139674 = "trophy_road_start"
end

L3_139667._init = L4_139668

function L4_139668(A0_139675, A1_139676)
  if not A1_139676.ds.trophy_road:need_start(A1_139676.exec_time, A0_139675.args.season_id) then
    log.error("dont need start")
    return
  end
  if A0_139675.args.fame_from and A0_139675.args.fame_to then
    A1_139676.ds.trophy_road:change_raiting_server(A0_139675.args.fame_from, A0_139675.args.fame_to)
    A1_139676.ds.trophy_road:start_season(A1_139676.exec_time, A0_139675.args.season_id)
    return
  end
  local L2_139677 = A1_139676.ds.trophy_road.get_current, A1_139676.ds.trophy_road, A1_139676.exec_time
  L2_139677 = L2_139677(A1_139676.ds.trophy_road, A1_139676.exec_time)
  if L2_139677 ~= A0_139675.args.season_id then
    log.error("season not active")
    return
  end
  local L6_139681 = A1_139676.ds.trophy_road:start_season(A1_139676.exec_time, A0_139675.args.season_id)
  if L6_139681 then
    L6_139681 = A1_139676.ds
    L6_139681 = L6_139681.trophy_road
    L6_139681 = L6_139681.change_raiting_client
    local L4_139679 = L6_139681, A0_139675.args
    L6_139681(L4_139679, A0_139675.args.season_id)
    local L5_139680 = A0_139675.args.season_id
  end
end

L3_139667.execute_impl = L4_139668
return L3_139667
