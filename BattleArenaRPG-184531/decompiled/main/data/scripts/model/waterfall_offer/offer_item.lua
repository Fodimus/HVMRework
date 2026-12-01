local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = 86400
L4_1 = L0_1.class
L4_1 = L4_1()

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  if L1_2 then
    L2_2 = A0_2.start_at
    if 0 < L2_2 then
      L2_2 = A0_2.start_at
      L3_2 = L1_2.length
      L2_2 = L2_2 + L3_2
      return L2_2
    end
  end
  L2_2 = 0
  return L2_2
end

L4_1.get_end_at = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.root
  L3_2 = L3_2.donate
  L4_2 = L3_2
  L3_2 = L3_2.last_donate_at
  L3_2 = L3_2(L4_2)
  if L3_2 == 0 then
    L4_2 = L2_1.donate_activity_type
    L4_2 = L4_2.none
    return L4_2
  else
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A1_2 - L3_2
    L6_2 = L3_1
    L5_2 = L5_2 / L6_2
    L4_2 = L4_2(L5_2)
    if A2_2 > L4_2 then
      L5_2 = L2_1.donate_activity_type
      L5_2 = L5_2.active
      if L5_2 then
        goto lbl_25
      end
    end
    L5_2 = L2_1.donate_activity_type
    L5_2 = L5_2.old
    ::lbl_25::
    return L5_2
  end
end

L4_1.get_user_donate_type = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.disabled
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L1_2.max_count
  if L2_2 then
    L2_2 = A0_2.start_count
    L3_2 = L1_2.max_count
    if L2_2 >= L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L4_1.available = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.def
  if L2_2 then
    L3_2 = A0_2.completed
    if L3_2 == 0 then
      L3_2 = A0_2.start_at
      if 0 < L3_2 then
        L3_2 = A0_2.start_at
        L4_2 = L2_2.length
        L3_2 = L3_2 + L4_2
        if A1_2 < L3_2 then
          L3_2 = true
          return L3_2
        end
      end
    end
  end
  L3_2 = false
  return L3_2
end

L4_1.is_active = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.vip_level
  L3_2 = L1_1.vip_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = L3_2.level_bonus
    L5_2 = 10 * L5_2
    L5_2 = L5_2 + 0.5
    L4_2 = L4_2(L5_2)
    L4_2 = 1000 + L4_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = A1_2 * L4_2
    L6_2 = L6_2 / 1000
    L5_2 = L5_2(L6_2)
    A1_2 = L5_2
  end
  return A1_2
end

L4_1.get_vip_bonus_gems = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.get_offer_def = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
end

L4_1.find_offer = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.find_retro_offer = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.find_season_offer = L5_1

function L5_1(A0_2, A1_2, A2_2)
end

L4_1.start = L5_1

function L5_1(A0_2, A1_2, A2_2, A3_2)
end

L4_1.do_purchase = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.get_rewards = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.get_stat_params = L5_1

function L5_1(A0_2, A1_2)
end

L4_1.set_donate_info = L5_1
return L4_1
