local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = L0_1
L4_1 = L4_1(L5_1)
L4_1.name = "action_is_complete"
L5_1 = {}
L6_1 = "titans_story"
L7_1 = "festive_event"
L8_1 = "hero_event"
L9_1 = "bingo_titans"
L10_1 = "depths_chaos"
L5_1[1] = L6_1
L5_1[2] = L7_1
L5_1[3] = L8_1
L5_1[4] = L9_1
L5_1[5] = L10_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  A0_2.dropped = L1_2
end

L4_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = pairs
  L5_2 = L5_1
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.model
    L9_2 = L9_2.actions
    L9_2 = L9_2[L8_2]
    L11_2 = L9_2
    L10_2 = L9_2.get_info
    L12_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L10_2.need_collect_rewards
    if L11_2 then
      L11_2 = A0_2.dropped
      L11_2[L8_2] = true
      L11_2 = log
      L11_2 = L11_2.debug
      L12_2 = "[action_is_complete]"
      L13_2 = "schedule "
      L14_2 = L8_2
      L11_2(L12_2, L13_2, L14_2)
      A0_2.triggered = true
    end
  end
end

L4_1.process = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.current_scene
  if L1_2 then
    L1_2 = L3_1.current_scene
    L1_2 = L1_2.name
    if L1_2 == "MainScene" then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = MyGUI
  L1_2 = L1_2.InputManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.getTopModalWidget
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return
  end
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = nil
  while not L1_2 do
    L2_2 = pairs
    L3_2 = A0_2.dropped
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L1_2 = L5_2
      break
    end
    if not L1_2 then
      L2_2 = {}
      A0_2.dropped = L2_2
      return
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.open_accept_window
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L4_1.present = L6_1
L6_1 = {}
L6_1.festive_event = "window.guild.festive_event.end_modal"

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.dropped
  L2_2[A1_2] = nil
  L2_2 = next
  L3_2 = A0_2.dropped
  L2_2 = L2_2(L3_2)
  A0_2.triggered = L2_2
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "[action_is_complete]"
  L4_2 = "accept rewards window for "
  L5_2 = A1_2
  L6_2 = A0_2.triggered
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2[A1_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L7_2 = L2_2
  L6_2 = L2_2.server_time
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = L4_2.need_collect_rewards
  if not L5_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[action_is_complete]"
    L7_2 = "skip window for "
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = L6_1[A1_2]
  if not L5_2 then
    L5_2 = "window.actions."
    L6_2 = A1_2
    L7_2 = ".end_modal"
    L5_2 = L5_2 .. L6_2 .. L7_2
  end
  L6_2 = require
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.show
  L7_2(L8_2)
end

L4_1.open_accept_window = L7_1
return L4_1
