local L0_104716 = require, "utils.common"
local L0_104716, L1_104717 = L0_104716("utils.common"), "utils.common"
L1_104717 = require
local L1_104717, L2_104718 = L1_104717("model.defs"), "model.defs"
L2_104718 = require
local L2_104718, L3_104719 = L2_104718("model.constants"), "model.constants"
L3_104719 = require
local L3_104719, L4_104720 = L3_104719("map.game_building"), "map.game_building"
L4_104720 = require
L4_104720 = L4_104720("client.context")
local L5_104721 = L0_104716.class, L3_104719
local L5_104721, L6_104722 = L5_104721(L3_104719), L3_104719

function L6_104722(A0_104723)
  local L1_104724
  L1_104724 = L4_104720.instance
  local L2_104725, L3_104726 = L1_104724:server_time(), L1_104724
  L3_104726 = L1_104724.model
  L3_104726 = L3_104726.shop_market
  local L4_104727, L5_104728 = L3_104726.need_refresh, L3_104726, L2_104725
  do return L4_104727(L5_104728, L2_104725) end
  local L6_104729 = L2_104725
end

L5_104721.is_shop_notification = L6_104722

function L6_104722(A0_104730, A1_104731)
  A0_104730.need_refresh = A1_104731
  local L2_104732, L3_104733 = A0_104730.set_notification, A0_104730, A1_104731
  L2_104732(L3_104733, A1_104731)
  local L4_104734 = A1_104731
end

L5_104721.change_notification_state = L6_104722

function L6_104722(A0_104735)
  L5_104721.baseclass.update_visual(A0_104735)
  local L1_104736, L2_104737 = A0_104735:is_unlocked(), A0_104735
  A0_104735._is_unlocked = L1_104736
  L1_104736 = A0_104735._is_unlocked
  if not L1_104736 then
    return
  end
  L2_104737 = A0_104735
  L1_104736 = A0_104735.change_notification_state
  local L3_104738, L4_104739 = A0_104735:is_shop_notification()
  L1_104736(L2_104737, L3_104738, L4_104739)
end

L5_104721.update_visual = L6_104722

function L6_104722(A0_104740)
  if not A0_104740._is_unlocked then
    return
  end
  local L1_104741 = A0_104740:is_shop_notification()
  if L1_104741 ~= A0_104740.need_refresh then
    local L2_104742, L3_104743 = A0_104740.change_notification_state, A0_104740, L1_104741
    L2_104742(L3_104743, L1_104741)
    local L4_104744 = L1_104741
  end
end

L5_104721.check_update_state = L6_104722
return L5_104721
