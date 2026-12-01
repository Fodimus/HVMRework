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
L10_1 = "window.titans.info.titans_info_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.titans_arena.titans_choose_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.titans.inventory.modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.icon"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.money_get"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.scene_manager"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.defs"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.utils"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.titans_arena.leagues_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.titans_arena.rules_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.titans_arena.top_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "utils.time"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "platform.social"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.titans_arena.souls_road_panel"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.campaign.chest_opening_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "client.actions.special_actions"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "ui.string"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "ui.anim.counter"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "ui.message_box"
L27_1 = L27_1(L28_1)
L28_1 = L0_1.class
L29_1 = L1_1
L28_1 = L28_1(L29_1)
L28_1.name = "TitansArenaScene"
L28_1.one_on_stack = true
L28_1.is_static_scene = true
L29_1 = nil
L30_1 = 5

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/titans_arena/scene.layout"
  L2_2.fullscreen = true
  L3_2 = {}
  L4_2 = {}
  L4_2.container = "_Main"
  L4_2.layout = "ui/common/scene_chat_titans.layout"
  L5_2 = {}
  L5_2.container = "_Main"
  L5_2.layout = "ui/common/scene_hidden_collection_icon_horizontal.layout"
  L6_2 = {}
  L6_2.container = "_Main"
  L6_2.layout = "ui/titans_arena/souls_road_panel.layout"
  L7_2 = {}
  L7_2.container = "pass_root"
  L7_2.layout = "ui/titans_arena/pass_scene_icon.layout"
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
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
  A0_2.time = 1
end

L28_1._init = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L6_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "titans"
  L6_2 = "titans_items"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L2_2 = L2_2(L3_2)
  A0_2.league = L2_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  A0_2.season_def = L3_2
  A0_2.season_id = L2_2
  L2_2 = L5_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "attacks_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.titans_arena_attack_label = L2_2
  L2_2 = L6_1.configure_titans_arena_attack_label
  L3_2 = A0_2.titans_arena_attack_label
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_map
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_season_action
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_pass_icon
  L2_2(L3_2)
  L2_2 = L5_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "drop_target_titans_arena_road_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.titans_arena_road_progress_label = L2_2
  L2_2 = A0_2._road_progress_visual
  if not L2_2 then
    L2_2 = {}
    L2_2.name = "titans_arena_road_progress_scene"
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_pass_icon
      L0_3(L1_3)
    end
    
    L2_2.set_value = L3_2
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = true
      return L0_3
    end
    
    L2_2.animate_spent = L3_2
    A0_2._road_progress_visual = L2_2
  end
  L2_2 = L2_1.instance
  L2_2 = L2_2.resources
  L2_2 = L2_2.titans_arena_road_progress
  L3_2 = L2_2
  L2_2 = L2_2.add_visual
  L4_2 = A0_2._road_progress_visual
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "leagues_info"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "league_img"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/titans_arena/leagues/leagues.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = A0_2.souls_road_panel
  if not L3_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "souls_road_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L22_1
    L5_2 = L3_2
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.souls_road_panel = L4_2
    L4_2 = A0_2.root_thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    L6_2 = A0_2.souls_road_panel
    L6_2 = L6_2.thread
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.souls_road_panel
    L5_2 = L4_2
    L4_2 = L4_2.setup
    L4_2(L5_2)
  end
  L3_2 = L12_1
  L4_2 = A0_2.souls_road_panel
  L4_2 = L4_2._root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "soul_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root_thread
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.soul_icon = L3_2
  L3_2 = L7_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/notification_popup.layout"
  L7_2 = ""
  L8_2 = A0_2.gui
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.notification_popup = L3_2
  L3_2 = nil
  if A1_2 then
    L4_2 = A1_2.titans_arena_battle_end
    if L4_2 then
      L4_2 = A1_2.titans_arena_battle_end
      L4_2 = L4_2.added_souls
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.show_drop_souls
        L6_2 = A1_2.titans_arena_battle_end
        L4_2(L5_2, L6_2)
      end
      L4_2 = A1_2.titans_arena_battle_end
      L4_2 = L4_2.titans_arena_change_level
      if L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.show_leagues_modal
        L6_2 = nil
        L4_2(L5_2, L6_2)
      end
      L4_2 = A1_2.titans_arena_battle_end
      L4_2 = L4_2.result_code
      if L4_2 then
        L5_2 = L4_1.battle_result_code
        L5_2 = L5_2.win
        if L4_2 == L5_2 then
          L5_2 = A0_2.map
          L6_2 = L5_2
          L5_2 = L5_2.show_result_anim
          L7_2 = true
          L5_2(L6_2, L7_2)
      end
      elseif L4_2 then
        L5_2 = L4_1.battle_result_code
        L5_2 = L5_2.lose
        if L4_2 == L5_2 then
          L5_2 = A0_2.map
          L6_2 = L5_2
          L5_2 = L5_2.show_result_anim
          L7_2 = false
          L5_2(L6_2, L7_2)
        end
      end
      L5_2 = A1_2.titans_arena_battle_end
      L3_2 = L5_2.rating
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_league_panel
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.scene_state
  L4_2 = L4_2.is_empty
  if L4_2 then
    L4_2 = ui_event_sound
    L5_2 = "tap_arena"
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_fight_btn
  L4_2(L5_2)
  if A1_2 then
    L4_2 = A1_2.show_season_titan
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_pack_window
      L6_2 = nil
      L7_2 = A1_2.show_season_titan
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L28_1.present = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "map.titans_arena_map"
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
  local L1_2, L2_2
  L1_2 = A0_2._btns_notification
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L1_2(L2_2)
end

L28_1.update_new = L31_1

function L31_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.titans_arena_road_progress_label
  if L1_2 then
    L1_2 = A0_2.titans_arena_road_progress_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.titans_arena_road_progress_label = nil
  end
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.titans_arena_attack_label
  if L1_2 then
    L1_2 = A0_2.titans_arena_attack_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.souls_road_panel
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.Gui
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.destroyWidget
    L3_2 = A0_2.souls_road_panel
    L3_2 = L3_2._root
    L1_2(L2_2, L3_2)
    L1_2 = A0_2.souls_road_panel
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.souls_road_panel = nil
  end
  L1_2 = A0_2._counter
  if L1_2 then
    A0_2._counter = nil
  end
  L1_2 = A0_2._road_progress_visual
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.resources
    L1_2 = L1_2.titans_arena_road_progress
    L2_2 = L1_2
    L1_2 = L1_2.remove_visual
    L3_2 = A0_2._road_progress_visual
    L1_2(L2_2, L3_2)
    A0_2._road_progress_visual = nil
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = L28_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L28_1.discard = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.souls_road_panel
  if L2_2 then
    L2_2 = A0_2.souls_road_panel
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.time
  L2_2 = L2_2 + A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if 1 < L2_2 then
    L2_2 = A0_2.time
    L2_2 = L2_2 - 1
    A0_2.time = L2_2
    L2_2 = A0_2._btns_notification
    L3_2 = L2_2
    L2_2 = L2_2.on_update
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_timer_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_season_action
    L4_2 = 1
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.map
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L28_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_fight_btn
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.name
    if L7_2 == "titan_accepted" then
      L7_2 = A0_2.map
      if L7_2 then
        L7_2 = A0_2.map
        L8_2 = L7_2
        L7_2 = L7_2.reload_command
        L7_2(L8_2)
        break
      end
    end
  end
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_league_panel
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_attack_in_time
    L2_2(L3_2)
    L2_2 = A0_2.souls_road_panel
    if L2_2 then
      L2_2 = A0_2.souls_road_panel
      L3_2 = L2_2
      L2_2 = L2_2.setup
      L2_2(L3_2)
    end
  end
end

L28_1.process_events = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.titans_arena_attack_label
  if L1_2 then
    L1_2 = A0_2.titans_arena_attack_label
    L1_2 = L1_2._counter
    if L1_2 then
      L1_2 = A0_2.titans_arena_attack_label
      L1_2 = L1_2._counter
      L1_2 = L1_2.value
      if L1_2 then
        goto lbl_14
      end
    end
    L1_2 = 0
    ::lbl_14::
    L2_2 = A0_2.titans_arena_attack_label
    L3_2 = L2_2
    L2_2 = L2_2.update_value
    L2_2(L3_2)
    L2_2 = A0_2.titans_arena_attack_label
    L2_2 = L2_2._counter
    if L2_2 then
      L2_2 = A0_2.titans_arena_attack_label
      L2_2 = L2_2._counter
      L2_2 = L2_2.value
      if L2_2 then
        goto lbl_27
      end
    end
    L2_2 = 0
    ::lbl_27::
    if L1_2 ~= L2_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_fight_btn
      L3_2(L4_2)
    end
  end
end

L28_1.update_attack_in_time = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_titans_arena_attack
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "do_fight"
  L3_2 = L3_2(L4_2, L5_2)
  if L2_2 < 1 then
    L4_2 = L16_1.colors
    L4_2 = L4_2.insufficient
    if L4_2 then
      goto lbl_19
    end
  end
  L4_2 = ""
  ::lbl_19::
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["titans_arena.do_fight"]
  L9_2 = L4_2
  L10_2 = 1
  L11_2 = "#ffffff"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2.amount = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
end

L28_1.update_fight_btn = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L9_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L28_1.on_titans_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L28_1.on_titans_items_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "TitansHomeScene"
  L1_2(L2_2, L3_2)
end

L28_1.on_back_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1
  L2_2 = L1_2
  L1_2 = L1_2.present
  L3_2 = "TitansHomeScene"
  L1_2(L2_2, L3_2)
end

L28_1.on_close_MouseButtonClick = L31_1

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
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.on_resize
    L1_2(L2_2)
  end
end

L28_1.on_screen_resize = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = L2_1.instance
  L4_2 = pairs
  L5_2 = L3_2.model
  L5_2 = L5_2.titans
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L2_2 = true
    break
  end
  if L2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.do_fight
    L4_2(L5_2)
  else
    L4_2 = L27_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["action.titans_arena.title"]
    L5_2.caption = L6_2
    L6_2 = TRSTR
    L6_2 = L6_2["titans_arena.lock.text"]
    L5_2.text = L6_2
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["titans_arena.lock.button_text"]
    L6_2.text = L7_2
    
    function L7_2()
      local L0_3, L1_3, L2_3
      L0_3 = require
      L1_3 = "window.choose_pass.choose_titans_arena_pass_modal"
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3
      L1_3 = L1_3()
      L2_3 = L1_3
      L1_3 = L1_3.show
      L1_3(L2_3)
    end
    
    L6_2.on = L7_2
    L5_2.ok = L6_2
    L6_2 = {}
    L6_2.red = true
    L5_2.cancel = L6_2
    L4_2(L5_2)
  end
end

L28_1.on_do_fight_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L3_2 = L2_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_titans_arena_attack
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 < 1 then
    L4_2 = L6_1.add_titans_arena_attack
    L4_2()
    return
  end
  L4_2 = L10_1
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L5_2 = A0_2.root_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L4_2.accepted
    if not L0_3 then
      return
    end
    L0_3 = L4_2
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
    L4_3.type = "titans_arena"
    L3_3, L4_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if not L1_3 then
      L1_3 = log
      L1_3 = L1_3.error
      L2_3 = "failed set titans_arena units"
      L1_3(L2_3)
    end
    L1_3 = L21_1.send_gameplay_event
    if L1_3 then
      L1_3 = L21_1.send_gameplay_event
      L2_3 = "start"
      L1_3(L2_3)
    end
    L1_3 = L14_1
    L2_3 = L1_3
    L1_3 = L1_3.present
    L3_3 = "TitansArenaBattleScene"
    L4_3 = {}
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
end

L28_1.do_fight = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L6_1.add_titans_arena_attack
  L2_2()
end

L28_1.on_add_attack_button_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L6_1.add_titans_arena_attack
  L2_2()
end

L28_1.on_attacks_panel_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_season_units
  L1_2 = L1_2(L2_2)
  L2_2 = 0.24
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "season_action_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L3_2.object = L4_2
  L5_2 = Sandbox
  L5_2 = L5_2.ContainerMask
  L5_2 = L5_2()
  L6_2 = Sandbox
  L6_2 = L6_2.MaskMode
  L6_2 = L6_2.MASK_MODE_ALPHA
  L5_2.Mode = L6_2
  L6_2 = images
  L6_2 = L6_2.campaign_bp
  L6_2 = L6_2.mask
  L5_2.Image = L6_2
  L6_2 = {}
  L7_2 = 0
  L8_2 = 0
  L9_2 = L3_2.width
  L10_2 = L3_2.height
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L5_2.Rect = L6_2
  L6_2 = Sandbox
  L6_2 = L6_2.ImageBox
  L6_2 = L6_2()
  L7_2 = images
  L7_2 = L7_2.campaign_bp
  L7_2 = L7_2.frame
  L8_2 = L7_2.Texture
  L6_2.Texture = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.SetTextureRect
  L10_2 = 0
  L11_2 = 0
  L12_2 = L7_2.Width
  L13_2 = L7_2.Height
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L9_2 = L6_2
  L8_2 = L6_2.SetSize
  L10_2 = L3_2.width
  L11_2 = L3_2.height
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L0_1.new
  L9_2 = {}
  L10_2 = Sandbox
  L10_2 = L10_2.SpriteBox
  L10_2 = L10_2()
  L9_2.Image = L6_2
  L11_2 = {}
  L12_2 = 0
  L13_2 = 0
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.Pos = L11_2
  L11_2 = {}
  L12_2 = L3_2.width
  L13_2 = L3_2.height
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L9_2.Size = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L9_2 = Sandbox
  L9_2 = L9_2.Container
  L9_2 = L9_2()
  L10_2 = 0
  L11_2 = ipairs
  L12_2 = L1_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_1
    L17_2 = L16_2
    L16_2 = L16_2.get_unit_icon
    L18_2 = L15_2
    L19_2 = nil
    L20_2 = nil
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = L16_1.get_avatar_icon
    L18_2 = L16_2
    L17_2 = L17_2(L18_2)
    L19_2 = L9_2
    L18_2 = L9_2.AddObject
    L20_2 = L0_1.new
    L21_2 = {}
    L22_2 = Sandbox
    L22_2 = L22_2.Sprite
    L22_2 = L22_2()
    L21_2.Image = L17_2
    L23_2 = {}
    L24_2 = L10_2
    L25_2 = -30
    L23_2[1] = L24_2
    L23_2[2] = L25_2
    L21_2.Pos = L23_2
    L21_2[1] = L22_2
    L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L20_2(L21_2)
    L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
    L10_2 = L10_2 + 200
  end
  L11_2 = L15_1
  L12_2 = L11_2
  L11_2 = L11_2.get_unit_icon
  L13_2 = L1_2[1]
  L14_2 = nil
  L15_2 = nil
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = L16_1.get_avatar_icon
  L13_2 = L11_2
  L12_2 = L12_2(L13_2)
  L14_2 = L9_2
  L13_2 = L9_2.AddObject
  L15_2 = L0_1.new
  L16_2 = {}
  L17_2 = Sandbox
  L17_2 = L17_2.Sprite
  L17_2 = L17_2()
  L16_2.Image = L12_2
  L18_2 = {}
  L19_2 = L10_2
  L20_2 = -30
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L16_2.Pos = L18_2
  L16_2[1] = L17_2
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L15_2(L16_2)
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L14_2 = L9_2
  L13_2 = L9_2.GetTransformModificator
  L13_2 = L13_2(L14_2)
  L13_2.Scale = L2_2
  L14_2 = L5_2
  L13_2 = L5_2.AddObject
  L15_2 = L9_2
  L13_2(L14_2, L15_2)
  L14_2 = L4_2
  L13_2 = L4_2.AddObject
  L15_2 = L5_2
  L13_2(L14_2, L15_2)
  L14_2 = L4_2
  L13_2 = L4_2.AddObject
  L15_2 = L8_2
  L13_2(L14_2, L15_2)
  L13_2 = {}
  L14_2 = L30_1
  L13_2.timer = L14_2
  L14_2 = 200 * L2_2
  L13_2.step = L14_2
  L15_2 = L9_2
  L14_2 = L9_2.GetTransformModificator
  L14_2 = L14_2(L15_2)
  L13_2.tr = L14_2
  L14_2 = L10_2 * L2_2
  L13_2.width = L14_2
  A0_2._season_action_anim = L13_2
end

L28_1.fill_season_action = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = L2_1.instance
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass_root"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L24_1.titans_arena
  L5_2 = L3_2
  L4_2 = L3_2.get
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.findWidget
  L7_2 = "image"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findSkinWidget
  L8_2 = "icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L25_1.split
  L8_2 = ","
  L9_2 = L4_2.icon
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetDelayedImage
  L10_2 = "gamedata/art/"
  L11_2 = L7_2[1]
  L10_2 = L10_2 .. L11_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.image = L8_2
  L9_2 = L2_2
  L8_2 = L2_2.findWidget
  L10_2 = "progress_icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/titans_arena/road_progress.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.image = L9_2
  L10_2 = L2_2
  L9_2 = L2_2.findWidget
  L11_2 = "progress"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L1_2.resources
  L10_2 = L10_2.titans_arena_road_progress
  L11_2 = L10_2
  L10_2 = L10_2.get_current
  L10_2 = L10_2(L11_2)
  L11_2 = L1_2.titans_arena
  L12_2 = L11_2
  L11_2 = L11_2.get_trophy_progress_data
  L13_2 = L10_2
  L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2)
  L9_2.progressRange = L11_2
  L9_2.progressPosition = L12_2
  if 0 < L14_2 then
    L15_2 = math
    L15_2 = L15_2.max
    L16_2 = 1
    L17_2 = L12_2
    L15_2 = L15_2(L16_2, L17_2)
    L9_2.progressPosition = L15_2
  end
  L16_2 = L9_2
  L15_2 = L9_2.findWidget
  L17_2 = "progress_lable"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L12_2 + L14_2
  L17_2 = L11_2 + L14_2
  L18_2 = L16_2
  L19_2 = "/"
  L20_2 = L17_2
  L18_2 = L18_2 .. L19_2 .. L20_2
  L15_2.caption = L18_2
  L19_2 = L2_2
  L18_2 = L2_2.findWidget
  L20_2 = "notification"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = L1_2.model
  L19_2 = L19_2.titans_arena
  L20_2 = L19_2
  L19_2 = L19_2.endless_bank_ready
  L22_2 = L1_2
  L21_2 = L1_2.server_time
  L21_2, L22_2, L23_2 = L21_2(L22_2)
  L19_2, L20_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
  if L19_2 then
    L21_2 = L13_2 + L20_2
    L13_2 = L21_2 or L13_2
    if not L21_2 then
    end
  end
  L22_2 = L18_2
  L21_2 = L18_2.findWidget
  L23_2 = "counter"
  L21_2 = L21_2(L22_2, L23_2)
  L21_2.caption = L13_2
  L21_2 = 0 < L13_2
  L18_2.visible = L21_2
end

L28_1.fill_pass_icon = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_road_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_pass_root_MouseButtonClick = L31_1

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
  L3_2 = "window.titans_arena.trophy_road_modal"
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L28_1.show_road_window = L31_1

function L31_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass_icon
  L1_2(L2_2)
end

L28_1.check_trophy_road_reward = L31_1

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

L28_1.on_season_action_root_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.check_active
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = require
  L4_2 = "window.titans_arena.season_packs"
  L3_2 = L3_2(L4_2)
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L28_1.show_pack_window = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L2_1.instance
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "league_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.titans_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league
  L4_2 = L4_2(L5_2)
  L5_2 = "league_"
  L6_2 = L4_2
  L5_2 = L5_2 .. L6_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/titans_arena/leagues/"
  L9_2 = L5_2
  L10_2 = "_mini.nxi"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "league_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L6_2
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "league_name"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = TRSTR
  L9_2 = "challenge.league."
  L10_2 = L4_2
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L7_2.caption = L8_2
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "rating_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2._counter
  if not L8_2 then
    L8_2 = L26_1
    L9_2 = {}
    L11_2 = L7_2
    L10_2 = L7_2.findWidget
    L12_2 = "rating_lb"
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.object = L10_2
    L9_2.value = 0
    L9_2.window = A0_2
    L10_2 = L25_1.int_to_string
    L9_2.format = L10_2
    L8_2 = L8_2(L9_2)
    A0_2._counter = L8_2
  end
  if A1_2 then
    L8_2 = A1_2.prev_rating
    if L8_2 then
      L8_2 = A1_2.rating
      if L8_2 then
        L8_2 = A1_2.prev_rating
        L9_2 = A1_2.rating
        if L8_2 ~= L9_2 then
          L8_2 = L12_1.animate_widget
          L9_2 = L7_2
          L8_2(L9_2)
          L8_2 = math
          L8_2 = L8_2.abs
          L9_2 = A1_2.rating
          L10_2 = A1_2.prev_rating
          L9_2 = L9_2 - L10_2
          L8_2 = L8_2(L9_2)
          L8_2 = L8_2 * 0.3
          if L8_2 < 1 then
            L8_2 = 1
          end
          L9_2 = A0_2._counter
          L10_2 = L9_2
          L9_2 = L9_2.set_target
          L11_2 = A1_2.prev_rating
          L9_2(L10_2, L11_2)
          L9_2 = A0_2._counter
          L10_2 = L9_2
          L9_2 = L9_2.force
          L9_2(L10_2)
          L9_2 = A0_2._counter
          L9_2.default_step = L8_2
          L9_2 = A0_2._counter
          L10_2 = L9_2
          L9_2 = L9_2.set_target
          L11_2 = A1_2.rating
          L9_2(L10_2, L11_2)
      end
    end
  end
  else
    L8_2 = L2_2.model
    L8_2 = L8_2.titans_arena
    L9_2 = L8_2
    L8_2 = L8_2.get_current_rating
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2._counter
    L10_2 = L9_2
    L9_2 = L9_2.set_target
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2._counter
    L10_2 = L9_2
    L9_2 = L9_2.force
    L9_2(L10_2)
  end
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "leagues_info"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "notification"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L2_2.titans_arena
  L11_2 = L10_2
  L10_2 = L10_2.has_league_reward
  L10_2 = L10_2(L11_2)
  L9_2.visible = L10_2
end

L28_1.update_league_panel = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_leagues_modal
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L28_1.on_leagues_info_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_leagues_modal
  L3_2 = nil
  L1_2(L2_2, L3_2)
end

L28_1.on_league_panel_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L17_1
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
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_league_panel
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L28_1.show_leagues_modal = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L19_1
  L3_2 = A0_2.season_id
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L28_1.on_rating_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  L5_2 = "titans_arena"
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
  L7_2 = L20_1.timediff_tostring
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
end

L28_1.update_timer_panel = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["eq_arena.timer_popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_timer_panel_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L2_2 = L18_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L28_1.on_rules_MouseButtonClick = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.season_id
  if L2_2 then
    L2_2 = A0_2.season_def
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_9::
  L2_2 = L2_1.instance
  L3_2 = L2_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.season_is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.season_id
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = true
    return L3_2
  end
  if A1_2 then
    L3_2 = A0_2.notification_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = A1_2
    L6_2 = TRSTR
    L6_2 = L6_2["guild_chest.finished"]
    L3_2(L4_2, L5_2, L6_2)
  end
end

L28_1.check_active = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.souls_road_panel
  if L2_2 then
    L2_2 = A0_2.souls_road_panel
    L3_2 = L2_2
    L2_2 = L2_2.on_reward_panel_click
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L28_1.on_souls_road_panel_MouseButtonClick = L31_1

function L31_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.souls_road_panel
  if L1_2 then
    L1_2 = L3_1.reset_cooldown
    L2_2 = {}
    L2_2.type = "souls_reset"
    L2_2.category = "titans_arena"
    L1_2 = L1_2(L2_2)
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.execute
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
end

L28_1.do_update_souls_road = L31_1

function L31_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L2_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.titans_arena
  L6_2 = L4_2
  L5_2 = L4_2.is_souls_reward_available
  L7_2 = A2_2.def
  L7_2 = L7_2.id
  L9_2 = L3_2
  L8_2 = L3_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if not L5_2 then
    return
  end
  L7_2 = L3_1.titans_arena_take_reward
  L8_2 = {}
  L8_2.type = "soul"
  L9_2 = A2_2.def
  L9_2 = L9_2.id
  L8_2.reward_id = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L3_2
  L8_2 = L3_2.execute_drop
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = {}
    L10_2 = "titans_arena_daily"
    L11_2 = A2_2.def
    L11_2 = L11_2.id
    L9_2.k1 = L11_2
    L9_2[1] = L10_2
    L10_2 = L16_1.stat_rewards
    L11_2 = L7_2.rewards
    L12_2 = L9_2
    L13_2 = {}
    L13_2.mechanics = "titans_arena_daily"
    L10_2(L11_2, L12_2, L13_2)
    L11_2 = A0_2
    L10_2 = A0_2.start_thread
    
    function L12_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
      L0_3 = nil
      L1_3 = L7_2.drop_titan_fragment_rnd
      if L1_3 then
        L0_3 = true
        L1_3 = {}
        L1_3.scale = 0.3
        L2_3 = L3_2.model
        L2_3 = L2_3.user
        L3_3 = L2_3
        L2_3 = L2_3.get_chest_level
        L4_3 = L3_2
        L2_3 = L2_3(L3_3, L4_3)
        L1_3.league = L2_3
        L1_3.type = "titans_advanced"
        L2_3 = require
        L3_3 = "window.titans.chest_opening_modal"
        L2_3 = L2_3(L3_3)
        L3_3 = L2_3
        L4_3 = L1_3
        L5_3 = {}
        L6_3 = L7_2.drop_titan_fragment_rnd
        L5_3[1] = L6_3
        L6_3 = L8_2
        L3_3 = L3_3(L4_3, L5_3, L6_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
      end
      L1_3 = ipairs
      L2_3 = L7_2.chests
      L1_3, L2_3, L3_3 = L1_3(L2_3)
      for L4_3, L5_3 in L1_3, L2_3, L3_3 do
        L0_3 = true
        L6_3 = L5_3.rewards
        L7_3 = L8_2
        L8_3 = L7_3
        L7_3 = L7_3.extract
        L9_3 = L6_3
        L7_3 = L7_3(L8_3, L9_3)
        L8_3 = {}
        L9_3 = A1_2.absolutePosition
        L9_3 = L9_3.left
        L10_3 = A1_2.width
        L10_3 = L10_3 / 2
        L9_3 = L9_3 + L10_3
        L10_3 = A1_2.absolutePosition
        L10_3 = L10_3.top
        L11_3 = A1_2.height
        L11_3 = L11_3 / 2
        L10_3 = L10_3 + L11_3
        L8_3[1] = L9_3
        L8_3[2] = L10_3
        L9_3 = L23_1
        L10_3 = {}
        L11_3 = L5_3.type
        L10_3.type = L11_3
        L11_3 = L5_3.level
        L10_3.league = L11_3
        L10_3.chest_pos = L8_3
        L10_3.scale = 0.3
        L11_3 = {}
        L12_3 = L6_3
        L11_3[1] = L12_3
        L12_3 = L7_3
        L9_3 = L9_3(L10_3, L11_3, L12_3)
        L11_3 = L9_3
        L10_3 = L9_3.show
        L10_3(L11_3)
        L11_3 = L9_3
        L10_3 = L9_3.wait_close
        L10_3(L11_3)
      end
      if not L0_3 then
        L1_3 = L8_1.drop_rewards_widget
        L2_3 = A1_2
        L3_3 = L8_2
        L1_3(L2_3, L3_3)
      end
      L1_3 = A0_2.souls_road_panel
      L2_3 = L1_3
      L1_3 = L1_3.update_content
      L1_3(L2_3)
    end
    
    L10_2(L11_2, L12_2)
  end
end

L28_1.take_soul_road_reward = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.added_souls
  L3_2 = A0_2.souls_road_panel
  if not L3_2 then
    return
  end
  L3_2 = A0_2.souls_road_panel
  L4_2 = L3_2
  L3_2 = L3_2.is_full
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    return
  end
  L3_2 = A0_2.souls_road_panel
  L4_2 = L3_2
  L3_2 = L3_2.lock_souls
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.souls_road_panel
  L4_2 = L3_2
  L3_2 = L3_2.update_content
  L3_2(L4_2)
  L3_2 = 1
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2.dead_enemy_positions
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.new
    L11_2 = {}
    L12_2 = Sandbox
    L12_2 = L12_2.Sprite
    L12_2 = L12_2()
    L13_2 = images
    L13_2 = L13_2.icons
    L13_2 = L13_2.titan_soul
    L11_2.Image = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L11_2 = L13_1.play
    L12_2 = {}
    L12_2.modal = A0_2
    L12_2.object = L10_2
    L12_2.highligt_show = true
    L12_2.delay = L4_2
    L12_2.start_scale = 1
    L13_2 = {}
    L14_2 = 100
    L15_2 = -100
    L13_2[1] = L14_2
    L13_2[2] = L15_2
    L12_2.delta = L13_2
    L12_2.start_pos = L9_2
    L13_2 = A0_2.soul_icon
    L12_2.to_icon = L13_2
    L12_2.time = L3_2
    L12_2.hide_time = 0.05
    
    function L13_2()
      local L0_3, L1_3
      L0_3 = A0_2.souls_road_panel
      L1_3 = L0_3
      L0_3 = L0_3.unlock_souls
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = A0_2.souls_road_panel
        L1_3 = L0_3
        L0_3 = L0_3.update_content
        L0_3(L1_3)
        L0_3 = A0_2.souls_road_panel
        L1_3 = L0_3
        L0_3 = L0_3.show_progress_anim
        L0_3(L1_3)
      end
    end
    
    L12_2.on_end = L13_2
    L11_2(L12_2)
    L3_2 = L3_2 + 0.2
  end
end

L28_1.show_drop_souls = L31_1

function L31_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.notification_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["titans_arena.souls_popup"]
  L2_2(L3_2, L4_2, L5_2)
end

L28_1.on_soul_icon_MouseButtonClick = L31_1
return L28_1
