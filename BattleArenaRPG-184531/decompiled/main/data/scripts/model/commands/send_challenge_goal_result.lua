local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "number"
L5_1.league_id = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.place = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.challenge_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "send_challenge_goal_result"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.args
  L2_2 = L2_2.challenge_id
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.challenge
  L3_2 = L3_2.action_id
  if L2_2 ~= L3_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "wrong challenge id"
    L2_2(L3_2)
    return
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L2_2 = L2_2.challenge
  L3_2 = L2_2
  L2_2 = L2_2.goal_result
  L4_2 = A0_2.args
  L4_2 = L4_2.place
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.challenge_result_state
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L3_2 = L3_1.challenge_goals_rewards
    L3_2 = L3_2.by_league
    L4_2 = A0_2.args
    L4_2 = L4_2.league_id
    L3_2 = L3_2[L4_2]
    if not L3_2 then
      L4_2 = log
      L4_2 = L4_2.error
      L5_2 = "not found league in rewards"
      L4_2(L5_2)
      return
    end
    L4_2 = L3_2.places
    L5_2 = A1_2.ds
    L5_2 = L5_2.actions
    L5_2 = L5_2.challenge
    L6_2 = L5_2
    L5_2 = L5_2.get_goal
    L5_2 = L5_2(L6_2)
    L4_2 = L4_2[L5_2]
    if not L4_2 then
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "not found place in rewards"
      L5_2(L6_2)
      return
    end
    L5_2 = {}
    L6_2 = A1_2.ds
    L6_2 = L6_2.actions
    L6_2 = L6_2.challenge
    L7_2 = L6_2
    L6_2 = L6_2.get_goal_reward
    L8_2 = A0_2.args
    L8_2 = L8_2.league_id
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2, L8_2)
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L5_2[4] = L9_2
    L5_2[5] = L10_2
    L5_2[6] = L11_2
    L5_2[7] = L12_2
    L5_2[8] = L13_2
    L5_2[9] = L14_2
    L5_2[10] = L15_2
    L5_2[11] = L16_2
    L5_2[12] = L17_2
    L5_2[13] = L18_2
    L6_2 = {}
    A0_2.rewards = L6_2
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.type
      L12_2 = L2_1.extra_reward_type
      L12_2 = L12_2.pair_chest
      if L11_2 == L12_2 then
        L11_2 = A1_2.ds
        L11_2 = L11_2.pair_chests
        L12_2 = L4_2.chest_id
        L11_2 = L11_2[L12_2]
        L13_2 = L11_2
        L12_2 = L11_2.is_available_to_get_now
        L14_2 = A1_2.exec_time
        L12_2, L13_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L14_2 = A0_2.throw
          L15_2 = "chest is not available: "
          L16_2 = L13_2
          L15_2 = L15_2 .. L16_2
          L14_2(L15_2)
        end
        L15_2 = L11_2
        L14_2 = L11_2.on_chest_got
        L16_2 = A1_2.exec_time
        L18_2 = L11_2
        L17_2 = L11_2.is_play_along
        L17_2, L18_2 = L17_2(L18_2)
        L14_2(L15_2, L16_2, L17_2, L18_2)
        A0_2.force_checker = "chest_select"
      else
        L12_2 = A0_2
        L11_2 = A0_2.add_item
        L13_2 = A1_2
        L14_2 = L10_2
        L15_2 = {}
        L11_2(L12_2, L13_2, L14_2, L15_2)
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A0_2.rewards
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.actions
  L3_2 = L3_2.challenge
  L4_2 = L3_2
  L3_2 = L3_2.update_goal_states
  L5_2 = L2_1.challenge_goal_state
  L5_2 = L5_2.complete
  L3_2(L4_2, L5_2)
end

L4_1.execute_impl = L5_1
return L4_1
