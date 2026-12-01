local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.actions.special_actions"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = L1_1.class
L6_1 = L0_1
L5_1 = L5_1(L6_1)
L5_1.name = "season_battle_offer"

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2.offer
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = L2_1.season_battle
  L6_2 = L5_2
  L5_2 = L5_2.get
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.get_user_profile_data
  L8_2 = "season_battle_offer"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L5_2.start_at
  if L6_2 >= L7_2 then
    return
  end
  L7_2 = L5_2.start_at
  A0_2.action_start_at = L7_2
  L7_2 = log
  L7_2 = L7_2.debug
  L8_2 = "[season_battle_offer]"
  L9_2 = "checker schedule modal"
  L7_2(L8_2, L9_2)
  A0_2.triggered = true
end

L5_1.process = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.current_scene
  if L1_2 then
    L1_2 = L4_1.current_scene
    L1_2 = L1_2.name
    if L1_2 == "MainScene" then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = L4_1.current_scene
  L1_2 = L1_2.top_modal
  if L1_2 then
    L2_2 = L1_2.name
    if L2_2 ~= "season_battle_modal" then
      return
    end
  end
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "[season_battle_offer]"
  L4_2 = "checker show modal"
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.season_battle
  L4_2 = L3_2.offer
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.set_user_profile_data
    L7_2 = "season_battle_offer"
    L8_2 = A0_2.action_start_at
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = require
    L6_2 = "window.season_battle.offer_window"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  else
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[season_battle_offer] [checker] season_battle_offer is not active at time ="
    L7_2 = os
    L7_2 = L7_2.time
    L7_2, L8_2 = L7_2()
    L5_2(L6_2, L7_2, L8_2)
  end
end

L5_1.present = L6_1
return L5_1
