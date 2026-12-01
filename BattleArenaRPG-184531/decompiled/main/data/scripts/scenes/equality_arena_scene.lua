local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.resource_drop_label"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.guild.guild_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.heroes_info.heroes_info_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.equality_arena.hero_choose_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.inventory.modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.quests.quests_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.icon"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "scenes.arena_scene"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.scene_manager"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "scenes.eq_arena_battle_scene"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.equality_arena.scene_trophy_road"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "model.defs"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "client.utils"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.equality_arena.steps_panel"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.equality_arena.general_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.equality_arena.top_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "utils.time"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "utils.animation"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "ui.string"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "platform.social"
L27_1 = L27_1(L28_1)
L28_1 = L0_1.class
L29_1 = L1_1
L28_1 = L28_1(L29_1)
L28_1.name = "EqualityArenaScene"
L28_1.one_on_stack = true
L28_1.is_static_scene = true
L29_1 = L15_1.fill_opening_chest
L28_1.fill_opening_chest = L29_1
L29_1 = L15_1.update_cooldown
L28_1.update_cooldown = L29_1
L29_1 = L15_1.process_video_ad_reward
L28_1.process_video_ad_reward = L29_1
L29_1 = L15_1.do_visual_chest_open
L28_1.do_visual_chest_open = L29_1
L29_1 = L15_1.fill_chest_layout
L28_1.fill_chest_layout = L29_1
L29_1 = L15_1.fill_chests
L28_1.fill_chests = L29_1
L29_1 = L15_1.on_automode_MouseButtonClick
L28_1.on_automode_MouseButtonClick = L29_1
L29_1 = L15_1.realign_chests
L28_1.realign_chests = L29_1
L29_1 = L15_1.do_open_chest
L28_1.do_open_chest = L29_1
L29_1 = L15_1.start_chest_opening
L28_1.start_chest_opening = L29_1
L29_1 = L15_1.force_open_chest
L28_1.force_open_chest = L29_1
L29_1 = L15_1.on_chest_click
L28_1.on_chest_click = L29_1
L29_1 = L15_1.on_souls_chest_button_MouseButtonClick
L28_1.on_souls_chest_button_MouseButtonClick = L29_1
L29_1 = L15_1.get_soul_chest_state
L28_1.get_soul_chest_state = L29_1
L29_1 = L15_1.fill_soul_chest_progress
L28_1.fill_soul_chest_progress = L29_1
L29_1 = L15_1.fill_soul_chest_info
L28_1.fill_soul_chest_info = L29_1
L29_1 = L15_1.show_appearance
L28_1.show_appearance = L29_1
L29_1 = L15_1.animate_open
L28_1.animate_open = L29_1
L29_1 = L15_1.show_privileges_popup
L28_1.show_privileges_popup = L29_1
L29_1 = L15_1.process_privileges_chest
L28_1.process_privileges_chest = L29_1
L29_1 = L15_1.update_privileges_timer
L28_1.update_privileges_timer = L29_1
L29_1 = L15_1.prepare_chests
L28_1.prepare_chests = L29_1
L29_1 = nil
L30_1 = 5

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/equality_arena/scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_back_close.layout"
  L5_2 = {}
  L5_2.container = "road_container"
  L5_2.layout = "ui/equality_arena/trophy_road_scene.layout"
  L6_2 = {}
  L6_2.container = "action_container"
  L6_2.layout = "ui/equality_arena/season_action.layout"
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/common/scene_chat_heroes.layout"
  L8_2 = {}
  L8_2.container = "_Main"
  L8_2.layout = "ui/common/scene_hidden_collection_icon_horizontal.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L2_2.subitems = L3_2
  A0_2.layout = L2_2
  L2_2 = require
  L3_2 = "scenes.scene_popup"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.extend
  L3_2 = A0_2
  L4_2 = L28_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.is_empty = true
  L2_2.steps_panel = nil
  L2_2.new_step = nil
  L2_2.new_start = nil
  A0_2.scene_state = L2_2
  L2_2 = L29_1
  if L2_2 == nil then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.get_user_profile_data
    L4_2 = "skip_automode_message"
    L2_2 = L2_2(L3_2, L4_2)
    L29_1 = L2_2
  end
  L2_2 = {}
  A0_2.champion_privileges = L2_2
end

L28_1._init = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.scene_state
  L2_2.new_step = nil
  A0_2.souls_chest = nil
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L6_1.create_notification_helper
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
  A0_2.time = 0
  A0_2.icon_name = nil
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  A0_2.pvp_league = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L2_2 = L2_2(L3_2)
  A0_2.league = L2_2
  A0_2.privileges_popup = nil
  L2_2 = L5_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.arena_attack_label = L2_2
  L2_2 = L6_1.configure_arena_attack_label
  L3_2 = A0_2.arena_attack_label
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_map
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_gui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_action
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_arena_panel
  L2_2(L3_2)
  L2_2 = A0_2.scene_state
  L2_2 = L2_2.is_empty
  if L2_2 then
    L2_2 = ui_event_sound
    L3_2 = "tap_arena"
    L2_2(L3_2)
  end
  L2_2 = A0_2.trophy_road
  if not L2_2 then
    L2_2 = L18_1
    L3_2 = A0_2.gui
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.trophy_road = L2_2
    L2_2 = A0_2.trophy_road
    L3_2 = L2_2
    L2_2 = L2_2.resize
    L2_2(L3_2)
  end
  L2_2 = A0_2.trophy_road
  L3_2 = L2_2
  L2_2 = L2_2.update_visual
  L2_2(L3_2)
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.get_info_position
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "info"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.position = L2_2
  L3_2.visible = false
  L5_2 = A0_2
  L4_2 = A0_2.prepare_chests
  L4_2(L5_2)
  L4_2 = L14_1
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "soul_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root_thread
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.soul_icon = L4_2
  L4_2 = L7_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.gui
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.soul_chest_popup = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_soul_chest_info
  L6_2 = A1_2 or L6_2
  if A1_2 then
    L6_2 = A1_2.eq_arena_battle_end
  end
  L4_2(L5_2, L6_2)
  if A1_2 then
    L4_2 = A1_2.eq_arena_battle_end
    if L4_2 then
      L4_2 = A1_2.eq_arena_battle_end
      L4_2 = L4_2.prev_rating
      if L4_2 then
        L4_2 = A0_2.map
        L5_2 = L4_2
        L4_2 = L4_2.animate_rating
        L6_2 = A1_2.eq_arena_battle_end
        L6_2 = L6_2.prev_rating
        L4_2(L5_2, L6_2)
      end
      L4_2 = A1_2.eq_arena_battle_end
      L4_2 = L4_2.chest
      if L4_2 then
        L4_2 = A1_2.eq_arena_battle_end
        L4_2 = L4_2.chest
        L6_2 = A0_2
        L5_2 = A0_2.show_appearance
        L7_2 = A0_2.chests
        L8_2 = L4_2.idx
        L7_2 = L7_2[L8_2]
        L8_2 = L4_2.pos
        L5_2(L6_2, L7_2, L8_2)
      end
      L4_2 = A1_2.eq_arena_battle_end
      L4_2 = L4_2.eq_arena_change_level
      if not L4_2 then
        L4_2 = A0_2.scene_state
        L4_2.steps_panel = nil
      end
      L4_2 = A1_2.eq_arena_battle_end
      L4_2 = L4_2.eq_arena_new_step
      if L4_2 then
        L4_2 = A0_2.scene_state
        L5_2 = A1_2.eq_arena_battle_end
        L5_2 = L5_2.eq_arena_new_step
        L4_2.new_step = L5_2
      end
      L4_2 = A1_2.eq_arena_battle_end
      L4_2 = L4_2.eq_arena_start
      if L4_2 then
        L4_2 = A0_2.scene_state
        L5_2 = A1_2.eq_arena_battle_end
        L5_2 = L5_2.eq_arena_start
        L4_2.new_start = L5_2
      end
  end
  else
    L4_2 = A0_2.scene_state
    L4_2.steps_panel = nil
  end
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.force_checker
  L6_2 = "eq_arena_league_change"
  L4_2(L5_2, L6_2)
  if A1_2 then
    L4_2 = A1_2.video_ad_arena_chest_reward
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.process_video_ad_reward
      L6_2 = A1_2.video_ad_arena_chest_reward
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.process_privileges_chest
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_league_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_steps_panel
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_timer_panel
  L4_2(L5_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.save_current_scene
  L6_2 = A0_2.name
  L4_2(L5_2, L6_2)
end

L28_1.present = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "map.equality_arena_map"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  A0_2.map = L1_2
  L1_2 = A0_2.map
  L1_2.delegate = A0_2
  L1_2 = A0_2.map
  L2_2 = A0_2.root_container
  L1_2.root_container = L2_2
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.map
  L3_2 = L3_2.thread
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.present
  L1_2(L2_2)
  L1_2 = L8_1.setup_mouse_handling
  L2_2 = A0_2.gui
  L3_2 = A0_2.map
  L1_2(L2_2, L3_2)
end

L28_1.load_map = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.tutorial
  L2_2 = L1_2
  L1_2 = L1_2.is_line_complete
  L3_2 = "intro"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.setup
    L1_2(L2_2)
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
  end
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "notification"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena_map
  L3_2 = L2_2
  L2_2 = L2_2.has_available
  L2_2 = L2_2(L3_2)
  L1_2.visible = L2_2
end

L28_1.update_new = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.update_gui
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "automode_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.chests_automod_available
  L2_2 = L2_2(L3_2)
  L1_2.visible = L2_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "automode"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "selector"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.is_automode
  L3_2 = L3_2(L4_2)
  L2_2.visible = L3_2
end

L28_1.update_gui = L31_1

function L31_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.souls_chest
  if L1_2 then
    L1_2 = A0_2.souls_chest
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
  L1_2 = A0_2.arena_attack_label
  if L1_2 then
    L1_2 = A0_2.arena_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.trophy_road
    L3_2 = L3_2.root
    L1_2(L2_2, L3_2)
    A0_2.trophy_road = nil
  end
  L1_2 = A0_2.steps_panel
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.steps_panel
    L3_2 = L3_2.root
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.scene_state
    L2_2 = A0_2.steps_panel
    L2_2 = L2_2.steps
    L1_2.steps_panel = L2_2
    A0_2.steps_panel = nil
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  A0_2.chests = nil
  L1_2 = L28_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L28_1.discard = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.pvp_arena_chests
  L4_2 = L3_2
  L3_2 = L3_2.is_any_opening
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = A0_2.chests
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_state
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.state
    if L9_2 ~= L10_2 then
      L8_2.state = L9_2
      L11_2 = A0_2
      L10_2 = A0_2.fill_chest_layout
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = L4_1.pvp_arena_chest_state
      L10_2 = L10_2.opening
      if L9_2 == L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.fill_opening_chest
        L12_2 = L8_2
        L13_2 = L2_2
        L10_2(L11_2, L12_2, L13_2)
      else
        L10_2 = L4_1.pvp_arena_chest_state
        L10_2 = L10_2.closed
        if L9_2 == L10_2 and not L3_2 then
          L10_2 = L8_2.jump_delay
          if not L10_2 then
            L10_2 = 0
          end
          L10_2 = L10_2 - A1_2
          if L10_2 < 0 then
            L10_2 = L10_2 + 1.5
            L11_2 = L8_2.object
            if L11_2 then
              L11_2 = L8_2.object
              L12_2 = L11_2
              L11_2 = L11_2.play_seq
              L13_2 = {}
              L14_2 = "jamp"
              L15_2 = "static"
              L13_2[1] = L14_2
              L13_2[2] = L15_2
              L11_2(L12_2, L13_2)
            end
          end
          L8_2.jump_delay = L10_2
        end
      end
    end
  end
  L4_2 = A0_2.soul_chest_cooldown
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.update_cooldown
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.fill_soul_chest_info
      L6_2 = nil
      L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2.time
  L4_2 = L4_2 + A1_2
  A0_2.time = L4_2
  L4_2 = A0_2.time
  if 1 < L4_2 then
    L4_2 = A0_2.time
    L4_2 = L4_2 - 1
    A0_2.time = L4_2
    L4_2 = A0_2._btns_notification
    L5_2 = L4_2
    L4_2 = L4_2.on_update
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_privileges_timer
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_attack_in_time
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_daily_timer
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_timer_panel
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_season_action
    L6_2 = 1
    L4_2(L5_2, L6_2)
  end
  L4_2 = A0_2.map
  if L4_2 then
    L4_2 = A0_2.map
    L5_2 = L4_2
    L4_2 = L4_2.update
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
end

L28_1.update = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._season_action_anim
  if not L2_2 then
    return
  end
  L2_2 = A0_2._season_action_anim_thread
  if L2_2 then
    return
  end
  L2_2 = A0_2._season_action_anim
  L3_2 = A0_2._season_action_anim
  L3_2 = L3_2.timer
  L3_2 = L3_2 - A1_2
  L2_2.timer = L3_2
  L2_2 = A0_2._season_action_anim
  L2_2 = L2_2.timer
  L3_2 = L30_1
  if L2_2 <= L3_2 then
    L2_2 = A0_2._season_action_anim
    L3_2 = A0_2._season_action_anim
    L3_2 = L3_2.timer
    L4_2 = L30_1
    L3_2 = L3_2 + L4_2
    L2_2.timer = L3_2
    L2_2 = Sandbox
    L2_2 = L2_2.LuaThread
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
      L0_3 = 0
      L1_3 = 0.5
      L2_3 = A0_2._season_action_anim
      L2_3 = L2_3.step
      L3_3 = A0_2._season_action_anim
      L3_3 = L3_3.width
      L4_3 = A0_2._season_action_anim
      L4_3 = L4_3.tr
      L4_3 = L4_3.TranslateX
      L5_3 = L2_3 / L1_3
      L6_3 = L4_3 - L2_3
      while L0_3 < L1_3 do
        L7_3 = coroutine
        L7_3 = L7_3.yield
        L7_3 = L7_3()
        L0_3 = L0_3 + L7_3
        L8_3 = L5_3 * L7_3
        L4_3 = L4_3 - L8_3
        L8_3 = A0_2._season_action_anim
        L8_3 = L8_3.tr
        L9_3 = math
        L9_3 = L9_3.max
        L10_3 = L4_3
        L11_3 = L6_3
        L9_3 = L9_3(L10_3, L11_3)
        L8_3.TranslateX = L9_3
      end
      L7_3 = A0_2._season_action_anim
      L7_3 = L7_3.tr
      L7_3.TranslateX = L6_3
      L7_3 = -L3_3
      if L6_3 <= L7_3 then
        L7_3 = A0_2._season_action_anim
        L7_3 = L7_3.tr
        L7_3.TranslateX = 0
      end
      A0_2._season_action_anim_thread = nil
    end
    
    L2_2 = L2_2(L3_2)
    A0_2._season_action_anim_thread = L2_2
    L2_2 = A0_2.root_thread
    L3_2 = L2_2
    L2_2 = L2_2.AddThread
    L4_2 = A0_2._season_action_anim_thread
    L2_2(L3_2, L4_2)
  end
end

L28_1.update_season_action = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_privileges_chest
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_league_panel
  L2_2(L3_2)
  L2_2 = A1_2.video_ad_arena_chest_reward
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.process_video_ad_reward
    L4_2 = A1_2.video_ad_arena_chest_reward
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.world_change
  if L2_2 then
    L2_2 = A0_2.scene_state
    L2_2.new_step = nil
    L2_2 = A0_2.scene_state
    L2_2.steps_panel = nil
    L3_2 = A0_2
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_league_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_steps_panel
    L2_2(L3_2)
  end
end

L28_1.process_events = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.arena_attack_label
  if L1_2 then
    L1_2 = A0_2.arena_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.update_value
    L1_2(L2_2)
  end
end

L28_1.update_attack_in_time = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L28_1.on_heroes_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2
  L1_2 = L9_1.check_and_show_window
  L1_2()
end

L28_1.on_chat_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L28_1.on_items_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L28_1.on_quests_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L28_1.on_close_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L28_1.on_back_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_arena
  L1_2(L2_2)
end

L28_1.on_goto_arena_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "arena_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "arena_animation"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L25_1.load_skeleton_animation
  L4_2 = {}
  L5_2 = "/images/scenes/arena/leagues/arena_"
  L6_2 = A0_2.pvp_league
  L7_2 = ".nxa"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2.skelet = L5_2
  L4_2.scale = 0.06
  L4_2.shared = true
  L3_2 = L3_2(L4_2)
  L4_2 = L8_1.create_delayed_container
  L5_2 = {}
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.pos = L6_2
  L5_2.scale = 0.5
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = 46
  L8_2 = -18
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.Translate = L6_2
  L6_2 = A0_2.root_thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L3_2.controller
  L6_2(L7_2, L8_2)
  L6_2 = L3_2.controller
  L7_2 = L6_2
  L6_2 = L6_2.StartAnimation
  L8_2 = "Loop"
  L9_2 = true
  L6_2(L7_2, L8_2, L9_2)
  L2_2.object = L4_2
  L7_2 = L4_2
  L6_2 = L4_2.AddObject
  L8_2 = L3_2.container
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "automode_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = L6_2.visible
  if L6_2 then
    L6_2 = L1_2.position
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L1_2.left
    L9_2 = A0_2.gui
    L9_2 = L9_2.height
    L9_2 = L9_2 - 143
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.top = L7_2
  else
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L1_2.left
    L8_2 = A0_2.gui
    L8_2 = L8_2.height
    L8_2 = L8_2 - 118
    L6_2 = L6_2(L7_2, L8_2)
    L1_2.position = L6_2
  end
end

L28_1.fill_arena_panel = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._transition_back
  if L1_2 then
    L1_2 = A0_2._transition_end
    if not L1_2 then
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.drop_modals
  L1_2(L2_2)
  L1_2 = L16_1
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "ArenaScene"
  L1_2(L2_2, L3_2)
end

L28_1.close_scene_to_arena = L31_1

function L31_1(A0_2, A1_2)
  return A1_2
end

L28_1.transition_effect = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L28_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.realign_chests
  L1_2(L2_2)
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_resize
    L1_2(L2_2)
  end
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.resize
    L1_2(L2_2)
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.update_visual
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.resize_league_panel
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.resize_steps_panel
  L1_2(L2_2)
end

L28_1.on_screen_resize = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.on_fight_MouseButtonClick
  L2_2(L3_2)
end

L28_1.on_league_panel_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L2_1.instance
  L3_2 = L11_1
  L3_2 = L3_2()
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
  L4_2 = A0_2.root_thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L3_2.accepted
    if not L0_3 then
      return
    end
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.get_selected_list
    L0_3 = L0_3(L1_3)
    L1_3 = #L0_3
    if L1_3 < 1 then
      return
    end
    L1_3 = L2_2
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L3_1.set_squad
    L4_3 = {}
    L4_3.heroes = L0_3
    L4_3.type = "eq_arena"
    L3_3, L4_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if not L1_3 then
      L1_3 = log
      L1_3 = L1_3.error
      L2_3 = "failed set eq_arena heroes"
      L1_3(L2_3)
    end
    L1_3 = L27_1.send_gameplay_event
    if L1_3 then
      L1_3 = L27_1.send_gameplay_event
      L2_3 = "start"
      L1_3(L2_3)
    end
    L1_3 = L16_1
    L2_3 = L1_3
    L1_3 = L1_3.present
    L3_3 = L17_1.name
    L4_3 = {}
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L4_2(L5_2, L6_2)
end

L28_1.on_fight_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_fight_MouseButtonClick
  L1_2(L2_2)
end

L28_1.on_league_click = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L6_1.add_arena_attack
  L2_2()
end

L28_1.on_add_coins_button_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L6_1.add_arena_attack
  L2_2()
end

L28_1.on_shop_panel_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.choose_pass.choose_eq_arena_pass_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = A0_2
  L3_2 = A0_2.start_thread
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = A0_2.trophy_road
      if L0_3 then
        L0_3 = A0_2.trophy_road
        L1_3 = L0_3
        L0_3 = L0_3.update_visual
        L0_3(L1_3)
      end
    end
  end
  
  L3_2(L4_2, L5_2)
end

L28_1.show_pass_window = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_pass_bnt_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_reward_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_season_heroes
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "action_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 0.2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "scene"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Sandbox
  L6_2 = L6_2.Container
  L6_2 = L6_2()
  L5_2.object = L6_2
  L7_2 = Sandbox
  L7_2 = L7_2.ContainerMask
  L7_2 = L7_2()
  L8_2 = Sandbox
  L8_2 = L8_2.MaskMode
  L8_2 = L8_2.MASK_MODE_ALPHA
  L7_2.Mode = L8_2
  L8_2 = images
  L8_2 = L8_2.campaign_bp
  L8_2 = L8_2.mask
  L7_2.Image = L8_2
  L8_2 = {}
  L9_2 = 0
  L10_2 = 0
  L11_2 = L5_2.width
  L12_2 = L5_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L7_2.Rect = L8_2
  L8_2 = Sandbox
  L8_2 = L8_2.ImageBox
  L8_2 = L8_2()
  L9_2 = images
  L9_2 = L9_2.campaign_bp
  L9_2 = L9_2.frame
  L10_2 = L9_2.Texture
  L8_2.Texture = L10_2
  L11_2 = L8_2
  L10_2 = L8_2.SetTextureRect
  L12_2 = 0
  L13_2 = 0
  L14_2 = L9_2.Width
  L15_2 = L9_2.Height
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L8_2
  L10_2 = L8_2.SetSize
  L12_2 = L5_2.width
  L13_2 = L5_2.height
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = L0_1.new
  L11_2 = {}
  L12_2 = Sandbox
  L12_2 = L12_2.SpriteBox
  L12_2 = L12_2()
  L11_2.Image = L8_2
  L13_2 = {}
  L14_2 = 0
  L15_2 = 0
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Pos = L13_2
  L13_2 = {}
  L14_2 = L5_2.width
  L15_2 = L5_2.height
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L11_2.Size = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L11_2 = Sandbox
  L11_2 = L11_2.Container
  L11_2 = L11_2()
  L12_2 = 0
  L13_2 = ipairs
  L14_2 = L2_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L19_1
    L19_2 = L18_2
    L18_2 = L18_2.get_unit_icon
    L20_2 = L17_2
    L21_2 = nil
    L22_2 = nil
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
    L19_2 = L20_1.get_avatar_icon
    L20_2 = L18_2
    L19_2 = L19_2(L20_2)
    L21_2 = L11_2
    L20_2 = L11_2.AddObject
    L22_2 = L0_1.new
    L23_2 = {}
    L24_2 = Sandbox
    L24_2 = L24_2.Sprite
    L24_2 = L24_2()
    L23_2.Image = L19_2
    L25_2 = {}
    L26_2 = L12_2
    L27_2 = -30
    L25_2[1] = L26_2
    L25_2[2] = L27_2
    L23_2.Pos = L25_2
    L23_2[1] = L24_2
    L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L22_2(L23_2)
    L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L12_2 = L12_2 + 200
  end
  L13_2 = L19_1
  L14_2 = L13_2
  L13_2 = L13_2.get_unit_icon
  L15_2 = L2_2[1]
  L16_2 = nil
  L17_2 = nil
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L14_2 = L20_1.get_avatar_icon
  L15_2 = L13_2
  L14_2 = L14_2(L15_2)
  L16_2 = L11_2
  L15_2 = L11_2.AddObject
  L17_2 = L0_1.new
  L18_2 = {}
  L19_2 = Sandbox
  L19_2 = L19_2.Sprite
  L19_2 = L19_2()
  L18_2.Image = L14_2
  L20_2 = {}
  L21_2 = L12_2
  L22_2 = -30
  L20_2[1] = L21_2
  L20_2[2] = L22_2
  L18_2.Pos = L20_2
  L18_2[1] = L19_2
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2 = L17_2(L18_2)
  L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
  L16_2 = L11_2
  L15_2 = L11_2.GetTransformModificator
  L15_2 = L15_2(L16_2)
  L15_2.Scale = L4_2
  L16_2 = L7_2
  L15_2 = L7_2.AddObject
  L17_2 = L11_2
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L7_2
  L15_2(L16_2, L17_2)
  L16_2 = L6_2
  L15_2 = L6_2.AddObject
  L17_2 = L10_2
  L15_2(L16_2, L17_2)
  L15_2 = {}
  L16_2 = L30_1
  L15_2.timer = L16_2
  L16_2 = 200 * L4_2
  L15_2.step = L16_2
  L17_2 = L11_2
  L16_2 = L11_2.GetTransformModificator
  L16_2 = L16_2(L17_2)
  L15_2.tr = L16_2
  L16_2 = L12_2 * L4_2
  L15_2.width = L16_2
  A0_2._season_action_anim = L15_2
end

L28_1.fill_action = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pack_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_pack_bnt_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_pack_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_action_icon_root_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.equality_arena.season_packs"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L28_1.show_pack_window = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "league_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.equality_arena
  L4_2 = L2_2
  L3_2 = L2_2.get_step
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.equality_arena
  L5_2 = L5_2.fill_league_icon_name
  L6_2 = L4_2
  L7_2 = nil
  L8_2 = nil
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/eq_arena/leagues/"
  L9_2 = L5_2
  L10_2 = ".nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "league_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L6_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "league_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L9_2 = "eq_arena.league."
  L10_2 = A0_2.league
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L10_2 = L2_2
  L9_2 = L2_2.in_hight_league
  L9_2 = L9_2(L10_2)
  if L9_2 then
    L9_2 = L2_1.instance
    L9_2 = L9_2.equality_arena
    L10_2 = L9_2
    L9_2 = L9_2.get_day_reset_lost_timer
    L11_2 = L2_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.server_time
    L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2)
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = {}
    L12_2 = A0_2.gui
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "rating"
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.widget = L12_2
    L11_2.lost_time = L9_2
    L11_2.reset_at = L10_2
    A0_2._daily_timer = L11_2
    L7_2.caption = L8_2
    L11_2 = L26_1.int_to_string
    L13_2 = L2_2
    L12_2 = L2_2.get_current_rating
    L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L13_2 = L1_2
    L12_2 = L1_2.findWidget
    L14_2 = "league_rating"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2["eq_arena.rating_title"]
    L14_2 = " "
    L15_2 = L11_2
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
  else
    L9_2 = TRSTR
    L9_2 = L9_2["action.equality_arena.title"]
    L7_2.caption = L9_2
    L10_2 = L1_2
    L9_2 = L1_2.findWidget
    L11_2 = "league_rating"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.caption = L8_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.resize_league_panel
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.update_daily_timer
  L9_2(L10_2)
end

L28_1.update_league_panel = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.steps_panel
  if not L1_2 then
    L1_2 = L21_1
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "anim_steps_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L4_2 = A0_2.scene_state
    L4_2 = L4_2.new_step
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    A0_2.steps_panel = L1_2
  end
  L1_2 = A0_2.scene_state
  L1_2 = L1_2.steps_panel
  if L1_2 then
    L1_2 = A0_2.steps_panel
    L2_2 = L1_2
    L1_2 = L1_2.restore
    L3_2 = A0_2.scene_state
    L3_2 = L3_2.steps_panel
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.scene_state
    L1_2.steps_panel = nil
  else
    L1_2 = A0_2.steps_panel
    L2_2 = L1_2
    L1_2 = L1_2.fill
    L3_2 = A0_2.scene_state
    L3_2 = L3_2.new_start
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.scene_state
  L1_2.new_start = nil
  L2_2 = A0_2
  L1_2 = A0_2.resize_steps_panel
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/eq_arena/rewards.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
end

L28_1.update_steps_panel = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.find_building
  L3_2 = 1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "league_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L1_2
    L3_2 = L1_2.get_global_pos
    L3_2 = L3_2(L4_2)
    L4_2 = application
    L4_2 = L4_2.size
    L4_2 = L4_2.borders
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = L4_2.top
    if not L5_2 then
      L5_2 = 0
    end
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L2_2.left
    L8_2 = L3_2.y
    L9_2 = L1_2._def
    L9_2 = L9_2.origin
    L9_2 = L9_2.y
    L10_2 = A0_2.map
    L10_2 = L10_2.scale
    L9_2 = L9_2 * L10_2
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - 8
    L9_2 = L5_2 * 0.25
    L8_2 = L8_2 - L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L2_2.position = L6_2
  end
end

L28_1.resize_league_panel = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.steps_panel
  L1_2 = L1_2.root
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "league_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.left
  L4_2 = L2_2.width
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 + 2
  L4_2 = L2_2.top
  L5_2 = L1_2.height
  L4_2 = L4_2 - L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L3_2 + 3
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L1_2.position = L5_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L3_2
  L8_2 = L2_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
end

L28_1.resize_steps_panel = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_general_modal
  L4_2 = nil
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_rewards_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_general_modal
  L4_2 = nil
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_anim_steps_panel_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.check_active
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = L22_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L28_1.show_general_modal = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L23_1
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L28_1.on_rating_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._daily_timer
  if not L1_2 then
    return
  end
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._daily_timer
  L3_2 = A0_2._daily_timer
  L3_2 = L3_2.reset_at
  L3_2 = L3_2 - L1_2
  L2_2.lost_time = L3_2
  L2_2 = A0_2._daily_timer
  L2_2 = L2_2.lost_time
  if L2_2 < 0 then
    L2_2 = 0
  end
  L3_2 = A0_2._daily_timer
  L3_2 = L3_2.widget
  L4_2 = L24_1.timediff_tostring
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
end

L28_1.update_daily_timer = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "timer_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.end_at
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L4_2 - L2_2
  if L5_2 < 0 then
    L5_2 = 0
  end
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "timer"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["eq_arena.timer_format"]
  L10_2 = L24_1.timediff_tostring
  L11_2 = L5_2
  L10_2 = L10_2(L11_2)
  L8_2.time = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L28_1.update_timer_panel = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.soul_chest_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["eq_arena.timer_popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_timer_panel_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_general_modal
  L4_2 = "rules"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_rules_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.instance
  L3_2 = L2_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.action_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L3_2 = A0_2.soul_chest_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L28_1.check_active = L31_1
return L28_1
