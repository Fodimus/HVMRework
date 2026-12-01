local L0_117754, L3_117757 = require, "utils.common"
L0_117754 = L0_117754(L3_117757)
L3_117757 = require
local L3_117757, L2_117756 = L3_117757("model.defs"), "model.defs"
L2_117756 = L0_117754.class
local L4_117758 = require("model.actions.timetable_base")
L2_117756 = L2_117756(L4_117758, require("model.actions.timetable_base"))
L2_117756.name = "twiste_choose"

function L4_117758(A0_117759, A1_117760)
  local L2_117761, L3_117762, L4_117763, L5_117764
  L2_117761 = L1_117755.action_settings
  L2_117761 = L2_117761.twiste_choose_global_time
  if L2_117761 then
    L3_117762 = 0
    if L3_117762 then
      goto lbl_12
    end
  end
  L3_117762 = A0_117759.root
  L3_117762 = L3_117762.user
  L3_117762 = L3_117762.stats
  L3_117762 = L3_117762.tz
  ::lbl_12::
  L4_117763 = A1_117760 + L3_117762
  L5_117764 = L3_117762
  return L4_117763, L5_117764
end

L2_117756.get_local_time = L4_117758

function L4_117758(A0_117765, A1_117766)
  local L2_117767, L3_117768 = A0_117765.get_info, A0_117765, A1_117766
  local L2_117767, L4_117769 = L2_117767(L3_117768, A1_117766), A1_117766
  L3_117768 = A0_117765.start_id
  L4_117769 = L2_117767.def
  L4_117769 = L4_117769.id
  L3_117768 = L3_117768 == L4_117769
  L4_117769 = L2_117767.active
  L4_117769 = L4_117769 and not L3_117768
  if L4_117769 then
    local L5_117770 = A0_117765.root:get_context()
    local L6_117771 = A0_117765.check_associated_action, A0_117765, L5_117770
    L6_117771 = L6_117771(A0_117765, L5_117770, A1_117766)
    if not L6_117771 then
      local L7_117772, L8_117773 = A0_117765.get_associated_finish, A0_117765, L5_117770
      local L7_117772, L9_117774 = L7_117772(L8_117773, L5_117770), L5_117770
      L8_117773 = false
      L9_117774 = L7_117772
      return L8_117773, L9_117774
    end
  end
  L5_117770 = L4_117769
  L6_117771 = L2_117767.next_start
  return L5_117770, L6_117771
end

L2_117756.need_start = L4_117758

function L4_117758(A0_117775, A1_117776)
  local L2_117777
  L2_117777 = A1_117776.exec_time
  if not A0_117775:need_start(L2_117777) then
    log.info("[twiste_choose] false attempt to start")
    return
  end
  local L3_117778, L4_117779 = A0_117775.get_info, A0_117775, L2_117777
  L3_117778 = L3_117778(L4_117779, L2_117777)
  L4_117779 = A1_117776.ds
  L4_117779 = L4_117779.twiste_choose
  A0_117775.start_id = L3_117778.def.id
  local L5_117780, L6_117781 = L4_117779.on_start, L4_117779, A1_117776
  local L7_117782 = A1_117776, L3_117778
  L5_117780(L6_117781, L7_117782, L3_117778)
  local L8_117783 = L3_117778
end

L2_117756.start = L4_117758

function L4_117758(A0_117784, A1_117785, A2_117786)
  return true
end

L2_117756.check_associated_action = L4_117758

function L4_117758(A0_117787, A1_117788)
  do return A1_117788.model.actions.vip_cache:get_finish_time() end
  local L3_117789, L4_117790 = A1_117788.model.actions.vip_cache, A1_117788.model.actions.vip_cache.get_finish_time
end

L2_117756.get_associated_finish = L4_117758

function L4_117758(A0_117791, A1_117792)
  local L2_117793, L3_117794 = A0_117791.get_info, A0_117791, A1_117792
  local L2_117793, L4_117795 = L2_117793(L3_117794, A1_117792), A1_117792
  L3_117794 = L2_117793.active
  if L3_117794 then
    L3_117794 = A0_117791.start_id
    L4_117795 = L2_117793.def
    L4_117795 = L4_117795.id
  end
  L3_117794 = L3_117794 == L4_117795 or false
  return L3_117794
end

L2_117756.is_active = L4_117758
return L2_117756
