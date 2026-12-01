local L0_254920 = require, "utils.common"
local L0_254920, L1_254921 = L0_254920("utils.common"), "utils.common"
L1_254921 = require
L1_254921 = L1_254921("window.guild.festive_event.members_modal")
local L2_254922 = L0_254920.class, L1_254921
local L2_254922, L3_254923 = L2_254922(L1_254921), L1_254921
L2_254922.name = "guild_members_modal_common"

function L3_254923(A0_254924, A1_254925)
  local L3_254926 = L2_254922.baseclass._init, A0_254924, A1_254925
  L3_254926(A0_254924, A1_254925)
  local L4_254927 = A0_254924
  A0_254924.layout = "ui/guild/festive_event/members_window_common.layout"
  A0_254924.cell_layout = "ui/guild/festive_event/memeber_item_common.layout"
end

L2_254922._init = L3_254923
return L2_254922
