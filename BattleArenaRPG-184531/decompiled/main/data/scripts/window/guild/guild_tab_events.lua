local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.shop"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.tab_page_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.guild.guild_cups"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.guild.manage.guild_event_controller"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.mail.mail_custom_actions"
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L6_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = "ui/guild/guild_events_tab.layout"
  L3_2(L4_2, L5_2, L6_2)
  A0_2.tab_name = "events"
  A0_2._time = 0
  L3_2 = {}
  L4_2 = require
  L5_2 = "window.guild.events.clanwar"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "window.guild.events.festive_event"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "window.guild.events.depths_chaos_event"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "window.guild.events.challenge"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "window.guild.events.chest"
  L8_2 = L8_2(L9_2)
  L9_2 = require
  L10_2 = "window.guild.events.boss"
  L9_2 = L9_2(L10_2)
  L10_2 = require
  L11_2 = "window.guild.events.expedition"
  L10_2 = L10_2(L11_2)
  L11_2 = require
  L12_2 = "window.guild.events.expedition_shop"
  L11_2 = L11_2(L12_2)
  L12_2 = require
  L13_2 = "window.guild.events.expedition_mail"
  L12_2, L13_2 = L12_2(L13_2)
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L3_2[10] = L13_2
  A0_2._events = L3_2
  L3_2 = {}
  A0_2._event_cells = L3_2
  L3_2 = L8_1
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.event_controller = L3_2
end

L6_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  return L1_2(L2_2)
end

L6_1.get_guild_info_controller = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_guild_info_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.is_my_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = L5_1.instance
  L2_2 = L2_2.guild
  L4_2 = A0_2
  L3_2 = A0_2.need_challenge_notification
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.has_guild_chest
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.has_new_shop
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.has_mail_chest
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.has_guild_boss_chest
          L3_2 = L3_2(L4_2)
          if not L3_2 then
            L4_2 = L2_2
            L3_2 = L2_2.has_expedition_chest
            L3_2 = L3_2(L4_2)
          end
        end
      end
    end
  end
  return L3_2
end

L6_1.get_need_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.has_guild_mail_chest
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end

L6_1.has_mail_chest = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.foreach_shop
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L1_1.get_shop
    L8_2 = L1_2
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L7_2.category
    if L8_2 == "expedition" then
      L9_2 = L7_2
      L8_2 = L7_2.need_refresh
      L10_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L8_2 = true
        return L8_2
      end
    end
  end
end

L6_1.has_new_shop = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = false
  L4_2 = A1_2
  L3_2 = A1_2.is_joined
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_cached_info
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L6_2 = L5_2
  L5_2 = L5_2.get
  L7_2 = "challenge"
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L5_2.type
  L7_2 = L7_1.challenge_type
  L7_2 = L7_2.guild
  if L6_2 ~= L7_2 then
    L6_2 = false
    return L6_2
  else
    L6_2 = L5_2.active
    if not L6_2 then
      L6_2 = false
      return L6_2
    end
  end
  L6_2 = L5_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.get_user_profile_data
  L8_2 = "view_action_at"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L5_2.name
  L7_2 = L6_2[L7_2]
  L8_2 = L5_2.active
  if L8_2 then
    if L7_2 then
      L8_2 = L5_2.start_at
      if not (L7_2 < L8_2) then
        goto lbl_55
      end
    end
    L2_2 = true
  end
  ::lbl_55::
  L8_2 = false
  L9_2 = nil
  L10_2 = pairs
  L11_2 = A0_2._event_cells
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.name
    if L15_2 then
      L15_2 = L14_2.name
      if L15_2 == "guild_challenge" then
        L8_2 = L13_2
        L9_2 = true
        break
      end
    end
  end
  if L9_2 then
    L10_2 = A0_2._event_cells
    L10_2 = L10_2[L8_2]
    L11_2 = L10_2
    L10_2 = L10_2.need_notification
    L12_2 = L5_2
    L13_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L2_2 = L10_2
  end
  return L2_2
end

L6_1.need_challenge_notification = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L4_1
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
  A0_2.popup = L1_2
  L1_2 = A0_2.event_controller
  L2_2 = L1_2
  L1_2 = L1_2.setup_tab
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_top_cells
  L1_2(L2_2)
end

L6_1.on_show = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
  end
  L2_2 = ipairs
  L3_2 = A0_2._event_cells
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L6_1.update = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "events_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 4
  L3_2 = ipairs
  L4_2 = A0_2._event_cells
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.set_y_pos
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    L2_2 = L8_2
  end
  L3_2 = L1_2.canvasSize
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = L2_2 + 4
  L6_2 = L1_2.viewSize
  L6_2 = L6_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.height = L4_2
  L4_2 = L1_2.viewSize
  L4_2 = L4_2.width
  L3_2.width = L4_2
  L1_2.canvasSize = L3_2
end

L6_1.update_cells_list = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = ipairs
  L3_2 = A0_2._event_cells
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == A1_2 then
      L7_2 = true
      return L7_2
    end
  end
  L2_2 = false
  return L2_2
end

L6_1.has_cell = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = false
  L3_2 = 1
  while true do
    L4_2 = A0_2._events
    L4_2 = L4_2[L3_2]
    if not L4_2 then
      break
    end
    L6_2 = L4_2
    L5_2 = L4_2.need_create
    L7_2 = A0_2
    L8_2 = A1_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L7_2 = L4_2
      L8_2 = A0_2.window
      L9_2 = L5_2
      L10_2 = A0_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2._event_cells
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L9_2 = L7_2
      L8_2 = L7_2.get_container
      L10_2 = A0_2.root
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = L7_2
      L9_2 = L7_2.load_ui
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
      L2_2 = true
    end
    if not L6_2 then
      L3_2 = L3_2 + 1
    end
  end
  L4_2 = 1
  while true do
    L5_2 = A0_2._event_cells
    L5_2 = L5_2[L4_2]
    if not L5_2 then
      break
    end
    L5_2 = A0_2._event_cells
    L5_2 = L5_2[L4_2]
    L7_2 = L5_2
    L6_2 = L5_2.update_data
    L8_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = table
      L6_2 = L6_2.remove
      L7_2 = A0_2._event_cells
      L8_2 = L4_2
      L6_2(L7_2, L8_2)
      L7_2 = L5_2
      L6_2 = L5_2.destroy_ui
      L6_2(L7_2)
      L2_2 = true
    else
      L4_2 = L4_2 + 1
    end
  end
  return L2_2
end

L6_1.update_cells = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  if not L1_2 then
    return
  end
  L1_2 = A0_2.window
  L1_2 = L1_2.guild_info_controller
  if L1_2 then
    L2_2 = L1_2.guild
    if L2_2 then
      L2_2 = L1_2.guild
      L2_2 = L2_2.model
      if L2_2 then
        goto lbl_17
      end
    end
  end
  do return end
  ::lbl_17::
  L2_2 = A0_2.cups
  if not L2_2 then
    L2_2 = L3_1
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "challenge_cup_container"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.window
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.cups = L2_2
    L2_2 = A0_2.cups
    L3_2 = L2_2
    L2_2 = L2_2.setup
    L4_2 = L1_2.guild
    L2_2(L3_2, L4_2)
  end
  A0_2._time = 0
end

L6_1.create_top_cells = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "guild_events_tab:fill_guild_info"
  L2_2(L3_2)
  L2_2 = A0_2.event_controller
  L3_2 = L2_2
  L2_2 = L2_2.update_window
  L2_2(L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "events_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.guild
  if L3_2 then
    L4_2 = L3_2.model
    if L4_2 then
      goto lbl_23
    end
  end
  L5_2 = L2_2
  L4_2 = L2_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = {}
  A0_2._event_cells = L4_2
  do return end
  ::lbl_23::
  L5_2 = A0_2
  L4_2 = A0_2.create_top_cells
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_cells
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_cells_list
    L4_2(L5_2)
  end
end

L6_1.fill_guild_info = L11_1

function L11_1(A0_2)
  local L1_2
end

L6_1.update_elements = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A0_2._event_cells
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.on_guild_chest_souls_changed
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_guild_chest_souls_changed
      L10_2 = L2_2
      L8_2(L9_2, L10_2)
    end
  end
end

L6_1.on_guild_chest_souls_changed = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = A0_2._event_cells
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.on_guild_boss_souls_changed
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.on_guild_boss_souls_changed
      L10_2 = L2_2
      L8_2(L9_2, L10_2)
    end
  end
end

L6_1.on_guild_boss_souls_changed = L11_1

function L11_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.popup = nil
  end
  L1_2 = A0_2.cups
  if L1_2 then
    L1_2 = A0_2.cups
    L1_2 = L1_2.cup_popup
    if L1_2 then
      L1_2 = A0_2.cups
      L1_2 = L1_2.cup_popup
      L2_2 = L1_2
      L1_2 = L1_2.close
      L1_2(L2_2)
      L1_2 = A0_2.cups
      L1_2.cup_popup = nil
    end
  end
  L1_2 = ipairs
  L2_2 = A0_2._event_cells
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_close
    L6_2(L7_2)
  end
  L1_2 = A0_2.event_controller
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
end

L6_1.on_close = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = A0_2._event_cells
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.on_hide
    if L6_2 then
      L7_2 = L5_2
      L6_2 = L5_2.on_hide
      L6_2(L7_2)
    end
  end
end

L6_1.on_hide = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.inbox
  L4_2 = L3_2
  L3_2 = L3_2.get_guild_mail
  L5_2 = A1_2._id
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.type
    L5_2 = L7_1.mail_type
    L5_2 = L5_2.guild
    if L4_2 == L5_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L4_2 = L3_2.accept_action
  L5_2 = L10_1[L4_2]
  if L5_2 then
    L6_2 = L0_1.copy
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = A1_2._layout
    L6_2.layout = L7_2
    L7_2 = A1_2.chest_obj
    L6_2.chest_obj = L7_2
    L7_2 = L0_1.copy
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2.options = L7_2
    L7_2 = L5_2
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  else
    L6_2 = require
    L7_2 = "model.commands"
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2[L4_2]
    if not L7_2 then
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "unknown accept action at mail:"
      L10_2 = L4_2
      L8_2(L9_2, L10_2)
      return
    end
    L8_2 = {}
    L9_2 = L3_2.id
    L8_2.mail_id = L9_2
    L9_2 = pairs
    L10_2 = L3_2.text_params
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = string
      L14_2 = L14_2.match
      L15_2 = L12_2
      L16_2 = "action_param_(.+)"
      L14_2 = L14_2(L15_2, L16_2)
      if L14_2 then
        L8_2[L14_2] = L13_2
      end
    end
    L9_2 = L7_2
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L10_2 = L5_1.instance
    L11_2 = L10_2
    L10_2 = L10_2.execute_drop
    L12_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = L9_1.drop_rewards
      L12_2 = A1_2._layout
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "rewards_label"
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
end

L6_1.take_mail_reward = L11_1
return L6_1
