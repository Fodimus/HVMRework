local L0_185343 = require, "utils.common"
local L0_185343, L1_185344 = L0_185343("utils.common"), "utils.common"
L1_185344 = require
L1_185344 = L1_185344("tutorial.isometric.quests.base")
local L2_185345 = L0_185343.class, L1_185344
local L2_185345, L3_185346 = L2_185345(L1_185344), L1_185344

function L3_185346(A0_185347)
  L2_185345.baseclass.start(A0_185347)
  A0_185347._play_thread = Sandbox.LuaThread(function()
    while true do
      coroutine.yield()
    end
    local L1_185351 = A0_185347.complete, A0_185347, {}
    L1_185351(A0_185347, {})
    local L2_185352 = A0_185347
  end)
  local L1_185348, L2_185349 = A0_185347.thread.AddThread, A0_185347.thread, A0_185347._play_thread
  L1_185348(L2_185349, A0_185347._play_thread)
  local L3_185350 = A0_185347._play_thread
end

L2_185345.start = L3_185346
return L2_185345
