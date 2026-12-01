local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.place_area = "right_actions"
L3_1.main_btn_layout = "ui/main/guild_bp_icon.layout"
L3_1.priority = 2
L3_1.line = 1.5

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "depths_chaos"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.depths_chaos.general_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  else
    L2_2 = L1_2.last_finished_season
    if L2_2 then
      L2_2 = L0_1.instance
      L2_2 = L2_2.model
      L2_2 = L2_2.depths_chaos
      L3_2 = L2_2.state
      L3_2 = L3_2.group_id
      L4_2 = L1_2.last_finished_season
      L5_2 = require
      L6_2 = "window.actions.depths_chaos.top_prev"
      L5_2 = L5_2(L6_2)
      L6_2 = L5_2
      L7_2 = L4_2.id
      L8_2 = {}
      L8_2.group_id = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L6_2
      L7_2 = L6_2.show
      L7_2(L8_2)
    end
  end
end

L3_1.on_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.depths_chaos_settings
  L1_2 = L1_2.action_gui_priority
  if L1_2 then
    L1_2 = L2_1.depths_chaos_settings
    L1_2 = L1_2.action_gui_priority
    L1_2 = L1_2 * 0.1
    A0_2.priority = L1_2
  end
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L4_2
  L5_2 = L4_2.get_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L1_2.icon = "depths_chaos/common/icon_common.nxi"
  else
    L6_2 = "depths_chaos/common/icon_"
    L7_2 = L5_2
    L8_2 = ".nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L1_2.icon = L6_2
  end
  L6_2 = TRSTR
  L6_2 = L6_2["action.depths_chaos_common.title"]
  L1_2.override_title = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["action.depths_chaos_common.text"]
  L1_2.override_text = L6_2
  L6_2 = L1_2.active
  if not L6_2 then
    return L1_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.check_notification
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.need_notification = L6_2
  return L1_2
end

L3_1.get = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.get_user_profile_data
  L4_2 = "last_dc_season"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.model
  L3_2 = L3_2.depths_chaos
  L4_2 = L3_2
  L3_2 = L3_2.get_active_season
  L3_2 = L3_2(L4_2)
  if L3_2 and L2_2 ~= L3_2 then
    L4_2 = true
    return L4_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.model
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.has_avail_trophy_reward
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = A1_2.model
  L5_2 = L5_2.depths_chaos
  L6_2 = L5_2
  L5_2 = L5_2.has_avail_quest_reward
  L7_2 = L4_2
  return L5_2(L6_2, L7_2)
end

L3_1.check_notification = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L3_1.need_show_btn = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "image"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.icon
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/"
  L9_2 = L5_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.image = L6_2
end

L3_1.additional_gui_update = L4_1
return L3_1
