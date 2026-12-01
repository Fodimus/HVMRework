local L0_105415 = require, "utils.common"
local L0_105415, L1_105416 = L0_105415("utils.common"), "utils.common"
L1_105416 = require
local L1_105416, L2_105417 = L1_105416("map.game_building"), "map.game_building"
L2_105417 = require
local L2_105417, L3_105418 = L2_105417("client.context"), "client.context"
L3_105418 = require
L3_105418 = L3_105418("model.special_stage")
local L4_105419 = L0_105415.class, L1_105416
local L4_105419, L5_105420 = L4_105419(L1_105416), L1_105416

function L5_105420(A0_105421)
  local L1_105422
  L1_105422 = L2_105417.instance
  L5_105426 = L1_105422
  local L4_105425, L5_105426, L6_105427 = L1_105422.server_time, L1_105422, nil
  L4_105425 = L4_105425(L5_105426)
  L5_105426 = false
  L6_105427 = false
  if A0_105421._def.exercises_group and L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).is_active and not L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).locked and L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).chances_left > 0 then
    L6_105427 = true
    if L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).req_level and L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).req_level == L1_105422.model.user.team.level and L1_105422.model.special_stages:get_group_info(L4_105425, A0_105421._def.exercises_group).is_new then
      L5_105426 = true
    end
  end
  if L6_105427 then
    local L7_105428, L8_105429 = L1_105422.model.special_stages, A0_105421._def.exercises_group, L1_105422.get_user_profile_data, L1_105422, "last_portal_view_time"
    local L9_105430, L10_105431 = L1_105422:get_user_profile_data("last_portal_view_time"), L1_105422:get_user_profile_data("last_portal_view_time") and L1_105422:get_user_profile_data("last_portal_view_time")[A0_105421._def.name] or 0, L1_105422.get_begin_of_local_day, L1_105422, L3_105418.day_reset_time
    local L11_105432 = L1_105422.get_begin_of_local_day, L1_105422, L3_105418.day_reset_time(), L4_105425
    local L11_105432, L12_105433 = L11_105432(L1_105422, L3_105418.day_reset_time(), L4_105425), L1_105422
    if L10_105431 < L11_105432 then
      L12_105433 = L11_105432 + 86400
      A0_105421._next_update = L12_105433
      L5_105426 = true
    end
  end
  return L5_105426
end

L4_105419.check_updated = L5_105420

function L5_105420(A0_105434, A1_105435)
  A0_105434.have_chances = A1_105435
  local L2_105436, L3_105437 = A0_105434.set_notification, A0_105434, A1_105435
  L2_105436(L3_105437, A1_105435)
  local L4_105438 = A1_105435
end

L4_105419.change_state = L5_105420

function L5_105420(A0_105439)
  L4_105419.baseclass.update_visual(A0_105439)
  local L1_105440 = A0_105439:check_updated()
  A0_105439:change_state(L1_105440)
  local L4_105443 = A0_105439.change_state
  L4_105443 = A0_105439.enable_action_notification
  L4_105443(A0_105439)
  local L3_105442 = A0_105439
end

L4_105419.update_visual = L5_105420

function L5_105420(A0_105444)
  local L1_105445
  L1_105445 = L2_105417.instance
  local L2_105446 = L1_105445:server_time()
  if A0_105444._next_update and L2_105446 >= A0_105444._next_update then
    local L3_105447 = A0_105444:check_updated()
    local L4_105448, L5_105449 = A0_105444.change_state, A0_105444, L3_105447
    L4_105448(L5_105449, L3_105447)
    local L6_105450 = L3_105447
  end
end

L4_105419.check_update_state = L5_105420
return L4_105419
