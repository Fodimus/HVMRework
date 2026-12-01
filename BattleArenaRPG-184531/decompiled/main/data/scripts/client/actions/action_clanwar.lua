local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = L1_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.place_area = "right_actions"
L3_1.main_btn_layout = "ui/main/guild_bp_icon.layout"
L3_1.priority = 0
L3_1.line = 1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "clanwar"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L0_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.guild
  L8_2 = L6_2
  L7_2 = L6_2.is_joined
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.is_valid
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_17
    end
  end
  L7_2 = false
  do return L7_2 end
  ::lbl_17::
  L7_2 = L5_2.active
  if L7_2 then
    L7_2 = require
    L8_2 = "window.guild.guild_modal"
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2.check_and_show_window
    L9_2 = "events"
    L8_2(L9_2)
  else
    L7_2 = L5_2.last_finished_season
    if L7_2 then
      L7_2 = L5_2.last_finished_season
      L7_2 = L7_2.id
      L8_2 = L6_2.model
      L8_2 = L8_2.clanwar
      L9_2 = L8_2
      L8_2 = L8_2.get_clanwar_approve_season
      L8_2 = L8_2(L9_2)
      if L7_2 == L8_2 then
        L9_2 = require
        L10_2 = "window.guild.clanwar.top_tab_prev"
        L9_2 = L9_2(L10_2)
        L10_2 = L9_2
        L10_2 = L10_2()
        L12_2 = L10_2
        L11_2 = L10_2.show
        L11_2(L12_2)
      else
        L9_2 = A2_2.popup
        L10_2 = L9_2
        L9_2 = L9_2.show_on_widget
        L11_2 = A1_2
        L12_2 = TRSTR
        L12_2 = L12_2["action.clanwar.no_approved_alert"]
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

L3_1.on_click = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L0_1.instance
  L2_2 = L1_2.guild
  L4_2 = L2_2
  L3_2 = L2_2.is_joined
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_valid
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_13
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_13::
  L4_2 = A0_2
  L3_2 = A0_2.get
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.state
    L5_2 = L2_1.clanwar_state
    L5_2 = L5_2.prepare
    if L4_2 ~= L5_2 then
      L4_2 = L2_2.model
      L4_2 = L4_2.clanwar
      L5_2 = L4_2
      L4_2 = L4_2.clanwar_approved
      L7_2 = L1_2
      L6_2 = L1_2.server_time
      L6_2, L7_2 = L6_2(L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if not L4_2 then
        L4_2 = false
        return L4_2
      end
    end
    L4_2 = L2_2.self_guild_info
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
    L4_2 = L1_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.is_legality
    L6_2 = L3_2.current_season
    L6_2 = L6_2.id
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
    L4_2 = L1_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.check_commander
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = L3_2.active
  return L4_2
end

L3_1.need_show_btn = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.guild
  L6_2 = L4_2
  L5_2 = L4_2.is_joined
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L1_2.active = false
  end
  L5_2 = L1_2.state
  L6_2 = L2_1.clanwar_state
  L6_2 = L6_2.prepare
  if L5_2 == L6_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["action.clanwar.prepear_title"]
    L1_2.override_title = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["action.clanwar.prepear_text"]
    L1_2.override_text = L5_2
  else
    L5_2 = TRSTR
    L5_2 = L5_2["action.clanwar.title"]
    L1_2.override_title = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["action.clanwar.text"]
    L1_2.override_text = L5_2
  end
  L5_2 = L2_2.model
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.has_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = "gold"
    if L6_2 then
      goto lbl_43
    end
  end
  L6_2 = "common"
  ::lbl_43::
  L7_2 = "clanwars/icon_"
  L8_2 = L6_2
  L9_2 = ".nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L1_2.icon = L7_2
  return L1_2
end

L3_1.get = L4_1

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
