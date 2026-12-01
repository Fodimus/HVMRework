local L0_172636, L3_172639 = require, "utils.time"
L0_172636 = L0_172636(L3_172639)
L3_172639 = require
local L3_172639, L2_172638 = L3_172639("model.defs"), "model.defs"
L2_172638 = {}

function L2_172638.day_reset_time()
  local L0_172640, L1_172641
  L0_172640 = L1_172637.settings
  L0_172640 = L0_172640.day_reset
  L0_172640 = L0_172640 or 0
  return L0_172640
end

function L2_172638.used(A0_172642, A1_172643, A2_172644, A3_172645)
  local L4_172646
  L4_172646 = A3_172645 or 1
  local L5_172647 = A0_172642.get_used_count, A0_172642, A1_172643
  L5_172647 = L5_172647(A0_172642, A1_172643)
  L5_172647 = L5_172647 + L4_172646
  if A0_172642.def.count and A0_172642.def.count ~= 0 and L5_172647 > A0_172642.def.count then
    local L6_172648 = A2_172644.throw, "use count limit"
    L6_172648("use count limit")
    local L7_172649 = "use count limit"
  end
  A0_172642.count = L5_172647
  A0_172642.used_at = A1_172643
end

function L2_172638.get_used_count(A0_172650, A1_172651)
  local L2_172652
  L2_172652 = A0_172650.count
  local L3_172653 = A0_172650.root:get_context()
  local L4_172654 = L3_172653.get_begin_of_local_day, L3_172653, A0_172650.day_reset_time
  L4_172654 = L4_172654(L3_172653, A0_172650.day_reset_time(), A1_172651)
  local L5_172655, L6_172656 = L3_172653.get_begin_of_local_day, L3_172653, A0_172650.day_reset_time
  local L7_172657 = A0_172650.day_reset_time(), A0_172650.used_at
  local L5_172655, L8_172658 = L5_172655(L6_172656, L7_172657, A0_172650.used_at), A0_172650.used_at
  if L4_172654 > L5_172655 then
    L6_172656 = 0
    return L6_172656
  end
  return L2_172652
end

function L2_172638.available(A0_172659, A1_172660)
  local L2_172661
  L2_172661 = A0_172659.def
  L2_172661 = L2_172661.count
  if L2_172661 then
    L2_172661 = A0_172659.def
    L2_172661 = L2_172661.count
    if L2_172661 ~= 0 then
      goto lbl_11
    end
  end
  L2_172661 = true
  do return L2_172661 end
  ::lbl_11::
  L2_172661 = A0_172659.used_at
  L2_172661 = A1_172660 - L2_172661
  if A0_172659.def.timeout and L2_172661 < A0_172659.def.timeout then
    return false
  end
  local L3_172662, L4_172663 = A0_172659.get_used_count, A0_172659, A1_172660
  local L3_172662, L5_172664 = L3_172662(L4_172663, A1_172660), A1_172660
  L4_172663 = A0_172659.def
  L4_172663 = L4_172663.count
  if L3_172662 >= L4_172663 then
    L4_172663 = false
    return L4_172663
  end
  L4_172663 = true
  return L4_172663
end

function L2_172638.get_lost_time(A0_172665, A1_172666)
  if not A0_172665.def.count or A0_172665.def.count == 0 then
    return nil
  end
  local L2_172667, L3_172668 = A0_172665.get_used_count, A0_172665, A1_172666
  local L2_172667, L4_172669 = L2_172667(L3_172668, A1_172666), A1_172666
  L3_172668 = A0_172665.def
  L3_172668 = L3_172668.count
  if L2_172667 >= L3_172668 then
    L3_172668 = nil
    return L3_172668
  end
  L3_172668 = A0_172665.used_at
  L3_172668 = A1_172666 - L3_172668
  L4_172669 = A0_172665.def
  L4_172669 = L4_172669.timeout
  if L4_172669 then
    L4_172669 = A0_172665.def
    L4_172669 = L4_172669.timeout
    L4_172669 = L4_172669 - L3_172668
    if 0 <= L4_172669 then
      L4_172669 = A0_172665.def
      L4_172669 = L4_172669.timeout
      L4_172669 = L4_172669 - L3_172668
      return L4_172669
    end
  end
  L4_172669 = nil
  return L4_172669
end

return L2_172638
