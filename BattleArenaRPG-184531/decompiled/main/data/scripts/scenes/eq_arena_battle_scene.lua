local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "scenes.base_battle_scene"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.edge_show"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.player_cell"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.boss_hero_button"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "battle.eq_arena_battle"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.utils"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "utils.profiler"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "scenes.battle_emoji"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "scenes.pvp_arena_battle_scene"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.scene_manager"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.equality_arena.search_modal"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "ui.resource_label"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "model.constants"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "platform.social"
L19_1 = L19_1(L20_1)
L20_1 = 1
L21_1 = 1
L22_1 = 2
L23_1 = L0_1.class
L24_1 = L3_1
L23_1 = L23_1(L24_1)
L23_1.name = "EqualityArenaBattleScene"
L24_1 = L14_1.close_emoji
L23_1.close_emoji = L24_1
L24_1 = L14_1.bind_emoji_btns
L23_1.bind_emoji_btns = L24_1
L24_1 = L14_1.is_autoplay_available
L23_1.is_autoplay_available = L24_1
L24_1 = L14_1.on_autoplay_block_MouseButtonClick
L23_1.on_autoplay_block_MouseButtonClick = L24_1
L24_1 = L14_1.is_speedup_unlocked
L23_1.is_speedup_unlocked = L24_1
L24_1 = L14_1.on_speedup_block_MouseButtonClick
L23_1.on_speedup_block_MouseButtonClick = L24_1
L24_1 = L14_1.attach_search_panel
L23_1.attach_search_panel = L24_1
L24_1 = L14_1.save_profile_autoplay
L23_1.save_profile_autoplay = L24_1
L24_1 = L14_1.on_unit_dead
L23_1.on_unit_dead = L24_1

function L24_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L23_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = {}
  L2_2 = "eq_arena"
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
  L1_2 = pairs
  L2_2 = L13_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
  L1_2 = L1_1.settings
  L1_2 = L1_2.pvp_emoji_count
  if not L1_2 then
    L1_2 = 20
  end
  A0_2._emoji_count = L1_2
end

L23_1._init = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L3_2 = "eq_arena"
  L1_2(L2_2, L3_2)
end

L23_1.create_battle = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L11_1.instrumentation_region_begin
  L3_2 = L21_1
  L2_2(L3_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.checkers_queue
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  if A1_2 then
    L2_2 = A1_2.battle
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = L8_1
  L2_2 = L2_2()
  A0_2.battle = L2_2
  goto lbl_24
  ::lbl_22::
  L2_2 = A1_2.battle
  A0_2.battle = L2_2
  ::lbl_24::
  L2_2 = A0_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.AddObject
  L4_2 = A0_2.battle
  L4_2 = L4_2.screen_scene
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L2_2.ui = A0_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.close_emoji
    L4_3(L5_3)
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_down
    L6_3 = Sandbox
    L6_3 = L6_3.Vector2f
    L7_3 = A1_3
    L8_3 = A2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = collectgarbage
  L3_2 = "collect"
  L2_2(L3_2)
  L2_2 = application
  L2_2 = L2_2.app
  L2_2.FrameInterval = 1
  L2_2 = application
  L2_2 = L2_2.app
  L2_2.ScreenKeepOn = true
  L3_2 = A0_2
  L2_2 = A0_2.setup_music
  L4_2 = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.process_collision
  L2_2(L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/battle/pvp_arena_screen.layout"
  L6_2 = ""
  L7_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  A0_2.pvp_gui = L3_2
  L3_2 = A0_2.pvp_gui
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = L2_2.width
  L6_2 = L2_2.height
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.size = L4_2
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "time"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.time_label = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_modificator_btns
  L3_2(L4_2)
  L3_2 = L12_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/notification_popup.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.notification_popup = L3_2
  L3_2 = L12_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/notification_popup2.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.skill_popup = L3_2
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = L3_2.position
  L5_2 = L5_2.left
  L5_2 = L5_2 + 45
  L6_2 = L3_2.position
  L6_2 = L6_2.top
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.position = L4_2
  L3_2.visible = false
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L6_2 = L6_2 - 45
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.visible = false
  L5_2 = A0_2.pvp_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "wifi"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._link_widget = L5_2
  L5_2 = A0_2._link_widget
  L5_2.visible = false
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "autoplay_block"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "speedup_block"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A0_2
  L5_2 = A0_2.bind_emoji_speech
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.start_battle_loading
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.on_enter_to_battle_screen
  L5_2(L6_2)
  L5_2 = L11_1.instrumentation_region_end
  L6_2 = L21_1
  L5_2(L6_2)
end

L23_1.present = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.player_info
  L2_2 = A0_2.opponent_info
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer_container"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "heroes_bg"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "autoplay_block"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "speedup_block"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_speedup_visible
  L4_2 = L4_2(L5_2)
  L3_2.visible = L4_2
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/player_cell/player_cell.layout"
  L6_2 = ""
  L7_2 = A0_2.pvp_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "hero"
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = L3_2[1]
  L4_2 = L6_1.fill_info
  L5_2 = A0_2.player_info
  L6_2 = L3_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L17_1
  L5_2 = A0_2.pvp_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "player_souls"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.player_souls_label = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/player_cell/opponent_player_cell.layout"
  L7_2 = ""
  L8_2 = A0_2.pvp_gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "opponent"
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = L4_2[1]
  L4_2 = L6_1.fill_info
  L5_2 = A0_2.opponent_info
  L6_2 = L3_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L17_1
  L5_2 = A0_2.pvp_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_souls"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.opponent_souls_label = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "offline_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "offline_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = images
  L5_2 = L5_2.icons
  L5_2 = L5_2.offline
  L4_2.image = L5_2
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.in_hight_league
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.pvp_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "flag"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = A0_2.pvp_gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "flag"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = L4_2
  L5_2 = 0
  L6_2 = pairs
  L7_2 = A0_2.battle
  L7_2 = L7_2.units
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.model
    L11_2 = L11_2.self_camp
    L12_2 = A0_2.battle
    L12_2 = L12_2.model
    L12_2 = L12_2.player_camp
    if L11_2 == L12_2 then
      L5_2 = L5_2 + 1
    end
  end
  L6_2 = application
  L6_2 = L6_2.stat
  L7_2 = L6_2
  L6_2 = L6_2.send_event
  L8_2 = "battle_start"
  L9_2 = {}
  L10_2 = A0_2.stat_mechanics
  L10_2 = L10_2[1]
  L9_2.mechanics = L10_2
  L10_2 = A0_2.opponent_info
  L10_2 = L10_2.bot_type
  L9_2.k1 = L10_2
  L10_2 = A0_2.opponent_info
  L10_2 = L10_2.rating
  L9_2.k2 = L10_2
  L10_2 = A0_2.opponent_info
  L10_2 = L10_2.origin_level
  L9_2.k3 = L10_2
  L10_2 = A0_2.player_info
  L10_2 = L10_2.rating
  L9_2.value = L10_2
  L9_2.count = L5_2
  L10_2 = tostring
  L11_2 = A0_2.battle
  L11_2 = L11_2.model
  L11_2 = L11_2.league
  L10_2 = L10_2(L11_2)
  L9_2.k4 = L10_2
  L10_2 = A0_2.opponent_info
  L10_2 = L10_2.uid
  L9_2.uid2 = L10_2
  L10_2 = L4_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.equality_arena
  L11_2 = L10_2
  L10_2 = L10_2.get_step
  L10_2 = L10_2(L11_2)
  L9_2.n1 = L10_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_heroes_buttons
  L6_2(L7_2)
  A0_2.pause = false
  A0_2._started = true
  L6_2 = L5_1.show_drop_down
  L7_2 = A0_2.pvp_gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "timer_container"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L20_1
  L6_2(L7_2, L8_2)
  L6_2 = L5_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L20_1
  L6_2(L7_2, L8_2)
  L6_2 = L5_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "heroes_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L20_1
  L6_2(L7_2, L8_2)
  L6_2 = L5_1.show_drop_up
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "speed_auto_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L20_1
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.setup_screen_preview
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.bind_emoji_btns
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.update_auras
  L6_2(L7_2)
  L6_2 = L4_1.instance
  L8_2 = L6_2
  L7_2 = L6_2.get_user_profile_data
  L9_2 = "auto_battle"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L7_2 = false
  end
  A0_2.autoplay_select = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.is_speedup_unlocked
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = L6_2
    L7_2 = L6_2.get_user_profile_data
    L9_2 = "speedup_battle"
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = false
    end
    A0_2.speedup_select = L7_2
    L7_2 = A0_2.gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "speedup"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.enabled = true
  end
  L7_2 = A0_2._search_popup
  if L7_2 then
    L7_2 = A0_2._search_popup
    L7_2 = L7_2.animate_out
    if L7_2 then
      L7_2 = A0_2._search_popup
      L8_2 = L7_2
      L7_2 = L7_2.animate_out
      L9_2 = A0_2
      L7_2(L8_2, L9_2)
      A0_2._search_popup = nil
    end
  end
end

L23_1.setup_start = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = os
    L0_3 = L0_3.timems
    L0_3 = L0_3()
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.search_for_pvp_battle
    L1_3, L2_3 = L1_3(L2_3)
    if L1_3 == "started" then
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.on_search_complete
      L5_3 = true
      L3_3(L4_3, L5_3)
      L3_3 = A0_2.canceled_search
      if L3_3 then
        L3_3 = log
        L3_3 = L3_3.info
        L4_3 = "["
        L5_3 = L23_1.name
        L6_3 = "] pop current, reason canceled_search"
        L4_3 = L4_3 .. L5_3 .. L6_3
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.close_search_popup
        L3_3(L4_3)
        L3_3 = L15_1
        L4_3 = L3_3
        L3_3 = L3_3.pop_current
        L3_3(L4_3)
        return
      end
      L3_3 = L11_1.instrumentation_region_begin
      L4_3 = L22_1
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.create_battle
      L3_3(L4_3)
      L3_3 = A0_2.battle
      L4_3 = L3_3
      L3_3 = L3_3.start
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.setup_start
      L3_3(L4_3)
      L3_3 = A0_2.autoplay_select
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.on_autoplay
        L3_3(L4_3)
      end
      L3_3 = A0_2.speedup_select
      if L3_3 then
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.on_speedup
        L3_3(L4_3)
      else
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.process_speedup
        L5_3 = 1
        L3_3(L4_3, L5_3)
      end
      L3_3 = A0_2.root_thread
      L4_3 = L3_3
      L3_3 = L3_3.AddThread
      L5_3 = A0_2.battle
      L5_3 = L5_3.thread
      L3_3(L4_3, L5_3)
      L3_3 = L11_1.instrumentation_region_end
      L4_3 = L22_1
      L3_3(L4_3)
    else
      if L1_3 == "error" then
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.send_event
        L5_3 = "eq_arena_search"
        L6_3 = {}
        L7_3 = L1_2.model
        L7_3 = L7_3.equality_arena
        L8_3 = L7_3
        L7_3 = L7_3.get_current_rating
        L7_3 = L7_3(L8_3)
        L6_3.value = L7_3
        L7_3 = math
        L7_3 = L7_3.floor
        L8_3 = os
        L8_3 = L8_3.timems
        L8_3 = L8_3()
        L8_3 = L8_3 - L0_3
        L7_3 = L7_3(L8_3)
        L6_3.count = L7_3
        L6_3.k1 = "error"
        L6_3.k2 = L2_3
        L3_3(L4_3, L5_3, L6_3)
        if L2_3 ~= "device_offline" then
          L3_3 = application
          L3_3 = L3_3.stat
          L4_3 = L3_3
          L3_3 = L3_3.report_error
          L5_3 = "eq_arena_failed"
          L6_3 = L2_3
          L7_3 = application
          L7_3 = L7_3.parse_backtrace
          L8_3 = debug
          L8_3 = L8_3.traceback
          L9_3 = nil
          L10_3 = 2
          L8_3, L9_3, L10_3 = L8_3(L9_3, L10_3)
          L7_3, L8_3, L9_3, L10_3 = L7_3(L8_3, L9_3, L10_3)
          L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        end
      end
      L3_3 = L15_1
      L4_3 = L3_3
      L3_3 = L3_3.pop_current
      L3_3(L4_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.start_battle_loading = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.instance
  A0_2.canceled_search = false
  L2_2 = application
  L2_2 = L2_2.is_online
  if L2_2 then
    L2_2 = application
    L3_2 = L2_2
    L2_2 = L2_2.is_online
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[eq_arena]"
      L4_2 = "device offline, skip search"
      L2_2(L3_2, L4_2)
      L2_2 = L2_1.show_system
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2.ERROR
      L3_2.caption = L4_2
      L4_2 = TRSTR
      L4_2 = L4_2["pvp_arena.server_offline"]
      L3_2.text = L4_2
      L2_2(L3_2)
      L2_2 = "error"
      L3_2 = "device_offline"
      return L2_2, L3_2
    end
  end
  L2_2 = A0_2._search_popup
  if not L2_2 then
    L3_2 = L16_1
    L4_2 = {}
    
    function L5_2()
      local L0_3, L1_3
      L0_3 = log
      L0_3 = L0_3.debug
      L1_3 = "cancel"
      L0_3(L1_3)
      A0_2.canceled_search = true
    end
    
    L4_2.on_cancel = L5_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
    A0_2._search_popup = L2_2
  end
  L3_2 = L1_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.dump_units
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L1_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.find_opponent
  L7_2 = L4_2
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = A0_2.canceled_search
    return L0_3
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 and L6_2 then
    L7_2 = L1_2.equality_arena
    L8_2 = L7_2
    L7_2 = L7_2.start_battle
    L9_2 = L6_2
    L10_2 = L3_2
    L7_2, L8_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L9_2 = A0_2.canceled_search
      if not L9_2 then
        goto lbl_67
      end
    end
    L10_2 = A0_2
    L9_2 = A0_2.close_search_popup
    L9_2(L10_2)
    L9_2 = "canceled"
    do return L9_2 end
    ::lbl_67::
    L9_2 = A0_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.cancel
    L9_2(L10_2)
    L9_2 = A0_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.setup_battle
    L11_2 = L8_2
    L12_2 = L6_2
    L13_2 = L4_2
    L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = A0_2.canceled_search
    if L9_2 then
      L9_2 = A0_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.cancel
      L9_2(L10_2)
      L10_2 = A0_2
      L9_2 = A0_2.close_search_popup
      L9_2(L10_2)
      L9_2 = "canceled"
      return L9_2
    end
    L9_2 = "started"
    return L9_2
  else
    L7_2 = A0_2.canceled_search
    if L7_2 then
      L8_2 = A0_2
      L7_2 = A0_2.close_search_popup
      L7_2(L8_2)
      L7_2 = "canceled"
      return L7_2
    else
      L8_2 = A0_2
      L7_2 = A0_2.close_search_popup
      L7_2(L8_2)
      L7_2 = L2_1.show
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2.ERROR
      L8_2.caption = L9_2
      L9_2 = TRSTR
      L9_2 = L9_2["pvp_arena.opponent_dont_found"]
      L8_2.text = L9_2
      L7_2(L8_2)
      L7_2 = "error"
      L8_2 = "opponent_dont_found"
      return L7_2, L8_2
    end
  end
end

L23_1.search_for_pvp_battle = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.opponent
  L3_2 = L4_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.get_me
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.equality_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_rating
  L5_2 = L5_2(L6_2)
  L4_2.rating = L5_2
  L4_2.is_opponent = false
  L5_2 = L4_2.squad_name
  if not L5_2 then
    L5_2 = ""
  end
  L4_2.guild_name = L5_2
  L5_2 = A0_2.battle
  L5_2 = L5_2.opponent
  L5_2 = L5_2.user
  L6_2 = A0_2.battle
  L6_2 = L6_2.opponent
  L6_2 = L6_2.rating
  L5_2.rating = L6_2
  L5_2.is_opponent = true
  L6_2 = L5_2.squad_name
  if not L6_2 then
    L6_2 = ""
  end
  L5_2.guild_name = L6_2
  L6_2 = L0_1.copy
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  A0_2.player_info = L6_2
  L6_2 = L0_1.copy
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  A0_2.opponent_info = L6_2
  if A1_2 then
    L6_2 = A0_2._search_popup
    if L6_2 then
      L6_2 = A0_2._search_popup
      L6_2 = L6_2.show_opp_found
      if L6_2 then
        L6_2 = A0_2._search_popup
        L7_2 = L6_2
        L6_2 = L6_2.show_opp_found
        L8_2 = A0_2.player_info
        L9_2 = A0_2.opponent_info
        L6_2(L7_2, L8_2, L9_2)
      end
    end
  end
end

L23_1.on_search_complete = L24_1

function L24_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L23_1.is_autoplay_visible = L24_1

function L24_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L23_1.is_speedup_visible = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.emmit_cast_manual_skill
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.get_target_position
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  end
end

L23_1.on_hero_click = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.pvp_gui
  L1_2.enabled = false
  L1_2 = L4_1.instance
  L2_2 = L19_1.send_gameplay_event
  if L2_2 then
    L2_2 = L19_1.send_gameplay_event
    L3_2 = "stop"
    L2_2(L3_2)
  end
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = L9_1.set_equality_arena_battle_result
    L2_3 = {}
    L3_3 = L0_3.result
    L2_3.result_code = L3_3
    L2_3.log = L0_3
    L3_3 = A0_2.battle
    L3_3 = L3_3.battle_id
    L2_3.battle_id = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = L1_2
    L3_3 = L2_3
    L2_3 = L2_3.execute_drop
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if not L2_3 then
      L3_3 = L2_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L5_3 = L1_2.guild
      L5_3 = L5_3.format_error_message
      L6_3 = state
      L7_3 = "guild_expedition.failed_finish"
      L5_3 = L5_3(L6_3, L7_3)
      L4_3.text = L5_3
      L3_3(L4_3)
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.pop_delayed
      L3_3(L4_3)
      return
    end
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.stat_result
    L5_3 = L1_3
    L3_3(L4_3, L5_3)
    L3_3 = {}
    L3_3.log = L0_3
    L4_3 = {}
    L3_3.result = L4_3
    L4_3 = L3_3.result
    L5_3 = L0_3.result
    L4_3.code = L5_3
    L4_3 = L3_3.result
    L5_3 = A0_2.battle
    L5_3 = L5_3.model
    L6_3 = L5_3
    L5_3 = L5_3.get_stars
    L5_3 = L5_3(L6_3)
    L4_3.stars = L5_3
    L4_3 = A0_2.player_info
    L3_3.player_data = L4_3
    L4_3 = L3_3.player_data
    L5_3 = L0_3.heroes
    L4_3.units = L5_3
    L4_3 = A0_2.opponent_info
    L3_3.opponent_data = L4_3
    L4_3 = L3_3.opponent_data
    L5_3 = L0_3.enemies
    L4_3.units = L5_3
    L3_3.drop = L2_3
    L4_3 = L1_3.battle_result
    L3_3.battle_result = L4_3
    L4_3 = L1_3.chest_reward_id
    L3_3.chest_id = L4_3
    L4_3 = require
    L5_3 = "window.equality_arena.battle_end_modal"
    L4_3 = L4_3(L5_3)
    L5_3 = L4_3
    L6_3 = L3_3
    L5_3 = L5_3(L6_3)
    L7_3 = L5_3
    L6_3 = L5_3.show
    L6_3(L7_3)
    L7_3 = L5_3
    L6_3 = L5_3.wait_close
    L6_3(L7_3)
    L7_3 = L5_3
    L6_3 = L5_3.get_drop_resources
    L6_3 = L6_3(L7_3)
    L7_3 = next
    L8_3 = L6_3
    L7_3 = L7_3(L8_3)
    if not L7_3 then
      L6_3 = nil
    end
    L7_3 = L1_3.eq_arena_change_level
    L8_3 = {}
    L9_3 = {}
    L10_3 = L1_3.added_souls
    L9_3.added_souls = L10_3
    L10_3 = L1_3.prev_rating
    L9_3.prev_rating = L10_3
    L10_3 = L1_3.chest_index
    if L10_3 then
      L10_3 = {}
      L11_3 = L1_3.chest_index
      L10_3.idx = L11_3
      L12_3 = L5_3
      L11_3 = L5_3.get_chest_pos
      L11_3 = L11_3(L12_3)
      L10_3.pos = L11_3
    end
    L9_3.chest = L10_3
    L10_3 = L5_3.dead_enemy_positions
    L9_3.dead_enemy_positions = L10_3
    L10_3 = L5_3.stars_amount
    L9_3.stars = L10_3
    L10_3 = L1_3.eq_arena_new_step
    L9_3.eq_arena_new_step = L10_3
    L9_3.eq_arena_change_level = L7_3
    L8_3.eq_arena_battle_end = L9_3
    L8_3.drop_resources = L6_3
    L9_3 = L15_1
    L10_3 = L9_3
    L9_3 = L9_3.pop_current
    L11_3 = L8_3
    L9_3(L10_3, L11_3)
  end
  
  L2_2(L3_2, L4_2)
end

L23_1.on_complete = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = nil
  L3_2 = A0_2.battle
  L3_2 = L3_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_win
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.model
    L4_2 = L3_2
    L3_2 = L3_2.get_stars
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = A0_2.battle
  L5_2 = L5_2.model
  L6_2 = L5_2
  L5_2 = L5_2.get_result_status_for_stats
  L7_2 = true
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = A0_2.stat_mechanics
  L7_2 = L7_2[1]
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.bot_type
  L6_2.k1 = L8_2
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.rating
  L6_2.k2 = L8_2
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.origin_level
  L6_2.k3 = L8_2
  L6_2.sub_type = L2_2
  L8_2 = A0_2.player_info
  L8_2 = L8_2.rating
  L6_2.value = L8_2
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L9_2 = L8_2
  L8_2 = L8_2.get_player_alive_count
  L8_2 = L8_2(L9_2)
  L6_2.count = L8_2
  L8_2 = L4_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.equality_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_current_league
  L8_2 = L8_2(L9_2)
  L6_2.k4 = L8_2
  L8_2 = A0_2.opponent_info
  L8_2 = L8_2.uid
  L6_2.uid2 = L8_2
  L8_2 = L4_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.equality_arena
  L9_2 = L8_2
  L8_2 = L8_2.get_step
  L8_2 = L8_2(L9_2)
  L6_2.n1 = L8_2
  L6_2[1] = L7_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.rewards
  if L3_2 then
    L3_2 = L10_1.stat_rewards
    L4_2 = A1_2.rewards
    L5_2 = L23_1.get_stat_mechanics
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2()
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
end

L23_1.stat_result = L24_1

function L24_1()
  local L0_2, L1_2
  L0_2 = {}
  L0_2.mechanics = "eq_arena"
  return L0_2
end

L23_1.get_stat_mechanics = L24_1

function L24_1()
  local L0_2, L1_2
  L0_2 = L23_1.get_stat_mechanics
  L0_2 = L0_2()
  return L0_2
end

L23_1.get_stat_data = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2
  L2_2 = A0_2.is_autoplay_visible
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L1_2.size
    L3_2 = application
    L3_2 = L3_2.size
    L3_2 = L3_2.rect
    L3_2 = L3_2.w
    L2_2.width = L3_2
    L1_2.size = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_heroes_buttons_impl
  L4_2 = {}
  L6_2 = A0_2
  L5_2 = A0_2.get_sorted_heroes
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L7_2 = L7_2.player_camp
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.heroes = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L4_2.button_layout = "ui/guild/guild_boss_battle_hero.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L23_1.setup_heroes_buttons = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L23_1.baseclass
  L3_2 = L3_2.update_hero_widget
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "arrow"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.eq_arena_season_hero
    L3_2.image = L4_2
    L4_2 = A2_2.model
    L4_2 = L4_2.proto
    L4_2 = L4_2.is_season
    L4_2 = not L4_2
    L4_2 = not L4_2
    L3_2.visible = L4_2
  end
end

L23_1.update_hero_widget = L24_1

function L24_1(A0_2)
  local L1_2
  L1_2 = L7_1
  return L1_2
end

L23_1.find_hero_bnt_class = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.canceled_search
  if L2_2 then
    return
  end
  L2_2 = L23_1.baseclass
  L2_2 = L2_2.on_mouse_down
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.close_emoji
  L2_2(L3_2)
end

L23_1.on_mouse_down = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._search_popup
  if L1_2 then
    L1_2 = A0_2._search_popup
    L1_2 = L1_2.auto_battle
    A0_2.autoplay_select = L1_2
    L1_2 = L4_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.set_user_profile_data
    L3_2 = "auto_battle"
    L4_2 = A0_2.autoplay_select
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2._search_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2._search_popup = nil
  end
end

L23_1.close_search_popup = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.search_panels
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.destroy
    L6_2(L7_2)
  end
  L1_2 = L23_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L23_1.discard = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._started
  if L2_2 then
    L2_2 = L23_1.baseclass
    L2_2 = L2_2.update
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = A0_2.battle
    if L2_2 then
      L2_2 = A0_2.battle
      L3_2 = L2_2
      L2_2 = L2_2.update_background
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_emoji_speech
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L23_1.update = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "speedup"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L4_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "speedup_battle"
    L5_2 = L1_2.stateSelected
    L2_2(L3_2, L4_2, L5_2)
  end
end

L23_1.save_profile_speedup = L24_1
return L23_1
