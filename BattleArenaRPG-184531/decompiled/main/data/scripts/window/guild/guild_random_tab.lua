local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.guild.guild_base_tab"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.exec_request
  L4_2 = TRSTR
  L4_2 = L4_2.LOADING
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = L2_1.instance
    L1_3 = L1_3.guild
    L2_3 = L1_3
    L1_3 = L1_3.get_random_guilds_for_join
    L3_3 = A0_3
    L1_3, L2_3 = L1_3(L2_3, L3_3)
    if not L1_3 then
      if L2_3 == "canceled" then
        L3_3 = true
        return L3_3
      end
      L3_3 = L1_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L4_3.text = L2_3
      L3_3(L4_3)
    else
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.parse_guilds
      L5_3 = L1_3
      L3_3 = L3_3(L4_3, L5_3)
      A0_2.guilds = L3_3
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.set_guilds
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "guild_list"
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_2.guilds
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.send_stat
      L3_3(L4_3)
    end
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = 0
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = A0_2.guilds
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.guild_type
    L9_2 = L9_2.open
    if L8_2 == L9_2 then
      L1_2 = L1_2 + 1
    else
      L8_2 = L7_2.type
      L9_2 = L3_1.guild_type
      L9_2 = L9_2.invite
      if L8_2 == L9_2 then
        L2_2 = L2_2 + 1
      end
    end
  end
  L3_2 = {}
  L4_2 = "window_show"
  L3_2.k1 = "alliance"
  L3_2.k2 = "recommended_alliances"
  L3_2.value = L2_2
  L3_2.count = L1_2
  L3_2[1] = L4_2
  L4_2 = application
  L4_2 = L4_2.stat
  L5_2 = L4_2
  L4_2 = L4_2.send_event
  L6_2 = "window"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L5_1.send_stat = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.can_join
  return L1_2(L2_2)
end

L5_1.get_need_notification = L6_1
return L5_1
