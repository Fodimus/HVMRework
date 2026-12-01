local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "string"
L4_1.request_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "red_envelope_take"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "red_envelope_accepted failed: not in guild"
    L2_2(L3_2)
  end
  L2_2 = A1_2.guild
  L2_2 = L2_2.ds
  L2_2 = L2_2.red_envelope
  L3_2 = A0_2.args
  L3_2 = L3_2.request_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.check_avalible
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.check_members
    L5_2 = A1_2.user_id
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.get_reward_id
      L3_2 = L3_2(L4_2)
      L4_2 = L2_1.red_envelope
      L4_2 = L4_2.by_id
      L4_2 = L4_2[L3_2]
      if L4_2 then
        L5_2 = A1_2.exec_time
        L7_2 = L2_2
        L6_2 = L2_2.set_take_user
        L8_2 = A1_2.user_id
        L9_2 = L5_2
        L6_2(L7_2, L8_2, L9_2)
        L7_2 = A0_2
        L6_2 = A0_2.add_delayed_action
        L8_2 = "red_envelope_accepted"
        L9_2 = A1_2.user_id
        L10_2 = {}
        L10_2.item_id = L3_2
        L6_2(L7_2, L8_2, L9_2, L10_2)
      else
        L5_2 = log
        L5_2 = L5_2.info
        L6_2 = "red_envelope not found"
        L5_2(L6_2)
      end
    else
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "red_envelope reward already taken"
      L3_2(L4_2)
    end
  else
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "red_envelope take all_reward_taken"
    L3_2(L4_2)
  end
end

L3_1.execute_impl = L4_1
return L3_1
