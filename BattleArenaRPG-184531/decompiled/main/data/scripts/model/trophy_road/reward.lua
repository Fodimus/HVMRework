local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = {}

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.trophy_road_rewards
  L1_2 = L1_2.by_id
  L2_2 = tonumber
  L3_2 = A0_2.id
  L2_2 = L2_2(L3_2)
  L1_2 = L1_2[L2_2]
  return L1_2
end

L2_1.get_def = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.generate_type
  L3_2 = L1_1.trophy_road_reward_type
  L3_2 = L3_2.seasonal
  L2_2 = L2_2 == L3_2
  return L2_2
end

L2_1.is_seasonal = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L0_1.trophy_road_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.get_arena
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L1_2.reward_extra
  if not L3_2 then
    L3_2 = A0_2.root
    L3_2 = L3_2.trophy_road
    L3_2 = L3_2.state
    L3_2 = L3_2.league_rewarded_from
    L3_2 = L2_2 >= L3_2
  end
  return L3_2
end

L2_1.can_be_taken = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.can_be_taken
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_taken
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = A0_2.id
      L1_2 = L1_2 - 1
      L2_2 = 1
      L3_2 = -1
      for L4_2 = L1_2, L2_2, L3_2 do
        L5_2 = A0_2.root
        L5_2 = L5_2.trophy_road_rewards
        L6_2 = L5_2
        L5_2 = L5_2.get
        L7_2 = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        L7_2 = L5_2
        L6_2 = L5_2.can_be_taken
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L5_2
          L6_2 = L5_2.is_taken
          L6_2 = L6_2(L7_2)
          if not L6_2 then
            L6_2 = false
            return L6_2
          end
        end
      end
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = false
  return L1_2
end

L2_1.can_take = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.trophy_road_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.max_rating
  L4_2 = A0_2
  L3_2 = A0_2.can_take
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L1_2.rating_target
    L3_2 = L2_2 >= L3_2
  end
  return L3_2
end

L2_1.is_complete = L3_1

function L3_1(A0_2)
  local L1_2, L2_2
  L1_2 = L0_1.trophy_road_rewards
  L1_2 = L1_2.by_id
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.arena
  return L2_2
end

L2_1.get_arena = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.taken_at
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.is_taken = L3_1
return L2_1
