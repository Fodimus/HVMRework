local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.social"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)
L4_1.name = "vk_stat"
L5_1 = 0
L6_1 = 3
L7_1 = "battlearena_quest"

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1._init = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  if not A2_2 then
    return
  end
  L3_2 = L2_1.settings
  L3_2 = L3_2.send_vk_stat_active
  if not L3_2 then
    return
  end
  L3_2 = L3_1.platform
  if L3_2 ~= "vk_fx" then
    return
  end
  L3_2 = A1_2.tutorial
  L4_2 = L3_2
  L3_2 = L3_2.is_line_complete
  L5_2 = "intro"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = ipairs
  L4_2 = A2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.name
    if L8_2 == "campaign_stage_complete" then
      L8_2 = L5_1
      L9_2 = L7_2.count
      L8_2 = L8_2 + L9_2
      L5_1 = L8_2
    end
  end
  L3_2 = L5_1
  L4_2 = L6_1
  if L3_2 >= L4_2 then
    L3_2 = L3_1.send_social_stat
    L4_2 = L7_1
    L3_2(L4_2)
    L3_2 = 0
    L5_1 = L3_2
  end
end

L4_1.process = L8_1
return L4_1
