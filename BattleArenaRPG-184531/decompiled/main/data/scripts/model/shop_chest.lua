local L0_164715, L4_164719 = require, "utils.common"
L0_164715 = L0_164715(L4_164719)
L4_164719 = require
local L4_164719, L2_164717 = L4_164719("model.defs"), "model.defs"
L2_164717 = require
local L2_164717, L3_164718 = L2_164717("utils.time"), "utils.time"
L3_164718 = {}

function L3_164718.day_reset_time()
  local L0_164720, L1_164721
  L0_164720 = L1_164716.settings
  L0_164720 = L0_164720.day_reset
  L0_164720 = L0_164720 or 0
  return L0_164720
end

function L3_164718.taken_today(A0_164722, A1_164723)
  local L2_164724 = A0_164722.root:get_context()
  local L3_164725, L4_164726 = L2_164724.get_begin_of_local_day, L2_164724, A0_164722.day_reset_time
  local L5_164727 = A0_164722.day_reset_time(), A1_164723
  local L3_164725, L6_164728 = L3_164725(L4_164726, L5_164727, A1_164723), A1_164723
  L4_164726 = A0_164722.last_taken_at
  if L3_164725 > L4_164726 then
    L4_164726 = 0
    return L4_164726
  end
  L4_164726 = A0_164722.taken_during_day
  return L4_164726
end

function L3_164718.on_chest_opened(A0_164729, A1_164730)
  local L4_164731 = A0_164729:taken_today(A1_164730)
  L4_164731 = L4_164731 + 1
  A0_164729.last_taken_at = A1_164730
  A0_164729.taken_during_day = L4_164731
end

function L3_164718.is_available(A0_164732, A1_164733)
  local L2_164734 = A0_164732:get_max()
  if L2_164734 == -1 then
    return true
  end
  local L3_164735, L4_164736 = A0_164732.taken_today, A0_164732, A1_164733
  local L3_164735, L5_164737 = L3_164735(L4_164736, A1_164733), A1_164733
  L4_164736 = L2_164734 > L3_164735
  return L4_164736
end

function L3_164718.get_max(A0_164738)
  local L3_164741 = A0_164738.root.user
  L3_164741 = L3_164741.get_vip_level_settings
  local L3_164741, L2_164740 = L3_164741(L3_164741), L3_164741
  L2_164740 = L3_164741.shop_chest_max_buy
  L2_164740 = L2_164740.by_chest_type
  L2_164740 = L2_164740[A0_164738.def.type]
  return L2_164740 and L2_164740.max_buy or -1
end

return L3_164718
