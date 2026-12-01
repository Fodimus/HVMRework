local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.message_box"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "scenes.base_battle_scene"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.edge_show"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.player_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.titan_button"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.titans_arena_battle"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.commands"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.profiler"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "scenes.pvp_arena_battle_scene"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.scene_manager"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans_arena.search_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.resource_label"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "platform.social"
L16_1 = L16_1(L17_1)
L17_1 = 1
L18_1 = 1
L19_1 = 2
L20_1 = L0_1.class
L21_1 = L2_1
L20_1 = L20_1(L21_1)
L20_1.name = "TitansArenaBattleScene"
L20_1.one_on_stack = true
L21_1 = L12_1.is_autoplay_available
L20_1.is_autoplay_available = L21_1
L21_1 = L12_1.on_autoplay_block_MouseButtonClick
L20_1.on_autoplay_block_MouseButtonClick = L21_1
L21_1 = L12_1.is_speedup_unlocked
L20_1.is_speedup_unlocked = L21_1
L21_1 = L12_1.on_speedup_block_MouseButtonClick
L20_1.on_speedup_block_MouseButtonClick = L21_1
L21_1 = L12_1.attach_search_panel
L20_1.attach_search_panel = L21_1
L21_1 = L12_1.save_profile_autoplay
L20_1.save_profile_autoplay = L21_1
L21_1 = L12_1.on_unit_dead
L20_1.on_unit_dead = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = "titans_arena"
  L1_2[1] = L2_2
  A0_2.stat_mechanics = L1_2
end

L20_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L1_2(L2_2)
end

L20_1.create_battle = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._restarting_battle
  if L2_2 and not A1_2 then
    return
  end
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.setup_music
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.setup_music = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2 or nil
  if A1_2 then
    L2_2 = A1_2.battle_theme
  end
  A0_2.battle_theme = L2_2
  L2_2 = A1_2 or L2_2
  if A1_2 then
    L2_2 = A1_2.previous_battle_end
  end
  A0_2.previous_battle_end = L2_2
  L2_2 = L10_1.instrumentation_region_begin
  L3_2 = L18_1
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.checkers_queue
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  if A1_2 then
    L2_2 = A1_2.battle
    if L2_2 then
      goto lbl_30
    end
  end
  L2_2 = L7_1
  L2_2 = L2_2()
  A0_2.battle = L2_2
  goto lbl_32
  ::lbl_30::
  L2_2 = A1_2.battle
  A0_2.battle = L2_2
  ::lbl_32::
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
  L5_2 = "ui/battle/titans_arena_screen.layout"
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
  L5_2 = "souls_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "player_souls"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = images
  L5_2 = L5_2.icons
  L5_2 = L5_2.titan_soul
  L4_2.image = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "opponent_souls"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = images
  L6_2 = L6_2.icons
  L6_2 = L6_2.titan_soul
  L5_2.image = L6_2
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "time"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.time_label = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_modificator_btns
  L6_2(L7_2)
  L6_2 = L11_1
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/common/notification_popup.layout"
  L10_2 = ""
  L11_2 = A0_2.root
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L6_2 = L6_2(L7_2)
  A0_2.notification_popup = L6_2
  L6_2 = L11_1
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/common/notification_popup2.layout"
  L10_2 = ""
  L11_2 = A0_2.root
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L8_2 = {}
  L8_2.resizable = true
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.skill_popup = L6_2
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_container"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "opponent"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = false
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "player_auras"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = {}
  L8_2 = L6_2.position
  L8_2 = L8_2.left
  L8_2 = L8_2 + 45
  L9_2 = L6_2.position
  L9_2 = L9_2.top
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L6_2.visible = false
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "opponent_auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = L7_2.position
  L9_2 = L9_2.left
  L9_2 = L9_2 - 45
  L10_2 = L7_2.position
  L10_2 = L10_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L7_2.visible = false
  L8_2 = A0_2.pvp_gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "wifi"
  L8_2 = L8_2(L9_2, L10_2)
  A0_2._link_widget = L8_2
  L8_2 = A0_2._link_widget
  L8_2.visible = false
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "autoplay_block"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "speedup_block"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = A0_2
  L8_2 = A0_2.start_battle_loading
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.on_enter_to_battle_screen
  L8_2(L9_2)
  L8_2 = L10_1.instrumentation_region_end
  L9_2 = L18_1
  L8_2(L9_2)
end

L20_1.present = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2, L9_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2 = L3_2[1]
  L4_2 = L5_1.fill_info
  L5_2 = A0_2.player_info
  L6_2 = L3_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L15_1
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
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2 = L4_2[1]
  L4_2 = L5_1.fill_info
  L5_2 = A0_2.opponent_info
  L6_2 = L3_2
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L15_1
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
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "flag"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "flag"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = 0
  L5_2 = pairs
  L6_2 = A0_2.battle
  L6_2 = L6_2.units
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.model
    L10_2 = L10_2.self_camp
    L11_2 = A0_2.battle
    L11_2 = L11_2.model
    L11_2 = L11_2.player_camp
    if L10_2 == L11_2 then
      L4_2 = L4_2 + 1
      L10_2 = application
      L10_2 = L10_2.stat
      L11_2 = L10_2
      L10_2 = L10_2.send_event
      L12_2 = "battle_titans"
      L13_2 = {}
      L14_2 = A0_2.stat_mechanics
      L14_2 = L14_2[1]
      L13_2.mechanics = L14_2
      L14_2 = A0_2.opponent_info
      L14_2 = L14_2.rating
      L13_2.k2 = L14_2
      L14_2 = A0_2.opponent_info
      L14_2 = L14_2.origin_level
      L13_2.k3 = L14_2
      L14_2 = tostring
      L15_2 = L9_2.model
      L15_2 = L15_2.def
      L15_2 = L15_2.id
      L14_2 = L14_2(L15_2)
      L13_2.type = L14_2
      L14_2 = A0_2.player_info
      L14_2 = L14_2.rating
      L13_2.value = L14_2
      L14_2 = tostring
      L15_2 = A0_2.battle
      L15_2 = L15_2.model
      L15_2 = L15_2.league
      L14_2 = L14_2(L15_2)
      L13_2.k4 = L14_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
  L5_2 = application
  L5_2 = L5_2.stat
  L6_2 = L5_2
  L5_2 = L5_2.send_event
  L7_2 = "battle_start"
  L8_2 = {}
  L9_2 = A0_2.stat_mechanics
  L9_2 = L9_2[1]
  L8_2.mechanics = L9_2
  L9_2 = A0_2.opponent_info
  L9_2 = L9_2.bot_type
  L8_2.k1 = L9_2
  L9_2 = A0_2.opponent_info
  L9_2 = L9_2.rating
  L8_2.k2 = L9_2
  L9_2 = A0_2.opponent_info
  L9_2 = L9_2.origin_level
  L8_2.k3 = L9_2
  L9_2 = A0_2.player_info
  L9_2 = L9_2.rating
  L8_2.value = L9_2
  L8_2.count = L4_2
  L9_2 = tostring
  L10_2 = A0_2.battle
  L10_2 = L10_2.model
  L10_2 = L10_2.league
  L9_2 = L9_2(L10_2)
  L8_2.k4 = L9_2
  L9_2 = A0_2.opponent_info
  L9_2 = L9_2.uid
  L8_2.uid2 = L9_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_heroes_buttons
  L5_2(L6_2)
  A0_2.pause = false
  A0_2._started = true
  L5_2 = L4_1.show_drop_down
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "timer_container"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L17_1
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.show_drop_up
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "heroes"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L17_1
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.show_drop_up
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "heroes_bg"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L17_1
  L5_2(L6_2, L7_2)
  L5_2 = L4_1.show_drop_up
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "speed_auto_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L17_1
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_screen_preview
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_auras
  L5_2(L6_2)
  L5_2 = L3_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.get_user_profile_data
  L8_2 = "auto_battle"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = false
  end
  A0_2.autoplay_select = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.is_speedup_unlocked
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = L5_2
    L6_2 = L5_2.get_user_profile_data
    L8_2 = "speedup_battle"
    L6_2 = L6_2(L7_2, L8_2)
    if not L6_2 then
      L6_2 = false
    end
    A0_2.speedup_select = L6_2
    L6_2 = A0_2.gui
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "speedup"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.enabled = true
  end
  L6_2 = A0_2._search_popup
  if L6_2 then
    L6_2 = A0_2._search_popup
    L6_2 = L6_2.animate_out
    if L6_2 then
      L6_2 = A0_2._search_popup
      L7_2 = L6_2
      L6_2 = L6_2.animate_out
      L8_2 = A0_2
      L6_2(L7_2, L8_2)
      A0_2._search_popup = nil
    end
  end
end

L20_1.setup_start = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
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
        L5_3 = L20_1.name
        L6_3 = "] pop current, reason canceled_search"
        L4_3 = L4_3 .. L5_3 .. L6_3
        L3_3(L4_3)
        L3_3 = A0_2
        L4_3 = L3_3
        L3_3 = L3_3.close_search_popup
        L3_3(L4_3)
        L3_3 = L13_1
        L4_3 = L3_3
        L3_3 = L3_3.pop_current
        L5_3 = A0_2.previous_battle_end
        L3_3(L4_3, L5_3)
        return
      end
      L3_3 = L10_1.instrumentation_region_begin
      L4_3 = L19_1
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
      L3_3 = L10_1.instrumentation_region_end
      L4_3 = L19_1
      L3_3(L4_3)
    else
      if L1_3 == "error" then
        L3_3 = application
        L3_3 = L3_3.stat
        L4_3 = L3_3
        L3_3 = L3_3.send_event
        L5_3 = "titans_arena_search"
        L6_3 = {}
        L7_3 = L1_2.model
        L7_3 = L7_3.titans_arena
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
          L5_3 = "titans_arena_failed"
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
      L3_3 = L13_1
      L4_3 = L3_3
      L3_3 = L3_3.pop_current
      L5_3 = A0_2.previous_battle_end
      L3_3(L4_3, L5_3)
    end
  end
  
  L2_2(L3_2, L4_2)
end

L20_1.start_battle_loading = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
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
      L3_2 = "[titans_arena]"
      L4_2 = "device offline, skip search"
      L2_2(L3_2, L4_2)
      L2_2 = L1_1.show_system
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
    L3_2 = L14_1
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
  L3_2 = L1_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.dump_units
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L1_2.titans_arena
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
    L7_2 = L1_2.titans_arena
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
      L7_2 = L1_1.show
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

L20_1.search_for_pvp_battle = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.opponent
  L3_2 = L3_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.get_me
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.model
  L5_2 = L5_2.titans_arena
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

L20_1.on_search_complete = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L20_1.is_autoplay_visible = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L20_1.is_speedup_visible = L21_1

function L21_1(A0_2, A1_2)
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

L20_1.on_hero_click = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.gui
  L1_2.enabled = false
  L1_2 = A0_2.pvp_gui
  L1_2.enabled = false
  L1_2 = L3_1.instance
  L2_2 = L16_1.send_gameplay_event
  if L2_2 then
    L2_2 = L16_1.send_gameplay_event
    L3_2 = "stop"
    L2_2(L3_2)
  end
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L0_3 = A0_2.battle
    L0_3 = L0_3.model
    L1_3 = L0_3
    L0_3 = L0_3.get_log
    L0_3 = L0_3(L1_3)
    L1_3 = L8_1.set_titans_arena_battle_result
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
      L3_3 = L1_1.show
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
      L5_3 = A0_2.previous_battle_end
      L3_3(L4_3, L5_3)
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
    if not L4_3 then
      L4_3 = {}
    end
    L3_3.battle_result = L4_3
    L4_3 = L1_3.chest_reward_id
    L3_3.chest_id = L4_3
    L4_3 = L1_3.titans_arena_road_progress
    if not L4_3 then
      L4_3 = 0
    end
    L3_3.road_progress = L4_3
    L4_3 = A0_2.previous_battle_end
    if L4_3 then
      L4_3 = A0_2.previous_battle_end
      L4_3 = L4_3.titans_arena_battle_end
    end
    if L4_3 then
      L5_3 = L4_3.road_progress
      if L5_3 then
        goto lbl_88
      end
    end
    L5_3 = 0
    ::lbl_88::
    L3_3.previous_road_progress = L5_3
    if L4_3 then
      L5_3 = L4_3.exp
      if L5_3 then
        goto lbl_95
      end
    end
    L5_3 = 0
    ::lbl_95::
    L3_3.previous_exp = L5_3
    L5_3 = require
    L6_3 = "window.titans_arena.battle_end_modal"
    L5_3 = L5_3(L6_3)
    L6_3 = L5_3
    L7_3 = L3_3
    L6_3 = L6_3(L7_3)
    L8_3 = L6_3
    L7_3 = L6_3.show
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.wait_close
    L7_3(L8_3)
    L8_3 = L6_3
    L7_3 = L6_3.get_drop_resources
    L7_3 = L7_3(L8_3)
    L8_3 = next
    L9_3 = L7_3
    L8_3 = L8_3(L9_3)
    if not L8_3 then
      L7_3 = nil
    end
    L8_3 = {}
    L9_3 = {}
    L10_3 = L1_3.added_souls
    L9_3.added_souls = L10_3
    L10_3 = L3_3.previous_road_progress
    L11_3 = L3_3.road_progress
    L10_3 = L10_3 + L11_3
    L9_3.road_progress = L10_3
    L10_3 = L6_3.total_exp
    L9_3.exp = L10_3
    L10_3 = L6_3.dead_enemy_positions
    L9_3.dead_enemy_positions = L10_3
    L10_3 = L1_3.titans_arena_change_level
    L9_3.titans_arena_change_level = L10_3
    L10_3 = L0_3.result
    L9_3.result_code = L10_3
    L10_3 = {}
    L11_3 = L3_3.battle_result
    L11_3 = L11_3.prev_rating
    L10_3.prev_rating = L11_3
    L11_3 = L3_3.battle_result
    L11_3 = L11_3.rating
    L10_3.rating = L11_3
    L9_3.rating = L10_3
    L8_3.titans_arena_battle_end = L9_3
    L8_3.drop_resources = L7_3
    L9_3 = A0_2.previous_battle_end
    if L9_3 then
      L9_3 = A0_2.previous_battle_end
      L9_3 = L9_3.titans_arena_battle_end
      L10_3 = L8_3.titans_arena_battle_end
      L11_3 = L10_3.added_souls
      if not L11_3 then
        L11_3 = 0
      end
      L12_3 = L9_3.added_souls
      if not L12_3 then
        L12_3 = 0
      end
      L11_3 = L11_3 + L12_3
      L10_3.added_souls = L11_3
      L11_3 = L10_3.titans_arena_change_level
      if not L11_3 then
        L11_3 = L9_3.titans_arena_change_level
      end
      L10_3.titans_arena_change_level = L11_3
      L11_3 = ipairs
      L12_3 = L9_3.dead_enemy_positions
      if not L12_3 then
        L12_3 = {}
      end
      L11_3, L12_3, L13_3 = L11_3(L12_3)
      for L14_3, L15_3 in L11_3, L12_3, L13_3 do
        L16_3 = table
        L16_3 = L16_3.insert
        L17_3 = L10_3.dead_enemy_positions
        L18_3 = L15_3
        L16_3(L17_3, L18_3)
      end
      L11_3 = ipairs
      L12_3 = A0_2.previous_battle_end
      L12_3 = L12_3.drop_resources
      if not L12_3 then
        L12_3 = {}
      end
      L11_3, L12_3, L13_3 = L11_3(L12_3)
      for L14_3, L15_3 in L11_3, L12_3, L13_3 do
        L16_3 = L8_3.drop_resources
        if not L16_3 then
          L16_3 = {}
        end
        L8_3.drop_resources = L16_3
        L16_3 = table
        L16_3 = L16_3.insert
        L17_3 = L8_3.drop_resources
        L18_3 = L15_3
        L16_3(L17_3, L18_3)
      end
    end
    L9_3 = L6_3.play_again
    if L9_3 then
      L9_3 = L16_1.send_gameplay_event
      if L9_3 then
        L9_3 = L16_1.send_gameplay_event
        L10_3 = "start"
        L9_3(L10_3)
      end
      A0_2._restarting_battle = true
      L9_3 = L13_1
      L10_3 = L9_3
      L9_3 = L9_3.present
      L11_3 = "TitansArenaBattleScene"
      L12_3 = {}
      L12_3.previous_battle_end = L8_3
      L13_3 = A0_2.battle_theme
      L12_3.battle_theme = L13_3
      L9_3(L10_3, L11_3, L12_3)
      return
    end
    L9_3 = L13_1
    L10_3 = L9_3
    L9_3 = L9_3.pop_current
    L11_3 = L8_3
    L9_3(L10_3, L11_3)
  end
  
  L2_2(L3_2, L4_2)
end

L20_1.on_complete = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = application
  L2_2 = L2_2.stat
  L3_2 = L2_2
  L2_2 = L2_2.send_event
  L4_2 = A0_2.battle
  L4_2 = L4_2.model
  L5_2 = L4_2
  L4_2 = L4_2.get_result_status_for_stats
  L6_2 = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = A0_2.stat_mechanics
  L6_2 = L6_2[1]
  L7_2 = A0_2.opponent_info
  L7_2 = L7_2.bot_type
  L5_2.k1 = L7_2
  L7_2 = A0_2.opponent_info
  L7_2 = L7_2.rating
  L5_2.k2 = L7_2
  L7_2 = A0_2.opponent_info
  L7_2 = L7_2.origin_level
  L5_2.k3 = L7_2
  L7_2 = A0_2.player_info
  L7_2 = L7_2.rating
  L5_2.value = L7_2
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L8_2 = L7_2
  L7_2 = L7_2.get_player_alive_count
  L7_2 = L7_2(L8_2)
  L5_2.count = L7_2
  L7_2 = tostring
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.league
  L7_2 = L7_2(L8_2)
  L5_2.k4 = L7_2
  L7_2 = A0_2.opponent_info
  L7_2 = L7_2.uid
  L5_2.uid2 = L7_2
  L5_2[1] = L6_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.rewards
  if L2_2 then
    L2_2 = L9_1.stat_rewards
    L3_2 = A1_2.rewards
    L4_2 = L20_1.get_stat_mechanics
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2()
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  end
  L2_2 = A1_2.battle_result
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.rating
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = L2_2.prev_rating
  if not L4_2 then
    L4_2 = 0
  end
  L3_2 = L3_2 - L4_2
  if L3_2 ~= 0 then
    L4_2 = application
    L4_2 = L4_2.stat
    L5_2 = L4_2
    L4_2 = L4_2.send_event
    L6_2 = "gain"
    L7_2 = {}
    L7_2.mechanics = "titans_arena_season"
    L7_2.type = "titans_arena_points"
    L8_2 = L2_2.rating
    L7_2.value = L8_2
    L7_2.count = L3_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = A1_2.added_souls
  if L4_2 then
    L4_2 = A1_2.added_souls
    if 0 < L4_2 then
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "gain"
      L7_2 = {}
      L8_2 = A0_2.stat_mechanics
      L8_2 = L8_2[1]
      L7_2.mechanics = L8_2
      L7_2.type = "titans_arena_soul"
      L8_2 = L3_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.titans_arena
      L9_2 = L8_2
      L8_2 = L8_2.get_souls
      L8_2 = L8_2(L9_2)
      L7_2.value = L8_2
      L8_2 = A1_2.added_souls
      L7_2.count = L8_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L20_1.stat_result = L21_1

function L21_1()
  local L0_2, L1_2
  L0_2 = {}
  L0_2.mechanics = "titans_arena"
  return L0_2
end

L20_1.get_stat_mechanics = L21_1

function L21_1()
  local L0_2, L1_2
  L0_2 = L20_1.get_stat_mechanics
  L0_2 = L0_2()
  return L0_2
end

L20_1.get_stat_data = L21_1

function L21_1(A0_2)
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
  L4_2.button_layout = "ui/hero_cell/battle_titan.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L20_1.setup_heroes_buttons = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L20_1.baseclass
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
    L4_2 = L4_2.titans_arena_season_unit
    L3_2.image = L4_2
    L4_2 = A2_2.model
    L4_2 = L4_2.proto
    L4_2 = L4_2.is_season
    L4_2 = not L4_2
    L4_2 = not L4_2
    L3_2.visible = L4_2
  end
end

L20_1.update_hero_widget = L21_1

function L21_1(A0_2)
  local L1_2
  L1_2 = L6_1
  return L1_2
end

L20_1.find_hero_bnt_class = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.canceled_search
  if L2_2 then
    return
  end
  L2_2 = L20_1.baseclass
  L2_2 = L2_2.on_mouse_down
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L20_1.on_mouse_down = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._search_popup
  if L1_2 then
    L1_2 = A0_2._search_popup
    L1_2 = L1_2.auto_battle
    A0_2.autoplay_select = L1_2
    L1_2 = L3_1.instance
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

L20_1.close_search_popup = L21_1

function L21_1(A0_2)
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
  L1_2 = L20_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L20_1.discard = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._started
  if L2_2 then
    L2_2 = L20_1.baseclass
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
end

L20_1.update = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "speedup"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.set_user_profile_data
    L4_2 = "speedup_battle"
    L5_2 = L1_2.stateSelected
    L2_2(L3_2, L4_2, L5_2)
  end
end

L20_1.save_profile_speedup = L21_1
return L20_1
