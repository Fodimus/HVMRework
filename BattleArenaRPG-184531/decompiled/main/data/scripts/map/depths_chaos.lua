local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "map.game_building"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.depths_chaos
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L7_2 = L3_2
  L6_2 = L3_2.server_time
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L4_2.current_season
  if L5_2 then
    L5_2 = L4_2.current_season
    L5_2 = L5_2.reskin
  end
  if L5_2 and L5_2 ~= "" and L5_2 ~= "common" then
    L6_2 = L0_1.wraptable
    L7_2 = A1_2
    L8_2 = {}
    L9_2 = "depths_chaos_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L8_2.animation = L9_2
    L9_2 = "depths_chaos_"
    L10_2 = L5_2
    L11_2 = "_mask"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2.mask = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    A0_2._def = L6_2
  end
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = "last_dc_season"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_active_season
  L3_2 = L3_2(L4_2)
  if L3_2 and L2_2 ~= L3_2 then
    L4_2 = true
    return L4_2
  end
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L1_2.model
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.has_avail_trophy_reward
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L1_2.model
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.has_avail_quest_reward
  L7_2 = L4_2
  return L5_2(L6_2, L7_2)
end

L4_1.check_updated = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.check_update_state
  L1_2(L2_2)
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.load_visual
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.load_visual = L5_1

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
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.lbl
  if L2_2 then
    L2_2 = A0_2.lbl
    L4_2 = A0_2
    L3_2 = A0_2.get_name
    L6_2 = A0_2
    L5_2 = A0_2.is_unlocked
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2.Text = L3_2
    L3_2 = A0_2
    L2_2 = A0_2.set_notification
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L4_1.change_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L3_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._next_update
  if L4_2 then
    L4_2 = A0_2._next_update
    if not (L3_2 >= L4_2) then
      goto lbl_33
    end
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "depths_chaos"
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.active
  if L5_2 then
    L5_2 = L4_2.end_at
    A0_2._next_update = L5_2
  else
    A0_2._next_update = nil
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_updated
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.change_state
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  ::lbl_33::
end

L4_1.check_update_state = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._skeleton
  A0_2._skeleton = nil
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.build_outline
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._skeleton = L1_2
end

L4_1.build_outline = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = "#ffffff"
  if A1_2 then
    L3_2 = A0_2._next_update
    if L3_2 then
      goto lbl_8
    end
  end
  L2_2 = "#999999"
  ::lbl_8::
  L3_2 = L2_2
  L4_2 = TRSTR
  L5_2 = "building."
  L6_2 = A0_2._def
  L6_2 = L6_2.name
  L7_2 = ".name"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2 .. L4_2
  return L3_2
end

L4_1.get_name = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.is_unlocked
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = L1_1.actions
    L2_2 = L2_2.by_name
    L2_2 = L2_2.depths_chaos
    L3_2 = L3_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L4_2 = L3_2
    L3_2 = L3_2.get_team_level
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.level
    L1_2 = L3_2 >= L4_2
  end
  return L1_2
end

L4_1.is_unlocked = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.block_building_click
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      return
    end
  end
  L1_2 = A0_2._def
  L1_2 = L1_2.on_click
  if L1_2 then
    L1_2 = load
    L2_2 = A0_2._def
    L2_2 = L2_2.on_click
    L1_2 = L1_2(L2_2)
    L1_2()
  end
end

L4_1.on_click = L5_1
return L4_1
