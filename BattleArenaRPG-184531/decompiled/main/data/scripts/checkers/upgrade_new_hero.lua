local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.iap"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L1_1.class
L7_1 = L0_1
L6_1 = L6_1(L7_1)
L6_1.name = "upgrade_new_hero"

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.instance
  L4_2 = L3_2
  L3_2 = L3_2.is_payments_available
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.has_event
  L5_2 = A2_2
  L6_2 = "hero_accepted"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.hero_accepted
    L6_2 = A1_2
    L7_2 = L3_2.hero_id
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L4_2 = A1_2.model
      L4_2 = L4_2.upgrade_new_hero
      L5_2 = L4_2
      L4_2 = L4_2.get_hero_id
      L4_2 = L4_2(L5_2)
      L5_2 = log
      L5_2 = L5_2.debug
      L6_2 = "["
      L7_2 = A0_2.name
      L8_2 = "]"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L7_2 = "schedule"
      L8_2 = "hero_id"
      L9_2 = L4_2
      L5_2(L6_2, L7_2, L8_2, L9_2)
      A0_2.triggered = true
    end
  end
end

L6_1.process = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = L2_1.instance
  end
  L4_2 = require
  L5_2 = "utils.unit_utils"
  L4_2 = L4_2(L5_2)
  if not A2_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L4_2.is_premium
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "["
  L7_2 = A0_2.name
  L8_2 = "]"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L7_2 = " try start for hero_id"
  L8_2 = A2_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.heroes
  L5_2 = L5_2[A2_2]
  L7_2 = L5_2
  L6_2 = L5_2.dump
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2.stars
  if L7_2 then
    L7_2 = L6_2.stars
    if 1 < L7_2 then
      L7_2 = log
      L7_2 = L7_2.info
      L8_2 = "["
      L9_2 = A0_2.name
      L10_2 = "]"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L9_2 = "old hero --> skip"
      L7_2(L8_2, L9_2)
      L7_2 = false
      return L7_2
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.get_user_profile_data
  L9_2 = "upgrade_new_hero"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = true
    return L8_2
  end
  L8_2 = L7_2.showed
  if A2_2 == L8_2 then
    L8_2 = false
    return L8_2
  end
  L8_2 = L3_2.model
  L8_2 = L8_2.upgrade_new_hero
  L9_2 = L8_2
  L8_2 = L8_2.get_def
  L8_2 = L8_2(L9_2)
  if not L8_2 then
    L9_2 = false
    return L9_2
  end
  L10_2 = L3_2
  L9_2 = L3_2.get_begin_of_local_day
  L11_2 = 0
  L12_2 = L7_2.accept_day_time
  if not L12_2 then
    L12_2 = 0
  end
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L3_2
  L10_2 = L3_2.get_begin_of_local_day
  L12_2 = 0
  L13_2 = L3_2.exec_time
  if not L13_2 then
    L14_2 = L3_2
    L13_2 = L3_2.server_time
    L13_2 = L13_2(L14_2)
  end
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L9_2 >= L10_2 then
    L11_2 = L3_1.action_settings
    L11_2 = L11_2.upgrade_new_hero_day_limit
    L12_2 = L3_1.action_settings
    L12_2 = L12_2.upgrade_new_hero_session_limit
    if 0 < L11_2 then
      L13_2 = L7_2.counter
      if L11_2 <= L13_2 then
        L13_2 = false
        return L13_2
    end
    elseif 0 < L12_2 then
      L13_2 = L7_2.session_counter
      if L12_2 <= L13_2 then
        L13_2 = L7_2.accept_day_time
        L14_2 = L3_2.model
        L14_2 = L14_2.user
        L14_2 = L14_2.stats
        L14_2 = L14_2.last_login_at
        if L13_2 > L14_2 then
          L13_2 = false
          return L13_2
        end
      end
    end
  end
  L11_2 = true
  return L11_2
end

L6_1.hero_accepted = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1
  L2_2 = L1_2
  L1_2 = L1_2.is_localized_price_loaded
  L3_2 = L3_1.donate
  L3_2 = L3_2.by_type
  L4_2 = L5_1.donate_type
  L4_2 = L4_2.new_hero
  L3_2 = L3_2[L4_2]
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "["
  L3_2 = A0_2.name
  L4_2 = "]"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L3_2 = " try present window"
  L1_2(L2_2, L3_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.upgrade_new_hero
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_id
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.hero_accepted
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "["
    L5_2 = A0_2.name
    L6_2 = "]"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = "present window"
    L6_2 = "hero_id"
    L7_2 = L2_2
    L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = require
    L4_2 = "window.actions.upgrade_new_hero"
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  else
    L3_2 = log
    L3_2 = L3_2.info
    L4_2 = "["
    L5_2 = A0_2.name
    L6_2 = "]"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = "cancel scheduled present"
    L3_2(L4_2, L5_2)
  end
  L3_2 = L6_1.baseclass
  L3_2 = L3_2.present
  L4_2 = A0_2
  L3_2(L4_2)
end

L6_1.present = L7_1
return L6_1
