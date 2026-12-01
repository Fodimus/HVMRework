local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = require
L4_1 = "window.guild.manage.guild_members_delegate"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L2_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.cell_layout = "ui/guild/top_activity_memeber_item.layout"
end

L2_1._init = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2.fill_members
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.members
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = tonumber
    L3_3 = A0_3.guild_activity_points
    if not L3_3 then
      L3_3 = 0
    end
    L2_3 = L2_3(L3_3)
    L3_3 = tonumber
    L4_3 = A1_3.guild_activity_points
    if not L4_3 then
      L4_3 = 0
    end
    L3_3 = L3_3(L4_3)
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.members
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.uid
    L8_2 = L1_1.instance
    L8_2 = L8_2.user_id
    if L7_2 == L8_2 then
      A0_2.self_index = L5_2
      return
    end
  end
end

L2_1.fill_members = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "user_rating"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.guild_activity_points
  if L4_2 then
    L4_2 = tostring
    L5_2 = A2_2.guild_activity_points
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = "-"
  ::lbl_13::
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_offline_time
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L2_1.fill_rating = L3_1
return L2_1
