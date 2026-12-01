local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.type = "string"
L3_1.type = L4_1
L2_1.arguments_def = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "chat_message"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.args
  L2_2 = L2_2.type
  if L2_2 == "global" then
    L2_2 = A1_2.ds
    L2_2 = L2_2.chat
    L3_2 = A1_2.exec_time
    L5_2 = L2_2
    L4_2 = L2_2.can_post
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = A0_2.throw
      L5_2 = "cannot post"
      L4_2(L5_2)
    end
    L5_2 = L2_2
    L4_2 = L2_2.post_global
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  else
    L2_2 = A0_2.throw
    L3_2 = "unknown chat type"
    L2_2(L3_2)
  end
end

L2_1.execute_impl = L3_1
return L2_1
