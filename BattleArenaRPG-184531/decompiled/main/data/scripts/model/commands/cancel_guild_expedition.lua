local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "string"
L6_1.sender_name = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "cancel_guild_expedition"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "guild_expedition"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
end

L5_1.execute_user_world = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A2_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.get_active
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = assert
  L6_2 = L2_1.expedition_levels
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L4_2]
  L5_2 = L5_2(L6_2)
  L6_2 = assert
  L7_2 = L2_1.expedition_stage_lines
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L3_2]
  L6_2 = L6_2(L7_2)
  if not L5_2 or not L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "not started"
    L7_2(L8_2)
  end
  L7_2 = A2_2.model
  L7_2 = L7_2.expedition
  L8_2 = L7_2
  L7_2 = L7_2.can_cancel
  L9_2 = A1_2.exec_time
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = A0_2.throw
    L8_2 = "not can_cancel"
    L7_2(L8_2)
  end
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L5_2.opponents
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = pairs
    L14_2 = A2_2.ds
    L14_2 = L14_2.expedition_opponent
    L15_2 = L12_2.opponent_id
    L14_2 = L14_2[L15_2]
    L14_2 = L14_2.stat
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = A2_2.ds
      L18_2 = L18_2.expedition
      L19_2 = L18_2
      L18_2 = L18_2.is_not_a_member
      L20_2 = L16_2
      L18_2 = L18_2(L19_2, L20_2)
      if not L18_2 then
        L7_2[L16_2] = true
      end
    end
  end
  L8_2 = A2_2.ds
  L8_2 = L8_2.expedition
  L9_2 = L8_2
  L8_2 = L8_2.cancel
  L8_2(L9_2)
  L8_2 = A2_2.ds
  L8_2 = L8_2.expedition_map
  L9_2 = L8_2
  L8_2 = L8_2.clear
  L8_2(L9_2)
  L8_2 = pairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A0_2
    L13_2 = A0_2.add_delayed_action
    L15_2 = "create_message"
    L16_2 = L11_2
    L17_2 = {}
    L18_2 = L3_1.mail_type
    L18_2 = L18_2.default
    L17_2.type = L18_2
    L17_2.title = "guild_expedition.cancel_msg.title"
    L17_2.text = "guild_expedition.cancel_msg.text"
    L18_2 = {}
    L19_2 = A0_2.args
    L19_2 = L19_2.sender_name
    L18_2.sender_name = L19_2
    L17_2.text_params = L18_2
    L18_2 = A1_2.exec_time
    L17_2.created_at = L18_2
    L18_2 = A0_2.args
    L18_2 = L18_2.sender_name
    L17_2.sender = L18_2
    L18_2 = A1_2.user_id
    L17_2.sender_id = L18_2
    L18_2 = A1_2.exec_time
    L18_2 = L18_2 + 259200
    L17_2.remove_at = L18_2
    L13_2(L14_2, L15_2, L16_2, L17_2)
  end
end

L5_1.execute_guild_world = L6_1
return L5_1
