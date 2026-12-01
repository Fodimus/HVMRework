local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.busy_indicator"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.message_box"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.rules_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.guild_cell"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.boss_members_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.guild_info"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.anim.chest"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.guild.boss_chest_info_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "client.utils"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = L5_1
L18_1 = L18_1(L19_1)
L18_1.name = "guild_boss_top_modal"

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.type
  if L1_2 == "cup" then
    L1_2 = L0_1.format
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["challenge.info.popup_text"]
    L4_2 = TRSTR
    L4_2 = L4_2["guild_boss.name"]
    L2_2.challenge_name = L4_2
    L4_2 = TRSTR
    L5_2 = "challenge.league."
    L6_2 = A0_2.league
    L7_2 = ".name"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2 = L4_2[L5_2]
    L2_2.league_name = L4_2
    L4_2 = A0_2.place
    L2_2.place_num = L4_2
    L2_2[1] = L3_2
    return L1_2(L2_2)
  else
    L1_2 = A0_2.type
    if L1_2 == "quantums_chest" then
      L1_2 = L17_1.get_pairs_chest_descr
      L2_2 = A0_2
      return L1_2(L2_2)
    else
      L1_2 = A0_2.type
      if L1_2 == "drop_reward" then
        L1_2 = TRSTR
        L1_2 = L1_2["collection.reward_legend_soul_stone"]
        return L1_2
      end
    end
  end
  return
end

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L18_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.guild_info_controller = A1_2
  A0_2.layout = "ui/guild/guild_boss_top_modal.layout"
  A0_2.self_index = 0
  A0_2.timer = 0
  A0_2.goals_timer = 0
  A0_2.save_data = A2_2
end

L18_1._init = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.timer
  L2_2 = L2_2 - A1_2
  A0_2.timer = L2_2
  L2_2 = A0_2.timer
  if L2_2 <= 0 then
    A0_2.timer = 1
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L18_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L7_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.busy = L1_2
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = L8_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.item_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_data
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "window"
  L4_2 = {}
  L5_2 = "window_show"
  L4_2.k1 = "guild_boss_top"
  L4_2[1] = L5_2
  L1_2(L2_2, L3_2, L4_2)
end

L18_1.on_show = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.on_close = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.guild_boss
  L2_2 = L1_2
  L1_2 = L1_2.get_top
  L3_2 = A0_2.guild_info_controller
  L3_2 = L3_2.guild_id
  return L1_2(L2_2, L3_2)
end

L18_1.load_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Sandbox
  L1_2 = L1_2.LuaThread
  
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.load_data
    L0_3, L1_3 = L0_3(L1_3)
    L2_3 = A0_2.busy
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    A0_2._loading_thread = nil
    if not L0_3 and not L1_3 then
      L2_3 = TRSTR
      L2_3 = L2_3["guild_challenge.you_are_not_in_current_game"]
      L3_3 = L9_1.show
      L4_3 = {}
      L4_3.text = L2_3
      L3_3(L4_3)
      L3_3 = log
      L3_3 = L3_3.info
      L4_3 = "not current_boss in load_boss_group"
      L3_3(L4_3)
    else
      if L0_3 then
        L2_3 = L1_3.current_boss
        if L2_3 then
          goto lbl_53
        end
      end
      if L0_3 then
        L2_3 = TRSTR
        L2_3 = L2_3["guild_challenge.you_are_not_in_current_game"]
        if L2_3 then
          goto lbl_39
        end
      end
      L2_3 = TRSTR
      L2_3 = L2_3["top.load_error.squad"]
      ::lbl_39::
      L3_3 = L9_1.show
      L4_3 = {}
      L4_3.text = L2_3
      L3_3(L4_3)
      L3_3 = log
      L3_3 = L3_3.info
      L4_3 = "not current_boss in load_boss_group: "
      L5_3 = L0_1.tostringf
      L6_3 = L1_3
      L5_3 = L5_3(L6_3)
      L6_3 = "res: "
      L7_3 = L0_3
      L3_3(L4_3, L5_3, L6_3, L7_3)
      goto lbl_76
      ::lbl_53::
      L2_3 = A0_2.closed
      if L2_3 then
        return
      end
      L2_3 = log
      L2_3 = L2_3.debug
      L3_3 = L0_1.tostringf
      L4_3 = L1_3
      L3_3, L4_3, L5_3, L6_3, L7_3 = L3_3(L4_3)
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.fill_list
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.setup_gui
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.setup_list
      L2_3(L3_3)
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.setup_league_panel
      L2_3(L3_3)
    end
    ::lbl_76::
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.setup_chest_panel
    L2_3(L3_3)
  end
  
  L1_2 = L1_2(L2_2)
  A0_2._loading_thread = L1_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2._loading_thread
  L1_2(L2_2, L3_2)
end

L18_1.get_data = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A1_2.current_boss
  L2_2 = L2_2.group
  L3_2 = A1_2.current_boss_status
  A0_2.current_boss_status = L3_2
  L3_2 = A1_2.current_boss
  L3_2 = L3_2.league
  A0_2.league = L3_2
  L3_2 = L4_1.guild_boss
  L3_2 = L3_2.by_id
  L4_2 = A1_2.current_boss
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  A0_2.action_def = L3_2
  L3_2 = {}
  A0_2.players = L3_2
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3.boss
    if not L2_3 then
      L2_3 = {}
    end
    L3_3 = A1_3.boss
    if not L3_3 then
      L3_3 = {}
    end
    L4_3 = L2_3.place
    if not L4_3 then
      L4_3 = 100500
    end
    L5_3 = L3_3.place
    if not L5_3 then
      L5_3 = 100500
    end
    L6_3 = L4_3 < L5_3
    return L6_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L7_2.badge
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L9_2 = type
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      if L9_2 == "table" then
        L9_2 = L8_2.bg
        if L9_2 then
          goto lbl_44
        end
        L9_2 = L8_2.fg
        if L9_2 then
          goto lbl_44
        end
      end
    end
    L9_2 = _G
    L8_2 = L9_2.default_guild_badge
    ::lbl_44::
    L9_2 = L7_2.boss
    if not L9_2 then
      L9_2 = {}
    end
    L10_2 = A0_2.players
    L11_2 = {}
    L12_2 = L7_2.id
    L11_2.id = L12_2
    L12_2 = L7_2.name
    L11_2.name = L12_2
    L11_2.badge = L8_2
    L12_2 = L9_2.place
    if not L12_2 then
      L12_2 = 0
    end
    L11_2.p = L12_2
    L12_2 = L9_2.scores
    L11_2.pnt = L12_2
    L12_2 = L9_2.league_change
    L11_2.change = L12_2
    L10_2[L6_2] = L11_2
    L10_2 = L2_1.instance
    L10_2 = L10_2.guild
    L11_2 = L10_2
    L10_2 = L10_2.is_my_guild
    L12_2 = L7_2.id
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      A0_2.self_index = L6_2
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.create_gathered_info
  L3_2(L4_2)
end

L18_1.fill_list = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "gathered_info"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_gathered_limit
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.players
    L3_2 = #L3_2
    if L2_2 > L3_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "list"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L3_2.itemSize
      L5_2 = A0_2.players
      L5_2 = #L5_2
      L4_2 = L4_2 * L5_2
      L5_2 = MyGUI
      L5_2 = L5_2.IntPoint
      L6_2 = L1_2.position
      L6_2 = L6_2.left
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      L1_2.position = L5_2
      L1_2.visible = true
    else
      L1_2.visible = false
    end
  end
end

L18_1.create_gathered_info = L20_1

function L20_1(A0_2)
  local L1_2
  L1_2 = 4
  return L1_2
end

L18_1.get_gathered_limit = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.league
  if not L1_2 then
    return
  end
  L1_2 = require
  L2_2 = "ui.anim.bubble"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "league_icon"
  L5_2 = A0_2.league
  L4_2 = L4_2 .. L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "league_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "league_name"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Sandbox
  L5_2 = L5_2.LuaThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = TRSTR
    L1_3 = "challenge.league."
    L2_3 = A0_2.league
    L3_3 = ".name"
    L1_3 = L1_3 .. L2_3 .. L3_3
    L0_3 = L0_3[L1_3]
    L4_2.caption = L0_3
    L0_3 = images
    L0_3 = L0_3.icons
    L0_3 = L0_3.challenge
    L1_3 = "league_"
    L2_3 = A0_2.league
    L1_3 = L1_3 .. L2_3
    L0_3 = L0_3[L1_3]
    L3_2.image = L0_3
    L3_2.visible = true
    L0_3 = A0_2.action_def
    L0_3 = L0_3.rewards
    L0_3 = L0_3.leagues
    L0_3 = #L0_3
    L1_3 = L0_3
    L2_3 = A0_2.league
    L3_3 = -1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = A0_2.root
      L6_3 = L5_3
      L5_3 = L5_3.findWidget
      L7_3 = "league"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L5_3.enabled = true
      L5_3 = A0_2.league
      if L4_3 ~= L5_3 then
        L5_3 = L0_1.pause
        L6_3 = 0.03
        L5_3(L6_3)
      end
    end
    L2_2.visible = false
    L1_3 = images
    L1_3 = L1_3.icons
    L1_3 = L1_3.challenge
    L2_3 = "league_"
    L3_3 = A0_2.league
    L2_3 = L2_3 .. L3_3
    L1_3 = L1_3[L2_3]
    L2_2.image = L1_3
    L1_3 = L1_2
    L2_3 = L2_2
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
  end
  
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
end

L18_1.setup_league_panel = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.guild_boss
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.end_at
  if not L5_2 then
    L5_2 = 0
  end
  L5_2 = L5_2 - L3_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0 < L5_2
  L6_2.visible = L7_2
  if 0 < L5_2 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "time_left"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L1_1.timediff_tostring
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
  elseif L5_2 == 0 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "time_left"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["challenge.finished"]
    L6_2.caption = L7_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "time_left"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["challenge.finished"]
    L6_2.caption = L7_2
  end
end

L18_1.update_timer = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_icon"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = 1
  L2_2 = A0_2.action_def
  L2_2 = L2_2.rewards
  L2_2 = L2_2.leagues
  L2_2 = L2_2.by_league_sorted
  L2_2 = #L2_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "league"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.enabled = false
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "league_icon"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = A0_2.notification_popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = TRSTR
      L5_3 = "challenge.league."
      L6_3 = L4_2
      L7_3 = ".name"
      L5_3 = L5_3 .. L6_3 .. L7_3
      L4_3 = L4_3[L5_3]
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L18_1.setup_gui = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.save_data
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L1_2.visible = true
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "chest_get"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "scene_1"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "lb_is_rewarded"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "lb_is_completed"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "progress_block"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 1
  L8_2 = 2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L1_2
    L11_2 = L1_2.findWidget
    L13_2 = "scene_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.object = nil
  end
  L4_2.visible = false
  L2_2.visible = false
  L5_2.visible = false
  L6_2.visible = false
  L7_2 = L15_1
  L7_2 = L7_2()
  
  function L8_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L4_3 = L7_2
    L5_3 = L4_3
    L4_3 = L4_3.load
    L6_3 = {}
    L6_3.type = A3_3
    L6_3.shadow = true
    L6_3.scale = A1_3
    L6_3.widget = A0_3
    L7_3 = {}
    L8_3 = A0_3.width
    L8_3 = L8_3 / 2
    L9_3 = A0_3.height
    L10_3 = 15 * A1_3
    L9_3 = L9_3 - L10_3
    L7_3[1] = L8_3
    L7_3[2] = L9_3
    L6_3.pos = L7_3
    L4_3(L5_3, L6_3)
    L4_3 = L7_2
    L5_3 = L4_3
    L4_3 = L4_3.play
    L6_3 = A2_3
    L7_3 = true
    L4_3(L5_3, L6_3, L7_3)
  end
  
  A0_2.chest_for_anim = L7_2
  L9_2 = A0_2.save_data
  L9_2 = L9_2.state
  L10_2 = L3_1.guild_chest_state
  L10_2 = L10_2.ready
  if L9_2 == L10_2 then
    L2_2.visible = true
    L9_2 = L8_2
    L10_2 = L3_2
    L11_2 = 0.15
    L12_2 = "jamp"
    L13_2 = A0_2.save_data
    L13_2 = L13_2.chest_type
    L9_2(L10_2, L11_2, L12_2, L13_2)
  else
    L9_2 = A0_2.save_data
    L9_2 = L9_2.state
    L10_2 = L3_1.guild_chest_state
    L10_2 = L10_2.last
    if L9_2 == L10_2 then
      L5_2.visible = true
    else
      L9_2 = A0_2.save_data
      L9_2 = L9_2.state
      L10_2 = L3_1.guild_chest_state
      L10_2 = L10_2.taken
      if L9_2 == L10_2 then
        L4_2.visible = true
      else
        L9_2 = A0_2.save_data
        L9_2 = L9_2.state
        L10_2 = L3_1.guild_chest_state
        L10_2 = L10_2.collect_souls
        if L9_2 == L10_2 then
          L6_2.visible = true
          L9_2 = L4_1.guild_boss_chest_stages
          L9_2 = L9_2.by_stage_sorted
          L10_2 = 0
          L11_2 = A0_2.save_data
          L11_2 = L11_2.souls
          if not L11_2 then
            L11_2 = 0
          end
          L12_2 = A0_2.save_data
          L12_2 = L12_2.stage_idx
          if L12_2 then
            L12_2 = 0
            L13_2 = A0_2.save_data
            L13_2 = L13_2.stage_idx
            if 1 < L13_2 then
              L13_2 = A0_2.save_data
              L13_2 = L13_2.stage_idx
              L13_2 = L13_2 - 1
              L13_2 = L9_2[L13_2]
              L12_2 = L13_2.souls
            end
            L13_2 = A0_2.save_data
            L13_2 = L13_2.stage_idx
            L13_2 = L9_2[L13_2]
            L13_2 = L13_2.souls
            L10_2 = L13_2 - L12_2
            L11_2 = L11_2 - L12_2
          end
          L13_2 = L6_2
          L12_2 = L6_2.findWidget
          L14_2 = "souls_progress"
          L12_2 = L12_2(L13_2, L14_2)
          L14_2 = L6_2
          L13_2 = L6_2.findWidget
          L15_2 = "souls_progress_label"
          L13_2 = L13_2(L14_2, L15_2)
          L12_2.progressRange = L10_2
          L12_2.progressPosition = L11_2
          L14_2 = L6_1.int_to_string
          L15_2 = L11_2
          L14_2 = L14_2(L15_2)
          L15_2 = " / "
          L16_2 = L6_1.int_to_string
          L17_2 = L10_2
          L16_2 = L16_2(L17_2)
          L14_2 = L14_2 .. L15_2 .. L16_2
          L13_2.caption = L14_2
          L15_2 = L1_2
          L14_2 = L1_2.findWidget
          L16_2 = "scene_2"
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L8_2
          L16_2 = L14_2
          L17_2 = 0.2
          L18_2 = "static"
          L19_2 = A0_2.save_data
          L19_2 = L19_2.chest_type
          L15_2(L16_2, L17_2, L18_2, L19_2)
          L16_2 = L1_2
          L15_2 = L1_2.findWidget
          L17_2 = "stage_label"
          L15_2 = L15_2(L16_2, L17_2)
          L16_2 = #L9_2
          L17_2 = A0_2.save_data
          L17_2 = L17_2.stage_idx
          if not L17_2 then
            L17_2 = 1
          end
          L18_2 = L0_1.format
          L19_2 = {}
          L20_2 = TRSTR
          L20_2 = L20_2["guild_chest.stage"]
          L21_2 = L6_1.int_to_string
          L22_2 = L17_2
          L21_2 = L21_2(L22_2)
          L19_2.current = L21_2
          L21_2 = L6_1.int_to_string
          L22_2 = L16_2
          L21_2 = L21_2(L22_2)
          L19_2.max = L21_2
          L19_2[1] = L20_2
          L18_2 = L18_2(L19_2)
          L15_2.caption = L18_2
        end
      end
    end
  end
end

L18_1.setup_chest_panel = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.change
  if L3_2 then
    L3_2 = tonumber
    L4_2 = A2_2.change
    L3_2 = L3_2(L4_2)
    if L3_2 == -1 then
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "down"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = true
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "up"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
      L3_2 = A0_2.action_def
      L3_2 = L3_2.rewards
      L3_2 = L3_2.leagues
      L3_2 = L3_2.by_league_sorted
      L4_2 = A0_2.action_def
      L4_2 = L4_2.rewards
      L4_2 = L4_2.leagues
      L4_2 = L4_2.by_league_sorted
      L4_2 = #L4_2
      L3_2 = L3_2[L4_2]
      L3_2 = L3_2.league
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "down_league"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = images
      L5_2 = L5_2.icons
      L5_2 = L5_2.challenge
      L6_2 = "league_"
      L7_2 = math
      L7_2 = L7_2.min
      L8_2 = A0_2.league
      L8_2 = L8_2 + 1
      L9_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L4_2.image = L5_2
  end
  else
    L3_2 = A2_2.change
    if L3_2 then
      L3_2 = tonumber
      L4_2 = A2_2.change
      L3_2 = L3_2(L4_2)
      if L3_2 == 1 then
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "up"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.visible = true
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "down"
        L3_2 = L3_2(L4_2, L5_2)
        L3_2.visible = false
        L4_2 = A1_2
        L3_2 = A1_2.findWidget
        L5_2 = "up_league"
        L3_2 = L3_2(L4_2, L5_2)
        L4_2 = images
        L4_2 = L4_2.icons
        L4_2 = L4_2.challenge
        L5_2 = "league_"
        L6_2 = math
        L6_2 = L6_2.max
        L7_2 = A0_2.league
        L7_2 = L7_2 - 1
        L8_2 = 1
        L6_2 = L6_2(L7_2, L8_2)
        L5_2 = L5_2 .. L6_2
        L4_2 = L4_2[L5_2]
        L3_2.image = L4_2
    end
    else
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "down"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "up"
      L3_2 = L3_2(L4_2, L5_2)
      L3_2.visible = false
    end
  end
end

L18_1.top_delegate_arrow = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_info
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.on_info_click = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.load_cell_layout
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "info"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonClick
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2.list
      L1_3 = L0_3
      L0_3 = L0_3.getIndexByWidget
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = MyGUI
      L1_3 = L1_3.ITEM_NONE
      if L0_3 ~= L1_3 then
        L1_3 = A0_2.players
        L2_3 = L0_3 + 1
        L1_3 = L1_3[L2_3]
        if L1_3 then
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.on_info_click
          L4_3 = L1_3
          L2_3(L3_3, L4_3)
        end
      end
    end
    
    L5_2(L6_2, L7_2)
  end
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "cell"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2.list
      L1_3 = L0_3
      L0_3 = L0_3.getIndexByWidget
      L2_3 = A1_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = MyGUI
      L1_3 = L1_3.ITEM_NONE
      if L0_3 ~= L1_3 then
        L1_3 = A0_2.players
        L2_3 = L0_3 + 1
        L1_3 = L1_3[L2_3]
        if L1_3 then
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.on_info_click
          L4_3 = L1_3
          L2_3(L3_3, L4_3)
        end
      end
    end
    
    L6_2(L7_2, L8_2)
  end
  return L3_2
end

L18_1.create_list_widget = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findSkinWidget
  L7_2 = "cell_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "highligt"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "index"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L4_2
  L8_2 = L4_2.findWidget
  L10_2 = "points"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.update_cell
  L11_2 = L4_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = tonumber
  L10_2 = A2_2.p
  L9_2 = L9_2(L10_2)
  L10_2 = tonumber
  L11_2 = A2_2.pnt
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 ~= 0
  L11_2 = A3_2.index
  L12_2 = A0_2.self_index
  L12_2 = L12_2 - 1
  L11_2 = L11_2 == L12_2
  L5_2.selected = L11_2
  if not L11_2 then
    L6_2.visible = false
  end
  L12_2 = L0_1.iif
  L13_2 = L9_2 or L13_2
  if L9_2 then
    L13_2 = L10_2
  end
  L14_2 = A2_2.p
  L15_2 = "-"
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  L7_2.caption = L12_2
  L12_2 = L6_1.int_to_string
  L13_2 = A2_2.pnt
  if not L13_2 then
    L13_2 = 0
  end
  L12_2 = L12_2(L13_2)
  L8_2.caption = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.get_rewards
  L14_2 = L9_2
  L12_2 = L12_2(L13_2, L14_2)
  if L12_2 and L10_2 then
    L14_2 = A0_2
    L13_2 = A0_2.fill_list_rewards
    L15_2 = L4_2
    L16_2 = L12_2
    L13_2(L14_2, L15_2, L16_2)
  else
    L14_2 = L4_2
    L13_2 = L4_2.findWidget
    L15_2 = "reward_container"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
    L14_2 = L4_2
    L13_2 = L4_2.findWidget
    L15_2 = "reward_label"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = false
  end
  L14_2 = A0_2
  L13_2 = A0_2.top_delegate_arrow
  L15_2 = L4_2
  L16_2 = A2_2
  L13_2(L14_2, L15_2, L16_2)
  L14_2 = L4_2
  L13_2 = L4_2.updateChilds
  L13_2(L14_2)
end

L18_1.update_list_widget = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "reward_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "reward_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.destroyAllChilds
  L5_2(L6_2)
  L3_2.visible = true
  L4_2.visible = false
  L5_2 = {}
  L6_2 = A2_2.chest_id
  if L6_2 then
    L6_2 = A2_2.chest_id
    if L6_2 ~= 0 then
      L6_2 = L2_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.pair_chests
      L7_2 = A2_2.chest_id
      L6_2 = L6_2[L7_2]
      L7_2 = L6_2
      L6_2 = L6_2.get_quantums_configuration
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L5_2
      L11_2 = {}
      L11_2.type = "quantums_chest"
      L12_2 = L6_2 * L7_2
      L11_2.count = L12_2
      L12_2 = A2_2.chest_id
      L11_2.id = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  L6_2 = A2_2.drop_type
  if L6_2 then
    L6_2 = A2_2.drop_amount
    if L6_2 then
      L6_2 = A2_2.drop_amount
      if 0 < L6_2 then
        L6_2 = table
        L6_2 = L6_2.insert
        L7_2 = L5_2
        L8_2 = {}
        L8_2.type = "drop_reward"
        L9_2 = A2_2.drop_type
        L8_2.drop_type = L9_2
        L9_2 = A2_2.drop_amount
        L8_2.amount = L9_2
        L6_2(L7_2, L8_2)
      end
    end
  end
  L6_2 = A2_2.place
  if L6_2 and L6_2 <= 3 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L5_2
    L9_2 = {}
    L9_2.type = "cup"
    L9_2.place = L6_2
    L10_2 = A0_2.league
    L9_2.league = L10_2
    L10_2 = {}
    L10_2.type = "guild_boss"
    L9_2.boss = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L10_1.fill_reawrds_with_cup
  L8_2 = L3_2
  L9_2 = L5_2
  L10_2 = {}
  L11_2 = A0_2.item_popup
  L10_2.popup = L11_2
  L11_2 = L19_1
  L10_2.get_popup_text = L11_2
  L7_2(L8_2, L9_2, L10_2)
end

L18_1.fill_list_rewards = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.list = L1_2
  if not L1_2 then
    return
  end
  L2_2 = {}
  L2_2.window = A0_2
  L2_2.list = L1_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.players
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.players
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.window
    L3_3 = L2_3
    L2_3 = L2_3.create_list_widget
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.update_list_widget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A3_3
    return L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.window
    L3_3 = L2_3
    L2_3 = L2_3.show_info
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L18_1.setup_list = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/challege_boss_guild_cell.layout"
  L5_2 = ""
  L6_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L18_1.load_cell_layout = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.action_def
  L2_2 = L2_2.rewards
  L2_2 = L2_2.leagues
  L2_2 = L2_2.by_league
  L3_2 = A0_2.league
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.places
  L2_2 = L2_2[A1_2]
  return L2_2
end

L18_1.get_rewards = L20_1

function L20_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L12_1.fill_layout
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A2_2.id
  L7_2 = L2_1.instance
  L7_2 = L7_2.guild
  L7_2 = L7_2.id
  L6_2 = L6_2 == L7_2
  L3_2(L4_2, L5_2, L6_2)
end

L18_1.update_cell = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1
  L3_2 = A1_2.id
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L18_1.show_info = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.guild
  L4_2 = L2_2
  L3_2 = L2_2.is_joined
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L13_1
    L4_2 = A0_2.guild_info_controller
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  else
    L3_2 = A0_2.notification_popup
    if L3_2 then
      L3_2 = A0_2.notification_popup
      L4_2 = L3_2
      L3_2 = L3_2.show_on_widget
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["guild_challenge.top.not_in_squad"]
      L3_2(L4_2, L5_2, L6_2)
    end
  end
end

L18_1.on_members_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1
  L2_2 = TRSTR
  L2_2 = L2_2["guild_boss.rules"]
  L3_2 = TRSTR
  L3_2 = L3_2["info.guild_boss_participation"]
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L18_1.on_rules_MouseButtonClick = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.guild_boss
  L7_2 = L5_2
  L6_2 = L5_2.get_chest_info
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_boss_config
  L9_2 = A1_2
  L10_2 = A4_2 or L10_2
  if not (0 < A4_2) or not A4_2 then
    L10_2 = nil
  end
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.boss_config = L7_2
  return L6_2
end

L18_1.get_info = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.guild_info_controller
  L5_2 = L4_2
  L4_2 = L4_2.is_my_guild
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.guild_boss_souls
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L2_2.model
  L6_2 = L6_2.actions
  L6_2 = L6_2.guild_boss
  L8_2 = L6_2
  L7_2 = L6_2.get_active_action_id
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.get_info
  L10_2 = L3_2
  L11_2 = L5_2
  L12_2 = L4_2
  L13_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = A0_2.save_data
  L10_2 = L8_2.state
  L9_2.state = L10_2
end

L18_1.update_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L2_1.instance
    L0_3 = L0_3.guild_boss
    L1_3 = L0_3
    L0_3 = L0_3.take_chest_reward
    L2_3 = A0_2.save_data
    L3_3 = A0_2.chest_for_anim
    L0_3(L1_3, L2_3, L3_3)
    A0_2.take_boss_chest = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_data
    L2_3 = A0_2.save_data
    L2_3 = L2_3.guild
    L0_3(L1_3, L2_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.setup_chest_panel
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
end

L18_1.on_chest_get_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "progress_block"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.visible
  if not L3_2 then
    return
  end
  L3_2 = A0_2.save_data
  L3_2 = L3_2.chest_type
  if L3_2 then
    L3_2 = A0_2.save_data
    L3_2 = L3_2.stage_idx
    if L3_2 then
      L3_2 = L16_1
      L4_2 = A0_2.save_data
      L4_2 = L4_2.chest_type
      L5_2 = A0_2.save_data
      L5_2 = L5_2.stage_idx
      L3_2 = L3_2(L4_2, L5_2)
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
    end
  end
end

L18_1.on_chest_panel_MouseButtonClick = L20_1
return L18_1
