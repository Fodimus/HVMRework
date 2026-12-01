local L0_159691, L4_159695, L5_159696 = require, "utils.common", nil
L0_159691 = L0_159691(L4_159695)
L4_159695 = require
L5_159696 = "model.defs"
L4_159695 = L4_159695(L5_159696)
L5_159696 = require
local L5_159696, L3_159694 = L5_159696("model.constants"), "model.constants"
L3_159694 = {}

function L3_159694.need_reset(A0_159697, A1_159698)
  local L2_159699 = A0_159697.root:get_context()
  local L3_159700, L4_159701 = L2_159699.get_begin_of_local_day, L2_159699, 0
  local L5_159702 = 0, A0_159697.last_reset
  local L7_159704 = A0_159697.last_reset + L4_159695
  L3_159700 = L3_159700(L4_159701, L5_159702, L7_159704)
  L4_159701 = A1_159698 >= L3_159700
  return L4_159701
end

function L3_159694.is_action_available(A0_159705, A1_159706)
  local L2_159707, L3_159708 = A0_159705.need_reset, A0_159705, A1_159706
  local L2_159707, L4_159709 = L2_159707(L3_159708, A1_159706), A1_159706
  if L2_159707 then
    L2_159707 = true
    return L2_159707
  end
  L2_159707 = A0_159705.long_count
  L3_159708 = L1_159692.settings
  L3_159708 = L3_159708.moderator_long_ban_limit
  if L2_159707 >= L3_159708 then
    L2_159707 = false
    return L2_159707
  end
  L2_159707 = A0_159705.short_count
  L3_159708 = L1_159692.settings
  L3_159708 = L3_159708.moderator_short_ban_limit
  if L2_159707 >= L3_159708 then
    L2_159707 = false
    return L2_159707
  end
  L2_159707 = A0_159705.notice_count
  L3_159708 = L1_159692.settings
  L3_159708 = L3_159708.moderator_notice_limit
  if L2_159707 >= L3_159708 then
    L2_159707 = false
    return L2_159707
  end
  L2_159707 = true
  return L2_159707
end

function L3_159694.do_action(A0_159710, A1_159711, A2_159712, A3_159713)
  if not A0_159710:is_action_available(A2_159712.exec_time) then
    A1_159711.throw("moderator limit exceeds")
  end
  if A0_159710:need_reset(A2_159712.exec_time) then
    A0_159710:reset_limits(A2_159712)
  end
  local L6_159714 = A3_159713 .. "_count", A3_159713 .. "_count"
  A0_159710[L6_159714] = A0_159710[A3_159713 .. "_count"] + 1
end

function L3_159694.reset_limits(A0_159715, A1_159716)
  A0_159715.long_count = 0
  A0_159715.short_count = 0
  A0_159715.notice_count = 0
  local L2_159717, L3_159718 = A1_159716.get_begin_of_local_day, A1_159716, 0
  local L4_159719 = 0, A1_159716.exec_time
  local L2_159717, L5_159720 = L2_159717(L3_159718, L4_159719, A1_159716.exec_time), A1_159716.exec_time
  A0_159715.last_reset = L2_159717
end

return L3_159694
