local L0_187788, L3_187791 = require, "utils.common"
L0_187788 = L0_187788(L3_187791)
L3_187791 = require
L3_187791 = L3_187791("ui.string")
local L2_187790 = L0_187788.class()

function L2_187790._init(A0_187792, A1_187793)
  A0_187792.object = A1_187793.object
  A0_187792.window = A1_187793.window
  A0_187792.format = A1_187793.format or L1_187789.int_to_string
  A0_187792.value = A1_187793.value or 0
  A0_187792.target = A0_187792.value
  A0_187792.prefix = A1_187793.prefix or ""
  A0_187792.step = 1
  A0_187792.interval = 0.1
  local L2_187794, L3_187795 = A0_187792.set_caption, A0_187792, A0_187792.prefix
  local L6_187798 = A0_187792.prefix, A0_187792.format, A0_187792.value, A0_187792
  local L7_187799 = A0_187792.format(A0_187792.value, A0_187792)
  L6_187798 = L6_187798 .. L7_187799
  L2_187794(L3_187795, L6_187798)
end

function L2_187790.set_caption(A0_187800, A1_187801)
  local L2_187802
  L2_187802 = A0_187800.object
  L2_187802.caption = A1_187801
end

function L2_187790.update_thread(A0_187803, ...)
  ::lbl_1::
  repeat
    if A0_187803.target == A0_187803.value then
      goto lbl_50
    end
    if A0_187803.value < A0_187803.target then
      A0_187803.value = A0_187803.value + A0_187803.step
      if A0_187803.value > A0_187803.target then
        A0_187803.value = A0_187803.target
      end
    else
      A0_187803.value = A0_187803.value - A0_187803.step
      if A0_187803.value < A0_187803.target then
        A0_187803.value = A0_187803.target
      end
    end
    local L5_187808 = A0_187803.set_caption, A0_187803, A0_187803.prefix, A0_187803.format, A0_187803.value, A0_187803
    local L6_187809 = A0_187803, A0_187803.prefix, A0_187803.format(A0_187803.value, A0_187803)
    L5_187808(L6_187809, A0_187803.prefix .. A0_187803.format(A0_187803.value, A0_187803))
    L5_187808 = L0_187788.pause
    L6_187809 = A0_187803.interval
    L5_187808(L6_187809)
    L5_187808 = A0_187803.num_steps
    L5_187808 = L5_187808 - 1
    A0_187803.num_steps = L5_187808
    L5_187808 = A0_187803.num_steps
  until L5_187808 <= 0
  L6_187809 = A0_187803
  L5_187808 = A0_187803.update_step
  L5_187808(L6_187809)
  goto lbl_1
  ::lbl_50::
  A0_187803.thread = nil
end

function L2_187790.set_value(A0_187810, A1_187811)
  A0_187810.value = A1_187811
  A0_187810.target = A1_187811
  local L2_187812, L3_187813 = A0_187810.set_caption, A0_187810, A0_187810.prefix
  local L6_187816 = A0_187810.prefix, A0_187810.format, A0_187810.value, A0_187810
  local L7_187817 = A0_187810.format(A0_187810.value, A0_187810)
  L6_187816 = L6_187816 .. L7_187817
  L2_187812(L3_187813, L6_187816)
end

function L2_187790.force(A0_187818)
  if A0_187818.target then
    local L2_187819 = A0_187818.set_value, A0_187818, A0_187818.target
    L2_187819(A0_187818, A0_187818.target)
    local L3_187820 = A0_187818
  end
end

function L2_187790.update_step(A0_187821)
  local L1_187822 = math.abs, A0_187821.target
  L1_187822 = L1_187822(A0_187821.target - A0_187821.value)
  if L1_187822 < 1 then
    A0_187821.num_steps = 1
    A0_187821.step = 1
    return
  end
  if A0_187821.default_step then
    A0_187821.step = A0_187821.default_step
  elseif 10000000 <= L1_187822 then
    A0_187821.step = 10000000
  elseif 1000000 <= L1_187822 then
    A0_187821.step = 1000000
  elseif 100000 <= L1_187822 then
    A0_187821.step = 100000
  elseif 10000 <= L1_187822 then
    A0_187821.step = 10000
  elseif 1000 <= L1_187822 then
    A0_187821.step = 1000
  elseif 100 <= L1_187822 then
    A0_187821.step = 100
  elseif 10 <= L1_187822 then
    A0_187821.step = 10
  else
    A0_187821.step = 1
  end
  local L2_187823 = math.floor, A0_187821.step
  local L2_187823, L3_187824 = L2_187823(L1_187822 / A0_187821.step), L1_187822 / A0_187821.step
  A0_187821.num_steps = L2_187823
  L2_187823 = A0_187821.step
  if 1 < L2_187823 then
    L2_187823 = A0_187821.num_steps
    if L2_187823 < 5 then
      L2_187823 = A0_187821.step
      L2_187823 = L2_187823 / 2
      A0_187821.step = L2_187823
      L2_187823 = A0_187821.num_steps
      L2_187823 = L2_187823 * 2
      A0_187821.num_steps = L2_187823
    end
  end
end

function L2_187790.set_target(A0_187825, A1_187826)
  if A0_187825.target == A1_187826 then
    return A0_187825
  end
  A0_187825.target = A1_187826
  A0_187825:update_step()
  if not A0_187825.thread then
    A0_187825.thread = true
    if A0_187825.window then
      ;(A0_187825.window.thread or A0_187825.window.root_thread):AddThread(function()
        A0_187825:update_thread()
        local L1_187830 = A0_187825.update_thread
      end)
    else
      local L2_187827, L3_187828 = A0_187825.set_value, A0_187825, A1_187826
      L2_187827(L3_187828, A1_187826)
      local L4_187829 = A1_187826
    end
  end
  return A0_187825
end

function L2_187790.is_completed(A0_187831)
  local L1_187832
  L1_187832 = A0_187831.thread
  L1_187832 = not L1_187832
  return L1_187832
end

function L2_187790.wait(A0_187833)
  ::lbl_1::
  if A0_187833.thread then
    coroutine.yield()
    local L1_187834 = coroutine.yield
    goto lbl_1
  end
end

return L2_187790
