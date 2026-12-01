local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L3_1 = L3_1()

function L4_1(A0_2)
  local L1_2
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L1_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.dungeon
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = {}
  L7_2 = "mechanics_open"
  L6_2.k1 = "dungeon"
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = L2_2
  L3_2 = L2_2.has_rewards
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.present
    L5_2 = "DungeonRewardScene"
    L3_2(L4_2, L5_2)
  else
    L3_2 = L2_1
    L4_2 = L3_2
    L3_2 = L3_2.present
    L5_2 = "DungeonScene"
    L3_2(L4_2, L5_2)
  end
end

L3_1.on_dungeon_enter = L4_1
return L3_1
