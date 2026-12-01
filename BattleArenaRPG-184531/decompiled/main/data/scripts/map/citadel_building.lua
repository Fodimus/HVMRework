local L0_102492 = require, "utils.common"
local L0_102492, L1_102493 = L0_102492("utils.common"), "utils.common"
L1_102493 = require
local L1_102493, L2_102494 = L1_102493("map.game_building"), "map.game_building"
L2_102494 = require
local L2_102494, L3_102495 = L2_102494("client.context"), "client.context"
L3_102495 = require
local L3_102495, L4_102496 = L3_102495("map.campaign_building"), "map.campaign_building"
L4_102496 = require
L4_102496 = L4_102496("ui.utils")
local L5_102497 = L0_102492.class, L1_102493
local L5_102497, L6_102498 = L5_102497(L1_102493), L1_102493

function L6_102498(A0_102499, ...)
  local L1_102500 = L5_102497.baseclass.update_visual, A0_102499
  L1_102500(A0_102499)
  local L2_102501 = A0_102499
  L1_102500 = L2_102494.instance
  L2_102501 = L1_102500.model
  L2_102501 = L2_102501.user
  local L3_102502 = L2_102501.get_max_chapter, L2_102501, 1
  L3_102502 = L3_102502(L2_102501, 1)
  A0_102499._max_chapter_id = L3_102502
  local L9_102508 = A0_102499.set_sublabels
  L9_102508(A0_102499, {
    L0_102492.format({
      TRSTR["building.citadel.suffix_format"],
      chapter = L3_102502
    })
  })
  L9_102508 = A0_102499.set_notification
  local L7_102506 = A0_102499, A0_102499.check_need_notifications, A0_102499, "building:update_visual"
  local L8_102507 = A0_102499:check_need_notifications("building:update_visual")
  L9_102508(L7_102506, L8_102507, A0_102499:check_need_notifications("building:update_visual"))
  L7_102506 = A0_102499
  L9_102508 = A0_102499.enable_action_notification
  L9_102508(L7_102506)
  L7_102506 = A0_102499
  L9_102508 = A0_102499.set_task_widget
  L9_102508(L7_102506)
end

L5_102497.update_visual = L6_102498

function L6_102498(A0_102509)
  local L3_102512, L4_102513 = A0_102509.set_notification, A0_102509, A0_102509.check_need_notifications, A0_102509, "building:check_update_state"
  local L5_102514 = A0_102509:check_need_notifications("building:check_update_state")
  L3_102512(L4_102513, L5_102514, A0_102509:check_need_notifications("building:check_update_state"))
  L4_102513 = A0_102509
  L3_102512 = A0_102509.enable_action_notification
  L3_102512(L4_102513)
end

L5_102497.check_update_state = L6_102498

function L6_102498(A0_102515, A1_102516)
  local L2_102517
  L2_102517 = L2_102494.instance
  if L2_102517.model.bosses:has_chest() then
    return true
  end
  local L3_102518 = A0_102515._max_chapter_id
  if A0_102515._max_chapter_id then
    L3_102518 = L3_102495.check_chest
    local L3_102518, L4_102519 = L3_102518(A0_102515._max_chapter_id), A0_102515._max_chapter_id
    if L3_102518 then
      L3_102518 = true
      return L3_102518
    end
  end
  L3_102518 = L2_102517.model
  L3_102518 = L3_102518.bosses
  L4_102519 = L3_102518
  L3_102518 = L3_102518.get_active
  L3_102518 = L3_102518(L4_102519, L2_102517:server_time())
  if L3_102518 then
    L4_102519 = L3_102518.last_activate_at
    local L7_102522 = L2_102517:get_user_profile_data("last_boss_view_at")
    if not L7_102522 or L4_102519 > L7_102522 then
      return true
    end
  end
  L4_102519 = L2_102517.model
  L4_102519 = L4_102519.campaign_trophy_road
  L7_102522 = L4_102519.is_unlocked
  L7_102522 = L7_102522(L4_102519)
  if L7_102522 then
    L7_102522 = L4_102519.has_available
    local L7_102522, L6_102521 = L7_102522(L4_102519), L4_102519
    if L7_102522 then
      L7_102522 = true
      return L7_102522
    end
  end
  L7_102522 = false
  return L7_102522
end

L5_102497.check_need_notifications = L6_102498

function L6_102498(A0_102523)
  local L1_102524 = L2_102494.instance.available:get_campaign_task()
  if not L1_102524 then
    return
  end
  if not A0_102523._task_boss then
    A0_102523._task_boss = {}
    A0_102523._task_boss._container = Sandbox.Container()
    local L2_102525 = A0_102523._container.AddObject, A0_102523._container, A0_102523._task_boss
    repeat
      L2_102525(A0_102523._container, A0_102523._task_boss._container)
      do break end -- pseudo-goto
      return
    until true
  end
  L2_102525 = L4_102496.create_task_boss_obj
  L2_102525 = L2_102525({
    task_id = L1_102524,
    size = {58, 52},
    scale = 2,
    layout = "ui/campaign/citadel_boss_icon.layout"
  })
  local L3_102526 = L2_102525:create_sprite()
  L3_102526.Pos = {34, 232}
  A0_102523._task_boss.pos = L3_102526.Pos
  A0_102523._task_boss.size = L2_102525:get_size()
  A0_102523._task_boss._container:AddObject(L3_102526)
  local L4_102527, L5_102528 = L2_102525.start, L2_102525, A0_102523.map
  L4_102527(L5_102528, A0_102523.map.thread)
  local L6_102529 = A0_102523.map.thread
end

L5_102497.set_task_widget = L6_102498

function L6_102498(A0_102530, A1_102531)
  local L7_102537, L8_102538, L9_102539 = L5_102497.baseclass.check_touch, nil, nil
  L8_102538 = A0_102530
  L9_102539 = A1_102531
  L7_102537 = L7_102537(L8_102538, L9_102539)
  if not L7_102537 then
    L8_102538 = A0_102530._task_boss
    if L8_102538 then
      L8_102538 = A0_102530._task_boss
      L8_102538 = L8_102538.pos
      if L8_102538 then
        L8_102538 = Sandbox
        L8_102538 = L8_102538.Vector2f
        L9_102539 = A1_102531.x
        L8_102538 = L8_102538(L9_102539, A1_102531.y)
        L9_102539 = A0_102530._container
        L9_102539 = L9_102539.GlobalToLocal
        local L5_102535 = L9_102539, L8_102538
        local L9_102539, L6_102536 = L9_102539(L5_102535, L8_102538), L8_102538
        L5_102535 = A0_102530._task_boss
        L5_102535 = L5_102535.pos
        L6_102536 = A0_102530._task_boss
        L6_102536 = L6_102536.size
        if L9_102539.x <= L5_102535.x and L9_102539.x >= L5_102535.x - L6_102536[1] and L9_102539.y <= L5_102535.y and L9_102539.y >= L5_102535.y - L6_102536[2] then
          return true
        end
      end
    end
  end
  return L7_102537
end

L5_102497.check_touch = L6_102498

function L6_102498(A0_102540)
  if not (L2_102494.instance.model.user.tutorial.intro >= 100) then
    return
  end
  local L1_102541 = L5_102497.baseclass.on_click, A0_102540
  L1_102541(A0_102540)
  local L2_102542 = A0_102540
end

L5_102497.on_click = L6_102498
return L5_102497
