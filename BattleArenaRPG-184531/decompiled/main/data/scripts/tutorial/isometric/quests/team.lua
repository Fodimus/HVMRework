local L0_185623 = require, "utils.common"
local L0_185623, L1_185624 = L0_185623("utils.common"), "utils.common"
L1_185624 = require
L1_185624 = L1_185624("tutorial.isometric.quests.base")
local L2_185625 = L0_185623.class, L1_185624
local L2_185625, L3_185626 = L2_185625(L1_185624), L1_185624

function L3_185626(A0_185627)
  L2_185625.baseclass.start(A0_185627)
  A0_185627._play_thread = Sandbox.LuaThread(function()
    while true do
      coroutine.yield()
    end
    local L1_185631 = A0_185627.complete, A0_185627, {}
    L1_185631(A0_185627, {})
    local L2_185632 = A0_185627
  end)
  local L1_185628, L2_185629 = A0_185627.thread.AddThread, A0_185627.thread, A0_185627._play_thread
  L1_185628(L2_185629, A0_185627._play_thread)
  local L3_185630 = A0_185627._play_thread
end

L2_185625.start = L3_185626
return L2_185625
