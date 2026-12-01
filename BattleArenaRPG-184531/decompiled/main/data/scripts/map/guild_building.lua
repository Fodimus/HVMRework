local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.game_building"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.shop"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A0_2
  L2_2 = A0_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_joined
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L4_1.instance
    L2_2 = L2_2.guild
    L3_2 = L2_2
    L2_2 = L2_2.pending_join_request
    L2_2 = L2_2(L3_2)
    L2_2 = not L2_2
    return L2_2
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.has_pending_invites
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = 0
  L3_2 = false
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.donated_heroes
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_valid
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L2_2 = L2_2 + 1
      L11_2 = L9_2
      L10_2 = L9_2.is_active
      L12_2 = L4_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L3_2 = true
      end
    end
  end
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_vip_level_settings
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.max_mercenary_heroes
  L7_2 = false
  L8_2 = L4_1.instance
  L9_2 = L5_1.foreach_shop
  L10_2 = L8_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = L5_1.get_shop
    L14_2 = L8_2
    L15_2 = L12_2
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2.category
    if L14_2 ~= "expedition" then
      L14_2 = L13_2.category
      if L14_2 ~= "guild_expedition" then
        goto lbl_79
      end
    end
    L15_2 = L13_2
    L14_2 = L13_2.need_refresh
    L16_2 = L4_2
    L14_2 = L14_2(L15_2, L16_2)
    if L14_2 then
      L7_2 = true
    end
    ::lbl_79::
  end
  L9_2 = L7_2 or L9_2
  L9_2 = L3_2 or L9_2
  L9_2 = L4_1.instance
  L9_2 = L9_2.guild
  L10_2 = L9_2
  L9_2 = L9_2.is_active_duel_request
  L9_2 = L7_2 or L3_2 or L2_2 < L6_2 or L9_2
  return L9_2
end

L6_1.check_need_notifications = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_updated
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.set_notification
  L4_2 = A0_2
  L3_2 = A0_2.check_need_notifications
  L5_2 = "guild_building:update_visual"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L6_1.update_visual = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L4_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_update
  if L4_2 then
    L4_2 = A0_2._next_update
    if L3_2 > L4_2 then
      A0_2._next_update = nil
      L4_2 = A0_2._skeleton
      if L4_2 then
        L4_2 = L2_2.model
        L4_2 = L4_2.actions
        L5_2 = L4_2
        L4_2 = L4_2.get
        L6_2 = "clanwar"
        L7_2 = L3_2
        L4_2 = L4_2(L5_2, L6_2, L7_2)
        L5_2 = L4_2.active
        if L5_2 then
          L5_2 = A0_2._skeleton
          L5_2 = L5_2.controller
          L6_2 = L5_2
          L5_2 = L5_2.StartAnimation
          L7_2 = "Loop_Alliance"
          L8_2 = 0
          L5_2(L6_2, L7_2, L8_2)
        else
          L5_2 = A0_2._skeleton
          L5_2 = L5_2.controller
          L6_2 = L5_2
          L5_2 = L5_2.StartAnimation
          L7_2 = "Loop"
          L8_2 = 0
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_notification
  L7_2 = A0_2
  L6_2 = A0_2.check_need_notifications
  L8_2 = "guild_building:check_update_state"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L6_1.check_update_state = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L4_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L4_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L3_2 = L2_2
    L2_2 = L2_2.get
    L4_2 = "clanwar"
    L5_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L3_2 = L2_2.active
    if L3_2 then
      L3_2 = L4_1.instance
      L3_2 = L3_2.guild
      L4_2 = L3_2
      L3_2 = L3_2.is_joined
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = {}
        L4_2 = "Loop_Alliance"
        L3_2[1] = L4_2
        return L3_2
    end
    else
      L3_2 = {}
      L4_2 = "Loop"
      L3_2[1] = L4_2
      return L3_2
    end
  else
    L1_2 = {}
    L2_2 = "Idle"
    L1_2[1] = L2_2
    return L1_2
  end
end

L6_1.get_start_animations = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "clanwar"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.end_at
    A0_2._next_update = L4_2
  else
    L4_2 = L3_2.start_at
    A0_2._next_update = L4_2
  end
end

L6_1.check_updated = L7_1
return L6_1
