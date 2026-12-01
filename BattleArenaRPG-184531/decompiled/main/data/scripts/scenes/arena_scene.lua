local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1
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
L4_1 = "ui.scene_manager"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.heroes_info.heroes_info_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.replays_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.pvp_arena.hero_choose_pvp_arena_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.shop.shop_currency_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.pvp_arena.chest_info_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.pvp_arena.pvp_arena_chest_opening_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "window.pvp_arena.arena_details_modal"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "window.inventory.modal"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.quests.quests_modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.chest.coins_chests_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "window.pvp_arena.recommended_squads_modal"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "utils.animation"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "platform.social"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "ui.anim.icon"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "ui.anim.money_get"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "ui.anim.chest"
L28_1 = L28_1(L29_1)
L29_1 = L0_1.class
L30_1 = L2_1
L29_1 = L29_1(L30_1)
L29_1.name = "ArenaScene"
L29_1.one_on_stack = true
L29_1.is_static_scene = true
L30_1 = nil
L31_1 = 0.33
L32_1 = 0.3
L33_1 = 250
L34_1 = 1000
L35_1 = {}
L36_1 = L6_1.pvp_arena_souls_chest_type
L35_1[L36_1] = "arena_open_souls_chest"
L35_1.arena_gold = "arena_open_gold_chest"
L35_1.arena_heroes = "arena_open_heroes_chest"
L35_1.arena_royal = "arena_open_royal_chest"

function L36_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.timediff_tostring
  L2_2 = A0_2
  L3_2 = true
  return L1_2(L2_2, L3_2)
end

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L29_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.name = "ui/arena/scene.layout"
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
  L7_2 = {}
  L7_2.container = "_Main"
  L7_2.layout = "ui/trophy_road/trophy_road_scene.layout"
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
  L4_2 = L29_1
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L2_2.is_empty = true
  A0_2.scene_state = L2_2
  L2_2 = L30_1
  if L2_2 == nil then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.get_user_profile_data
    L4_2 = "skip_automode_message"
    L2_2 = L2_2(L3_2, L4_2)
    L30_1 = L2_2
  end
  L2_2 = {}
  A0_2.champion_privileges = L2_2
end

L29_1._init = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2.souls_chest = nil
  L2_2 = L29_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L8_1.create_notification_helper
  L3_2 = A0_2.gui
  L4_2 = {}
  L5_2 = "heroes"
  L6_2 = "items"
  L7_2 = "chat"
  L8_2 = "quests"
  L9_2 = "rating"
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._btns_notification = L2_2
  A0_2.time = 0
  A0_2.icon_name = nil
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2.league = L2_2
  L2_2 = A0_2.league
  if L2_2 ~= 0 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "traning_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  A0_2.privileges_popup = nil
  L2_2 = L7_1
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.arena_coins_label = L2_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "shop"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.changeWidgetSkin
  L5_2 = A0_2.league
  if L5_2 == 0 then
    L5_2 = "nx_common_gray_button"
    if L5_2 then
      goto lbl_64
    end
  end
  L5_2 = "nx_common_green_button"
  ::lbl_64::
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "shop"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.load_map
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_gui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_new
  L3_2(L4_2)
  L3_2 = A0_2.scene_state
  L3_2 = L3_2.is_empty
  if L3_2 then
    L3_2 = ui_event_sound
    L4_2 = "tap_arena"
    L3_2(L4_2)
  end
  L3_2 = A0_2.map
  L4_2 = L3_2
  L3_2 = L3_2.get_info_position
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "info"
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 then
    L4_2.position = L3_2
    L4_2.visible = true
  else
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.prepare_chests
  L5_2(L6_2)
  L5_2 = L26_1
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "soul_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root_thread
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.soul_icon = L5_2
  L5_2 = L9_1
  L6_2 = MyGUI
  L6_2 = L6_2.LayoutManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.loadLayout
  L8_2 = "ui/common/notification_popup.layout"
  L9_2 = ""
  L10_2 = A0_2.gui
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  A0_2.soul_chest_popup = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.fill_soul_chest_info
  L7_2 = A1_2 or L7_2
  if A1_2 then
    L7_2 = A1_2.pvp_arena_battle_end
  end
  L5_2(L6_2, L7_2)
  if A1_2 then
    L5_2 = A1_2.pvp_arena_battle_end
    if L5_2 then
      L5_2 = A1_2.pvp_arena_battle_end
      L5_2 = L5_2.prev_rating
      if L5_2 then
        L5_2 = A0_2.map
        L6_2 = L5_2
        L5_2 = L5_2.animate_rating
        L7_2 = A1_2.pvp_arena_battle_end
        L7_2 = L7_2.prev_rating
        L5_2(L6_2, L7_2)
      end
      L5_2 = A1_2.pvp_arena_battle_end
      L5_2 = L5_2.chest
      if L5_2 then
        L5_2 = A1_2.pvp_arena_battle_end
        L5_2 = L5_2.chest
        L7_2 = A0_2
        L6_2 = A0_2.show_appearance
        L8_2 = A0_2.chests
        L9_2 = L5_2.idx
        L8_2 = L8_2[L9_2]
        L9_2 = L5_2.pos
        L6_2(L7_2, L8_2, L9_2)
      end
      L5_2 = A1_2.pvp_arena_battle_end
      L5_2 = L5_2.stars
      if L5_2 then
        L5_2 = A1_2.pvp_arena_battle_end
        L5_2 = L5_2.stars
        if L5_2 == 3 then
          L5_2 = L8_1.mark_positive_review_case
          L6_2 = "arena_battle_win_max_stars"
          L5_2(L6_2)
        end
      end
    end
  end
  if A1_2 then
    L5_2 = A1_2.battle_type
    if L5_2 then
      L5_2 = A1_2.show_improve_hero_id
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.get_battle_type
        L7_2 = A1_2.battle_type
        L5_2 = L5_2(L6_2, L7_2)
        if L5_2 then
          L6_2 = L4_1.instance
          L6_2 = L6_2.model
          L6_2 = L6_2.squad
          L6_2 = L6_2[L5_2]
          L7_2 = L6_2
          L6_2 = L6_2.dump
          L6_2 = L6_2(L7_2)
          L7_2 = require
          L8_2 = "window.hero_info.hero_improve_modal"
          L7_2 = L7_2(L8_2)
          L8_2 = {}
          L9_2 = A1_2.show_improve_hero_id
          L8_2.hero_id = L9_2
          L8_2.heroes = L6_2
          L7_2 = L7_2(L8_2)
          L9_2 = L7_2
          L8_2 = L7_2.show
          L8_2(L9_2)
        end
      end
    end
  end
  L5_2 = A0_2.league
  if 0 < L5_2 then
    L5_2 = A0_2.gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "rating_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L6_2 = L23_1.setup_rating_panel
    L7_2 = {}
    L8_2 = L4_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.pvp_arena
    L8_2 = L8_2.rating
    L7_2.rating = L8_2
    L8_2 = L4_1.instance
    L8_2 = L8_2.average_rating
    if not L8_2 then
      L8_2 = L4_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.user
      L8_2 = L8_2.pvp_arena
      L8_2 = L8_2.rating
    end
    L7_2.avg_rating = L8_2
    L8_2 = A0_2.gui
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "rating_panel"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.panel = L8_2
    L7_2.short = true
    L6_2(L7_2)
  else
    L5_2 = A0_2.gui
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "rating_panel"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L5_2 = L4_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.force_checker
  L7_2 = "pvp_arena_league_change"
  L5_2(L6_2, L7_2)
  if A1_2 then
    L5_2 = A1_2.video_ad_arena_chest_reward
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.process_video_ad_reward
      L7_2 = A1_2.video_ad_arena_chest_reward
      L5_2(L6_2, L7_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_trophy_road_panel
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_arena_schield
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.process_privileges_chest
  L5_2(L6_2)
  L5_2 = L4_1.instance
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.save_current_scene
  L7_2 = A0_2.name
  L5_2(L6_2, L7_2)
end

L29_1.present = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "chests_pace"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  A0_2.chests = L2_2
  L2_2 = 1
  L3_2 = L6_1.pvp_arena_chest_slots
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L7_2 = L32_1
    L6_2.scale = L7_2
    L6_2.idx = L5_2
    L7_2 = L4_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.pvp_arena_chests
    L7_2 = L7_2[L5_2]
    L6_2.model = L7_2
    L7_2 = L6_1.pvp_arena_chest_state
    L7_2 = L7_2.empty
    L6_2.state = L7_2
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "chest_container"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.layout = L7_2
    L7_2 = L28_1
    L7_2 = L7_2()
    L6_2.object = L7_2
    L7_2 = L6_2.layout
    L8_2 = L7_2
    L7_2 = L7_2.eventMouseButtonClick
    
    function L9_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_click
      L2_3 = L6_2
      L0_3(L1_3, L2_3)
    end
    
    L7_2(L8_2, L9_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.chests
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.realign_chests
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_chests
  L2_2(L3_2)
end

L29_1.prepare_chests = L37_1

function L37_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 == "pvp_arena" then
    L2_2 = "pvp_arena"
    return L2_2
  elseif A1_2 == "pvp_duel" then
    L2_2 = "duel"
    return L2_2
  end
  L2_2 = log
  L2_2 = L2_2.error
  L3_2 = "["
  L4_2 = A0_2.name
  L5_2 = "] unknow battle_type: "
  L6_2 = A1_2
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L2_2(L3_2)
  L2_2 = nil
  return L2_2
end

L29_1.get_battle_type = L37_1

function L37_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.execute
  L4_2 = L5_1.enable_pvp_arena_chests_automod
  L5_2 = {}
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L7_2 = L6_2
  L6_2 = L6_2.is_automode
  L6_2 = L6_2(L7_2)
  L6_2 = not L6_2
  L5_2.enable = L6_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = L1_2
  L2_2 = L1_2.set_user_profile_data
  L4_2 = "skip_automode_message"
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "automode"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "selector"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.is_automode
  L4_2 = L4_2(L5_2)
  L3_2.visible = L4_2
end

L29_1.on_automode_MouseButtonClick = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "map.arena_map"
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
  L3_2 = A0_2.league
  L1_2(L2_2, L3_2)
  L1_2 = L11_1.setup_mouse_handling
  L2_2 = A0_2.gui
  L3_2 = A0_2.map
  L1_2(L2_2, L3_2)
end

L29_1.load_map = L37_1

function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.layout
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.object
    if L2_2 then
      L2_2 = L1_2.object
      L3_2 = L2_2
      L2_2 = L2_2.GetTransformModificator
      L2_2 = L2_2(L3_2)
      L3_2 = {}
      L4_2 = L1_2.width
      L4_2 = L4_2 / 2
      L5_2 = L1_2.height
      L3_2[1] = L4_2
      L3_2[2] = L5_2
      L2_2.Translate = L3_2
      L4_2 = A0_2.scale
      L2_2.Scale = L4_2
    end
  end
end

function L38_1(A0_2)
  local L1_2
  L1_2 = A0_2.chests
  if not L1_2 then
    return
  end
end

L29_1.realign_chests = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = L18_1.send_stat
  L7_2 = A2_2
  L8_2 = "arena_chest"
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.animate_open
  L8_2 = A1_2.object
  L9_2 = A4_2
  L10_2 = A2_2.rewards
  L11_2 = A5_2
  L12_2 = A3_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = A1_2.object
  L7_2 = L6_2
  L6_2 = L6_2.destroy
  L6_2(L7_2)
end

L29_1.do_visual_chest_open = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = A1_2.model
    L2_3 = L0_3
    L1_3 = L0_3.get_def
    L1_3 = L1_3(L2_3)
    L1_3 = L1_3.chest_type_name
    L2_3 = L0_3.level
    L3_3 = L5_1.open_pvp_arena_chest
    L4_3 = {}
    L5_3 = A1_2.idx
    L4_3.chest_id = L5_3
    L5_3 = A2_2
    L4_3.force = L5_3
    L4_3.video_ad = false
    L5_3 = A3_2
    L4_3.privileges = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = L4_1.instance
    L5_3 = L4_3
    L4_3 = L4_3.execute_drop
    L6_3 = L3_3
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.do_visual_chest_open
      L7_3 = A1_2
      L8_3 = L3_3
      L9_3 = L4_3
      L10_3 = L1_3
      L11_3 = L2_3
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      L5_3 = A2_2
      if not L5_3 then
        L5_3 = L8_1.check_notifications_enabled
        L5_3()
      end
      L5_3 = A0_2
      L6_3 = L5_3
      L5_3 = L5_3.fill_chests
      L5_3(L6_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L29_1.do_open_chest = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1.initiate_pvp_arena_chest
  L3_2 = {}
  L4_2 = A1_2.idx
  L3_2.chest_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.execute
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.fill_chests
    L4_2(L5_2)
    L4_2 = L3_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L5_2 = L4_2
    L4_2 = L4_2.chests_automod_available
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L30_1
      if L4_2 then
        L4_2 = false
        L30_1 = L4_2
        L4_2 = L10_1.show
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["pvp_arena_chests.automode"]
        L5_2.caption = L6_2
        L6_2 = TRSTR
        L6_2 = L6_2["pvp_arena_chests.automode_advice_text"]
        L5_2.text = L6_2
        L6_2 = {}
        L7_2 = TRSTR
        L7_2 = L7_2["pvp_arena_chests.on"]
        L6_2.text = L7_2
        
        function L7_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = L3_2
          L1_3 = L0_3
          L0_3 = L0_3.execute
          L2_3 = L5_1.enable_pvp_arena_chests_automod
          L3_3 = {}
          L3_3.enable = true
          L2_3, L3_3 = L2_3(L3_3)
          L0_3(L1_3, L2_3, L3_3)
          L0_3 = L3_2
          L1_3 = L0_3
          L0_3 = L0_3.set_user_profile_data
          L2_3 = "skip_automode_message"
          L3_3 = true
          L0_3(L1_3, L2_3, L3_3)
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.update_gui
          L0_3(L1_3)
        end
        
        L6_2.on = L7_2
        L5_2.ok = L6_2
        L6_2 = {}
        L6_2.red = true
        L7_2 = TRSTR
        L7_2 = L7_2.CANCEL
        L6_2.text = L7_2
        L5_2.cancel = L6_2
        L4_2(L5_2)
      end
    end
  end
end

L29_1.start_chest_opening = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_open_cost_at
  L4_2 = L4_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  if L2_2 > L3_2 then
    L4_2 = L8_1.need_more_gems
    L5_2 = {}
    L5_2.cost = L2_2
    L4_2(L5_2)
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.do_open_chest
  L6_2 = A1_2
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = true
  return L4_2
end

L29_1.force_open_chest = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.state
  if L2_2 then
    L2_2 = A1_2.state
    L3_2 = L6_1.pvp_arena_chest_state
    L3_2 = L3_2.empty
    if L2_2 ~= L3_2 then
      L2_2 = A1_2.not_clickable
      if not L2_2 then
        goto lbl_13
      end
    end
  end
  do return end
  ::lbl_13::
  L2_2 = A1_2.state
  L3_2 = L6_1.pvp_arena_chest_state
  L3_2 = L3_2.opened
  if L2_2 == L3_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.do_open_chest
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
    end
    
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = L17_1
  L3_2 = A1_2.idx
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    A0_2.process_chest_action = true
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if L0_3 then
      L0_3 = L2_2.action
      if L0_3 == "force_open_chest" then
        L0_3 = L2_2.by_privileges
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.do_open_chest
          L2_3 = A1_2
          L3_3 = false
          L4_3 = true
          L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      else
        L0_3 = L2_2.action
        if L0_3 == "force_open_chest" then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.force_open_chest
          L2_3 = A1_2
          L0_3(L1_3, L2_3)
        else
          L0_3 = L2_2.action
          if L0_3 == "start_open_chest" then
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.start_chest_opening
            L2_3 = A1_2
            L0_3(L1_3, L2_3)
          else
            L0_3 = L2_2.action
            if L0_3 == "do_open_chest" then
              L0_3 = A0_2
              L1_3 = L0_3
              L0_3 = L0_3.do_open_chest
              L2_3 = A1_2
              L0_3(L1_3, L2_3)
            end
          end
        end
      end
    end
    A0_2.process_chest_action = nil
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_modals_changed
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L29_1.on_chest_click = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.layout
  L3_2 = L2_2
  L2_2 = L2_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = A1_2.state
  L3_2 = L6_1.pvp_arena_chest_state
  L3_2 = L3_2.empty
  if L2_2 == L3_2 then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A1_2.model
    L4_2 = L3_2
    L3_2 = L3_2.is_locked
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/arena/empty_locked_chest.layout"
      L6_2 = ""
      L7_2 = A1_2.layout
      L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
      L3_2 = L3_2[1]
      L3_2.inheritsPick = false
      L5_2 = L3_2
      L4_2 = L3_2.findWidget
      L6_2 = "shadow_chest"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = application
      L5_2 = L5_2.resources
      L6_2 = L5_2
      L5_2 = L5_2.GetDelayedImage
      L7_2 = "gamedata/art/actions/shadow_chest.nxi"
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.image = L5_2
      L6_2 = L3_2
      L5_2 = L3_2.eventMouseButtonClick
      
      function L7_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = L4_1.instance
        L0_3 = L0_3.model
        L0_3 = L0_3.champion_privileges
        L1_3 = L0_3
        L0_3 = L0_3.get_min_bonus_level
        L2_3 = "arena_chest"
        L0_3 = L0_3(L1_3, L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_privileges_popup
        L3_3 = L3_2
        L4_3 = L0_1.format
        L5_3 = {}
        L6_3 = TRSTR
        L6_3 = L6_3["champion_privilege.arena_chest.no_privileges"]
        L5_3.level = L0_3
        L5_3[1] = L6_3
        L4_3 = L4_3(L5_3)
        L5_3 = true
        L1_3(L2_3, L3_3, L4_3, L5_3)
      end
      
      L5_2(L6_2, L7_2)
    else
      L3_2 = MyGUI
      L3_2 = L3_2.LayoutManager
      L3_2 = L3_2.getInstancePtr
      L3_2 = L3_2()
      L4_2 = L3_2
      L3_2 = L3_2.loadLayout
      L5_2 = "ui/arena/empty_chest.layout"
      L6_2 = ""
      L7_2 = A1_2.layout
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
    L3_2 = A1_2.object
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
  else
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.pvp_arena_chests
    L4_2 = L3_2
    L3_2 = L3_2.is_any_opening
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = nil
    L5_2 = A1_2.state
    L6_2 = L6_1.pvp_arena_chest_state
    L6_2 = L6_2.closed
    if L5_2 == L6_2 and L3_2 then
      L4_2 = "ui/arena/chest_button_closed.layout"
    else
      L5_2 = A1_2.state
      L6_2 = L6_1.pvp_arena_chest_state
      L6_2 = L6_2.closed
      if L5_2 == L6_2 then
        L4_2 = "ui/arena/chest_button_closed_active.layout"
      else
        L5_2 = A1_2.state
        L6_2 = L6_1.pvp_arena_chest_state
        L6_2 = L6_2.opening
        if L5_2 == L6_2 then
          L4_2 = "ui/arena/chest_button_opening.layout"
        else
          L5_2 = A1_2.state
          L6_2 = L6_1.pvp_arena_chest_state
          L6_2 = L6_2.opened
          if L5_2 == L6_2 then
            L4_2 = "ui/arena/chest_button_opened.layout"
          else
            L4_2 = "ui/arena/chest_button_closed.layout"
          end
        end
      end
    end
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = L4_2
    L8_2 = ""
    L9_2 = A1_2.layout
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    L5_2 = L5_2[1]
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_chest_click
      L2_3 = A1_2
      L0_3(L1_3, L2_3)
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.model
    L7_2 = L6_2
    L6_2 = L6_2.get_def
    L6_2 = L6_2(L7_2)
    L7_2 = A1_2.layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "scene"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A1_2.layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "chest_type"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A1_2.layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "chest_level"
    L9_2 = L9_2(L10_2, L11_2)
    if L6_2 then
      L10_2 = L6_2.chest_type_name
      if L10_2 then
        L10_2 = L6_2.chest_type_name
        if L10_2 ~= "" then
          L10_2 = A1_2.object
          L11_2 = L10_2
          L10_2 = L10_2.destroy
          L10_2(L11_2)
          L10_2 = A1_2.object
          L11_2 = L10_2
          L10_2 = L10_2.load
          L12_2 = {}
          L12_2.widget = L7_2
          L13_2 = L6_2.chest_type_name
          L12_2.type = L13_2
          L13_2 = A1_2.scale
          L12_2.scale = L13_2
          L12_2.shadow = true
          L10_2(L11_2, L12_2)
        end
      end
    end
    if L8_2 then
      L10_2 = TRSTR
      L11_2 = "chest."
      L12_2 = L6_2.chest_type_name
      L13_2 = ".name"
      L11_2 = L11_2 .. L12_2 .. L13_2
      L10_2 = L10_2[L11_2]
      L8_2.caption = L10_2
    end
    if L9_2 then
      L10_2 = TRSTR
      L10_2 = L10_2["hero_info.level"]
      L11_2 = " "
      L12_2 = A1_2.model
      L12_2 = L12_2.level
      L10_2 = L10_2 .. L11_2 .. L12_2
      L9_2.caption = L10_2
    end
    L10_2 = A1_2.state
    L11_2 = L6_1.pvp_arena_chest_state
    L11_2 = L11_2.closed
    if L10_2 == L11_2 then
      L10_2 = A1_2.object
      L11_2 = L10_2
      L10_2 = L10_2.play
      L12_2 = "static"
      L13_2 = true
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = A1_2.layout
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "time_val"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L1_1.timediff_tostring
      L12_2 = L6_2.time_to_open
      L13_2 = true
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.caption = L11_2
    else
      L10_2 = A1_2.state
      L11_2 = L6_1.pvp_arena_chest_state
      L11_2 = L11_2.opening
      if L10_2 == L11_2 then
        L10_2 = A1_2.object
        L11_2 = L10_2
        L10_2 = L10_2.play
        L12_2 = "static"
        L13_2 = true
        L10_2(L11_2, L12_2, L13_2)
        L11_2 = A0_2
        L10_2 = A0_2.fill_opening_chest
        L12_2 = A1_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = A1_2.state
        L11_2 = L6_1.pvp_arena_chest_state
        L11_2 = L11_2.opened
        if L10_2 == L11_2 then
          L10_2 = A1_2.object
          L11_2 = L10_2
          L10_2 = L10_2.play
          L12_2 = "chest_ready"
          L13_2 = true
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
  end
  L2_2 = L37_1
  L3_2 = A1_2
  L2_2(L3_2)
end

L29_1.fill_chest_layout = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = A0_2.chests
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L4_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.pvp_arena_chests
    L8_2 = L6_2.idx
    L7_2 = L7_2[L8_2]
    L6_2.model = L7_2
    L7_2 = L6_2.model
    L8_2 = L7_2
    L7_2 = L7_2.get_state
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.state = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.fill_chest_layout
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L29_1.fill_chests = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.layout
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = L4_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2 = L4_2(L5_2)
  end
  L5_2 = A1_2.model
  L6_2 = L5_2
  L5_2 = L5_2.get_state_with_time
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2.next_state_at
  if L6_2 then
    L6_2 = L5_2.next_state_at
    L6_2 = L6_2 - L4_2
    L7_2 = L36_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L9_2 = L3_2
    L8_2 = L3_2.findWidget
    L10_2 = "time"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.caption = L7_2
  end
end

L29_1.fill_opening_chest = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.shop_arena
  L4_2 = L2_2
  L3_2 = L2_2.need_refresh
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.league
    L3_2 = 0 < L3_2
  end
  return L3_2
end

L29_1.is_shop_updated = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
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
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "shop"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification"
    L1_2 = L1_2(L2_2, L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.is_shop_updated
    L2_2 = L2_2(L3_2)
    L1_2.visible = L2_2
  else
    L1_2 = A0_2._btns_notification
    L2_2 = L1_2
    L1_2 = L1_2.hide_all
    L1_2(L2_2)
    L1_2 = A0_2.gui
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "shop"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "notification"
    L1_2 = L1_2(L2_2, L3_2)
    L1_2.visible = false
  end
end

L29_1.update_new = L38_1

function L38_1(A0_2)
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
  L2_2 = L4_1.instance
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
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L4_2 = L3_2
  L3_2 = L3_2.is_automode
  L3_2 = L3_2(L4_2)
  L2_2.visible = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_eq_panel
  L2_2(L3_2)
end

L29_1.update_gui = L38_1

function L38_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = A0_2.scene_state
  L1_2.is_empty = false
  L1_2 = A0_2.souls_chest
  if L1_2 then
    L1_2 = A0_2.souls_chest
    L2_2 = L1_2
    L1_2 = L1_2.destroy
    L1_2(L2_2)
  end
  L1_2 = A0_2.arena_coins_label
  if L1_2 then
    L1_2 = A0_2.arena_coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.map
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  A0_2.chests = nil
  L1_2 = L29_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L29_1.discard = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L29_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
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
      L10_2 = L6_1.pvp_arena_chest_state
      L10_2 = L10_2.opening
      if L9_2 == L10_2 then
        L11_2 = A0_2
        L10_2 = A0_2.fill_opening_chest
        L12_2 = L8_2
        L13_2 = L2_2
        L10_2(L11_2, L12_2, L13_2)
      else
        L10_2 = L6_1.pvp_arena_chest_state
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
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "shop"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "notification"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.is_shop_updated
    L5_2 = L5_2(L6_2)
    L4_2.visible = L5_2
    L5_2 = A0_2
    L4_2 = A0_2.update_privileges_timer
    L4_2(L5_2)
    L4_2 = A0_2.eq_arena_timer
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_eq_panel
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.map
  if L4_2 then
    L4_2 = A0_2.map
    L5_2 = L4_2
    L4_2 = L4_2.update
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_trophy_road
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end

L29_1.update = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "soul_chest_cooldown"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.pvp_arena
  L3_2 = L3_2.first_soul_chest_in_row_genereted_at
  L3_2 = L3_2 - A1_2
  L4_2 = L36_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
  L5_2 = 0 < L3_2
  L2_2.visible = L5_2
  L5_2 = L2_2.visible
  L5_2 = not L5_2
  return L5_2
end

L29_1.update_cooldown = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.data
  L2_2 = L2_2.chest_idx
  if L2_2 then
    L2_2 = L0_1.ifind
    L3_2 = A0_2.chests
    
    function L4_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_3.idx
      L2_3 = A1_2.data
      L2_3 = L2_3.chest_idx
      L1_3 = L1_3 == L2_3
      return L1_3
    end
    
    L2_2, L3_2 = L2_2(L3_2, L4_2)
    if L3_2 then
      L4_2 = L3_2.state
      if L4_2 then
        L4_2 = L3_2.state
        L5_2 = L6_1.pvp_arena_chest_state
        L5_2 = L5_2.empty
        if L4_2 ~= L5_2 then
          goto lbl_25
        end
      end
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "invalid chest state for video_ad"
      L6_2 = L3_2.state
      L4_2(L5_2, L6_2)
      do return end
      ::lbl_25::
      L5_2 = A0_2
      L4_2 = A0_2.start_thread
      
      function L6_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.do_visual_chest_open
        L2_3 = L3_2
        L3_3 = A1_2.cmd
        L4_3 = A1_2.drop
        L5_3 = A1_2.chest_type
        L6_3 = A1_2.chest_level
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.fill_chests
        L0_3(L1_3)
      end
      
      L4_2(L5_2, L6_2)
    else
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "not found chest for video_ad"
      L4_2(L5_2)
    end
  else
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "not found chest_idx for video_ad"
    L2_2(L3_2)
  end
end

L29_1.process_video_ad_reward = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L29_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_new
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_trophy_road_panel
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_arena_schield
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_privileges_chest
  L2_2(L3_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_chests
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_gui
    L2_2(L3_2)
  end
  L2_2 = A1_2.average_rating_change
  if L2_2 then
    L2_2 = L23_1.setup_rating_panel
    L3_2 = {}
    L4_2 = L4_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.pvp_arena
    L4_2 = L4_2.rating
    L3_2.rating = L4_2
    L4_2 = L4_1.instance
    L4_2 = L4_2.average_rating
    L3_2.avg_rating = L4_2
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "rating_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.panel = L4_2
    L3_2.short = true
    L2_2(L3_2)
  end
  L2_2 = A1_2.video_ad_arena_chest_reward
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.process_video_ad_reward
    L4_2 = A1_2.video_ad_arena_chest_reward
    L2_2(L3_2, L4_2)
  end
end

L29_1.process_events = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_heroes_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2
  L1_2 = L12_1.check_and_show_window
  L1_2()
end

L29_1.on_chat_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L20_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_items_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L21_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_quests_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L29_1.on_close_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close_scene_to_main
  L1_2(L2_2)
end

L29_1.on_back_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L29_1.baseclass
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
end

L29_1.on_screen_resize = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.top.top_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L3_2 = {}
  L3_2.tab = "player"
  L1_2(L2_2, L3_2)
end

L29_1.on_rating_MouseButtonClick = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.league
  if L2_2 == 0 then
    L2_2 = A0_2.soul_chest_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["pvp_arena.available_after_training"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
end

L29_1.on_repeats_MouseButtonPressed = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.league
  if L1_2 == 0 then
    return
  end
  L1_2 = L14_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_repeats_MouseButtonClick = L38_1

function L38_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.league
  if L2_2 == 0 then
    L2_2 = L4_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.pvp_arena_chests
    L3_2 = L2_2
    L2_2 = L2_2.has_empty_slot
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L2_2 = L10_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["pvp_arena.no_empty_slot_caption"]
      L3_2.caption = L4_2
      L4_2 = TRSTR
      L4_2 = L4_2["pvp_arena.no_empty_slot_text"]
      L3_2.text = L4_2
      L2_2(L3_2)
      return
    end
  end
  L2_2 = L15_1
  L2_2 = L2_2()
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = L2_2.accepted
    if not L0_3 then
      return
    end
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.get_selected_list
    L0_3 = L0_3(L1_3)
    L1_3 = #L0_3
    if L1_3 < 1 then
      return
    end
    L1_3 = L4_1.instance
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L5_1.set_squad
    L4_3 = {}
    L4_3.heroes = L0_3
    L4_3.type = "pvp_arena"
    L3_3, L4_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    if not L1_3 then
      L1_3 = log
      L1_3 = L1_3.error
      L2_3 = "failed set pvp heroes"
      L1_3(L2_3)
    end
    L1_3 = A0_2.league
    if L1_3 == 0 then
      L1_3 = L3_1
      L2_3 = L1_3
      L1_3 = L1_3.present
      L3_3 = "PvPArenaTraningBattleScene"
      L4_3 = {}
      L4_3.heroes = L0_3
      L1_3(L2_3, L3_3, L4_3)
    else
      L1_3 = L3_1
      L2_3 = L1_3
      L1_3 = L1_3.present
      L3_3 = "PvPArenaBattleScene"
      L4_3 = {}
      L1_3(L2_3, L3_3, L4_3)
    end
    L1_3 = L25_1.send_gameplay_event
    if L1_3 then
      L1_3 = L25_1.send_gameplay_event
      L2_3 = "start"
      L1_3(L2_3)
    end
  end
  
  L3_2(L4_2, L5_2)
end

L29_1.on_fight_MouseButtonClick = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2.league
  if L5_2 == 0 then
    L5_2 = A0_2.soul_chest_popup
    L6_2 = L5_2
    L5_2 = L5_2.show_on_widget
    L7_2 = A1_2
    L8_2 = TRSTR
    L8_2 = L8_2["pvp_arena.available_after_training"]
    L5_2(L6_2, L7_2, L8_2)
    return
  end
end

L29_1.on_shop_MouseButtonPressed = L38_1

function L38_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.league
  if L1_2 == 0 then
    return
  end
  L1_2 = L16_1
  L2_2 = "arena"
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2(...)
    local L0_3, L1_3
    L0_3 = L1_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_gui
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L29_1.on_shop_MouseButtonClick = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.league
  if A1_2 == L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.on_fight_MouseButtonClick
    L2_2(L3_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.show_info
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L29_1.on_league_click = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_info
  L1_2(L2_2)
end

L29_1.on_info_MouseButtonClick = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L4_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.user
    L3_2 = L3_2.pvp_arena
    L4_2 = L3_2
    L3_2 = L3_2.get_current_league
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2 = L3_2
  end
  L2_2 = {}
  L2_2.level = A1_2
  L3_2 = L19_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L29_1.show_info = L38_1

function L38_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "souls_chest_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.league
  if L2_2 == 0 then
    L2_2 = A0_2.soul_chest_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = L1_2
    L5_2 = TRSTR
    L5_2 = L5_2["pvp_arena.available_after_training"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_soul_chest_state
  L2_2 = L2_2(L3_2)
  if L2_2 == "need_souls" then
    L3_2 = A0_2.soul_chest_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = L1_2
    L6_2 = TRSTR
    L6_2 = L6_2["pvp_arena.start_chest_not_ready"]
    L3_2(L4_2, L5_2, L6_2)
    return
  elseif L2_2 == "unavailable" then
    L3_2 = A0_2.soul_chest_popup
    L4_2 = L3_2
    L3_2 = L3_2.show_on_widget
    L5_2 = L1_2
    L6_2 = TRSTR
    L6_2 = L6_2["pvp_arena.start_chest_not_available"]
    L3_2(L4_2, L5_2, L6_2)
    return
  elseif L2_2 == "available" then
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = L4_1.instance
      L1_3 = L0_3
      L0_3 = L0_3.server_time
      L0_3 = L0_3(L1_3)
      L1_3 = L5_1.open_pvp_arena_soul_chest
      L2_3 = {}
      L1_3 = L1_3(L2_3)
      L2_3 = L4_1.instance
      L3_3 = L2_3
      L2_3 = L2_3.execute_drop
      L4_3 = L1_3
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L3_3 = L18_1.send_stat
        L4_3 = L1_3
        L5_3 = "arena_chest"
        L3_3(L4_3, L5_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.animate_open
        L5_3 = A0_2.souls_chest
        L6_3 = L6_1.pvp_arena_souls_chest_type
        L7_3 = L1_3.rewards
        L8_3 = L4_1.instance
        L8_3 = L8_3.model
        L8_3 = L8_3.user
        L8_3 = L8_3.pvp_arena
        L9_3 = L8_3
        L8_3 = L8_3.get_current_league
        L10_3 = L0_3
        L8_3 = L8_3(L9_3, L10_3)
        L9_3 = L2_3
        L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
        A0_2.souls_chest = nil
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.fill_soul_chest_info
        L5_3 = false
        L3_3(L4_3, L5_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.update_gui
        L3_3(L4_3)
      else
        L3_3 = log
        L3_3 = L3_3.error
        L4_3 = "failed exec open_pvp_arena_soul_chest"
        L3_3(L4_3)
      end
    end
    
    L3_2(L4_2, L5_2)
  else
    L3_2 = log
    L3_2 = L3_2.debug
    L4_2 = "skip, state:"
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L29_1.on_souls_chest_button_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.league
  if L1_2 == 0 then
    L1_2 = "disable"
    return L1_2
  end
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.is_chest_available_now
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L4_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.user
    L2_2 = L2_2.pvp_arena
    L3_2 = L2_2
    L2_2 = L2_2.get_souls
    L2_2 = L2_2(L3_2)
    L3_2 = L6_1.pvp_arena_chest_souls
    if L2_2 >= L3_2 then
      L4_2 = "available"
      return L4_2
    else
      L4_2 = "need_souls"
      return L4_2
    end
  else
    L2_2 = "unavailable"
    return L2_2
  end
end

L29_1.get_soul_chest_state = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L6_1.pvp_arena_chest_souls
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = A0_2.soul_progress
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "souls_progress_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = tostring
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = "/"
  L6_2 = tostring
  L7_2 = L1_2
  L6_2 = L6_2(L7_2)
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "souls_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.progressRange = L1_2
  L3_2.progressPosition = L2_2
  L4_2 = A0_2.soul_chest_cooldown
  L5_2 = A0_2.soul_progress
  L5_2 = not (L1_2 > L5_2) and L5_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "souls_chest_container"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.selected = L5_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "soul_chest_take_label"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L5_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "soul_chest_caption_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L5_2
  L6_2.visible = L7_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "souls_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L5_2 and L7_2
  L6_2.visible = L7_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "soul_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L5_2 and L7_2
  L6_2.visible = L7_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "cooldown_line"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L4_2
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "soul_chest_caption_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.perks
  L7_2 = L7_2.arena_soul_chests_count
  L8_2 = L7_2
  L7_2 = L7_2.is_active
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = "#67EF54"
    if L7_2 then
      goto lbl_93
    end
  end
  L7_2 = "#FFFFFF"
  ::lbl_93::
  L6_2.textColour = L7_2
  if L5_2 then
    L6_2 = A0_2.souls_chest
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "chest_ready"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2.souls_chest
    L7_2 = L6_2
    L6_2 = L6_2.play
    L8_2 = "static"
    L9_2 = true
    L6_2(L7_2, L8_2, L9_2)
  end
end

L29_1.fill_soul_chest_progress = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.souls_chest
  if not L2_2 then
    L2_2 = A0_2.gui
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "souls_chest_container"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.findWidget
    L5_2 = "scene"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L28_1
    L4_2 = L4_2()
    A0_2.souls_chest = L4_2
    L4_2 = A0_2.souls_chest
    L5_2 = L4_2
    L4_2 = L4_2.load
    L6_2 = {}
    L7_2 = L6_1.pvp_arena_souls_chest_type
    L6_2.type = L7_2
    L6_2.widget = L3_2
    L6_2.shadow = true
    L7_2 = L31_1
    L6_2.scale = L7_2
    L4_2(L5_2, L6_2)
    L4_2 = L37_1
    L5_2 = {}
    L5_2.layout = L2_2
    L6_2 = L31_1
    L5_2.scale = L6_2
    L4_2(L5_2)
  end
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_soul_chest_state
  L3_2 = L3_2(L4_2)
  if L3_2 == "disable" then
    A0_2.soul_chest_cooldown = false
    A0_2.soul_progress = 0
    L4_2 = A0_2.souls_chest
    L5_2 = L4_2
    L4_2 = L4_2.play
    L6_2 = "disable"
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "souls_progress"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "cooldown_line"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "soul_icon"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "scene"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = {}
    L6_2 = 15
    L7_2 = 15
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.position = L5_2
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "soul_chest_take_label"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  elseif L3_2 ~= "unavailable" then
    A0_2.soul_chest_cooldown = false
    if A1_2 then
      L4_2 = A1_2.added_souls
      if L4_2 then
        L4_2 = math
        L4_2 = L4_2.max
        L5_2 = 0
        L6_2 = L4_1.instance
        L6_2 = L6_2.model
        L6_2 = L6_2.user
        L6_2 = L6_2.pvp_arena
        L7_2 = L6_2
        L6_2 = L6_2.get_souls
        L6_2 = L6_2(L7_2)
        L7_2 = A1_2.added_souls
        L6_2 = L6_2 - L7_2
        L4_2 = L4_2(L5_2, L6_2)
        A0_2.soul_progress = L4_2
        L5_2 = 1
        L6_2 = 0
        L7_2 = ipairs
        L8_2 = A1_2.dead_enemy_positions
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L0_1.new
          L13_2 = {}
          L14_2 = Sandbox
          L14_2 = L14_2.Sprite
          L14_2 = L14_2()
          L15_2 = images
          L15_2 = L15_2.icons
          L15_2 = L15_2.soul
          L13_2.Image = L15_2
          L13_2[1] = L14_2
          L12_2 = L12_2(L13_2)
          L13_2 = A1_2.dead_enemy_positions
          L13_2 = #L13_2
          L13_2 = L10_2 == L13_2
          L14_2 = L27_1.play
          L15_2 = {}
          L15_2.modal = A0_2
          L15_2.object = L12_2
          L15_2.highligt_show = true
          L15_2.delay = L6_2
          L15_2.start_scale = 1
          L16_2 = {}
          L17_2 = 100
          L18_2 = -100
          L16_2[1] = L17_2
          L16_2[2] = L18_2
          L15_2.delta = L16_2
          L15_2.start_pos = L11_2
          L16_2 = A0_2.soul_icon
          L15_2.to_icon = L16_2
          L15_2.time = L5_2
          L15_2.hide_time = 0.05
          
          function L16_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = math
            L0_3 = L0_3.min
            L1_3 = L13_2
            if L1_3 then
              L1_3 = L4_1.instance
              L1_3 = L1_3.model
              L1_3 = L1_3.user
              L1_3 = L1_3.pvp_arena
              L2_3 = L1_3
              L1_3 = L1_3.get_souls
              L1_3 = L1_3(L2_3)
              if L1_3 then
                goto lbl_16
              end
            end
            L1_3 = A0_2.soul_progress
            L1_3 = L1_3 + 1
            ::lbl_16::
            L2_3 = L4_1.instance
            L2_3 = L2_3.model
            L2_3 = L2_3.user
            L2_3 = L2_3.pvp_arena
            L3_3 = L2_3
            L2_3 = L2_3.get_souls
            L2_3, L3_3 = L2_3(L3_3)
            L0_3 = L0_3(L1_3, L2_3, L3_3)
            A0_2.soul_progress = L0_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.fill_soul_chest_progress
            L0_3(L1_3)
          end
          
          L15_2.on_end = L16_2
          L14_2(L15_2)
          L5_2 = L5_2 + 0.2
        end
    end
    else
      L4_2 = L4_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.user
      L4_2 = L4_2.pvp_arena
      L5_2 = L4_2
      L4_2 = L4_2.get_souls
      L4_2 = L4_2(L5_2)
      A0_2.soul_progress = L4_2
    end
    L5_2 = A0_2
    L4_2 = A0_2.fill_soul_chest_progress
    L4_2(L5_2)
  else
    L4_2 = A0_2.league
    L4_2 = L4_2 ~= 0
    A0_2.soul_chest_cooldown = L4_2
    A0_2.soul_progress = 0
    L5_2 = A0_2
    L4_2 = A0_2.fill_soul_chest_progress
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.update_cooldown
    L6_2 = L2_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.souls_chest
    L5_2 = L4_2
    L4_2 = L4_2.play
    L6_2 = "disable"
    L7_2 = true
    L4_2(L5_2, L6_2, L7_2)
  end
end

L29_1.fill_soul_chest_info = L38_1

function L38_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_def
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  A1_2.not_clickable = true
  L4_2 = A1_2.object
  L5_2 = L4_2
  L4_2 = L4_2.show_appearance
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_effects_scene
  L7_2 = L7_2(L8_2)
  L6_2.container = L7_2
  L6_2.pos = A2_2
  L6_2.scale = 0.4
  
  function L7_2()
    local L0_3, L1_3
    A1_2.not_clickable = nil
  end
  
  L6_2.on_end = L7_2
  L4_2(L5_2, L6_2)
end

L29_1.show_appearance = L38_1

function L38_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.get_scale
  L7_2 = L7_2(L8_2)
  L6_2.scale = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.get_absolute_position
  L7_2 = L7_2(L8_2)
  L6_2.chest_pos = L7_2
  L6_2.type = A2_2
  L6_2.league = A4_2
  L8_2 = A1_2
  L7_2 = A1_2.destroy
  L7_2(L8_2)
  L7_2 = L18_1
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = A3_2
  L9_2[1] = L10_2
  L10_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.wait_close
  L8_2(L9_2)
  L8_2 = pairs
  L9_2 = L35_1
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    if A2_2 == L11_2 then
      L13_2 = L8_1.mark_positive_review_case
      L14_2 = L12_2
      L13_2(L14_2)
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.update_gui
  L8_2(L9_2)
end

L29_1.animate_open = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L22_1
  L2_2 = "arena_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_shop_panel_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L22_1
  L2_2 = "arena_coins"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_add_coins_button_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L1_2 = L23_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L29_1.on_rating_improve_button_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_rating_improve_button_MouseButtonClick
  L1_2(L2_2)
end

L29_1.on_rating_panel_MouseButtonClick = L38_1

function L38_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.map
  if not L1_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L1_2._buildings
  L3_2 = L1_2._league
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2._island_def
  L4_2 = A0_2.map
  L4_2 = L4_2.scale
  L5_2 = L1_2.root_container
  L6_2 = L5_2
  L5_2 = L5_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.Translate
  L6_2 = {}
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = L3_2.position
  L8_2 = L8_2.x
  L8_2 = L8_2 * L4_2
  L9_2 = L3_2.origin
  L9_2 = L9_2.x
  L9_2 = L9_2 * L4_2
  L8_2 = L8_2 + L9_2
  L9_2 = L5_2.x
  L8_2 = L8_2 + L9_2
  L7_2 = L7_2(L8_2)
  L6_2.left = L7_2
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = L3_2.position
  L8_2 = L8_2.y
  L8_2 = L8_2 * L4_2
  L9_2 = L5_2.y
  L8_2 = L8_2 + L9_2
  L7_2 = L7_2(L8_2)
  L6_2.top = L7_2
  L6_2.width = 0
  L7_2 = math
  L7_2 = L7_2.ceil
  L8_2 = L3_2.origin
  L8_2 = L8_2.y
  L8_2 = L8_2 * L4_2
  L7_2 = L7_2(L8_2)
  L6_2.height = L7_2
  return L6_2
end

L29_1.get_fight_rect = L38_1

function L38_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L33_1
  L2_2 = L2_2 * 0.1
  if A0_2 <= 0 then
    L2_2 = L33_1
  else
    L3_2 = L33_1
    if A0_2 <= L3_2 then
      L3_2 = L33_1
      L2_2 = L3_2 - A0_2
    end
  end
  L3_2 = L34_1
  if A1_2 >= L3_2 then
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = L2_2
    L5_2 = L33_1
    L5_2 = L5_2 * 0.1
    return L3_2(L4_2, L5_2)
  else
    return L2_2
  end
end

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.trophy_road
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "trophy_road_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.is_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L1_2
    L4_2 = L1_2.is_active
    L6_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L3_2.visible = true
      L4_2 = L4_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.trophy_road_rewards
      L6_2 = L1_2
      L5_2 = L1_2.get_max_rating
      L5_2, L6_2 = L5_2(L6_2)
      L8_2 = L4_2
      L7_2 = L4_2.get_next_rew
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L7_2.rating_target
      L8_2 = L8_2 - L6_2
      L9_2 = L38_1
      L10_2 = L8_2
      L11_2 = L6_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L3_2
      L10_2 = L3_2.findWidget
      L12_2 = "full_progress"
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L33_1
      L10_2.progressRange = L11_2
      L10_2.progressPosition = L9_2
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = "progress_label"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L6_2
      L13_2 = " / "
      L14_2 = L7_2.rating_target
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2.caption = L12_2
      L11_2 = A0_2.trophy_road_cache
      if L11_2 then
        L11_2 = A0_2.trophy_road_cache
        L11_2 = L11_2.user_rating
        if L11_2 ~= L6_2 then
          goto lbl_64
        end
      end
      L11_2 = {}
      L12_2 = L6_2 or L12_2
      if not L6_2 then
        L12_2 = 0
      end
      L11_2.user_rating = L12_2
      L11_2.next_rew = L7_2
      A0_2.trophy_road_cache = L11_2
      goto lbl_67
      ::lbl_64::
      L12_2 = A0_2
      L11_2 = A0_2.update_trophy_road
      L13_2 = 0
      L11_2(L12_2, L13_2)
      ::lbl_67::
      L12_2 = L3_2
      L11_2 = L3_2.findWidget
      L13_2 = "reward_container"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = require
      L13_2 = "ui.rewards_fill"
      L12_2 = L12_2(L13_2)
      L13_2 = L12_2.fill_trophy_road_reward
      L14_2 = L11_2
      L15_2 = L7_2
      L16_2 = {}
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L3_2
      L13_2 = L3_2.findWidget
      L15_2 = "red_dot"
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = L4_2
      L14_2 = L4_2.has_available
      L14_2 = L14_2(L15_2)
      L13_2.visible = L14_2
  end
  else
    L3_2.visible = false
  end
end

L29_1.setup_trophy_road_panel = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.stat
  L2_2 = L1_2
  L1_2 = L1_2.send_event
  L3_2 = "window"
  L4_2 = {}
  L4_2.mechanics = "button_click"
  L4_2.k1 = "trophy_road"
  L4_2.k2 = "enter_trophy_window"
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_vip_level
  L5_2 = L5_2(L6_2)
  L4_2.type = L5_2
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = require
  L2_2 = "window.trophy_road.trophy_road_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L29_1.on_trophy_road_panel_MouseButtonClick = L39_1

function L39_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.trophy_road_cache
  if not L2_2 then
    return
  end
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.trophy_road_cache
  L3_2 = L3_2.user_rating
  if L3_2 == L2_2 then
    return
  end
  L3_2 = A0_2.trophy_road_cache
  L3_2 = L3_2.step
  if not L3_2 then
    L3_2 = A0_2.trophy_road_cache
    L3_2 = L3_2.user_rating
    L3_2 = L2_2 - L3_2
  end
  L4_2 = A0_2.trophy_road_cache
  L4_2.step = L3_2
  L4_2 = nil
  if 0 < L3_2 then
    L5_2 = math
    L5_2 = L5_2.min
    L6_2 = A0_2.trophy_road_cache
    L6_2 = L6_2.user_rating
    L7_2 = L3_2 * A1_2
    L6_2 = L6_2 + L7_2
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  else
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = A0_2.trophy_road_cache
    L6_2 = L6_2.user_rating
    L7_2 = L3_2 * A1_2
    L6_2 = L6_2 + L7_2
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
  end
  L5_2 = A0_2.trophy_road_cache
  L5_2.user_rating = L4_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "trophy_road_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.trophy_road_cache
  L6_2 = L6_2.next_rew
  L7_2 = L38_1
  L8_2 = L6_2.rating_target
  L8_2 = L8_2 - L4_2
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.findWidget
  L10_2 = "full_progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L33_1
  L8_2.progressRange = L9_2
  L8_2.progressPosition = L7_2
  if L4_2 == L2_2 then
    L9_2 = A0_2.trophy_road_cache
    L9_2.user_rating = L2_2
  end
end

L29_1.update_trophy_road = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "arena_schield"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "arena_schield_icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/arena_schield.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.champion_privileges
  L5_2 = L4_2
  L4_2 = L4_2.bonus_is_available
  L6_2 = L3_2
  L7_2 = "arena_schield"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2)
  L1_2.visible = true
  if L4_2 then
    L7_2 = "#ffffff"
    if L7_2 then
      goto lbl_31
    end
  end
  L7_2 = "#969696"
  ::lbl_31::
  L2_2.colour = L7_2
  if L4_2 then
    L7_2 = A0_2.champion_privileges
    L8_2 = L4_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.champion_privileges
    L9_2 = L8_2
    L8_2 = L8_2.get_end_at
    L8_2 = L8_2(L9_2)
    L7_2.arena_schield = L8_2
  end
end

L29_1.setup_arena_schield = L39_1

function L39_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.champion_privileges
  L4_2 = L3_2
  L3_2 = L3_2.bonus_is_available
  L5_2 = L2_2
  L6_2 = "arena_schield"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2)
  L6_2 = L4_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.champion_privileges
  L7_2 = L6_2
  L6_2 = L6_2.get_min_bonus_level
  L8_2 = "arena_schield"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ""
  if not L3_2 then
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L11_2 = "champion_privilege.arena_schield."
    L12_2 = L4_2
    L11_2 = L11_2 .. L12_2
    L10_2 = L10_2[L11_2]
    L11_2 = L1_1.timediff_tostring
    L12_2 = L5_2 or L12_2
    if not L5_2 then
      L12_2 = 0
    end
    L11_2 = L11_2(L12_2)
    L12_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2
    L9_2.time = L11_2
    L9_2.level = L6_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = TRSTR
    L7_2 = L8_2["champion_privilege.arena_schield.active"]
  end
  L9_2 = A0_2
  L8_2 = A0_2.show_privileges_popup
  L10_2 = A1_2
  L11_2 = L7_2
  L12_2 = L4_2 == "no_privileges"
  L8_2(L9_2, L10_2, L11_2, L12_2)
end

L29_1.on_arena_schield_MouseButtonClick = L39_1

function L39_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2.privileges_popup
  if not L4_2 then
    L4_2 = L11_1.create_privileges_popup
    L5_2 = A0_2.gui
    L4_2 = L4_2(L5_2)
    A0_2.privileges_popup = L4_2
  end
  L4_2 = L11_1.show_privileges_popup
  L5_2 = A0_2.privileges_popup
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L29_1.show_privileges_popup = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.champion_privileges
  L1_2 = L1_2.arena_chest
  if not L1_2 then
    L1_2 = L4_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.server_time
    L1_2 = L1_2(L2_2)
    L2_2 = L4_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.champion_privileges
    L3_2 = L2_2
    L2_2 = L2_2.bonus_is_available
    L4_2 = L1_2
    L5_2 = "arena_chest"
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2)
    if L2_2 then
      L5_2 = A0_2.champion_privileges
      L6_2 = L4_1.instance
      L6_2 = L6_2.model
      L6_2 = L6_2.champion_privileges
      L7_2 = L6_2
      L6_2 = L6_2.get_end_at
      L6_2 = L6_2(L7_2)
      L5_2.arena_chest = L6_2
      L6_2 = A0_2
      L5_2 = A0_2.fill_chests
      L5_2(L6_2)
    end
  end
end

L29_1.process_privileges_chest = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.champion_privileges
  L2_2 = L2_2.arena_chest
  if L2_2 then
    L2_2 = A0_2.champion_privileges
    L2_2 = L2_2.arena_chest
    if L1_2 > L2_2 then
      L2_2 = A0_2.champion_privileges
      L2_2.arena_chest = nil
      L3_2 = A0_2
      L2_2 = A0_2.fill_chests
      L2_2(L3_2)
    end
  end
  L2_2 = A0_2.champion_privileges
  L2_2 = L2_2.arena_schield
  if L2_2 then
    L2_2 = A0_2.champion_privileges
    L2_2 = L2_2.arena_schield
    if L1_2 > L2_2 then
      L2_2 = A0_2.champion_privileges
      L2_2.arena_schield = nil
      L3_2 = A0_2
      L2_2 = A0_2.setup_arena_schield
      L2_2(L3_2)
    end
  end
end

L29_1.update_privileges_timer = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  A0_2.eq_arena_timer = nil
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "equality_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.actions
  L5_2 = L4_2
  L4_2 = L4_2.get
  L6_2 = "equality_arena"
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.level
  L6_2 = L1_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_team_level
  L6_2 = L6_2(L7_2)
  if L5_2 > L6_2 then
    L3_2.visible = false
    return
  end
  L3_2.visible = true
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "eq_arena_animation"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "eq_arena_caption"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.active
  if L7_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["action.equality_arena.title"]
    L6_2.caption = L7_2
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "goto_eq_arena"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "eq_arena_timer"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L5_2.visible = true
    L7_2 = L5_2.object
    if not L7_2 then
      L7_2 = L24_1.load_skeleton_animation
      L8_2 = {}
      L8_2.skelet = "/images/scenes/eq_arena/arena.nxa"
      L8_2.scale = 0.06
      L7_2 = L7_2(L8_2)
      L8_2 = Sandbox
      L8_2 = L8_2.ContainerBlend
      L8_2 = L8_2()
      L10_2 = L8_2
      L9_2 = L8_2.GetTransformModificator
      L9_2 = L9_2(L10_2)
      L10_2 = Sandbox
      L10_2 = L10_2.Vector2f
      L11_2 = 46
      L12_2 = -24
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.Translate = L10_2
      L10_2 = A0_2.root_thread
      L11_2 = L10_2
      L10_2 = L10_2.AddThread
      L12_2 = L7_2.controller
      L10_2(L11_2, L12_2)
      L10_2 = L7_2.controller
      L11_2 = L10_2
      L10_2 = L10_2.StartAnimation
      L12_2 = "Loop"
      L13_2 = true
      L10_2(L11_2, L12_2, L13_2)
      L5_2.object = L8_2
      L11_2 = L8_2
      L10_2 = L8_2.AddObject
      L12_2 = L7_2.container
      L10_2(L11_2, L12_2)
    end
  else
    L7_2 = TRSTR
    L7_2 = L7_2["eq_arena.until_action"]
    L6_2.caption = L7_2
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "goto_eq_arena"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L8_2 = L3_2
    L7_2 = L3_2.findWidget
    L9_2 = "eq_arena_timer"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L5_2.visible = false
    L7_2 = L4_2.start_at
    if L7_2 then
      A0_2.eq_arena_timer = true
      L7_2 = L4_2.start_at
      L7_2 = L7_2 - L2_2
      if L7_2 < 0 then
        L7_2 = 0
      end
      L9_2 = L3_2
      L8_2 = L3_2.findWidget
      L10_2 = "eq_arena_timer"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L36_1
      L10_2 = L7_2
      L9_2 = L9_2(L10_2)
      L8_2.caption = L9_2
    else
      L8_2 = L3_2
      L7_2 = L3_2.findWidget
      L9_2 = "eq_arena_timer"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = TRSTR
      L8_2 = L8_2.excepted
      L7_2.caption = L8_2
    end
  end
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "automode_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = L7_2.visible
  if L7_2 then
    L7_2 = L3_2.position
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L3_2.left
    L10_2 = A0_2.gui
    L10_2 = L10_2.height
    L10_2 = L10_2 - 143
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.top = L8_2
  else
    L7_2 = MyGUI
    L7_2 = L7_2.IntPoint
    L8_2 = L3_2.left
    L9_2 = A0_2.gui
    L9_2 = L9_2.height
    L9_2 = L9_2 - 118
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.position = L7_2
  end
end

L29_1.update_eq_panel = L39_1

function L39_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.drop_modals
    L4_2(L5_2)
    L4_2 = L3_1
    L5_2 = L4_2
    L4_2 = L4_2.present
    L6_2 = "EqualityArenaScene"
    L4_2(L5_2, L6_2)
  end
end

L29_1.on_goto_eq_arena_MouseButtonClick = L39_1

function L39_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L3_1.current_scene
  if L2_2 then
    L2_2 = L3_1.current_scene
    L2_2 = L2_2.name
    if L2_2 == "EqualityArenaScene" then
      return A1_2
    end
  end
  L2_2 = L29_1.baseclass
  L2_2 = L2_2.transition_effect
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L29_1.transition_effect = L39_1
return L29_1
