local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = L0_1
L3_1 = L3_1(L4_1)
L3_1.name = "squad_invite"

function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.guild = nil
  A0_2.accepted = false
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  if not A2_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 ~= "squad_invite_accepted" then
      L8_2 = L7_2.name
      if L8_2 ~= "squad_invite_rejected" then
        goto lbl_33
      end
    end
    L8_2 = L7_2.name
    L8_2 = L8_2 == "squad_invite_accepted"
    A0_2.accepted = L8_2
    L8_2 = L7_2.squad_name
    A0_2.squad_name = L8_2
    A0_2.triggered = true
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = "squad_invite_accepted triggered"
    L8_2(L9_2)
    ::lbl_33::
  end
end

L3_1.process = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "squad_invite_accepted triggered"
  L1_2(L2_2)
  L1_2 = nil
  L2_2 = A0_2.accepted
  if L2_2 then
    L2_2 = TRSTR
    L1_2 = L2_2["guild.join_request_accepted"]
  else
    L2_2 = TRSTR
    L1_2 = L2_2["guild.join_request_rejected"]
  end
  L2_2 = L2_1.show
  L3_2 = {}
  L4_2 = A0_2.squad_name
  L3_2.caption = L4_2
  L3_2.text = L1_2
  L2_2(L3_2)
  L2_2 = A0_2.accepted
  if L2_2 then
    L2_2 = require
    L3_2 = "client.context"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.instance
    L3_2 = L2_2.model
    L3_2 = L3_2.actions
    L3_2 = L3_2.guild_chest
    L5_2 = L3_2
    L4_2 = L3_2.is_leaved
    L7_2 = L2_2
    L6_2 = L2_2.server_time
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    if L4_2 then
      L4_2 = L2_1.show
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["action.guild_chest.title"]
      L5_2.title = L6_2
      L6_2 = TRSTR
      L6_2 = L6_2["guild.join_leaved.chest_active"]
      L5_2.text = L6_2
      L4_2(L5_2)
    else
      L5_2 = L3_2
      L4_2 = L3_2.is_active
      L7_2 = L2_2
      L6_2 = L2_2.server_time
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      if L4_2 then
        L4_2 = L2_1.show
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["action.guild_chest.title"]
        L5_2.title = L6_2
        L6_2 = TRSTR
        L6_2 = L6_2["guild.join.chest_active"]
        L5_2.text = L6_2
        L4_2(L5_2)
      end
    end
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "alliance"
    L7_2 = {}
    L7_2.k1 = "alliance_join"
    L8_2 = A0_2.squad_name
    L7_2.type = L8_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L3_1.present = L4_1
return L3_1
