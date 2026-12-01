local L0_166359 = require, "utils.common"
local L0_166359, L1_166360 = L0_166359("utils.common"), "utils.common"
L1_166360 = require
local L1_166360, L2_166361 = L1_166360("model.quest"), "model.quest"
L2_166361 = require
L2_166361 = L2_166361("utils.time")
local L3_166362 = L0_166359.class, L1_166360
local L3_166362, L4_166363 = L3_166362(L1_166360), L1_166360

function L4_166363(A0_166364)
  local L1_166365 = L3_166362.baseclass.start, A0_166364
  L1_166365(A0_166364)
  L1_166365 = A0_166364.root
  L1_166365 = L1_166365.user
  L1_166365 = L1_166365.stats
  L1_166365 = L1_166365.start_quests_at
  local L2_166366, L3_166367 = A0_166364.root:get_command_exec_time(), A0_166364.root
  if L1_166365 == 0 then
    L3_166367 = L2_166361.day_start_time
    local L3_166367, L4_166368 = L3_166367(L2_166366), L2_166366
    L4_166368 = A0_166364.root
    L4_166368 = L4_166368.user
    L4_166368 = L4_166368.stats
    L4_166368 = L4_166368.tz
    L1_166365 = L3_166367 + L4_166368
    L3_166367 = A0_166364.root
    L3_166367 = L3_166367.user
    L3_166367 = L3_166367.stats
    L3_166367.start_quests_at = L1_166365
  end
end

L3_166362.start = L4_166363
return L3_166362
