local L0_131011, L4_131015 = require, "utils.common"
L0_131011 = L0_131011(L4_131015)
L4_131015 = require
L4_131015 = L4_131015("model.commands.base")
local L2_131013 = L0_131011.class, L4_131015
local L2_131013, L3_131014 = L2_131013(L4_131015), L4_131015

function L3_131014(A0_131016, A1_131017)
  local L3_131018 = L2_131013.baseclass._init, A0_131016, "event_cache_rewards_set"
  local L4_131019 = A0_131016, "event_cache_rewards_set", A1_131017
  L3_131018(L4_131019, "event_cache_rewards_set", A1_131017)
  local L5_131020 = "event_cache_rewards_set"
end

L2_131013._init = L3_131014
L3_131014 = {}
L3_131014.rewards = {type = "table"}
L2_131013.arguments_def = L3_131014

function L3_131014(A0_131021, A1_131022)
  local L2_131023
  L2_131023 = A0_131021.args
  L2_131023 = L2_131023.rewards
  local L3_131024 = A1_131022.ds.actions.event_cache_win.is_active, A1_131022.ds.actions.event_cache_win, A1_131022.exec_time
  L3_131024 = L3_131024(A1_131022.ds.actions.event_cache_win, A1_131022.exec_time)
  if L3_131024 then
    L3_131024 = A1_131022.ds
    L3_131024 = L3_131024.actions
    L3_131024 = L3_131024.event_cache_win
    if L3_131024 then
      goto lbl_19
    end
  end
  L3_131024 = A1_131022.ds
  L3_131024 = L3_131024.actions
  L3_131024 = L3_131024.event_cache
  ::lbl_19::
  if not L3_131024:is_active(A1_131022.exec_time) then
    A0_131021.throw("action not active")
  end
  local L6_131027 = L3_131024:set_rewards(L2_131023)
  if not L6_131027 then
    L6_131027 = A0_131021.throw
    L6_131027("wrong rewards")
    local L5_131026 = "wrong rewards"
  end
end

L2_131013.execute_impl = L3_131014
return L2_131013
