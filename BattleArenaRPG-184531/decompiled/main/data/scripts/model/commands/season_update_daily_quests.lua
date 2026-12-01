local L0_134557 = require, "utils.common"
local L0_134557, L1_134558 = L0_134557("utils.common"), "utils.common"
L1_134558 = require
local L1_134558, L2_134559 = L1_134558("model.commands.base"), "model.commands.base"
L2_134559 = require
local L2_134559, L3_134560 = L2_134559("model.constants"), "model.constants"
L3_134560 = require
local L3_134560, L4_134561 = L3_134560("model.defs"), "model.defs"
L4_134561 = require
L4_134561 = L4_134561("model.season_battle.season_battle")
local L5_134562 = L0_134557.class, L1_134558
local L5_134562, L6_134563 = L5_134562(L1_134558), L1_134558
L6_134563 = {}
L5_134562.arguments_def = L6_134563

function L6_134563(A0_134564, A1_134565)
  local L3_134566 = L5_134562.baseclass._init, A0_134564, "season_update_daily_quests"
  local L4_134567 = A0_134564, "season_update_daily_quests", A1_134565
  L3_134566(L4_134567, "season_update_daily_quests", A1_134565)
  local L5_134568 = "season_update_daily_quests"
end

L5_134562._init = L6_134563

function L6_134563(A0_134569, A1_134570)
  if not A1_134570.ds.season_battle:need_update_daily_quests(A1_134570.exec_time) then
    A0_134569.throw("dnt need update")
  end
  local L3_134571 = A1_134570.ds.season_battle.update_daily_quests, A1_134570.ds.season_battle, A1_134570.exec_time
  L3_134571(A1_134570.ds.season_battle, A1_134570.exec_time)
  local L4_134572 = A1_134570.ds.season_battle
end

L5_134562.execute_impl = L6_134563
return L5_134562
