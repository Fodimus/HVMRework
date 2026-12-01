local L0_159814, L3_159817 = require, "utils.time"
L0_159814 = L0_159814(L3_159817)
L3_159817 = require
local L3_159817, L2_159816 = L3_159817("model.defs"), "model.defs"
L2_159816 = {}

function L2_159816.day_reset_time()
  local L0_159818, L1_159819
  L0_159818 = L1_159815.settings
  L0_159818 = L0_159818.day_reset
  L0_159818 = L0_159818 or 0
  return L0_159818
end

function L2_159816.daily_rewards_period(A0_159820)
  local L1_159821, L2_159822 = A0_159820:was_bought(), A0_159820
  if L1_159821 then
    L1_159821 = A0_159820.reward_taken
    L2_159822 = L1_159815.newbie_subscription
    L2_159822 = L2_159822.by_id
    local L4_159823 = tonumber(A0_159820.key)
    L2_159822 = L2_159822[L4_159823]
    L2_159822 = L2_159822.day_count
    L1_159821 = L1_159821 < L2_159822
  end
  return L1_159821
end

function L2_159816.daily_reward_available(A0_159824, A1_159825)
  local L3_159827, L4_159828 = A0_159824:daily_rewards_period(), A0_159824
  if not L3_159827 then
    L3_159827 = false
    return L3_159827
  end
  L3_159827 = L2_159816.day_reset_time
  L3_159827 = L3_159827()
  L4_159828 = A0_159824.root
  L4_159828 = L4_159828.user
  L4_159828 = L4_159828.stats
  L4_159828 = L4_159828.tz
  local L5_159829 = L0_159814.day_of_time(A1_159825 + L4_159828 - L3_159827)
  local L6_159830 = L0_159814.day_of_time(A0_159824.last_reward_taken_at + L4_159828 - L3_159827)
  L5_159829 = L5_159829 > L6_159830
  return L5_159829
end

function L2_159816.daily_reward_available_in(A0_159831, A1_159832)
  if not A0_159831:daily_rewards_period() then
    do return false end
    local L2_159833 = false
  end
  L2_159833 = L0_159814.day_start_time
  local L4_159835 = A0_159831.last_reward_taken_at + A0_159831.root.user.stats.tz - L2_159816.day_reset_time()
  L2_159833 = L2_159833(L4_159835)
  L2_159833 = L2_159833 + 86400
  L4_159835 = A0_159831.root
  L4_159835 = L4_159835.user
  L4_159835 = L4_159835.stats
  L4_159835 = L4_159835.tz
  L4_159835 = A1_159832 + L4_159835
  L2_159833 = L2_159833 - L4_159835
  return L2_159833
end

function L2_159816.was_bought(A0_159836)
  local L1_159837
  L1_159837 = A0_159836.started_at
  L1_159837 = 0 < L1_159837
  return L1_159837
end

function L2_159816.last_taken_at(A0_159838)
  return A0_159838.last_reward_taken_at
end

return L2_159816
