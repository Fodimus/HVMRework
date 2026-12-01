local L0_128182 = require, "utils.common"
local L0_128182, L1_128183 = L0_128182("utils.common"), "utils.common"
L1_128183 = require
local L1_128183, L2_128184 = L1_128183("model.commands.base"), "model.commands.base"
L2_128184 = require
L2_128184 = L2_128184("model.constants")
local L3_128185 = L0_128182.class, L1_128183
local L3_128185, L4_128186 = L3_128185(L1_128183), L1_128183
L4_128186 = {}
L3_128185.arguments_def = L4_128186

function L4_128186(A0_128187, A1_128188)
  local L3_128189 = L3_128185.baseclass._init, A0_128187, "bastion_cancel"
  local L4_128190 = A0_128187, "bastion_cancel", A1_128188
  L3_128189(L4_128190, "bastion_cancel", A1_128188)
  local L5_128191 = "bastion_cancel"
end

L3_128185._init = L4_128186

function L4_128186(A0_128192, A1_128193)
  local L2_128194
  L2_128194 = A1_128193.ds
  L2_128194 = L2_128194.bastion
  local L3_128195 = L2_128194:get_type_def()
  if not L3_128195 then
    return
  end
  if L2_128194:get_id() then
    log.info("bastion is active now")
    return
  end
  L2_128194:cancel()
  local L4_128196 = L2_128194.cancel
  L4_128196 = {}
  L4_128196.id = 0
  L4_128196.type = L2_128184.reward_type[L3_128195.join_type]
  L4_128196.amount = L3_128195.join_cost
  local L5_128197, L6_128198 = A1_128193.ds.inbox.add_mail, A1_128193.ds.inbox, {
    sender_id = A1_128193.user_id,
    title = "bastion_canceled.mail.title",
    type = L2_128184.mail_type.default_reward,
    text = "bastion_canceled.mail.text",
    created_at = A1_128193.exec_time,
    remove_at = A1_128193.exec_time + 604800,
    accept_action = "get_mail_reward",
    text_params = {
      mechanics = "bastion_close"
    }
  }
  local L8_128200 = {
    sender_id = A1_128193.user_id,
    title = "bastion_canceled.mail.title",
    type = L2_128184.mail_type.default_reward,
    text = "bastion_canceled.mail.text",
    created_at = A1_128193.exec_time,
    remove_at = A1_128193.exec_time + 604800,
    accept_action = "get_mail_reward",
    text_params = {
      mechanics = "bastion_close"
    }
  }, {L4_128196}, L4_128196
  local L9_128201 = {L4_128196}
  L8_128200.rewards = L9_128201
  L5_128197(L6_128198, L8_128200)
end

L3_128185.execute_impl = L4_128186
return L3_128185
