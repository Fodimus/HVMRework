local L0_132778, L4_132782 = require, "utils.common"
L0_132778 = L0_132778(L4_132782)
L4_132782 = require
L4_132782 = L4_132782("model.commands.base")
local L2_132780 = L0_132778.class, L4_132782
local L2_132780, L3_132781 = L2_132780(L4_132782), L4_132782

function L3_132781(A0_132783, A1_132784)
  local L3_132785 = L2_132780.baseclass._init, A0_132783, "moderate_user_chat"
  local L4_132786 = A0_132783, "moderate_user_chat", A1_132784
  L3_132785(L4_132786, "moderate_user_chat", A1_132784)
  local L5_132787 = "moderate_user_chat"
end

L2_132780._init = L3_132781
L3_132781 = {}
L3_132781.type = {type = "string"}
L3_132781.uid = {type = "string"}
L3_132781.room = {type = "string"}
L3_132781.reason = {type = "number"}
L3_132781.messages = {type = "table"}
L2_132780.arguments_def = L3_132781

function L3_132781(A0_132788, A1_132789)
  local L2_132790
  L2_132790 = A0_132788.args
  L2_132790 = L2_132790.type
  local L3_132791, L4_132792 = A1_132789.ds.user.moderator.do_action, A1_132789.ds.user.moderator, A0_132788
  local L5_132793 = A0_132788, A1_132789
  local L6_132794 = A1_132789, L2_132790
  L3_132791(L4_132792, L5_132793, L6_132794, L2_132790)
  local L7_132795 = L2_132790
end

L2_132780.execute_impl = L3_132781
return L2_132780
