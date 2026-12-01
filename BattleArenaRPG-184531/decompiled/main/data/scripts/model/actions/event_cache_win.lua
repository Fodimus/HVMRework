local L0_110758, L2_110760 = require, "utils.common"
L0_110758 = L0_110758(L2_110760)
L2_110760 = L0_110758.class
local L3_110761 = require("model.actions.event_cache")
L2_110760 = L2_110760(L3_110761, require("model.actions.event_cache"))
L2_110760.name = "event_cache_win"

function L3_110761(A0_110762, A1_110763)
  local L2_110764 = A0_110762.root:get_context():get_platform()
  if L2_110764 ~= "winrt" then
    L2_110764 = false
    return L2_110764
  end
  L2_110764 = A0_110762.root
  L2_110764 = L2_110764.actions
  L2_110764 = L2_110764.event_cache
  local L3_110765 = L1_110759.baseclass.baseclass.get_info, L2_110764
  L3_110765 = L3_110765(L2_110764, A1_110763)
  if L3_110765.active and L2_110764.start_id == L3_110765.def.id then
    return false, L3_110765.end_at + 1
  end
  local L4_110766 = L1_110759.baseclass.need_start, A0_110762
  local L5_110767 = A0_110762, A1_110763
  do return L4_110766(L5_110767, A1_110763) end
  local L6_110768 = A1_110763
end

L2_110760.need_start = L3_110761

function L3_110761(A0_110769, A1_110770)
  local L2_110771 = L1_110759.baseclass.get_info, A0_110769
  L2_110771 = L2_110771(A0_110769, A1_110770)
  local L3_110772, L4_110773 = A0_110769.root:get_context():get_platform(), A0_110769.root:get_context()
  if L3_110772 ~= "winrt" then
    L2_110771.active = false
    L2_110771.start_at = nil
    L2_110771.end_at = nil
  end
  return L2_110771
end

L2_110760.get_info = L3_110761
return L2_110760
