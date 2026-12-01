local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_with_transition"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.actions"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.guild_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_drop_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.player_cell"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.defs"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.constants"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.commands"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.context"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.heroes_info.heroes_info_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.guild.guild_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.inventory.modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.quests.quests_modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.guild.expedition_opponent_modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.guild.expedition_boss_opponent_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.guild.expedition_select_heroes_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "window.guild.expedition_zone_stat_modal"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "map.guild_expedition_map"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "scenes.guild_expedition_battle_scene"
L26_1 = L26_1(L27_1)
L27_1 = L0_1.class
L28_1 = L2_1
L27_1 = L27_1(L28_1)
L27_1.name = "GuildExpeditionScene"
L27_1.one_on_stack = true

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerShader
  L2_2 = L2_2()
  A0_2.root_container = L2_2
  L2_2 = {}
  L2_2.name = "ui/guild/expedition_scene_gui.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/common/scene_chat_heroes.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.layout = "ui/common/scene_hidden_collection_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L27_1
  L2_2(L3_2, L4_2)
end

L27_1._init = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._in_present = true
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  A0_2._defender_images_cache = L2_2
  A0_2._final_chest = nil
  L2_2 = L16_1.instance
  L2_2 = L2_2.guild
  A0_2.guild = L2_2
  L2_2 = assert
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition
  L3_2 = L3_2.info
  L3_2 = L3_2.last_id
  L2_2 = L2_2(L3_2)
  A0_2.expedition_id = L2_2
  L2_2 = L4_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L2_2 = L10_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "coins_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.expedition_coins_label = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.load_map
  L4_2 = nil
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  A0_2.time = 0
  L2_2 = L3_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.notification_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_chest
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.check_canceled
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  A0_2._in_present = false
end

L27_1.present = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.gui
  if L1_2 then
    L1_2 = A0_2.guild
    L1_2 = L1_2.model
    if L1_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L1_2 = L16_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.guild_expedition_heroes
  L4_2 = L3_2
  L3_2 = L3_2.time_to_reset
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time_to_reset"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["guild_expedition.time_to_reset"]
  L8_2 = L1_1.timediff_tostring
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L6_2.time = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L1_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.expedition
  L5_2 = L4_2
  L4_2 = L4_2.get_bonus_chest_state
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "chest_cell"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "time"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L1_1.timediff_tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L11_1.fill_player_cell
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "user_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L1_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_vip_level
  L9_2 = L9_2(L10_2)
  L8_2.vip = L9_2
  L9_2 = L1_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.team
  L9_2 = L9_2.level
  L8_2.level = L9_2
  L9_2 = L1_2.avatar
  L8_2.avatar = L9_2
  L9_2 = L1_2.user_id
  L8_2.uid = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "my_attacks_lbl"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["guild_expedition.attacks.done"]
  L10_2 = L1_2.guild
  L11_2 = L10_2
  L10_2 = L10_2.get_attacks_count
  L12_2 = L1_2.user_id
  L10_2 = L10_2(L11_2, L12_2)
  L8_2.count = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L1_2.guild
  L6_2 = L6_2.model
  L6_2 = L6_2.expedition
  L7_2 = L6_2
  L6_2 = L6_2.get_active
  L6_2, L7_2 = L6_2(L7_2)
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "raid_level_lb"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["guild.expedition.raid_level.caption"]
  L10_2.raid_level = L7_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
end

L27_1.update_gui = L28_1

function L28_1(A0_2)
  local L1_2
end

L27_1.update_new = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  if 1 < L2_2 then
    L2_2 = L2_2 - 1
    L3_2 = A0_2._sceheduled_update_map
    if L3_2 then
      L3_2 = L16_1.instance
      L4_2 = L3_2
      L3_2 = L3_2.server_time
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._sceheduled_update_map
      if L3_2 > L4_2 then
        A0_2._sceheduled_update_map = nil
        L5_2 = A0_2
        L4_2 = A0_2.update_map
        L4_2(L5_2)
      end
    end
    L3_2 = A0_2._btns_notification
    L4_2 = L3_2
    L3_2 = L3_2.on_update
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_gui
    L3_2(L4_2)
  end
  A0_2.time = L2_2
end

L27_1.update = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.guild
  if L1_2 then
    L1_2 = A0_2.top_modal
    if not L1_2 then
      L1_2 = A0_2._in_present
      if not L1_2 then
        L1_2 = L5_1.is_active
        L1_2 = L1_2()
        if not L1_2 then
          L1_2 = A0_2.guild
          L1_2 = L1_2.model
          if L1_2 then
            L1_2 = A0_2.guild
            L1_2 = L1_2.model
            L1_2 = L1_2.expedition
            L2_2 = L1_2
            L1_2 = L1_2.is_canceled
            L1_2 = L1_2(L2_2)
            if L1_2 then
              L1_2 = log
              L1_2 = L1_2.info
              L2_2 = "[expedition]"
              L3_2 = "canceled"
              L1_2(L2_2, L3_2)
              L2_2 = A0_2
              L1_2 = A0_2.drop_modals
              L1_2(L2_2)
              L2_2 = A0_2
              L1_2 = A0_2.pop
              L1_2(L2_2)
              L1_2 = true
              return L1_2
            end
          end
        end
      end
    end
  end
end

L27_1.check_canceled = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L27_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_canceled
  L2_2 = L2_2(L3_2)
  if L2_2 then
    return
  end
  L2_2 = A1_2.guild_world_changed
  if L2_2 then
    L2_2 = A0_2.guild
    L2_2 = L2_2.model
    L2_2 = L2_2.expedition
    L2_2 = L2_2.info
    L2_2 = L2_2.last_id
    L3_2 = A0_2.expedition_id
    if L2_2 ~= L3_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[expedition]"
      L5_2 = "expedition changed:"
      L6_2 = A0_2.expedition_id
      L7_2 = L2_2
      L3_2(L4_2, L5_2, L6_2, L7_2)
      A0_2.expedition_id = L2_2
      L4_2 = A0_2
      L3_2 = A0_2.rebuild_map
      L3_2(L4_2)
    end
    L3_2 = A0_2.map
    L4_2 = L3_2
    L3_2 = L3_2.update_colours
    L3_2(L4_2)
    L4_2 = A0_2
    L3_2 = A0_2.update_chest
    L3_2(L4_2)
  end
  L2_2 = A0_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_joined
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[expedition]"
    L4_2 = "guild not joined"
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.drop_modals
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.pop
    L2_2(L3_2)
  end
end

L27_1.process_events = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.map = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.load_map
  L3_2 = nil
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
end

L27_1.rebuild_map = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.Clear
  L3_2(L4_2)
  L3_2 = {}
  L4_2 = A0_2.guild
  L3_2.guild = L4_2
  L5_2 = L4_2.model
  L5_2 = L5_2.expedition
  L6_2 = L4_2.model
  L6_2 = L6_2.expedition_map
  L8_2 = L6_2
  L7_2 = L6_2.get_grid
  L7_2 = L7_2(L8_2)
  L3_2.grid = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.get_active
  L7_2, L8_2 = L7_2(L8_2)
  L3_2.level = L8_2
  L3_2.line = L7_2
  L7_2 = L13_1.expedition_levels
  L7_2 = L7_2.by_id
  L8_2 = L3_2.level
  L7_2 = L7_2[L8_2]
  L3_2.level_def = L7_2
  L7_2 = L3_2.level_def
  L7_2 = L7_2.map_size
  L3_2.x_size = L7_2
  L8_2 = L14_1.spaceport_map_height
  L3_2.y_size = L8_2
  L3_2.width = L7_2
  L8_2 = L14_1.spaceport_map_height
  L3_2.height = L8_2
  L8_2 = L5_2.info
  L8_2 = L8_2.map_offset
  if not L8_2 then
    L8_2 = 0
  end
  L3_2.x_offset = L8_2
  L8_2 = {}
  L3_2.opponents = L8_2
  L3_2.scene = A0_2
  L9_2 = L4_2
  L8_2 = L4_2.get_badge
  L8_2 = L8_2(L9_2)
  L9_2 = type
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  if L9_2 == "string" then
    L9_2 = json
    L9_2 = L9_2.decode
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  end
  if L8_2 then
    L9_2 = Sandbox
    L9_2 = L9_2.mygui
    L9_2 = L9_2.WidgetRender
    L10_2 = {}
    L11_2 = 28
    L12_2 = 34
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2 = L9_2(L10_2)
    L11_2 = L9_2
    L10_2 = L9_2.createWidget
    L12_2 = "Widget"
    L13_2 = "ng_guild_icon_mini"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 0
    L16_2 = 0
    L17_2 = 28
    L18_2 = 34
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = L9_1.setup_guild_icon
    L12_2 = L10_2
    L13_2 = L8_2
    L14_2 = true
    L15_2 = L4_2.id
    L11_2(L12_2, L13_2, L14_2, L15_2)
    L12_2 = L9_2
    L11_2 = L9_2.render
    L11_2(L12_2)
    L11_2 = L9_2.image
    L3_2._guild_image = L11_2
    L11_2 = L3_2._guild_image
    L12_2 = {}
    L13_2 = 14
    L14_2 = 17
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.Hotspot = L12_2
    L11_2 = L3_2._guild_image
    L12_2 = L11_2
    L11_2 = L11_2.SetSize
    L13_2 = 56
    L14_2 = 68
    L11_2(L12_2, L13_2, L14_2)
  end
  L9_2 = ipairs
  L10_2 = L3_2.level_def
  L10_2 = L10_2.opponents
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L3_2.opponents
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L9_2 = A0_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = "empty"
    L3_3 = A0_3.guild
    L3_3 = L3_3.model
    L3_3 = L3_3.expedition_map
    L4_3 = L3_3
    L3_3 = L3_3.get_state
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L14_1.hex_state
    L4_3 = L4_3.conquered
    if L3_3 ~= L4_3 then
      L4_3 = L14_1.hex_state
      L4_3 = L4_3.reward_ready
      if L3_3 ~= L4_3 then
        goto lbl_18
      end
    end
    L2_3 = "conquered"
    goto lbl_49
    ::lbl_18::
    L4_3 = A0_3.guild
    L4_3 = L4_3.model
    L4_3 = L4_3.expedition_map
    L5_3 = L4_3
    L4_3 = L4_3.opponent_available
    L6_3 = A1_3
    L7_3 = A0_3.grid
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    if L4_3 then
      L4_3 = A0_3.guild
      L4_3 = L4_3.model
      L4_3 = L4_3.expedition_map
      L5_3 = L4_3
      L4_3 = L4_3.opponent_locked
      L6_3 = A1_3
      L7_3 = L16_1.instance
      L8_3 = L7_3
      L7_3 = L7_3.server_time
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3)
      if L4_3 then
        L7_3 = L16_1.instance
        L7_3 = L7_3.user_id
        if L5_3 ~= L7_3 then
          L7_3 = L9_2
          L8_3 = L7_3
          L7_3 = L7_3.schedule_update_map
          L9_3 = L6_3
          L7_3(L8_3, L9_3)
          L2_3 = "locked"
      end
      else
        L2_3 = "available"
      end
    end
    ::lbl_49::
    return L2_3
  end
  
  L3_2.get_zone_state = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A1_2
    if L2_3 then
      return
    end
    if not A1_3 then
      L2_3 = false
      return L2_3
    end
    L2_3 = A0_3.scene
    L3_3 = L2_3
    L2_3 = L2_3.on_zone_click
    L4_3 = A1_3
    L6_3 = A0_3
    L5_3 = A0_3.get_zone_state
    L7_3 = A1_3
    L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
  end
  
  L3_2.on_select_opponent = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.guild
    L2_3 = L2_3.model
    L2_3 = L2_3.expedition_map
    L3_3 = L2_3
    L2_3 = L2_3.get_cells
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L3_2.get_cells = L10_2
  
  function L10_2(A0_3)
    local L1_3
    L1_3 = true
    return L1_3
  end
  
  L3_2.allow_manual_scroll = L10_2
  
  function L10_2(A0_3)
    local L1_3
    L1_3 = A0_3._guild_image
    return L1_3
  end
  
  L3_2.get_badge_image = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.scene
    L3_3 = L2_3
    L2_3 = L2_3.get_defender_cell
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L3_2.fill_defender_cell = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L3_3 = A0_3
    L2_3 = A0_3.fill_defender_cell
    L4_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3)
    return L2_3
  end
  
  L3_2.get_defender_image = L10_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.scene
    L3_3 = L2_3
    L2_3 = L2_3.get_stat_attacks_image
    L4_3 = A1_3
    return L2_3(L3_3, L4_3)
  end
  
  L3_2.get_stat_attacks_image = L10_2
  L10_2 = false
  L11_2 = A0_2.map
  if not L11_2 then
    L11_2 = L25_1
    L12_2 = L3_2
    L11_2 = L11_2(L12_2)
    A0_2.map = L11_2
    L10_2 = true
  end
  L11_2 = A0_2.map
  L12_2 = A0_2.root_container
  L11_2.root_container = L12_2
  A0_2._map_delegate = L3_2
  L11_2 = A0_2.map
  L12_2 = L11_2
  L11_2 = L11_2.present
  L13_2 = A0_2.root_container
  L11_2(L12_2, L13_2)
  if L10_2 then
    L11_2 = A0_2.map
    L12_2 = L11_2
    L11_2 = L11_2.load
    L11_2(L12_2)
  else
    L11_2 = A0_2.map
    L12_2 = L11_2
    L11_2 = L11_2.update_delegate
    L13_2 = L3_2
    L14_2 = A2_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L11_2 = L12_1.setup_mouse_handling
  L12_2 = A0_2.gui
  L13_2 = A0_2.map
  L11_2(L12_2, L13_2)
end

L27_1.load_map = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_delegate
  L3_2 = A0_2._map_delegate
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
end

L27_1.update_map = L28_1

function L28_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2._sceheduled_update_map
  if not L2_2 then
    A0_2._sceheduled_update_map = A1_2
  else
    L2_2 = A0_2._sceheduled_update_map
    if A1_2 < L2_2 then
      A0_2._sceheduled_update_map = A1_2
    end
  end
end

L27_1.schedule_update_map = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition_map
  L5_2 = L3_2
  L4_2 = L3_2.get_conquered_count
  L4_2, L5_2 = L4_2(L5_2)
  if A1_2 == 0 then
    L6_2 = A0_2.map
    L7_2 = L6_2
    L6_2 = L6_2.set_keep_selection
    L8_2 = true
    L6_2(L7_2, L8_2)
    L6_2 = L5_1.show
    L7_2 = {}
    L7_2.caption = ""
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["spaceport.progress_format"]
    L9_2.stages = L5_2
    L9_2.current = L4_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.text = L8_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.set_keep_selection
      L2_3 = false
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.check_canceled
      L0_3(L1_3)
    end
    
    L7_2.on_close = L8_2
    L6_2(L7_2)
    return
  end
  if A2_2 == "conquered" then
    L7_2 = A0_2
    L6_2 = A0_2.show_zone_stat
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
    return
  end
  if A2_2 == "available" then
    L7_2 = A0_2
    L6_2 = A0_2.attack_zone
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
    return
  end
  if A2_2 == "locked" then
    L6_2 = A0_2.map
    L7_2 = L6_2
    L6_2 = L6_2.set_keep_selection
    L8_2 = true
    L6_2(L7_2, L8_2)
    L6_2 = L5_1.show
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.OPPONENT
    L9_2 = " "
    L10_2 = A1_2
    L11_2 = "/"
    L12_2 = L5_2
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
    L7_2.caption = L8_2
    L8_2 = TRSTR
    L8_2 = L8_2["guild_expedition.already_attacked"]
    L7_2.text = L8_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.map
      L1_3 = L0_3
      L0_3 = L0_3.set_keep_selection
      L2_3 = false
      L0_3(L1_3, L2_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.check_canceled
      L0_3(L1_3)
    end
    
    L7_2.on_close = L8_2
    L6_2(L7_2)
    return
  end
end

L27_1.on_zone_click = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_keep_selection
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = L24_1
  L3_2 = A0_2.guild
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.set_keep_selection
    L2_3 = false
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L27_1.show_zone_stat = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L16_1.instance
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.opponents
  L3_2 = L3_2[A1_2]
  L3_2 = L3_2.type
  L4_2 = L14_1.expedition_opponent_type
  L4_2 = L4_2.island_guardian
  if L3_2 ~= L4_2 then
    L4_2 = L14_1.expedition_opponent_type
    L4_2 = L4_2.pve_boss
    if L3_2 ~= L4_2 then
      goto lbl_25
    end
  end
  L4_2 = L22_1
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = L3_2
  do return L4_2(L5_2, L6_2, L7_2) end
  goto lbl_30
  ::lbl_25::
  L4_2 = L21_1
  L5_2 = A0_2
  L6_2 = A1_2
  do return L4_2(L5_2, L6_2) end
  ::lbl_30::
end

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.set_keep_selection
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = L28_1
  L3_2 = A0_2.guild
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = false
      L1_3 = L15_1.lock_guild_expedition_zone
      L2_3 = {}
      L3_3 = A0_2.expedition_id
      L2_3.expedition_id = L3_3
      L3_3 = A1_2
      L2_3.opponent_id = L3_3
      L2_3.lock = true
      L1_3 = L1_3(L2_3)
      L2_3 = L6_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["guild_expedition.locking"]
      L3_3.text = L4_3
      L2_3 = L2_3(L3_3)
      L3_3 = L16_1.instance
      L4_3 = L3_3
      L3_3 = L3_3.exec_sync_command
      L5_3 = L1_3
      L3_3, L4_3 = L3_3(L4_3, L5_3)
      L6_3 = L2_3
      L5_3 = L2_3.close
      L5_3(L6_3)
      if not L3_3 then
        L5_3 = A0_2
        L6_3 = L5_3
        L5_3 = L5_3.update_map
        L5_3(L6_3)
        L5_3 = L5_1.show
        L6_3 = {}
        L7_3 = TRSTR
        L7_3 = L7_3.ERROR
        L6_3.title = L7_3
        L7_3 = L16_1.instance
        L7_3 = L7_3.guild
        L7_3 = L7_3.format_error_message
        L8_3 = L4_3
        L9_3 = "guild_expedition.failed_lock"
        L7_3 = L7_3(L8_3, L9_3)
        L6_3.text = L7_3
        L5_3(L6_3)
        return
      end
      L5_3 = L23_1
      L6_3 = {}
      L7_3 = L16_1.instance
      L7_3 = L7_3.guild
      L7_3 = L7_3.model
      L7_3 = L7_3.expedition_map
      L8_3 = A1_2
      L7_3 = L7_3[L8_3]
      L7_3 = L7_3.locked_to
      L6_3.locked_to = L7_3
      L7_3 = A0_2.expedition_id
      L6_3.expedition_id = L7_3
      L7_3 = A1_2
      L6_3.opponent_id = L7_3
      L5_3 = L5_3(L6_3)
      L6_3 = A0_2.map
      L7_3 = L6_3
      L6_3 = L6_3.set_keep_selection
      L8_3 = false
      L6_3(L7_3, L8_3)
      L7_3 = L5_3
      L6_3 = L5_3.show
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.wait_close
      L6_3(L7_3)
      L6_3 = L5_3.accepted
      if not L6_3 then
        L6_3 = L15_1.lock_guild_expedition_zone
        L7_3 = {}
        L8_3 = A0_2.expedition_id
        L7_3.expedition_id = L8_3
        L8_3 = A1_2
        L7_3.opponent_id = L8_3
        L7_3.lock = false
        L6_3 = L6_3(L7_3)
        L7_3 = L16_1.instance
        L8_3 = L7_3
        L7_3 = L7_3.exec_sync_command
        L9_3 = L6_3
        L7_3(L8_3, L9_3)
        L7_3 = L5_3.timeout
        if L7_3 then
          L7_3 = L5_1.show
          L8_3 = {}
          L9_3 = TRSTR
          L9_3 = L9_3["guild.select_heroes_timout"]
          L8_3.text = L9_3
          L8_3.with_close = false
          
          function L9_3()
            local L0_4, L1_4
            L0_4 = A0_2
            L1_4 = L0_4
            L0_4 = L0_4.check_canceled
            L0_4(L1_4)
          end
          
          L8_3.on_close = L9_3
          L7_3(L8_3)
        end
        return
      end
      L7_3 = L5_3
      L6_3 = L5_3.get_selected_list
      L6_3 = L6_3(L7_3)
      L7_3 = L15_1.start_guild_expedition_battle
      L8_3 = {}
      L8_3.heroes = L6_3
      L9_3 = A1_2
      L8_3.opponent_id = L9_3
      L9_3 = A0_2.expedition_id
      L8_3.expedition_id = L9_3
      L7_3 = L7_3(L8_3)
      L8_3 = L6_1.show
      L9_3 = {}
      L10_3 = TRSTR
      L10_3 = L10_3["guild_expedition.locking"]
      L9_3.text = L10_3
      L8_3 = L8_3(L9_3)
      L9_3 = L16_1.instance
      L10_3 = L9_3
      L9_3 = L9_3.exec_sync_command
      L11_3 = L7_3
      L12_3 = true
      L9_3, L10_3 = L9_3(L10_3, L11_3, L12_3)
      L12_3 = L8_3
      L11_3 = L8_3.close
      L11_3(L12_3)
      if not L9_3 then
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.update_map
        L11_3(L12_3)
        L11_3 = L5_1.show
        L12_3 = {}
        L13_3 = TRSTR
        L13_3 = L13_3.ERROR
        L12_3.title = L13_3
        L13_3 = L16_1.instance
        L14_3 = L13_3
        L13_3 = L13_3.format_error_message
        L15_3 = L10_3
        L16_3 = "guild_expedition.failed_start"
        L13_3 = L13_3(L14_3, L15_3, L16_3)
        L12_3.text = L13_3
        L11_3(L12_3)
        return
      end
      L11_3 = L26_1.send_start_stat
      L12_3 = L7_3
      L11_3(L12_3)
      L11_3 = L5_3.auto_battle
      if L11_3 then
        L11_3 = A0_2
        L12_3 = L11_3
        L11_3 = L11_3.play_auto_battle
        L13_3 = {}
        L14_3 = A1_2
        L13_3.opponent_id = L14_3
        L14_3 = A0_2.expedition_id
        L13_3.expedition_id = L14_3
        L13_3.heroes = L6_3
        L14_3 = L2_2.opponent
        L13_3.opponent = L14_3
        L11_3(L12_3, L13_3)
      else
        L11_3 = A0_2.map
        L12_3 = L11_3
        L11_3 = L11_3.get_background
        L13_3 = A1_2
        L11_3 = L11_3(L12_3, L13_3)
        L12_3 = L7_1
        L13_3 = L12_3
        L12_3 = L12_3.present
        L14_3 = L26_1.name
        L15_3 = {}
        L16_3 = A1_2
        L15_3.opponent_id = L16_3
        L16_3 = A0_2.expedition_id
        L15_3.expedition_id = L16_3
        L15_3.heroes = L6_3
        L16_3 = L2_2.opponent
        L15_3.opponent = L16_3
        L15_3.background = L11_3
        L12_3(L13_3, L14_3, L15_3)
      end
    end
    L0_3 = A0_2.map
    L1_3 = L0_3
    L0_3 = L0_3.set_keep_selection
    L2_3 = false
    L0_3(L1_3, L2_3)
  end
  
  L3_2(L4_2, L5_2)
end

L27_1.attack_zone = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_heroes_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_items_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L20_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L27_1.on_quests_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L27_1.on_close_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L27_1.on_back_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
end

L27_1.on_screen_resize = L29_1

function L29_1(A0_2)
  local L1_2
  L1_2 = L18_1.check_and_show_window
  L1_2()
end

L27_1.on_chat_MouseButtonClick = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild.expedition.raid_level.popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_raid_level_panel_MouseButtonClick = L29_1

function L29_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.expedition_coins_label
  if L1_2 then
    L1_2 = A0_2.expedition_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = pairs
  L2_2 = A0_2._defender_images_cache
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.Texture = nil
  end
  L1_2 = {}
  A0_2._defender_images_cache = L1_2
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L27_1.discard = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chest_cell"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L16_1.instance
  L3_2 = L2_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "progress_container"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "timeout_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "chest"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._final_chest
  if not L8_2 then
    L8_2 = L8_1
    L8_2 = L8_2()
    A0_2._final_chest = L8_2
    L8_2 = A0_2._final_chest
    L9_2 = L8_2
    L8_2 = L8_2.load
    L10_2 = {}
    L10_2.animation_name = "/images/chests.nxa#pairs"
    L10_2.widget = L7_2
    L10_2.shadow = true
    L11_2 = {}
    L12_2 = L7_2.width
    L12_2 = L12_2 / 2
    L13_2 = L7_2.height
    L13_2 = L13_2 - 10
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.pos = L11_2
    L10_2.scale = 0.35
    L8_2(L9_2, L10_2)
  end
  L8_2 = A0_2._final_chest
  L9_2 = L8_2
  L8_2 = L8_2.play
  L10_2 = "static"
  L11_2 = true
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = L3_2
  L8_2 = L3_2.get_bonus_chest_state
  L10_2 = L4_2
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  if L8_2 == "active" then
    L5_2.visible = true
    L6_2.visible = false
    L1_2.selected = false
    L11_2 = L1_2
    L10_2 = L1_2.findWidget
    L12_2 = "get_label"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    L11_2 = L5_2
    L10_2 = L5_2.findWidget
    L12_2 = "progress"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L2_2.guild
    L11_2 = L11_2.model
    L11_2 = L11_2.expedition_map
    L12_2 = L11_2
    L11_2 = L11_2.get_conquered_count
    L11_2, L12_2 = L11_2(L12_2)
    L10_2.progressRange = L12_2
    L10_2.progressPosition = L11_2
    L14_2 = L10_2
    L13_2 = L10_2.findWidget
    L15_2 = "label"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = tostring
    L15_2 = L11_2
    L14_2 = L14_2(L15_2)
    L15_2 = "/"
    L16_2 = tostring
    L17_2 = L12_2
    L16_2 = L16_2(L17_2)
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.caption = L14_2
    L14_2 = L5_2
    L13_2 = L5_2.findWidget
    L15_2 = "time"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L1_1.timediff_tostring
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L13_2.caption = L14_2
    L14_2 = L5_2
    L13_2 = L5_2.findWidget
    L15_2 = "text"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = TRSTR
    L14_2 = L14_2["guild_expedition.bonus_mail.title"]
    L13_2.caption = L14_2
  elseif L8_2 == "ready" then
    L10_2 = L16_1.instance
    L10_2 = L10_2.guild
    L10_2 = L10_2.model
    L10_2 = L10_2.expedition
    L11_2 = L10_2
    L10_2 = L10_2.get_user_chest_state
    L12_2 = L16_1.instance
    L12_2 = L12_2.user_id
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L14_1.expedition_bonus_chest_state
    L11_2 = L11_2.available
    if L10_2 == L11_2 then
      L11_2 = A0_2._final_chest
      L12_2 = L11_2
      L11_2 = L11_2.play
      L13_2 = "chest_ready"
      L14_2 = true
      L11_2(L12_2, L13_2, L14_2)
      L1_2.selected = true
      L12_2 = L1_2
      L11_2 = L1_2.findWidget
      L13_2 = "get_label"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.visible = true
      L12_2 = L6_2
      L11_2 = L6_2.findWidget
      L13_2 = "text"
      L11_2 = L11_2(L12_2, L13_2)
      L11_2.caption = ""
    else
      L11_2 = L14_1.expedition_bonus_chest_state
      L11_2 = L11_2.collected
      if L10_2 == L11_2 then
        L11_2 = A0_2._final_chest
        L12_2 = L11_2
        L11_2 = L11_2.play
        L13_2 = "static"
        L14_2 = true
        L11_2(L12_2, L13_2, L14_2)
        L1_2.selected = false
        L12_2 = L1_2
        L11_2 = L1_2.findWidget
        L13_2 = "get_label"
        L11_2 = L11_2(L12_2, L13_2)
        L11_2.visible = false
        L12_2 = L6_2
        L11_2 = L6_2.findWidget
        L13_2 = "text"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = TRSTR
        L12_2 = L12_2["guild_expedition.bonus_collected"]
        L11_2.caption = L12_2
      else
        L12_2 = L6_2
        L11_2 = L6_2.findWidget
        L13_2 = "text"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = TRSTR
        L12_2 = L12_2["guild_expedition.bonus_disabled"]
        L11_2.caption = L12_2
      end
    end
    L5_2.visible = false
    L6_2.visible = true
  else
    L5_2.visible = false
    L6_2.visible = true
    L1_2.selected = false
    L11_2 = L1_2
    L10_2 = L1_2.findWidget
    L12_2 = "get_label"
    L10_2 = L10_2(L11_2, L12_2)
    L10_2.visible = false
    L10_2 = A0_2._final_chest
    L11_2 = L10_2
    L10_2 = L10_2.play
    L12_2 = "disable"
    L13_2 = true
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = L6_2
    L10_2 = L6_2.findWidget
    L12_2 = "text"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = TRSTR
    L11_2 = L11_2["guild_expedition.bonus_timeout"]
    L10_2.caption = L11_2
  end
end

L27_1.update_chest = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.time_to_reset_hint"]
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_time_to_reset_panel_MouseButtonPressed = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["guild_expedition.raid_coins_caption"]
  L6_2 = "\n"
  L7_2 = TRSTR
  L7_2 = L7_2["guild_expedition.raid_coins_descr"]
  L5_2 = L5_2 .. L6_2 .. L7_2
  L2_2(L3_2, L4_2, L5_2)
end

L27_1.on_coins_label_MouseButtonPressed = L29_1

function L29_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.guild_info_controller
  if not L1_2 then
    L1_2 = L18_1
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.get_guild_info_controller
    L1_2 = L1_2(L2_2)
    A0_2.guild_info_controller = L1_2
    L1_2 = A0_2.guild_info_controller
    L2_2 = L1_2
    L1_2 = L1_2.load_cached
    L1_2(L2_2)
  end
  L1_2 = require
  L2_2 = "window.guild.expedition_members_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.guild_info_controller
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L27_1.on_members_btn_MouseButtonPressed = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L16_1.instance
  L3_2 = L2_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_bonus_chest_state
  L7_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 == "ready" then
    L7_2 = L16_1.instance
    L7_2 = L7_2.guild
    L7_2 = L7_2.model
    L7_2 = L7_2.expedition
    L8_2 = L7_2
    L7_2 = L7_2.get_user_chest_state
    L9_2 = L16_1.instance
    L9_2 = L9_2.user_id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L14_1.expedition_bonus_chest_state
    L8_2 = L8_2.available
    if L7_2 == L8_2 then
      L9_2 = L3_2
      L8_2 = L3_2.get_active
      L8_2, L9_2 = L8_2(L9_2)
      L10_2 = L15_1.open_guild_expedition_bonus_chest
      L11_2 = {}
      L11_2.level_id = L9_2
      L12_2 = A0_2.expedition_id
      L11_2.expedition_id = L12_2
      L11_2.line_id = L8_2
      L10_2 = L10_2(L11_2)
      L11_2 = L6_1.show
      L12_2 = {}
      L13_2 = TRSTR
      L13_2 = L13_2.WAIT
      L12_2.text = L13_2
      L11_2 = L11_2(L12_2)
      L13_2 = A0_2
      L12_2 = A0_2.start_thread
      
      function L14_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = L16_1.instance
        L1_3 = L0_3
        L0_3 = L0_3.exec_sync_command
        L2_3 = L10_2
        L3_3 = true
        L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3)
        L2_3 = L11_2
        L3_3 = L2_3
        L2_3 = L2_3.close
        L2_3(L3_3)
        if L0_3 then
          L2_3 = log
          L2_3 = L2_3.info
          L3_3 = "[expedition]"
          L4_3 = "bonus chest open success"
          L2_3(L3_3, L4_3)
          L2_3 = L10_2.force_checker
          if L2_3 then
            L2_3 = L16_1.instance
            L3_3 = L2_3
            L2_3 = L2_3.force_checker
            L4_3 = L10_2.force_checker
            L2_3(L3_3, L4_3)
          end
        else
          L2_3 = log
          L2_3 = L2_3.info
          L3_3 = "[expedition]"
          L4_3 = "bonus chest open failed"
          L2_3(L3_3, L4_3)
        end
        L2_3 = A0_2
        L3_3 = L2_3
        L2_3 = L2_3.update_chest
        L2_3(L3_3)
      end
      
      L12_2(L13_2, L14_2)
    else
      L8_2 = L14_1.expedition_bonus_chest_state
      L8_2 = L8_2.collected
      if L7_2 == L8_2 then
        L8_2 = A0_2.notification_popup
        L9_2 = L8_2
        L8_2 = L8_2.show_on_widget
        L10_2 = A1_2
        L11_2 = TRSTR
        L11_2 = L11_2["guild_expedition.bonus_collected"]
        L8_2(L9_2, L10_2, L11_2)
      else
        L8_2 = A0_2.notification_popup
        L9_2 = L8_2
        L8_2 = L8_2.show_on_widget
        L10_2 = A1_2
        L11_2 = TRSTR
        L11_2 = L11_2["guild_expedition.bonus_disabled"]
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  elseif L5_2 == "active" then
    L7_2 = A0_2.notification_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L10_2 = TRSTR
    L10_2 = L10_2["guild_expedition.bonus_active"]
    L7_2(L8_2, L9_2, L10_2)
  else
    L7_2 = A0_2.notification_popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A1_2
    L10_2 = TRSTR
    L10_2 = L10_2["guild_expedition.bonus_timeout"]
    L7_2(L8_2, L9_2, L10_2)
  end
end

L27_1.on_chest_button_MouseButtonClick = L29_1

function L29_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
    A0_2.map = nil
  end
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.destroy
  L2_2 = A0_2
  L1_2(L2_2)
end

L27_1.destroy = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.expedition_opponent
  L2_2 = L2_2[A1_2]
  L2_2 = L2_2.info
  L2_2 = L2_2.defender
  L3_2 = A0_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.get_member
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = nil
  if not L3_2 then
    L5_2 = A0_2.guild
    L5_2 = L5_2.model
    L5_2 = L5_2.expedition_defender
    L5_2 = L5_2[A1_2]
    L6_2 = L5_2
    L5_2 = L5_2.dump
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.default_user_name
    L6_2.name = L7_2
    L7_2 = L5_2.level
    L6_2.level = L7_2
    L3_2 = L6_2
    L4_2 = true
  end
  L3_2.uid = L2_2
  L5_2 = L2_2
  L6_2 = A0_2._defender_images_cache
  L6_2 = L6_2[L5_2]
  if L6_2 then
    L6_2 = A0_2._defender_images_cache
    L6_2 = L6_2[L5_2]
    return L6_2
  end
  L6_2 = Sandbox
  L6_2 = L6_2.mygui
  L6_2 = L6_2.WidgetRender
  L7_2 = {}
  L8_2 = 61
  L9_2 = 44
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2 = L6_2(L7_2)
  L8_2 = L6_2
  L7_2 = L6_2.createWidget
  L9_2 = "Widget"
  L10_2 = "nx_player_cell_35"
  L11_2 = MyGUI
  L11_2 = L11_2.IntCoord
  L12_2 = 12
  L13_2 = 0
  L14_2 = 35
  L15_2 = 35
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2()
  L13_2 = ""
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L6_2
  L8_2 = L6_2.createWidget
  L10_2 = "Widget"
  L11_2 = "ng_campaign_boss_panel"
  L12_2 = MyGUI
  L12_2 = L12_2.IntCoord
  L13_2 = 0
  L14_2 = 30
  L15_2 = 61
  L16_2 = 14
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L13_2 = MyGUI
  L13_2 = L13_2.Align
  L14_2 = ""
  L13_2 = L13_2(L14_2)
  L14_2 = "name_back"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L6_2
  L8_2 = L6_2.findWidget
  L10_2 = "name_back"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2
  L8_2 = L8_2.createWidget
  L10_2 = "TextWidget"
  L11_2 = "nx_label_text8"
  L12_2 = MyGUI
  L12_2 = L12_2.IntCoord
  L13_2 = 5
  L14_2 = 2
  L15_2 = 51
  L16_2 = 10
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L13_2 = MyGUI
  L13_2 = L13_2.Align
  L13_2 = L13_2()
  L14_2 = ""
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L9_2 = L12_1.set_shrinked_name
  L10_2 = L8_2
  L11_2 = L3_2.name
  L9_2(L10_2, L11_2)
  L8_2.textAlign = "Center"
  L9_2 = L11_1.fill_player_cell
  L10_2 = L7_2
  L11_2 = L3_2
  L9_2(L10_2, L11_2)
  if L4_2 then
    L9_2 = L11_1.disable_player_cell
    L10_2 = L7_2
    L9_2(L10_2)
    L8_2.textColour = "#808080"
  end
  L10_2 = L6_2
  L9_2 = L6_2.render
  L9_2(L10_2)
  L9_2 = L6_2.image
  L10_2 = {}
  L11_2 = 30
  L12_2 = 25
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.Hotspot = L10_2
  L11_2 = L9_2
  L10_2 = L9_2.SetSize
  L12_2 = 122
  L13_2 = 88
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2._defender_images_cache
  L10_2[L5_2] = L9_2
  return L9_2
end

L27_1.get_defender_cell = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L16_1.instance
  L3_2 = Sandbox
  L3_2 = L3_2.mygui
  L3_2 = L3_2.RenderManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.renderLayout
  L5_2 = {}
  L6_2 = 120
  L7_2 = 60
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = "ui/guild/expedition_map_stat_attacks.layout"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "opponent_id"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L4_2 = 0
  L5_2 = 0
  L6_2 = L2_2.guild
  L6_2 = L6_2.model
  L6_2 = L6_2.expedition_opponent
  L6_2 = L6_2[A1_2]
  L7_2 = pairs
  L8_2 = L2_2.guild
  L8_2 = L8_2.model
  L8_2 = L8_2.expedition_stat
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = string
    L12_2 = L12_2.match
    L13_2 = L10_2
    L14_2 = "(%d*)_(.*)"
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    L14_2 = tonumber
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    if L14_2 == A1_2 then
      L14_2 = L2_2.guild
      L14_2 = L14_2.model
      L14_2 = L14_2.expedition_stat
      L14_2 = L14_2[L10_2]
      L14_2 = L14_2.info
      L15_2 = L14_2.level
      if 0 < L15_2 then
        L15_2 = L14_2.attacks
        L5_2 = L5_2 + L15_2
        L15_2 = L2_2.user_id
        if L13_2 == L15_2 then
          L4_2 = L14_2.attacks
        end
      end
    end
  end
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "all_attacks"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L0_1.format
  L9_2 = {}
  L10_2 = TRSTR
  L10_2 = L10_2["guild_expedition.attacks.all"]
  L9_2.count = L5_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L7_2.caption = L8_2
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "my_attacks"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#91ff1c"
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["guild_expedition.attacks.my"]
  L10_2.count = L4_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "my_attacks"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2 ~= 0
  L7_2.visible = L8_2
  L8_2 = L6_2
  L7_2 = L6_2.dump
  L7_2 = L7_2(L8_2)
  L8_2 = 0
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = L7_2.units
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.max_hp
    L8_2 = L8_2 + L15_2
    L15_2 = L14_2.is_dead
    if L15_2 then
      L15_2 = 0
      if L15_2 then
        goto lbl_111
      end
    end
    L15_2 = L14_2.hp_percent
    L15_2 = L15_2 / 100
    L16_2 = L14_2.max_hp
    L15_2 = L15_2 * L16_2
    ::lbl_111::
    L16_2 = L14_2.max_hp
    L16_2 = L9_2 + L16_2
    L9_2 = L16_2 - L15_2
  end
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "progress"
  L10_2 = L10_2(L11_2, L12_2)
  L10_2.progressRange = 100
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "progress"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = math
  L11_2 = L11_2.ceil
  L12_2 = 100 * L9_2
  L12_2 = L12_2 / L8_2
  L11_2 = L11_2(L12_2)
  L10_2.progressPosition = L11_2
  L11_2 = L3_2
  L10_2 = L3_2.render
  L10_2(L11_2)
  L10_2 = L3_2.image
  L11_2 = {}
  L12_2 = 76
  L13_2 = 40
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L10_2.Hotspot = L11_2
  L12_2 = L10_2
  L11_2 = L10_2.SetSize
  L13_2 = 160
  L14_2 = 80
  L11_2(L12_2, L13_2, L14_2)
  return L10_2
end

L27_1.get_stat_attacks_image = L29_1

function L29_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L27_1.baseclass
  L1_2 = L1_2.on_modals_changed
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.check_canceled
  L1_2(L2_2)
end

L27_1.on_modals_changed = L29_1

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = L16_1.instance
  L3_2 = {}
  L4_2 = A1_2.opponent_id
  L3_2.opponent_id = L4_2
  L4_2 = A1_2.opponent
  L4_2 = L4_2.type
  L3_2.opponent_type = L4_2
  L4_2 = A1_2.expedition_id
  L3_2.expedition_id = L4_2
  L4_2 = A1_2.heroes
  L3_2.heroes = L4_2
  L4_2 = A1_2.opponent
  L4_2 = L4_2.units
  L3_2.enemies = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L3_2.at = L4_2
  L4_2 = require
  L5_2 = "battle.guild_expedition_headless_battle"
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.start
  L5_2(L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.process
  L5_2(L6_2)
  L5_2 = L4_2.model
  L6_2 = L5_2
  L5_2 = L5_2.get_log
  L5_2 = L5_2(L6_2)
  L6_2 = L15_1.set_guild_expedition_battle_result
  L7_2 = {}
  L8_2 = A1_2.opponent_id
  L7_2.opponent_id = L8_2
  L8_2 = A1_2.expedition_id
  L7_2.expedition_id = L8_2
  L8_2 = L5_2.result
  L7_2.result_code = L8_2
  L7_2.log = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_1.show
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["guild_expedition.finishing"]
  L8_2.text = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L2_2
  L8_2 = L2_2.exec_drop_sync_command
  L10_2 = L6_2
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  L11_2 = L7_2
  L10_2 = L7_2.close
  L10_2(L11_2)
  if not L8_2 then
    L10_2 = L5_1.show
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2.ERROR
    L11_2.title = L12_2
    L12_2 = L16_1.instance
    L12_2 = L12_2.guild
    L12_2 = L12_2.format_error_message
    L13_2 = L9_2
    L14_2 = "guild_expedition.failed_finish"
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.text = L12_2
    L10_2(L11_2)
    return
  end
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L5_2.heroes
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.damage_done
    L10_2 = L10_2 + L16_2
  end
  L11_2 = application
  L11_2 = L11_2.stat
  L12_2 = L11_2
  L11_2 = L11_2.send_event
  L13_2 = L4_2.model
  L14_2 = L13_2
  L13_2 = L13_2.get_result_status_for_stats
  L15_2 = true
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = L0_1.merge
  L15_2 = L26_1.get_stat_data
  L16_2 = L6_2.args
  L16_2 = L16_2.opponent_id
  L15_2 = L15_2(L16_2)
  L16_2 = {}
  L16_2.value = L10_2
  L17_2 = L5_2.heroes
  L17_2 = #L17_2
  L16_2.count = L17_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L14_2(L15_2, L16_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L11_2 = {}
  L11_2.log = L5_2
  L12_2 = {}
  L11_2.result = L12_2
  L12_2 = L11_2.result
  L13_2 = L5_2.result
  L12_2.code = L13_2
  L12_2 = L11_2.result
  L13_2 = L4_2.model
  L14_2 = L13_2
  L13_2 = L13_2.get_stars
  L13_2 = L13_2(L14_2)
  L12_2.stars = L13_2
  L12_2 = A1_2.opponent_id
  L11_2.opponent_id = L12_2
  L12_2 = L6_2.coins_reward
  L11_2.coins_reward = L12_2
  L12_2 = L6_2.exp_reward
  L11_2.exp_reward = L12_2
  L12_2 = L6_2.new_hp
  L11_2.curr_health = L12_2
  L12_2 = L6_2.full_hp
  L11_2.max_health = L12_2
  L12_2 = L6_2.old_hp
  L13_2 = L6_2.new_hp
  L12_2 = L12_2 - L13_2
  L11_2.dmg_dealt = L12_2
  L12_2 = require
  L13_2 = "window.guild.expedition_battle_end_modal"
  L12_2 = L12_2(L13_2)
  L13_2 = L12_2
  L14_2 = L11_2
  L15_2 = L8_2
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L13_2
  L14_2 = L13_2.show
  L14_2(L15_2)
  L15_2 = L13_2
  L14_2 = L13_2.wait_close
  L14_2(L15_2)
  L15_2 = L13_2
  L14_2 = L13_2.get_drop_resources
  L14_2 = L14_2(L15_2)
  L15_2 = pairs
  L16_2 = L14_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L21_2 = A0_2
    L20_2 = A0_2.drop_resource
    L22_2 = L19_2
    L20_2(L21_2, L22_2)
  end
  L15_2 = A0_2.map
  L16_2 = L15_2
  L15_2 = L15_2.update_colours
  L15_2(L16_2)
  L16_2 = A0_2
  L15_2 = A0_2.update_chest
  L15_2(L16_2)
end

L27_1.play_auto_battle = L29_1
return L27_1
