local L0_159721, L3_159724 = require, "utils.time"
L0_159721 = L0_159721(L3_159724)
L3_159724 = require
local L3_159724, L2_159723 = L3_159724("model.defs"), "model.defs"
L2_159723 = {}

function L2_159723.day_reset_time(A0_159725)
  local L1_159726
  L1_159726 = L1_159722.settings
  L1_159726 = L1_159726.day_reset
  L1_159726 = L1_159726 or 0
  return L1_159726
end

function L2_159723.daily_rewards_period(A0_159727)
  local L1_159728, L2_159729 = A0_159727:was_bought(), A0_159727
  if L1_159728 then
    L1_159728 = A0_159727.reward_taken
    L2_159729 = L1_159722.newbie_alternate_subscription
    L2_159729 = L2_159729.by_id
    local L4_159730 = tonumber(A0_159727.key)
    L2_159729 = L2_159729[L4_159730]
    L2_159729 = L2_159729.day_count
    L1_159728 = L1_159728 < L2_159729
  end
  return L1_159728
end

function L2_159723.daily_reward_available(A0_159731, A1_159732)
  local L4_159735 = A0_159731:daily_rewards_period()
  if not L4_159735 then
    L4_159735 = false
    return L4_159735
  end
  L4_159735 = A0_159731.day_reset_time
  local L4_159735, L3_159734 = L4_159735(A0_159731), A0_159731
  L3_159734 = A0_159731.root
  L3_159734 = L3_159734.user
  L3_159734 = L3_159734.stats
  L3_159734 = L3_159734.tz
  local L5_159736 = L0_159721.day_of_time(A1_159732 + L3_159734 - L4_159735)
  local L6_159737 = L0_159721.day_of_time(A0_159731.last_reward_taken_at + L3_159734 - L4_159735)
  L5_159736 = L5_159736 > L6_159737
  return L5_159736
end

function L2_159723.daily_reward_available_in(A0_159738, A1_159739)
  if not A0_159738:daily_rewards_period() then
    do return false end
    local L2_159740 = false
  end
  L2_159740 = L0_159721.day_start_time
  local L5_159742 = A0_159738.last_reward_taken_at + A0_159738.root.user.stats.tz, A0_159738:day_reset_time()
  L5_159742 = L5_159742 - A0_159738:day_reset_time()
  L2_159740 = L2_159740(L5_159742)
  L2_159740 = L2_159740 + 86400
  L5_159742 = A0_159738.root
  L5_159742 = L5_159742.user
  L5_159742 = L5_159742.stats
  L5_159742 = L5_159742.tz
  L5_159742 = A1_159739 + L5_159742
  L2_159740 = L2_159740 - L5_159742
  return L2_159740
end

function L2_159723.was_bought(A0_159743)
  local L1_159744
  L1_159744 = A0_159743.started_at
  L1_159744 = 0 < L1_159744
  return L1_159744
end

function L2_159723.is_first_reward(A0_159745)
  local L1_159746
  L1_159746 = A0_159745.reward_taken
  L1_159746 = L1_159746 == 0
  return L1_159746
end

function L2_159723.reward_remainder(A0_159747)
  local L1_159748
  L1_159748 = L1_159722.newbie_alternate_subscription
  L1_159748 = L1_159748.by_id
  local L3_159749 = tonumber(A0_159747.key)
  L1_159748 = L1_159748[L3_159749]
  L1_159748 = L1_159748.day_count
  L3_159749 = A0_159747.reward_taken
  L1_159748 = L1_159748 - L3_159749
  return L1_159748
end

return L2_159723
