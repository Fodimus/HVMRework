local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.notification_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.animation"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.rewards_fill"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.battle_pass.quest_item"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = require
L15_1 = "ui.tab_page_base"
L14_1, L15_1, L16_1, L17_1 = L14_1(L15_1)
L13_1 = L13_1(L14_1, L15_1, L16_1, L17_1)
L14_1 = 62
L15_1 = "guild_bp_quest"

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/guild/battle_pass/tab_quests.layout"
  L2_2(L3_2, L4_2, L5_2)
  A0_2.tab_name = "quests"
  L2_2 = {}
  A0_2.items = L2_2
end

L13_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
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
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.notification_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_completed
  L1_2(L2_2)
end

L13_1.on_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._take_thread
  if L1_2 then
    L1_2 = A0_2._take_thread
    L2_2 = L1_2
    L1_2 = L1_2.Clear
    L1_2(L2_2)
    A0_2._take_thread = nil
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_hide = L16_1

function L16_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass_daily_quests
  return L1_2
end

L13_1.get_model = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L1_1.guild_bp_daily_quests
  L4_2 = L4_2.by_id_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L2_2
    L8_2 = L2_2.get
    L10_2 = L7_2.id
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.get_info
    L11_2 = L1_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L11_2 = L8_2
      L10_2 = L8_2.is_video
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = L3_1.instance
        L10_2 = L10_2.video_ad
        L11_2 = L10_2
        L10_2 = L10_2.is_enabled
        L12_2 = L15_1
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.items
          L12_2 = 1
          L13_2 = L12_1
          L14_2 = A0_2
          L15_2 = L8_2
          L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
          L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        end
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2.items
        L12_2 = L12_1
        L13_2 = A0_2
        L14_2 = L8_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2, L14_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      end
    end
  end
end

L13_1.fill_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.items
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_widget
    L6_2(L7_2)
  end
end

L13_1.update_content = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.items
  L2_2 = #L2_2
  L2_2 = 0 < L2_2
  L1_2.visible = L2_2
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = L14_1
  L3_2 = 4
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A0_2.items
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.create_widget
    L12_2 = L1_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L2_2 * L4_2
    L13_2 = L3_2 + L13_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L10_2.visible = true
    L4_2 = L4_2 + 1
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L1_2.canvasSize
  L6_2 = L6_2.width
  L7_2 = L2_2 * L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.canvasSize = L5_2
end

L13_1.setup_ui = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.has_complete
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L13_1.get_need_notification = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._next_update
  if L2_2 then
    L2_2 = A0_2._lock_update
    if not L2_2 then
      L2_2 = L3_1.instance
      L3_2 = L2_2
      L2_2 = L2_2.server_time
      L2_2 = L2_2(L3_2)
      L3_2 = A0_2._next_update
      if L2_2 > L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_daily
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_timers
  L2_2(L3_2)
end

L13_1.update = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_next_reset_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._next_update
  if L3_2 then
    L3_2 = A0_2._next_update
    if not (L2_2 < L3_2) then
      goto lbl_12
    end
  end
  A0_2._next_update = L2_2
  ::lbl_12::
end

L13_1.check_completed = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  A0_2._lock_update = true
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.need_reset
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.start_thread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      while true do
        L0_3 = A0_2.window
        L0_3 = L0_3._is_show_started
        if not L0_3 then
          break
        end
        L0_3 = coroutine
        L0_3 = L0_3.yield
        L0_3()
      end
      A0_2._next_update = nil
      L0_3 = L4_1.update_guild_battle_pass_quests
      L1_3 = {}
      L0_3 = L0_3(L1_3)
      L1_3 = L5_1.show
      L2_3 = {}
      L3_3 = TRSTR
      L3_3 = L3_3["guild_bp.quests.update"]
      L2_3.text = L3_3
      L1_3 = L1_3(L2_3)
      L2_3 = L1_2
      L3_3 = L2_3
      L2_3 = L2_3.exec_drop_sync_command
      L4_3 = L0_3
      L2_3, L3_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L5_3 = L2_3
        L4_3 = L2_3.free
        L4_3(L5_3)
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.anim_items_hide
      L4_3(L5_3)
      L4_3 = L0_1.pause
      L5_3 = 0.4
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.update_content
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.anim_items_show
      L4_3(L5_3)
      L4_3 = L0_1.pause
      L5_3 = 0.4
      L4_3(L5_3)
      L5_3 = L1_3
      L4_3 = L1_3.close
      L4_3(L5_3)
      A0_2._lock_update = nil
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.check_completed
      L4_3(L5_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L13_1.update_daily = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.anim_hide
    L6_2(L7_2)
  end
end

L13_1.anim_items_hide = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.anim_show
    L6_2(L7_2)
  end
end

L13_1.anim_items_show = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L13_1.process_events = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = "guild_bp"
  L4_2 = A0_2.season_id
  L2_2.k1 = L4_2
  L4_2 = A0_2.quest_id
  L2_2.k2 = L4_2
  L4_2 = A0_2.variant
  L2_2.k3 = L4_2
  L2_2[1] = L3_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.guild_battle_pass
  L4_2 = ipairs
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_1.reward_type
    L9_2 = L9_2._tostring
    L10_2 = L8_2.type
    L9_2 = L9_2[L10_2]
    L10_2 = L8_2.amount
    L12_2 = L3_2
    L11_2 = L3_2.get_modifier
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L13_2 = L3_2
      L12_2 = L3_2.apply_modifier
      L14_2 = L10_2
      L15_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L10_2 = L12_2
    end
    L12_2 = L8_2.type
    L13_2 = L2_1.reward_type
    L13_2 = L13_2.personal_progress
    if L12_2 == L13_2 then
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.send_event
      L14_2 = "gain"
      L15_2 = L0_1.merge
      L16_2 = L2_2
      L17_2 = {}
      L17_2.type = "personal_progress"
      L18_2 = A0_2.personal_progress
      L17_2.value = L18_2
      L17_2.count = L10_2
      L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
      L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    else
      L12_2 = L8_2.type
      L13_2 = L2_1.reward_type
      L13_2 = L13_2.guild_progress
      if L12_2 == L13_2 then
        L12_2 = application
        L12_2 = L12_2.stat
        L13_2 = L12_2
        L12_2 = L12_2.send_event
        L14_2 = "gain"
        L15_2 = L0_1.merge
        L16_2 = L2_2
        L17_2 = {}
        L17_2.type = "guild_progress"
        L18_2 = A0_2.guild_progress
        L17_2.value = L18_2
        L17_2.count = L10_2
        L15_2, L16_2, L17_2, L18_2 = L15_2(L16_2, L17_2)
        L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      end
    end
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.get
  L8_2 = A2_2.id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.get_state
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_1.quest_state
  L8_2 = L8_2.complete
  if L7_2 == L8_2 then
    L8_2 = L4_1.take_guild_battle_pass_quest
    L9_2 = {}
    L10_2 = A2_2.id
    L9_2.id = L10_2
    L8_2 = L8_2(L9_2)
    L10_2 = L3_2
    L9_2 = L3_2.execute_drop
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      L10_2 = L3_2.model
      L10_2 = L10_2.guild_battle_pass
      L11_2 = L10_2
      L10_2 = L10_2.get_season_def
      L10_2 = L10_2(L11_2)
      L11_2 = {}
      L12_2 = L10_2.id
      L11_2.season_id = L12_2
      L12_2 = L6_2.id
      L11_2.quest_id = L12_2
      L12_2 = L6_2.variant
      L11_2.variant = L12_2
      L12_2 = L3_2.model
      L12_2 = L12_2.guild_battle_pass
      L13_2 = L12_2
      L12_2 = L12_2.get_progress
      L12_2 = L12_2(L13_2)
      if not L12_2 then
        L12_2 = 0
      end
      L11_2.personal_progress = L12_2
      L12_2 = L3_2.guild
      L13_2 = L12_2
      L12_2 = L12_2.get_guild_battle_pass_progress
      L14_2 = L10_2.id
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.guild_progress = L12_2
      L12_2 = L16_1
      L13_2 = L11_2
      L14_2 = L8_2.rewards
      L12_2(L13_2, L14_2)
      L12_2 = A0_2.window
      L13_2 = L12_2
      L12_2 = L12_2.show_progress_drop
      L14_2 = L8_2.rewards
      L15_2 = A1_2
      L12_2(L13_2, L14_2, L15_2)
      L13_2 = L9_2
      L12_2 = L9_2.free
      L12_2(L13_2)
      L12_2 = L8_2.daily_quests_restarted
      if L12_2 then
        L12_2 = A0_2.window
        L13_2 = L12_2
        L12_2 = L12_2.start_thread
        
        function L14_2()
          local L0_3, L1_3, L2_3
          A0_2._lock_update = true
          L0_3 = L5_1.show
          L1_3 = {}
          L2_3 = TRSTR
          L2_3 = L2_3["guild_bp.quests.update"]
          L1_3.text = L2_3
          L0_3 = L0_3(L1_3)
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.anim_items_hide
          L1_3(L2_3)
          L1_3 = L0_1.pause
          L2_3 = 0.4
          L1_3(L2_3)
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.update_content
          L1_3(L2_3)
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.anim_items_show
          L1_3(L2_3)
          L1_3 = L0_1.pause
          L2_3 = 0.4
          L1_3(L2_3)
          L2_3 = L0_3
          L1_3 = L0_3.close
          L1_3(L2_3)
          A0_2._lock_update = nil
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.check_completed
          L1_3(L2_3)
        end
        
        L12_2(L13_2, L14_2)
        return
      end
    end
  else
    L8_2 = log
    L8_2 = L8_2.error
    L9_2 = "[guild_bp] error take_quest for state "
    L10_2 = L7_2
    L11_2 = " at "
    L12_2 = L4_2
    L9_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_content
    L8_2(L9_2)
  end
  L9_2 = A0_2
  L8_2 = A0_2.check_completed
  L8_2(L9_2)
end

L13_1.take_quest = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.items
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_timer
    L6_2(L7_2)
  end
end

L13_1.update_timers = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
end

L13_1.on_close = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.notification_popup
  if L3_2 then
    L3_2 = A0_2.notification_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L13_1.show_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_completed
  L1_2(L2_2)
end

L13_1.on_show_modal = L17_1
return L13_1
