local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.place_area = "right_actions"
L3_1.main_btn_layout = "ui/main/guild_bp_icon.layout"
L3_1.scene_btn_layout = "ui/main/action_icon.layout"
L3_1.priority = 1
L3_1.line = 1.5

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "hero_event"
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
    L2_2 = L2_1.current_scene
    if L2_2 then
      L2_2 = L2_1.current_scene
      L2_2 = L2_2.name
      if L2_2 == "HeroEventScene" then
        L2_2 = require
        L3_2 = "window.choose_pass.choose_hero_event_pass_modal"
        L2_2 = L2_2(L3_2)
        L2_2 = L2_2()
        L4_2 = L2_2
        L3_2 = L2_2.show
        L3_2(L4_2)
      else
        L2_2 = L2_1
        L3_2 = L2_2
        L2_2 = L2_2.present
        L4_2 = "HeroEventScene"
        L5_2 = {}
        L5_2.preload = true
        L2_2(L3_2, L4_2, L5_2)
      end
  end
  else
    L2_2 = L1_2.last_finished_season
    if L2_2 then
      L2_2 = L0_1.instance
      L2_2 = L2_2.model
      L2_2 = L2_2.actions
      L2_2 = L2_2.hero_event
      L4_2 = L2_2
      L3_2 = L2_2.get_prev_league
      L3_2 = L3_2(L4_2)
      L4_2 = L1_2.last_finished_season
      L5_2 = require
      L6_2 = "window.actions.hero_event.top_prev"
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.hero_event
  L5_2 = L1_2.current_season
  if L5_2 then
    L5_2 = L1_2.current_season
    L5_2 = L5_2.reskin
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = "common"
  ::lbl_19::
  L7_2 = L4_2
  L6_2 = L4_2.has_advance_donate_pass
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = "hero_event/"
    L7_2 = L5_2
    L8_2 = "/icon_advance.nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L1_2.icon = L6_2
  else
    L7_2 = L4_2
    L6_2 = L4_2.get_pass
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = "hero_event/"
      L7_2 = L5_2
      L8_2 = "/icon_gold.nxi"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L1_2.icon = L6_2
    else
      L6_2 = "hero_event/"
      L7_2 = L5_2
      L8_2 = "/icon_common.nxi"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L1_2.icon = L6_2
    end
  end
  L6_2 = TRSTR
  L7_2 = "action.hero_event_"
  L8_2 = L5_2
  L9_2 = ".title"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2 = L6_2[L7_2]
  L1_2.override_title = L6_2
  L6_2 = L1_1.format
  L7_2 = TRSTR
  L8_2 = "action.hero_event_"
  L9_2 = L5_2
  L10_2 = ".text"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L7_2 = L7_2[L8_2]
  L6_2 = L6_2(L7_2)
  L1_2.override_text = L6_2
  L6_2 = L1_2.active
  if not L6_2 then
    return L1_2
  end
  L6_2 = L2_1.current_scene
  if L6_2 then
    L6_2 = L2_1.current_scene
    L6_2 = L6_2.name
    if L6_2 == "HeroEventScene" then
      L1_2.need_notification = nil
  end
  else
    L7_2 = L4_2
    L6_2 = L4_2.has_avail_trophy_reward
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.need_notification = L6_2
  end
  return L1_2
end

L3_1.get = L4_1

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
  local L3_2, L4_2, L5_2
  if A2_2 then
    L3_2 = A0_2.scene_btn_layout
    A0_2.main_btn_layout = L3_2
  end
  L3_2 = L3_1.baseclass
  L3_2 = L3_2.create_gui_btn
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.main_btn_layout = "ui/main/guild_bp_icon.layout"
  return L3_2
end

L3_1.create_gui_btn = L4_1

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
