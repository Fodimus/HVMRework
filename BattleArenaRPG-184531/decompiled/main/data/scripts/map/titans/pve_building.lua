local L0_106637 = require, "utils.common"
local L0_106637, L1_106638 = L0_106637("utils.common"), "utils.common"
L1_106638 = require
local L1_106638, L2_106639 = L1_106638("map.shared_building"), "map.shared_building"
L2_106639 = require
local L2_106639, L3_106640 = L2_106639("client.context"), "client.context"
L3_106640 = require
local L3_106640, L4_106641 = L3_106640("ui.message_box"), "ui.message_box"
L4_106641 = require
L4_106641 = L4_106641("utils.time")
local L5_106642 = L0_106637.class, L1_106638
local L5_106642, L6_106643 = L5_106642(L1_106638), L1_106638

function L6_106643(A0_106644, ...)
  local L1_106645, L2_106646, L3_106647
  L1_106645 = L5_106642.baseclass
  L1_106645 = L1_106645._init
  L2_106646 = A0_106644
  L3_106647 = ...
  L1_106645(L2_106646, L3_106647)
  A0_106644._need_update = true
end

L5_106642._init = L6_106643

function L6_106643(A0_106648)
  A0_106648:check_update_state()
  local L1_106649 = L5_106642.baseclass.load_visual, A0_106648
  L1_106649(A0_106648)
end

L5_106642.load_visual = L6_106643

function L6_106643(A0_106650)
  local L1_106651
  L1_106651 = L2_106639.instance
  local L2_106652 = L1_106651.get_user_profile_data, L1_106651, "last_titans_season"
  L2_106652 = L2_106652(L1_106651, "last_titans_season")
  local L3_106653 = L1_106651.model.titans_pve:get_active_season()
  if L3_106653 and L2_106652 ~= L3_106653 then
    return true
  end
  local L4_106654 = L1_106651:server_time()
  if L1_106651.model.titans_pve_quests:has_complete(L4_106654) then
    return true
  end
  if not L1_106651.model.titans_pve_road:has_avail_trophy_reward(L4_106654) then
    local L5_106655, L6_106656 = L1_106651.model.titans_pve.is_any_road_reward_available, L1_106651.model.titans_pve, L4_106654
    local L5_106655, L7_106657 = L5_106655(L6_106656, L4_106654), L4_106654
    if not L5_106655 then
      goto lbl_42
    end
  end
  L5_106655 = true
  do return L5_106655 end
  ::lbl_42::
  L5_106655 = false
  return L5_106655
end

L5_106642.check_updated = L6_106643

function L6_106643(A0_106658, ...)
  A0_106658:check_update_state()
  L5_106642.baseclass.update_visual(A0_106658)
  local L1_106659 = A0_106658:check_updated()
  local L3_106660 = A0_106658.change_state, A0_106658, L1_106659
  L3_106660(A0_106658, L1_106659)
  local L4_106661 = A0_106658
end

L5_106642.update_visual = L6_106643

function L6_106643(A0_106662, A1_106663)
  A0_106662:set_notification(A1_106663)
  local L4_106664 = A0_106662.set_notification
end

L5_106642.change_state = L6_106643

function L6_106643(A0_106665)
  local L1_106666
  L1_106666 = L2_106639.instance
  local L2_106667 = L1_106666:server_time()
  if not A0_106665._next_update or L2_106667 >= A0_106665._next_update then
    local L3_106668 = L1_106666.model.actions.get, L1_106666.model.actions, "titans_pve"
    L3_106668 = L3_106668(L1_106666.model.actions, "titans_pve", L2_106667)
    if L3_106668.active then
      A0_106665._next_update = L3_106668.end_at
    else
      A0_106665._next_update = nil
    end
    if A0_106665.lbl then
      local L4_106669 = A0_106665:check_updated()
      local L5_106670, L6_106671 = A0_106665.change_state, A0_106665, L4_106669
      L5_106670(L6_106671, L4_106669)
      local L7_106672 = L4_106669
    end
  end
end

L5_106642.check_update_state = L6_106643

function L6_106643(A0_106673)
  L7_106680 = L2_106639.instance
  local L6_106679, L7_106680 = L2_106639.instance.server_time, L2_106639.instance
  L6_106679 = L6_106679(L7_106680)
  L7_106680 = L2_106639.instance
  L7_106680 = L7_106680.model
  L7_106680 = L7_106680.actions
  L7_106680 = L7_106680.get
  local L3_106676 = L7_106680, "titans_pve"
  L7_106680 = L7_106680(L3_106676, "titans_pve", L6_106679)
  L3_106676 = L7_106680.def
  L3_106676 = L3_106676.level
  local L4_106677, L5_106678 = L2_106639.instance.model.user:get_team_level(), L2_106639.instance.model.user
  if L3_106676 > L4_106677 then
    L5_106678 = false
    return L5_106678, "playerlevel", L3_106676
  end
  L5_106678 = L7_106680.active
  return L5_106678, nil, nil
end

L5_106642.is_unlocked = L6_106643

function L6_106643(A0_106681)
  if A0_106681.map and A0_106681.map:block_building_click(A0_106681) then
    return
  end
  local L1_106682, L2_106683 = A0_106681:is_unlocked()
  if not L1_106682 then
    if L2_106683 then
      local L5_106686 = "tap_gui", TRSTR["titans_pve.lock_text_undef"], L2_106639.instance:server_time(), L2_106683 - L2_106639.instance:server_time()
      if L2_106683 - L2_106639.instance:server_time() < 0 then
      end
      local L9_106690 = TRSTR["titans_pve.lock_text_undef"], L2_106639.instance:server_time(), 0, L0_106637.format, {
        TRSTR["titans_pve.lock_text"],
        time = L4_106641.timediff_tostring(0)
      }, TRSTR["titans_pve.lock_text"], L4_106641.timediff_tostring
      local L11_106692 = L2_106639.instance:server_time(), 0, L0_106637.format, {
        TRSTR["titans_pve.lock_text"],
        time = L4_106641.timediff_tostring(0)
      }, TRSTR["titans_pve.lock_text"], L4_106641.timediff_tostring(0)
      L9_106690 = L0_106637.format({
        TRSTR["titans_pve.lock_text"],
        time = L4_106641.timediff_tostring(0)
      })
    end
    L11_106692 = L3_106640.show
    return L11_106692({
      caption = TRSTR["titans_pve.lock_caption"],
      text = L9_106690,
      sound = L5_106686
    })
  end
  L5_106686 = A0_106681._def
  L5_106686 = L5_106686.on_click
  if L5_106686 and L1_106682 then
    L5_106686 = load
    L9_106690 = A0_106681._def
    L9_106690 = L9_106690.on_click
    L5_106686 = L5_106686(L9_106690)
    L5_106686()
  end
end

L5_106642.on_click = L6_106643

function L6_106643(A0_106693, A1_106694)
  local L2_106695
  L2_106695 = A0_106693._next_update
  if L2_106695 then
    L2_106695 = "#FFFFFF"
    if L2_106695 then
      goto lbl_8
    end
  end
  L2_106695 = "#999999"
  ::lbl_8::
  local L3_106696 = L2_106695, TRSTR
  local L6_106699 = TRSTR, "building.", A0_106693._def.name, ".name"
  local L7_106700 = "building." .. A0_106693._def.name .. ".name"
  L6_106699 = L6_106699[L7_106700]
  L3_106696 = L3_106696 .. L6_106699
  return L3_106696
end

L5_106642.get_name = L6_106643

function L6_106643(A0_106701)
  local L1_106702
  L1_106702 = A0_106701._skeleton
  A0_106701._skeleton = nil
  local L2_106703 = L5_106642.baseclass.build_outline, A0_106701
  L2_106703(A0_106701)
  local L3_106704 = A0_106701
  A0_106701._skeleton = L1_106702
end

L5_106642.build_outline = L6_106643

function L6_106643(A0_106705)
  local L1_106706
  L1_106706 = {}
  L1_106706.x = -90
  L1_106706.y = -360
  L1_106706.width = 240
  L1_106706.height = 260
  return L1_106706
end

L5_106642.get_delay_rect = L6_106643
return L5_106642
