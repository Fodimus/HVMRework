local L0_185633 = require, "utils.common"
local L0_185633, L1_185634 = L0_185633("utils.common"), "utils.common"
L1_185634 = require
L1_185634 = L1_185634("tutorial.isometric.quests.base")
local L2_185635 = L0_185633.class, L1_185634
local L2_185635, L3_185636 = L2_185635(L1_185634), L1_185634

function L3_185636(A0_185637)
  L2_185635.baseclass.start(A0_185637)
  A0_185637._play_thread = Sandbox.LuaThread(function()
    while true do
      coroutine.yield()
    end
    local L1_185641 = A0_185637.complete, A0_185637, {}
    L1_185641(A0_185637, {})
    local L2_185642 = A0_185637
  end)
  local L1_185638, L2_185639 = A0_185637.thread.AddThread, A0_185637.thread, A0_185637._play_thread
  L1_185638(L2_185639, A0_185637._play_thread)
  local L3_185640 = A0_185637._play_thread
end

L2_185635.start = L3_185636
return L2_185635
