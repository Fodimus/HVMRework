local L0_185333 = require, "utils.common"
local L0_185333, L1_185334 = L0_185333("utils.common"), "utils.common"
L1_185334 = require
L1_185334 = L1_185334("tutorial.isometric.quests.base")
local L2_185335 = L0_185333.class, L1_185334
local L2_185335, L3_185336 = L2_185335(L1_185334), L1_185334

function L3_185336(A0_185337)
  L2_185335.baseclass.start(A0_185337)
  A0_185337._play_thread = Sandbox.LuaThread(function()
    while true do
      coroutine.yield()
    end
    local L1_185341 = A0_185337.complete, A0_185337, {}
    L1_185341(A0_185337, {})
    local L2_185342 = A0_185337
  end)
  local L1_185338, L2_185339 = A0_185337.thread.AddThread, A0_185337.thread, A0_185337._play_thread
  L1_185338(L2_185339, A0_185337._play_thread)
  local L3_185340 = A0_185337._play_thread
end

L2_185335.start = L3_185336
return L2_185335
