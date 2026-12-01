local L0_113488, L4_113492 = require, "utils.common"
L0_113488 = L0_113488(L4_113492)
L4_113492 = require
local L4_113492, L2_113490 = L4_113492("model.defs"), "model.defs"
L2_113490 = require
local L2_113490, L3_113491 = L2_113490("model.action_take_reward_base"), "model.action_take_reward_base"
L3_113491 = L0_113488.class
local L5_113493 = require("model.actions.simple")
L3_113491 = L3_113491(L5_113493, require("model.actions.simple"))
L3_113491.name = "login_quest"

function L5_113493(A0_113494, A1_113495)
  local L2_113496, L3_113497 = A0_113494:get_def(), A0_113494
  L3_113497 = {}
  L3_113497.name = L2_113496.name
  L3_113497.def = L2_113496
  local L4_113498, L5_113499 = A0_113494.is_active, A0_113494, A1_113495
  local L4_113498, L6_113500 = L4_113498(L5_113499, A1_113495), A1_113495
  L3_113497.active = L4_113498
  L4_113498 = A0_113494.started_at
  L3_113497.start_at = L4_113498
  L4_113498 = L3_113497.active
  if L4_113498 then
    L4_113498 = A0_113494.started_at
    L5_113499 = L2_113496.length
    L4_113498 = L4_113498 + L5_113499
    L3_113497.end_at = L4_113498
  end
  return L3_113497
end

L3_113491.get_info = L5_113493

function L5_113493(A0_113501, A1_113502)
  local L4_113505 = A0_113501:is_completed()
  if L4_113505 then
    L4_113505 = false
    return L4_113505
  end
  L4_113505 = A0_113501.root
  L4_113505 = L4_113505.user
  L4_113505 = L4_113505.team
  L4_113505 = L4_113505.level
  if L4_113505 >= L1_113489.action_settings.login_quest_max_level then
    L4_113505 = false
    return L4_113505
  end
  L4_113505 = A0_113501.get_def
  local L4_113505, L3_113504 = L4_113505(A0_113501), A0_113501
  if not L4_113505 then
    L3_113504 = false
    return L3_113504
  end
  L3_113504 = A0_113501.started_at
  L3_113504 = 0 < L3_113504
  return L3_113504
end

L3_113491.is_active = L5_113493

function L5_113493(A0_113506, A1_113507, A2_113508)
  local L5_113511 = A0_113506.started_at
  if A0_113506.started_at > 0 or A2_113508 then
    L5_113511 = false
    return L5_113511
  end
  L5_113511 = A0_113506.get_def
  local L5_113511, L4_113510 = L5_113511(A0_113506), A0_113506
  L4_113510 = A0_113506.root
  L4_113510 = L4_113510.user
  L4_113510 = L4_113510.team
  L4_113510 = L4_113510.level
  if not (L4_113510 < L5_113511.level) then
    L4_113510 = A0_113506.root
    L4_113510 = L4_113510.user
    L4_113510 = L4_113510.team
    L4_113510 = L4_113510.level
    if not (L4_113510 >= L1_113489.action_settings.login_quest_max_level) then
      goto lbl_27
    end
  end
  L4_113510 = false
  do return L4_113510 end
  ::lbl_27::
  L4_113510 = true
  return L4_113510
end

L3_113491.need_start = L5_113493

function L5_113493(A0_113512, A1_113513)
  A0_113512.started_at = A1_113513.exec_time
end

L3_113491.start = L5_113493

function L5_113493(A0_113514)
  local L1_113515
  L1_113515 = L1_113489.login_quest_rewards
  L1_113515 = L1_113515.by_id
  L1_113515 = L1_113515[1]
  return L1_113515
end

L3_113491.get_reward_def = L5_113493

function L5_113493(A0_113516, A1_113517, A2_113518)
  if A0_113516:is_completed() then
    A2_113518.throw("login_quest reward already taken")
  end
  local L3_113519 = A0_113516:get_reward_def()
  if not L3_113519 or not L3_113519.rewards then
    local L4_113520 = A2_113518.throw, "no login_quest reward available"
    L4_113520("no login_quest reward available")
  end
  L4_113520 = L2_113490.take_reward_from_list
  local L5_113521 = L2_113490, A1_113517
  local L6_113522 = A1_113517, A2_113518
  local L7_113523 = A2_113518, L3_113519.rewards
  local L8_113524 = L3_113519.rewards, "login_quest"
  L4_113520(L5_113521, L6_113522, L7_113523, L8_113524, "login_quest")
  local L9_113525 = "login_quest"
  L4_113520 = A1_113517.exec_time
  A0_113516.reward_taken_at = L4_113520
end

L3_113491.collect_reward = L5_113493

function L5_113493(A0_113526, A1_113527, A2_113528)
  local L5_113531 = A0_113526:is_active(A2_113528)
  if L5_113531 then
    L5_113531 = A0_113526.is_completed
    local L5_113531, L4_113530 = L5_113531(A0_113526), A0_113526
    L5_113531 = A1_113527 and not L5_113531
  end
  return L5_113531
end

L3_113491.has_rewards = L5_113493

function L5_113493(A0_113532)
  local L1_113533
  L1_113533 = A0_113532.reward_taken_at
  L1_113533 = L1_113533 or 0
  L1_113533 = 0 < L1_113533
  return L1_113533
end

L3_113491.is_completed = L5_113493
return L3_113491
