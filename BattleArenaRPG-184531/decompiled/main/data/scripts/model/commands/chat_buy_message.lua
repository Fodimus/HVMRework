local L0_128784 = require, "utils.common"
local L0_128784, L1_128785 = L0_128784("utils.common"), "utils.common"
L1_128785 = require
local L1_128785, L2_128786 = L1_128785("model.constants"), "model.constants"
L2_128786 = require
L2_128786 = L2_128786("model.commands.base")
local L3_128787 = L0_128784.class, L2_128786
local L3_128787, L4_128788 = L3_128787(L2_128786), L2_128786
L4_128788 = {}
L3_128787.arguments_def = L4_128788

function L4_128788(A0_128789, A1_128790)
  local L3_128791 = L3_128787.baseclass._init, A0_128789, "chat_buy_message"
  local L4_128792 = A0_128789, "chat_buy_message", A1_128790
  L3_128791(L4_128792, "chat_buy_message", A1_128790)
  local L5_128793 = "chat_buy_message"
end

L3_128787._init = L4_128788

function L4_128788(A0_128794, A1_128795)
  local L2_128796, L3_128797
  L2_128796 = A1_128795.ds
  local L2_128796, L10_128804 = L2_128796.chat, nil
  L3_128797 = A1_128795.exec_time
  L10_128804 = L2_128796.can_post
  L10_128804 = L10_128804(L2_128796, L3_128797)
  if L10_128804 then
    L10_128804 = A0_128794.throw
    L10_128804("can post")
  end
  L10_128804 = L1_128785.chat_messages_cost
  local L5_128799 = A1_128795.data_storage.get, A1_128795.data_storage, "user"
  local L8_128802 = A1_128795.data_storage, "user", "resources", "gems"
  L5_128799 = L5_128799(L8_128802, "user", "resources", "gems")
  if L10_128804 > L5_128799 then
    L8_128802 = A0_128794.throw
    L8_128802("not enough gems")
  end
  L8_128802 = A1_128795.ds
  L8_128802 = L8_128802.user
  L8_128802 = L8_128802.spend_gems
  local L7_128801 = L8_128802, L1_128785.chat_messages_cost
  L8_128802(L7_128801, L1_128785.chat_messages_cost, A0_128794)
  local L9_128803 = L1_128785.chat_messages_cost
  L8_128802 = A1_128795.data_storage
  L7_128801 = L8_128802
  L8_128802 = L8_128802.add
  L9_128803 = "chat"
  local L11_128805, L12_128806 = "common", "msg_bought"
  L8_128802(L7_128801, L9_128803, L11_128805, L12_128806, L2_128796:get_limit())
end

L3_128787.execute_impl = L4_128788
return L3_128787
