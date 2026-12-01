local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_info_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.defs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.time"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.message_box"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "pvp_arena_chest_info"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.pvp_arena_chests
  L4_2 = L4_2[A1_2]
  L6_2 = L4_2
  L5_2 = L4_2.get_state
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_def
  L6_2 = L6_2(L7_2)
  L7_2 = L5_1.chest_types
  L7_2 = L7_2.by_type
  L8_2 = L6_2.chest_type_name
  L7_2 = L7_2[L8_2]
  L8_2 = L11_1.baseclass
  L8_2 = L8_2._init
  L9_2 = A0_2
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  A0_2.layout = "ui/chest_info/window.layout"
  A0_2.chest_idx = A1_2
  A0_2.arena_chest_def = L6_2
  A0_2.update_timer = false
  A0_2.state = L5_2
  L8_2 = L4_2.level
  A0_2.level = L8_2
  L8_2 = L4_1.pvp_arena_chest_state
  L8_2 = L8_2.closed
  if L5_2 == L8_2 then
    L8_2 = L6_2.time_to_open
    L9_2 = L2_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.pvp_arena_chests
    L10_2 = L9_2
    L9_2 = L9_2.is_any_opening
    L11_2 = L3_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      A0_2.action = "force_open_chest"
    else
      A0_2.action = "start_open_chest"
    end
  else
    L8_2 = L4_1.pvp_arena_chest_state
    L8_2 = L8_2.opening
    if L5_2 == L8_2 then
      A0_2.action = "force_open_chest"
      A0_2.update_timer = true
      A0_2.time = 0
    else
      L8_2 = error
      L9_2 = "unreached"
      L8_2(L9_2)
    end
  end
end

L11_1._init = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.action
  if L1_2 == "force_open_chest" then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "default_bottom"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "ad_bottom"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "ad_accept"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.action_button = L1_2
  else
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "default_bottom"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = true
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "ad_bottom"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "accept"
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.action_button = L1_2
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.init_gui
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.init_gui = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.update_timer
  if not L2_2 then
    L2_2 = A0_2.privileges_bnt_update
    if L2_2 then
      L2_2 = A0_2.privileges_bnt_time
      if L2_2 then
        L2_2 = A0_2.privileges_bnt_update
        L2_2 = L2_2 - A1_2
        A0_2.privileges_bnt_update = L2_2
        L2_2 = A0_2.privileges_bnt_update
        if L2_2 <= 0 then
          L2_2 = A0_2.privileges_bnt_update
          L2_2 = L2_2 + 1
          A0_2.privileges_bnt_update = L2_2
          L2_2 = L2_1.instance
          L3_2 = L2_2
          L2_2 = L2_2.server_time
          L2_2 = L2_2(L3_2)
          L3_2 = A0_2.privileges_bnt_time
          if L2_2 > L3_2 then
            A0_2.privileges_bnt_update = nil
            A0_2.privileges_bnt_time = nil
            L4_2 = A0_2
            L3_2 = A0_2.setup_window
            L3_2(L4_2)
          end
        end
      end
    end
    return
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L3_2 = A0_2
    L2_2 = A0_2.setup_window
    L2_2(L3_2)
  end
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.action_button
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "lost_time"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "ad_view_ad"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "privileges_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.pvp_arena_chests
  L8_2 = A0_2.chest_idx
  L7_2 = L7_2[L8_2]
  L8_2 = nil
  L9_2 = A0_2.action
  if L9_2 == "force_open_chest" then
    L10_2 = L7_2
    L9_2 = L7_2.get_state_with_time
    L11_2 = L6_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L9_2.state
    L11_2 = L4_1.pvp_arena_chest_state
    L11_2 = L11_2.opening
    if L10_2 == L11_2 then
      L10_2 = math
      L10_2 = L10_2.max
      L11_2 = L9_2.next_state_at
      L11_2 = L11_2 - L6_2
      L12_2 = 0
      L10_2 = L10_2(L11_2, L12_2)
      L8_2 = L10_2
      L2_2.visible = true
    else
      L10_2 = L9_2.state
      L11_2 = L4_1.pvp_arena_chest_state
      L11_2 = L11_2.opened
      if L10_2 == L11_2 then
        A0_2.update_timer = false
        A0_2.action = "do_open_chest"
        L11_2 = A0_2
        L10_2 = A0_2.setup_window
        L10_2(L11_2)
        return
      else
        L10_2 = A0_2.arena_chest_def
        L8_2 = L10_2.time_to_open
      end
    end
    L10_2 = L2_1.instance
    L10_2 = L10_2.video_ad
    L11_2 = L10_2
    L10_2 = L10_2.is_available
    L12_2 = "arena_chest"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L7_2
    L11_2 = L7_2.get_open_cost
    L13_2 = L8_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L5_2.model
    L12_2 = L12_2.user
    L12_2 = L12_2.resources
    L12_2 = L12_2.gems
    if L11_2 <= L12_2 then
      L13_2 = ""
      if L13_2 then
        goto lbl_74
      end
    end
    L13_2 = L3_1.colors
    L13_2 = L13_2.insufficient
    ::lbl_74::
    if L10_2 then
      L14_2 = A0_2._video_ad_showed
      if not L14_2 then
        A0_2._video_ad_showed = true
        L14_2 = application
        L14_2 = L14_2.stat
        L15_2 = L14_2
        L14_2 = L14_2.send_event
        L16_2 = "open_window"
        L17_2 = {}
        L17_2.mechanics = "video_adv"
        L17_2.k1 = "arena_chest"
        L14_2(L15_2, L16_2, L17_2)
      end
      L3_2.visible = true
      L4_2.visible = false
    else
      L14_2 = TRSTR
      L14_2 = L14_2["chest_info.force_open"]
      L2_2.caption = L14_2
      L3_2.visible = false
      L4_2.visible = true
      L15_2 = A0_2
      L14_2 = A0_2.get_privileges_state
      L14_2, L15_2, L16_2 = L14_2(L15_2)
      L4_2.stateSelected = L14_2
      A0_2.privileges_bnt_update = 1
      L17_2 = L2_1.instance
      L17_2 = L17_2.model
      L17_2 = L17_2.champion_privileges
      L18_2 = L17_2
      L17_2 = L17_2.get_end_at
      L17_2 = L17_2(L18_2)
      A0_2.privileges_bnt_time = L17_2
      L18_2 = L4_2
      L17_2 = L4_2.findWidget
      L19_2 = "privileges_bnt_lb"
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = TRSTR
      L18_2 = L18_2["champion_privilege.arena_keys.open"]
      L17_2.caption = L18_2
      L19_2 = L4_2
      L18_2 = L4_2.findWidget
      L20_2 = "privileges_bnt_icon"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = application
      L19_2 = L19_2.resources
      L20_2 = L19_2
      L19_2 = L19_2.GetDelayedImage
      L21_2 = "gamedata/art/vip/champion_key.nxi"
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.image = L19_2
      L19_2 = L10_1.center_widgets_in_container_h
      L20_2 = L4_2
      L21_2 = {}
      L22_2 = L17_2
      L23_2 = L18_2
      L21_2[1] = L22_2
      L21_2[2] = L23_2
      L22_2 = 0
      L19_2(L20_2, L21_2, L22_2)
    end
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["chest_info.open_open_for_gems"]
    L17_2 = L13_2
    L18_2 = L9_1.int_to_string
    L19_2 = L11_2
    L18_2 = L18_2(L19_2)
    L19_2 = "#ffffff"
    L17_2 = L17_2 .. L18_2 .. L19_2
    L15_2.cost = L17_2
    L17_2 = TRSTR
    L17_2 = L17_2.icon_gems
    L15_2.resource = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L1_2.caption = L14_2
  else
    L9_2 = A0_2.action
    if L9_2 == "start_open_chest" then
      L9_2 = A0_2.arena_chest_def
      L8_2 = L9_2.time_to_open
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L11_2 = L11_2["pvp_arena.opening_time"]
      L12_2 = L6_1.timediff_tostring
      L13_2 = L8_2
      L14_2 = true
      L12_2 = L12_2(L13_2, L14_2)
      L10_2.time = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L2_2.caption = L9_2
      L2_2.visible = true
      L3_2.visible = false
      L9_2 = TRSTR
      L9_2 = L9_2["chest_info.open"]
      L1_2.caption = L9_2
    else
      L9_2 = A0_2.action
      if L9_2 == "do_open_chest" then
        L2_2.visible = false
        L3_2.visible = false
        L9_2 = TRSTR
        L9_2 = L9_2["chest_info.open"]
        L1_2.caption = L9_2
      end
    end
  end
end

L11_1.setup_window = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_accept_MouseButtonClick
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.on_ad_accept_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = "option_click"
  L5_2 = {}
  L5_2.mechanics = "video_adv"
  L5_2.k1 = "arena_chest"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.has_ads_subsription
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_video_ad_accepted
    L3_2(L4_2)
  else
    L3_2 = L8_1.show
    L4_2 = {}
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["video_ad.chest_open_rules"]
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L5_2 = {}
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["video_ad.view"]
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    L5_2.gold = true
    
    function L6_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_video_ad_accepted
      L0_3(L1_3)
    end
    
    L5_2.on = L6_2
    L4_2.ok = L5_2
    L5_2 = {}
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.CANCEL
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = application
      L0_3 = L0_3.stat
      L1_3 = L0_3
      L0_3 = L0_3.send_event
      L2_3 = "reject_watching"
      L3_3 = {}
      L3_3.mechanics = "video_adv"
      L3_3.k1 = "arena_chest"
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L5_2.on = L6_2
    L4_2.cancel = L5_2
    L3_2(L4_2)
  end
end

L11_1.on_ad_view_ad_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L1_2 = L1_2.video_ad
  L2_2 = L1_2
  L1_2 = L1_2.show_ad
  L3_2 = "arena_chest"
  L4_2 = {}
  L5_2 = A0_2.chest_idx
  L4_2.chest_idx = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.on_video_ad_accepted = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.champion_privileges
  L3_2 = L2_2
  L2_2 = L2_2.bonus_is_available
  L4_2 = L1_2
  L5_2 = "arena_keys"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2)
  L5_2 = L2_2
  L6_2 = L3_2
  L7_2 = L4_2
  return L5_2, L6_2, L7_2
end

L11_1.get_privileges_state = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.get_privileges_state
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.champion_privileges
  L6_2 = L5_2
  L5_2 = L5_2.get_min_bonus_level
  L7_2 = "arena_keys"
  L5_2 = L5_2(L6_2, L7_2)
  if not L2_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = "champion_privilege.arena_keys."
    L10_2 = L3_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L9_2 = L6_1.timediff_tostring
    L10_2 = L4_2 or L10_2
    if not L4_2 then
      L10_2 = 0
    end
    L9_2 = L9_2(L10_2)
    L10_2 = "#ffffff"
    L9_2 = L9_2 .. L10_2
    L7_2.time = L9_2
    L7_2.level = L5_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = A0_2
    L7_2 = A0_2.show_privileges_popup
    L9_2 = A1_2
    L10_2 = L6_2
    L11_2 = L3_2 == "no_privileges"
    L7_2(L8_2, L9_2, L10_2, L11_2)
  else
    A0_2.by_privileges = true
    L7_2 = A0_2
    L6_2 = A0_2.on_accept_MouseButtonClick
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
end

L11_1.on_privileges_bnt_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.privileges_popup
  if not L4_2 then
    L4_2 = L10_1.create_privileges_popup
    L5_2 = A0_2.root
    L4_2 = L4_2(L5_2)
    A0_2.privileges_popup = L4_2
  end
  L4_2 = L10_1.show_privileges_popup
  L5_2 = A0_2.privileges_popup
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L11_1.show_privileges_popup = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.privileges_popup
  if L1_2 then
    L1_2 = A0_2.privileges_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L11_1.on_close = L12_1
return L11_1
