local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.game_building"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.shop_titans
  L5_2 = L3_2
  L4_2 = L3_2.need_refresh
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_1.titan_chest_check
  L6_2, L7_2 = L6_2()
  if L4_2 or L6_2 then
    A0_2._next_update = nil
    L8_2 = true
    return L8_2
  else
    L8_2 = L1_2.model
    L8_2 = L8_2.titans_pve_quests
    L9_2 = L8_2
    L8_2 = L8_2.has_complete
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      A0_2._next_update = nil
      L8_2 = true
      return L8_2
    else
      L8_2 = L1_2.model
      L8_2 = L8_2.titans_pve
      L9_2 = L8_2
      L8_2 = L8_2.is_any_road_reward_available
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        A0_2._next_update = nil
        L8_2 = true
        return L8_2
      else
        L8_2 = L1_2.model
        L8_2 = L8_2.titans_pve_road
        L9_2 = L8_2
        L8_2 = L8_2.has_avail_trophy_reward
        L10_2 = L2_2
        L8_2 = L8_2(L9_2, L10_2)
        if L8_2 then
          A0_2._next_update = nil
          L8_2 = true
          return L8_2
        else
          L8_2 = L1_2.titans_arena
          L9_2 = L8_2
          L8_2 = L8_2.has_league_reward
          L8_2 = L8_2(L9_2)
          if L8_2 then
            A0_2._next_update = nil
            L8_2 = true
            return L8_2
          else
            L8_2 = L1_2.titans_arena
            L9_2 = L8_2
            L8_2 = L8_2.get_trophy_progress_data
            L8_2, L9_2, L10_2 = L8_2(L9_2)
            if not (0 < L10_2) then
              L11_2 = L1_2.model
              L11_2 = L11_2.titans_arena
              L12_2 = L11_2
              L11_2 = L11_2.endless_bank_ready
              L13_2 = L2_2
              L11_2 = L11_2(L12_2, L13_2)
              if not L11_2 then
                goto lbl_76
              end
            end
            A0_2._next_update = nil
            L11_2 = true
            return L11_2
          end
        end
      end
    end
  end
  ::lbl_76::
  if L7_2 and L5_2 then
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = L7_2
    L10_2 = L5_2
    L8_2 = L8_2(L9_2, L10_2)
    A0_2._next_update = L8_2
  else
    L8_2 = L7_2 or L8_2
    if not L7_2 then
      L8_2 = L5_2
    end
    A0_2._next_update = L8_2
  end
  L8_2 = false
  return L8_2
end

L4_1.check_updated = L5_1

function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.update_visual
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.check_updated
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.change_state
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.hide_sublabels
    L2_2(L3_2)
  end
end

L4_1.update_visual = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.set_notification
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1.change_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_update
  if L4_2 then
    L4_2 = A0_2._next_update
    if L3_2 >= L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.check_updated
      L4_2 = L4_2(L5_2)
      L6_2 = A0_2
      L5_2 = A0_2.change_state
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
    end
  end
end

L4_1.check_update_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.is_unlocked
  L2_2 = A0_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if L1_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.titans
  L5_2 = L4_2
  L4_2 = L4_2.have_titan
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L1_2
  L6_2 = L2_2
  L7_2 = L3_2
  return L5_2, L6_2, L7_2
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2._def
  L2_2 = L2_2.position
  L2_2 = L2_2.x
  L1_2.x = L2_2
  L2_2 = A0_2._def
  L2_2 = L2_2.position
  L2_2 = L2_2.y
  L2_2 = L2_2 - 50
  L1_2.y = L2_2
  return L1_2
end

L4_1.get_center = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get_rect
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = 0.3
  L3_2 = {}
  L4_2 = L1_2.x
  L3_2.x = L4_2
  L4_2 = L1_2.y
  L3_2.y = L4_2
  L4_2 = L1_2.width
  L4_2 = L4_2 * L2_2
  L3_2.width = L4_2
  L4_2 = L1_2.height
  L4_2 = L4_2 * L2_2
  L3_2.height = L4_2
  return L3_2
end

L4_1.get_rect = L5_1
return L4_1
