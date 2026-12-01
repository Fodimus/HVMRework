local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.pvp_battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.pvp_arena_bot_battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.resource_label"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.alpha_fade"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "scenes.base_battle_scene"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.scene_manager"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.context"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "model.commands"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.player_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.pvp_arena.pvp_arena_battle_end_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.pvp_arena"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.scene_speedup_manager"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.pvp_arena.new_search_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.anim.edge_show"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.anim.money_get"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.anim.popup"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.notification_popup"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "scenes.battle_emoji"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "utils.profiler"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "ui.utils"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "platform.social"
L25_1 = L25_1(L26_1)
L26_1 = L0_1.class
L27_1 = L8_1
L26_1 = L26_1(L27_1)
L26_1.name = "PvPArenaBattleScene"
L27_1 = 10
L28_1 = 5
L29_1 = 1
L30_1 = 5
L31_1 = 1
L32_1 = 2

function L33_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L26_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2._stat_mechanics = "arena"
  L1_2 = {}
  L2_2 = "arena"
  L1_2[1] = L2_2
  A0_2.mechanics = L1_2
  A0_2.battle_type = "arena"
  L1_2 = L16_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2.speedup_manager = L1_2
  L1_2 = pairs
  L2_2 = L22_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    A0_2[L4_2] = L5_2
  end
  L1_2 = L3_1.settings
  L1_2 = L1_2.pvp_emoji_count
  if not L1_2 then
    L1_2 = 20
  end
  A0_2._emoji_count = L1_2
end

L26_1._init = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "RealtimePvPBattleScene create_battle"
  L1_2(L2_2)
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.setup
  L3_2 = "pvp"
  L1_2(L2_2, L3_2)
end

L26_1.create_battle = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = L23_1.instrumentation_region_begin
  L3_2 = L31_1
  L2_2(L3_2)
  A0_2.stage_id = -1
  L2_2 = L11_1.instance
  L2_2 = L2_2.checkers_queue
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = L11_1.instance
  L2_2 = L2_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.get_ping_time
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "sf_ping"
    L6_2 = {}
    L6_2.mechanics = "arena"
    L6_2.k1 = "idle"
    L6_2.value = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = L26_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.present
  L4_2 = A0_2
  L3_2(L4_2)
  if A1_2 then
    L3_2 = A1_2.battle
    if L3_2 then
      goto lbl_38
    end
  end
  L3_2 = L1_1
  L3_2 = L3_2()
  A0_2.battle = L3_2
  goto lbl_40
  ::lbl_38::
  L3_2 = A1_2.battle
  A0_2.battle = L3_2
  ::lbl_40::
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.battle
  L5_2 = L5_2.screen_scene
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.battle
  L3_2.ui = A0_2
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonPressed
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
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
  
  L3_2(L4_2, L5_2)
  L3_2 = collectgarbage
  L4_2 = "collect"
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.app
  L3_2.FrameInterval = 1
  L3_2 = application
  L3_2 = L3_2.app
  L3_2.ScreenKeepOn = true
  L4_2 = A0_2
  L3_2 = A0_2.setup_music
  L5_2 = true
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.process_collision
  L3_2(L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "_Main"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/battle/pvp_arena_screen.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  A0_2.pvp_gui = L4_2
  L4_2 = A0_2.pvp_gui
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L3_2.width
  L7_2 = L3_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "time"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.time_label = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.setup_modificator_btns
  L4_2(L5_2)
  L4_2 = L21_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L4_2 = L4_2(L5_2)
  A0_2.notification_popup = L4_2
  L4_2 = L21_1
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/common/notification_popup2.layout"
  L8_2 = ""
  L9_2 = A0_2.root
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = {}
  L6_2.resizable = true
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.skill_popup = L4_2
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_container"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = false
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2.left
  L6_2 = L6_2 + 45
  L7_2 = L4_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.visible = false
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "opponent_auras"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L5_2.position
  L7_2 = L7_2.left
  L7_2 = L7_2 - 45
  L8_2 = L5_2.position
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L5_2.visible = false
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "wifi"
  L6_2 = L6_2(L7_2, L8_2)
  A0_2._link_widget = L6_2
  L6_2 = A0_2._link_widget
  L6_2.visible = false
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pause"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "autoplay_block"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L7_2 = A0_2.gui
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "speedup_block"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = false
  L7_2 = L11_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.is_developer
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A0_2.pvp_gui
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "surrender_btn"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.visible = true
      L9_2 = L7_2
      L8_2 = L7_2.eventMouseButtonClick
      
      function L10_2(A0_3, A1_3, A2_3, A3_3)
        local L4_3, L5_3
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.surrender
        L4_3(L5_3)
      end
      
      L8_2(L9_2, L10_2)
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.bind_emoji_speech
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.start_battle_loading
  L7_2(L8_2)
  L8_2 = A0_2
  L7_2 = A0_2.on_enter_to_battle_screen
  L7_2(L8_2)
  L7_2 = L23_1.instrumentation_region_end
  L8_2 = L31_1
  L7_2(L8_2)
end

L26_1.present = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2.on_mouse_down
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.close_emoji
  L2_2(L3_2)
end

L26_1.on_mouse_down = L33_1

function L33_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_bg"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = os
    L0_3 = L0_3.timems
    L0_3 = L0_3()
    L1_3 = L11_1.instance
    L1_3 = L1_3.model
    L1_3 = L1_3.user
    L1_3 = L1_3.pvp_arena
    L2_3 = L1_3
    L1_3 = L1_3.need_bot
    L1_3 = L1_3(L2_3)
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.search_for_pvp_battle
    L4_3 = L1_3
    L2_3, L3_3 = L2_3(L3_3, L4_3)
    if L2_3 == "timeout" then
      L4_3 = application
      L4_3 = L4_3.stat
      L5_3 = L4_3
      L4_3 = L4_3.send_event
      L6_3 = "arena_search"
      L7_3 = {}
      L8_3 = L11_1.instance
      L8_3 = L8_3.model
      L8_3 = L8_3.user
      L8_3 = L8_3.pvp_arena
      L8_3 = L8_3.rating
      L7_3.value = L8_3
      L8_3 = math
      L8_3 = L8_3.floor
      L9_3 = os
      L9_3 = L9_3.timems
      L9_3 = L9_3()
      L9_3 = L9_3 - L0_3
      L8_3 = L8_3(L9_3)
      L7_3.count = L8_3
      L7_3.k1 = "timeout"
      L4_3(L5_3, L6_3, L7_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.search_for_pvp_battle
      L6_3 = true
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L1_3 = L6_3
      L3_3 = L5_3
      L2_3 = L4_3
    elseif L2_3 == "started" then
      L4_3 = application
      L4_3 = L4_3.stat
      L5_3 = L4_3
      L4_3 = L4_3.send_event
      L6_3 = "arena_search"
      L7_3 = {}
      L8_3 = L11_1.instance
      L8_3 = L8_3.model
      L8_3 = L8_3.user
      L8_3 = L8_3.pvp_arena
      L8_3 = L8_3.rating
      L7_3.value = L8_3
      L8_3 = math
      L8_3 = L8_3.floor
      L9_3 = os
      L9_3 = L9_3.timems
      L9_3 = L9_3()
      L9_3 = L9_3 - L0_3
      L8_3 = L8_3(L9_3)
      L7_3.count = L8_3
      L7_3.k1 = "started"
      L4_3(L5_3, L6_3, L7_3)
    elseif L2_3 == "canceled" then
      L4_3 = application
      L4_3 = L4_3.stat
      L5_3 = L4_3
      L4_3 = L4_3.send_event
      L6_3 = "arena_search"
      L7_3 = {}
      L8_3 = L11_1.instance
      L8_3 = L8_3.model
      L8_3 = L8_3.user
      L8_3 = L8_3.pvp_arena
      L8_3 = L8_3.rating
      L7_3.value = L8_3
      L8_3 = math
      L8_3 = L8_3.floor
      L9_3 = os
      L9_3 = L9_3.timems
      L9_3 = L9_3()
      L9_3 = L9_3 - L0_3
      L8_3 = L8_3(L9_3)
      L7_3.count = L8_3
      L7_3.k1 = "canceled"
      L4_3(L5_3, L6_3, L7_3)
    elseif L2_3 == "error" then
      L4_3 = application
      L4_3 = L4_3.stat
      L5_3 = L4_3
      L4_3 = L4_3.send_event
      L6_3 = "arena_search"
      L7_3 = {}
      L8_3 = L11_1.instance
      L8_3 = L8_3.model
      L8_3 = L8_3.user
      L8_3 = L8_3.pvp_arena
      L8_3 = L8_3.rating
      L7_3.value = L8_3
      L8_3 = math
      L8_3 = L8_3.floor
      L9_3 = os
      L9_3 = L9_3.timems
      L9_3 = L9_3()
      L9_3 = L9_3 - L0_3
      L8_3 = L8_3(L9_3)
      L7_3.count = L8_3
      L7_3.k1 = "error"
      L7_3.k2 = L3_3
      L4_3(L5_3, L6_3, L7_3)
      if L3_3 ~= "device_offline" then
        L4_3 = application
        L4_3 = L4_3.stat
        L5_3 = L4_3
        L4_3 = L4_3.report_error
        L6_3 = "pvp_failed"
        L7_3 = L3_3
        L8_3 = application
        L8_3 = L8_3.parse_backtrace
        L9_3 = debug
        L9_3 = L9_3.traceback
        L10_3 = nil
        L11_3 = 2
        L9_3, L10_3, L11_3 = L9_3(L10_3, L11_3)
        L8_3, L9_3, L10_3, L11_3 = L8_3(L9_3, L10_3, L11_3)
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
      end
    end
    if L2_3 == "started" then
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.on_search_complete
      L6_3 = true
      L4_3(L5_3, L6_3)
      L4_3 = A0_2.canceled_search
      if L4_3 then
        L4_3 = log
        L4_3 = L4_3.info
        L5_3 = "["
        L6_3 = L26_1.name
        L7_3 = "] pop current, reason canceled_search"
        L5_3 = L5_3 .. L6_3 .. L7_3
        L4_3(L5_3)
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.close_search_popup
        L4_3(L5_3)
        L4_3 = L9_1
        L5_3 = L4_3
        L4_3 = L4_3.pop_current
        L4_3(L5_3)
        return
      end
      L4_3 = L23_1.instrumentation_region_begin
      L5_3 = L32_1
      L4_3(L5_3)
      A0_2.with_bot = L1_3
      if L1_3 then
        L4_3 = L2_1.upgrade
        L5_3 = A0_2.battle
        L4_3(L5_3)
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.create_battle
      L4_3(L5_3)
      L4_3 = A0_2.battle
      L5_3 = L4_3
      L4_3 = L4_3.start
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.setup_start
      L4_3(L5_3)
      L4_3 = A0_2.autoplay_select
      if L4_3 then
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.on_autoplay
        L4_3(L5_3)
      end
      L4_3 = A0_2.speedup_select
      if L4_3 then
        L4_3 = A0_2.speedup_manager
        L5_3 = L4_3
        L4_3 = L4_3.increase_speed
        L4_3(L5_3)
      else
        L4_3 = A0_2.speedup_manager
        L5_3 = L4_3
        L4_3 = L4_3.use_default_speed
        L4_3(L5_3)
      end
      L4_3 = A0_2.root_thread
      L5_3 = L4_3
      L4_3 = L4_3.AddThread
      L6_3 = A0_2.battle
      L6_3 = L6_3.thread
      L4_3(L5_3, L6_3)
      L4_3 = L23_1.instrumentation_region_end
      L5_3 = L32_1
      L4_3(L5_3)
    else
      L4_3 = L25_1.send_gameplay_event
      if L4_3 then
        L4_3 = L25_1.send_gameplay_event
        L5_3 = "stop"
        L4_3(L5_3)
      end
      L4_3 = L9_1
      L5_3 = L4_3
      L4_3 = L4_3.pop_current
      L4_3(L5_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L26_1.start_battle_loading = L33_1

function L33_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A0_2 and A1_2 and A1_2 ~= 0 then
    L2_2 = "offln_bot_"
    L3_2 = string
    L3_2 = L3_2.sub
    L4_2 = A0_2
    L5_2 = 1
    L6_2 = 39
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L2_2 = L2_2 .. L3_2
    return L2_2
  elseif A0_2 then
    return A0_2
  else
    L2_2 = "bot"
    return L2_2
  end
end

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_info
  L2_2 = L2_2(L3_2)
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "hero_info"
  L5_2 = L0_1.tostringf
  L6_2 = L2_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = {}
  L3_2.is_opponent = false
  L4_2 = L2_2.name
  L3_2.name = L4_2
  L4_2 = L2_2.guild_name
  if not L4_2 then
    L4_2 = ""
  end
  L3_2.guild_name = L4_2
  L4_2 = L2_2.rating
  L3_2.rating = L4_2
  L4_2 = L2_2.vip_level
  L3_2.vip_level = L4_2
  L4_2 = L2_2.level
  L3_2.level = L4_2
  L4_2 = L2_2.avatar
  L3_2.avatar = L4_2
  L4_2 = L2_2.uid
  L3_2.uid = L4_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_enemy_info
  L4_2 = L4_2(L5_2)
  L5_2 = log
  L5_2 = L5_2.info
  L6_2 = "opponent_info"
  L7_2 = L0_1.tostringf
  L8_2 = L4_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L4_2.name
  L6_2 = L24_1.get_name_or_banned_name
  L7_2 = L5_2
  L8_2 = false
  L6_2 = L6_2(L7_2, L8_2)
  L5_2 = L6_2
  L6_2 = L24_1.get_guild_name_or_banned_name
  L7_2 = L4_2.guild_name
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L7_2.is_opponent = true
  L7_2.name = L5_2
  L8_2 = L6_2 or L8_2
  if not L6_2 then
    L8_2 = ""
  end
  L7_2.guild_name = L8_2
  L8_2 = L4_2.rating
  L7_2.rating = L8_2
  L8_2 = L4_2.vip_level
  L7_2.vip_level = L8_2
  L8_2 = L4_2.level
  L7_2.level = L8_2
  L8_2 = L4_2.avatar
  L7_2.avatar = L8_2
  L8_2 = L4_2.uid
  L7_2.uid = L8_2
  if A1_2 then
    L8_2 = A0_2._search_popup
    if L8_2 then
      L8_2 = A0_2._search_popup
      L8_2 = L8_2.show_opp_found
      if L8_2 then
        L8_2 = A0_2._search_popup
        L9_2 = L8_2
        L8_2 = L8_2.show_opp_found
        L10_2 = L3_2
        L11_2 = L7_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
  L8_2 = L3_2
  L9_2 = L7_2
  L10_2 = L4_2
  return L8_2, L9_2, L10_2
end

L26_1.on_search_complete = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = A0_2
  L1_2 = A0_2.on_search_complete
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer_container"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.pvp_gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "player_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2._link_widget
  L4_2.visible = true
  L4_2 = A0_2._link_widget
  L4_2.alpha = 0
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "autoplay_block"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = true
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "speedup_block"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_speedup_visible
  L5_2 = L5_2(L6_2)
  L4_2.visible = L5_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/player_cell/player_cell.layout"
  L7_2 = ""
  L8_2 = A0_2.pvp_gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "hero"
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L8_2(L9_2, L10_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L4_2 = L4_2[1]
  L5_2 = L13_1.fill_info
  L6_2 = L1_2
  L7_2 = L4_2
  L8_2 = false
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L6_1
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "player_souls"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.player_souls_label = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/player_cell/opponent_player_cell.layout"
  L8_2 = ""
  L9_2 = A0_2.pvp_gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent"
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L9_2(L10_2, L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L4_2 = L5_2[1]
  L5_2 = L13_1.fill_info
  L6_2 = L2_2
  L7_2 = L4_2
  L8_2 = false
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L6_1
  L6_2 = A0_2.pvp_gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "opponent_souls"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.opponent_souls_label = L5_2
  L5_2 = L11_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L5_2 = L5_2.clone_bot
  if L5_2 then
    L5_2 = L11_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.pvp_arena
    L5_2 = L5_2.clone_bot
    L5_2 = L5_2 ~= 0
  end
  L6_2 = A0_2.with_bot
  L6_2 = not L6_2
  L8_2 = L4_2
  L7_2 = L4_2.findWidget
  L9_2 = "offline_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2 or L8_2
  if not L5_2 then
    L8_2 = L6_2
  end
  L7_2.visible = L8_2
  if L6_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "offline_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.online
    L7_2.image = L8_2
  elseif L5_2 then
    L8_2 = L4_2
    L7_2 = L4_2.findWidget
    L9_2 = "offline_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.offline
    L7_2.image = L8_2
  end
  L7_2 = 0
  L8_2 = {}
  L9_2 = pairs
  L10_2 = A0_2.battle
  L10_2 = L10_2.units
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = L13_2.model
    L14_2 = L14_2.self_camp
    L15_2 = A0_2.battle
    L15_2 = L15_2.model
    L15_2 = L15_2.player_camp
    if L14_2 == L15_2 then
      L7_2 = L7_2 + 1
      L14_2 = nil
      L15_2 = L13_2.model
      L15_2 = L15_2.relics
      if L15_2 then
        L15_2 = {}
        L14_2 = L15_2
        L15_2 = ipairs
        L16_2 = L13_2.model
        L16_2 = L16_2.relics
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = table
          L20_2 = L20_2.insert
          L21_2 = L14_2
          L22_2 = L19_2.def
          L22_2 = L22_2.id
          L20_2(L21_2, L22_2)
        end
      end
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L8_2
      L17_2 = {}
      L18_2 = L13_2.model
      L18_2 = L18_2.def
      L18_2 = L18_2.id
      L17_2.hero_id = L18_2
      L17_2.relic_id = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L9_2 = application
  L9_2 = L9_2.stat
  L10_2 = L9_2
  L9_2 = L9_2.send_event
  L11_2 = "battle_start"
  L12_2 = {}
  L13_2 = A0_2._stat_mechanics
  L12_2.mechanics = L13_2
  L13_2 = L1_2.rating
  L12_2.value = L13_2
  L12_2.count = L7_2
  L13_2 = L33_1
  L14_2 = L3_2.uid
  L15_2 = L5_2
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.k1 = L13_2
  L13_2 = L2_2.rating
  L12_2.k2 = L13_2
  L13_2 = L2_2.level
  L12_2.k3 = L13_2
  L13_2 = tostring
  L14_2 = A0_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.get_battle_legue
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L12_2.type = L13_2
  L13_2 = A0_2.battle
  L13_2 = L13_2.weak_bot
  if L13_2 then
    L13_2 = 1
    if L13_2 then
      goto lbl_231
    end
  end
  L13_2 = 0
  ::lbl_231::
  L12_2.item = L13_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L11_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.user
  L9_2 = L9_2.pvp_arena
  L10_2 = L9_2
  L9_2 = L9_2.get_current_league
  L9_2 = L9_2(L10_2)
  L10_2 = L0_1.is_element_in_table
  L11_2 = L3_1.pvp_arena_settings
  L11_2 = L11_2.pvp_arena_track_nums
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L11_2 = ipairs
    L12_2 = L8_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.relic_id
      if not L16_2 then
        L16_2 = {}
      end
      L17_2 = type
      L18_2 = L16_2
      L17_2 = L17_2(L18_2)
      if L17_2 == "table" then
        L17_2 = application
        L17_2 = L17_2.stat
        L18_2 = L17_2
        L17_2 = L17_2.send_event
        L19_2 = "battle_heroes"
        L20_2 = {}
        L21_2 = A0_2._stat_mechanics
        L20_2.mechanics = L21_2
        L20_2.k1 = L9_2
        L21_2 = L15_2.hero_id
        L20_2.type = L21_2
        L21_2 = L16_2[1]
        L20_2.sub_type = L21_2
        L21_2 = L16_2[2]
        L20_2.n1 = L21_2
        L21_2 = L16_2[3]
        L20_2.n2 = L21_2
        L17_2(L18_2, L19_2, L20_2)
      else
        L17_2 = application
        L17_2 = L17_2.stat
        L18_2 = L17_2
        L17_2 = L17_2.send_event
        L19_2 = "battle_heroes"
        L20_2 = {}
        L21_2 = A0_2._stat_mechanics
        L20_2.mechanics = L21_2
        L20_2.k1 = L9_2
        L21_2 = L15_2.hero_id
        L20_2.type = L21_2
        L20_2.sub_type = L16_2
        L17_2(L18_2, L19_2, L20_2)
      end
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.setup_heroes_buttons
  L11_2(L12_2)
  L11_2 = L0_1.iif
  L12_2 = A0_2.battle
  L12_2 = L12_2.model
  L12_2 = L12_2.player_camp
  L13_2 = L10_1.camp
  L13_2 = L13_2.left
  L12_2 = L12_2 == L13_2
  L13_2 = A0_2.battle
  L13_2 = L13_2.model
  L13_2 = L13_2.left_camp_power
  L14_2 = A0_2.battle
  L14_2 = L14_2.model
  L14_2 = L14_2.right_camp_power
  L11_2 = L11_2(L12_2, L13_2, L14_2)
  L12_2 = L0_1.iif
  L13_2 = A0_2.battle
  L13_2 = L13_2.model
  L13_2 = L13_2.player_camp
  L14_2 = L10_1.camp
  L14_2 = L14_2.right
  L13_2 = L13_2 == L14_2
  L14_2 = A0_2.battle
  L14_2 = L14_2.model
  L14_2 = L14_2.left_camp_power
  L15_2 = A0_2.battle
  L15_2 = L15_2.model
  L15_2 = L15_2.right_camp_power
  L12_2 = L12_2(L13_2, L14_2, L15_2)
  A0_2.pause = false
  A0_2._started = true
  L13_2 = L18_1.show_drop_down
  L14_2 = A0_2.pvp_gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "timer_container"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L29_1
  L13_2(L14_2, L15_2)
  L13_2 = L18_1.show_drop_up
  L14_2 = A0_2.gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "heroes"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L29_1
  L13_2(L14_2, L15_2)
  L13_2 = L18_1.show_drop_up
  L14_2 = A0_2.gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "heroes_bg"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L29_1
  L13_2(L14_2, L15_2)
  L13_2 = L18_1.show_drop_up
  L14_2 = A0_2.gui
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "speed_auto_panel"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = L29_1
  L13_2(L14_2, L15_2)
  L14_2 = A0_2
  L13_2 = A0_2.setup_screen_preview
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.bind_emoji_btns
  L13_2(L14_2)
  L14_2 = A0_2
  L13_2 = A0_2.update_auras
  L13_2(L14_2)
  L13_2 = L11_1.instance
  L15_2 = L13_2
  L14_2 = L13_2.get_user_profile_data
  L16_2 = "auto_battle"
  L14_2 = L14_2(L15_2, L16_2)
  if not L14_2 then
    L14_2 = false
  end
  A0_2.autoplay_select = L14_2
  if not L6_2 then
    L15_2 = A0_2
    L14_2 = A0_2.is_speedup_unlocked
    L14_2 = L14_2(L15_2)
    if L14_2 then
      L15_2 = L13_2
      L14_2 = L13_2.get_user_profile_data
      L16_2 = "speedup_battle"
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        L14_2 = false
      end
      A0_2.speedup_select = L14_2
      L14_2 = A0_2.gui
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "speedup"
      L14_2 = L14_2(L15_2, L16_2)
      L14_2.enabled = true
    end
  end
  L14_2 = A0_2._search_popup
  if L14_2 then
    L14_2 = A0_2._search_popup
    L14_2 = L14_2.animate_out
    if L14_2 then
      L14_2 = A0_2._search_popup
      L15_2 = L14_2
      L14_2 = L14_2.animate_out
      L16_2 = A0_2
      L14_2(L15_2, L16_2)
      A0_2._search_popup = nil
    end
  end
end

L26_1.setup_start = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2._show_auras_thread
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L7_1
  L3_2 = A0_2.pvp_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "emoji_btn_open"
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2
  L2_2 = L2_2.show
  L2_2(L3_2)
end

L26_1._show_auras_thread = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._search_popup
  if L1_2 then
    L1_2 = A0_2._search_popup
    L1_2 = L1_2.auto_battle
    A0_2.autoplay_select = L1_2
    L1_2 = L11_1.instance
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

L26_1.close_search_popup = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  A0_2.canceled_search = false
  L3_2 = application
  L3_2 = L3_2.is_online
  if L3_2 then
    L3_2 = application
    L4_2 = L3_2
    L3_2 = L3_2.is_online
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[pvp]"
      L5_2 = "device offline, skip search"
      L3_2(L4_2, L5_2)
      L3_2 = L5_1.show_system
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2.ERROR
      L4_2.caption = L5_2
      L5_2 = TRSTR
      L5_2 = L5_2["pvp_arena.server_offline"]
      L4_2.text = L5_2
      L3_2(L4_2)
      L3_2 = "error"
      L4_2 = "device_offline"
      return L3_2, L4_2
    end
  end
  L3_2 = L30_1
  L4_2 = A0_2._search_popup
  if not L4_2 then
    L5_2 = L17_1
    L6_2 = {}
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = log
      L0_3 = L0_3.debug
      L1_3 = "cancel"
      L0_3(L1_3)
      A0_2.canceled_search = true
    end
    
    L6_2.on_cancel = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.show
    L5_2(L6_2)
    A0_2._search_popup = L4_2
  end
  while true do
    L5_2 = L11_1.instance
    L5_2 = L5_2.smartfox
    L6_2 = L5_2
    L5_2 = L5_2.is_connected
    L5_2 = L5_2(L6_2)
    if L5_2 then
      break
    end
    L5_2 = A0_2.canceled_search
    if L5_2 then
      break
    end
    if L3_2 < 0 then
      L5_2 = log
      L5_2 = L5_2.info
      L6_2 = "smartfox is offline, skip search"
      L5_2(L6_2)
      L6_2 = A0_2
      L5_2 = A0_2.close_search_popup
      L5_2(L6_2)
      L5_2 = L5_1.show
      L6_2 = {}
      L7_2 = TRSTR
      L7_2 = L7_2.ERROR
      L6_2.caption = L7_2
      L7_2 = TRSTR
      L7_2 = L7_2["pvp_arena.server_offline"]
      L6_2.text = L7_2
      L5_2(L6_2)
      L5_2 = "error"
      L6_2 = "server_offline"
      return L5_2, L6_2
    end
    L5_2 = coroutine
    L5_2 = L5_2.yield
    L5_2 = L5_2()
    L3_2 = L3_2 - L5_2
  end
  L5_2 = A0_2.canceled_search
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close_search_popup
    L5_2(L6_2)
    L5_2 = "canceled"
    return L5_2
  end
  L5_2 = 0
  L6_2 = nil
  if A1_2 == true then
    L5_2 = 1
    L7_2 = A0_2.battle
    L6_2 = L7_2.battle_id
  end
  L7_2 = L3_1.pvp_arena_settings
  L7_2 = L7_2.pvp_arena_pity_timer
  if L7_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_98
    end
  end
  L7_2 = nil
  ::lbl_98::
  L8_2 = {}
  L8_2.cmd = "scan"
  L9_2 = {}
  L10_2 = L10_1.server_scan_type
  L10_2 = L10_2.pvp_arena
  L9_2.type = L10_2
  L9_2.get_bot = L5_2
  L9_2.battle_id = L6_2
  L9_2.apply_pity_timer = L7_2
  L8_2.params = L9_2
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L11_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L10_2(L11_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L8_2.at = L9_2
  L9_2 = false
  L10_2 = {}
  L11_2 = L11_1.instance
  L13_2 = L11_2
  L12_2 = L11_2.exec_server_command
  L14_2 = L8_2
  L15_2 = nil
  
  function L16_2()
    local L0_3, L1_3
    L0_3 = A0_2.canceled_search
    return L0_3
  end
  
  L12_2, L13_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  if A1_2 then
    L14_2 = L27_1
    if L14_2 then
      goto lbl_129
    end
  end
  L14_2 = L28_1
  ::lbl_129::
  if L12_2 and L13_2 then
    L15_2 = L13_2.scan_failure
    if not L15_2 then
      L15_2 = L13_2.battle_id
      if L15_2 then
        L15_2 = L13_2.battle_id
        if L15_2 ~= 0 then
          L15_2 = A0_2.canceled_search
          if L15_2 then
            L16_2 = A0_2
            L15_2 = A0_2.close_search_popup
            L15_2(L16_2)
            L15_2 = "canceled"
            return L15_2
          end
          if A1_2 then
            L15_2 = L13_2.battle_id
            L16_2 = A0_2.battle
            L16_2 = L16_2.battle_id
            if L15_2 == L16_2 then
              goto lbl_167
            end
          end
          L15_2 = A0_2.battle
          L16_2 = L15_2
          L15_2 = L15_2.cancel
          L15_2(L16_2)
          L15_2 = A0_2.battle
          L16_2 = L15_2
          L15_2 = L15_2.setup_battle
          L17_2 = L13_2.battle_id
          L15_2(L16_2, L17_2)
          L15_2 = A0_2.battle
          L16_2 = L15_2
          L15_2 = L15_2.join_room
          L15_2(L16_2)
          goto lbl_174
          ::lbl_167::
          if A1_2 then
            L15_2 = log
            L15_2 = L15_2.info
            L16_2 = "used human last chance, not bot"
            L15_2(L16_2)
          end
          A1_2 = false
          ::lbl_174::
          L15_2 = false
          L16_2 = L13_2.arena_opponent
          if L16_2 then
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.parse_opponent
            L18_2 = L13_2.arena_opponent
            L16_2(L17_2, L18_2)
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.set_weak_bot
            L18_2 = L13_2.arena_opponent
            L16_2(L17_2, L18_2)
          else
            L16_2 = log
            L16_2 = L16_2.debug
            L17_2 = "*** need sync ***"
            L16_2(L17_2)
            L15_2 = true
          end
          while true do
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.is_error_connect
            L16_2 = L16_2(L17_2)
            if L16_2 then
              break
            end
            L16_2 = A0_2.canceled_search
            if L16_2 then
              break
            end
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.is_opponent_ready
            L16_2 = L16_2(L17_2)
            if L16_2 then
              if L15_2 then
                L15_2 = false
                L16_2 = log
                L16_2 = L16_2.debug
                L17_2 = "*** opponent ready, get start command ***"
                L16_2(L17_2)
                L17_2 = L11_2
                L16_2 = L11_2.force_commit
                L18_2 = true
                L16_2(L17_2, L18_2)
              end
              L16_2 = L11_2.model
              L16_2 = L16_2.user
              L16_2 = L16_2.pvp_arena
              L17_2 = L16_2
              L16_2 = L16_2.is_battle_started
              L18_2 = A0_2.battle
              L18_2 = L18_2.battle_id
              L16_2 = L16_2(L17_2, L18_2)
              if L16_2 then
                break
              end
            end
            L16_2 = coroutine
            L16_2 = L16_2.yield
            L16_2 = L16_2()
            L14_2 = L14_2 - L16_2
            if L14_2 < 0 then
              if L5_2 == 1 then
                L16_2 = A0_2.battle
                L17_2 = L16_2
                L16_2 = L16_2.cancel
                L16_2(L17_2)
                L17_2 = A0_2
                L16_2 = A0_2.close_search_popup
                L16_2(L17_2)
              end
              L16_2 = log
              L16_2 = L16_2.info
              L17_2 = "search pvp battle timeout"
              L16_2(L17_2)
              L16_2 = "timeout"
              return L16_2
            end
          end
          L16_2 = A0_2.canceled_search
          if L16_2 then
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.cancel
            L16_2(L17_2)
            L17_2 = A0_2
            L16_2 = A0_2.close_search_popup
            L16_2(L17_2)
            L16_2 = "canceled"
            return L16_2
          end
          L16_2 = A0_2.battle
          L17_2 = L16_2
          L16_2 = L16_2.is_error_connect
          L16_2 = L16_2(L17_2)
          if L16_2 then
            L16_2 = A0_2.battle
            L17_2 = L16_2
            L16_2 = L16_2.cancel
            L16_2(L17_2)
            L17_2 = A0_2
            L16_2 = A0_2.close_search_popup
            L16_2(L17_2)
            L16_2 = L5_1.show
            L17_2 = {}
            L18_2 = TRSTR
            L18_2 = L18_2.ERROR
            L17_2.caption = L18_2
            L18_2 = TRSTR
            L18_2 = L18_2["pvp_arena.fail_join_battle"]
            L17_2.text = L18_2
            L16_2(L17_2)
            L16_2 = "error"
            L17_2 = "fail_join_battle"
            return L16_2, L17_2
          else
            L16_2 = ui_event_sound
            L17_2 = "battle_pvp"
            L16_2(L17_2)
            L16_2 = "started"
            L17_2 = nil
            L18_2 = A1_2
            return L16_2, L17_2, L18_2
          end
      end
    end
  end
  else
    L15_2 = A0_2.canceled_search
    if L15_2 then
      L16_2 = A0_2
      L15_2 = A0_2.close_search_popup
      L15_2(L16_2)
      L15_2 = "canceled"
      return L15_2
    else
      L16_2 = A0_2
      L15_2 = A0_2.close_search_popup
      L15_2(L16_2)
      L15_2 = L5_1.show
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2.ERROR
      L16_2.caption = L17_2
      L17_2 = TRSTR
      L17_2 = L17_2["pvp_arena.opponent_dont_found"]
      L16_2.text = L17_2
      L15_2(L16_2)
      L15_2 = "error"
      L16_2 = "opponent_dont_found"
      return L15_2, L16_2
    end
  end
end

L26_1.search_for_pvp_battle = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L26_1.is_autoplay_visible = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L26_1.is_speedup_visible = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.createWidget
  L4_2 = "TextBox"
  L5_2 = "ng_label"
  L6_2 = MyGUI
  L6_2 = L6_2.IntCoord
  L7_2 = 4
  L8_2 = 60
  L9_2 = 250
  L10_2 = 20
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = MyGUI
  L7_2 = L7_2.Align
  L7_2 = L7_2()
  L8_2 = "debug_text"
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2.debug_text = L2_2
  L2_2 = A0_2.debug_text
  L3_2 = L2_2
  L2_2 = L2_2.setProperty
  L4_2 = "TextAlign"
  L5_2 = "Top Left"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.debug_text
  L3_2 = L2_2
  L2_2 = L2_2.setProperty
  L4_2 = "FontName"
  L5_2 = "ng_main_10"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.debug_text
  L3_2 = L2_2
  L2_2 = L2_2.setProperty
  L4_2 = "TextShadowColour"
  L5_2 = "0 0 0 0.55"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  L3_2 = L11_1.instance
  L3_2 = L3_2.smartfox
  L4_2 = L3_2
  L3_2 = L3_2.get_received_packets
  L3_2 = L3_2(L4_2)
  L2_2.start_get_received_packets = L3_2
  L3_2 = L11_1.instance
  L3_2 = L3_2.smartfox
  L4_2 = L3_2
  L3_2 = L3_2.get_received_bytes
  L3_2 = L3_2(L4_2)
  L2_2.start_get_received_bytes = L3_2
  L3_2 = L11_1.instance
  L3_2 = L3_2.smartfox
  L4_2 = L3_2
  L3_2 = L3_2.get_sent_packets
  L3_2 = L3_2(L4_2)
  L2_2.start_get_sent_packets = L3_2
  L3_2 = L11_1.instance
  L3_2 = L3_2.smartfox
  L4_2 = L3_2
  L3_2 = L3_2.get_sent_bytes
  L3_2 = L3_2(L4_2)
  L2_2.start_get_sent_bytes = L3_2
  L3_2 = os
  L3_2 = L3_2.time
  L3_2 = L3_2()
  L2_2.start_time = L3_2
  A0_2.debug_info = L2_2
end

L26_1.create_debug_text = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.debug_text
  if not L1_2 then
    return
  end
  L1_2 = L11_1.instance
  L1_2 = L1_2.smartfox
  L2_2 = L1_2
  L1_2 = L1_2.get_received_packets
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.debug_info
  L2_2 = L2_2.start_get_received_packets
  L1_2 = L1_2 - L2_2
  L2_2 = L11_1.instance
  L2_2 = L2_2.smartfox
  L3_2 = L2_2
  L2_2 = L2_2.get_received_bytes
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.debug_info
  L3_2 = L3_2.start_get_received_bytes
  L2_2 = L2_2 - L3_2
  L3_2 = L11_1.instance
  L3_2 = L3_2.smartfox
  L4_2 = L3_2
  L3_2 = L3_2.get_sent_packets
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.debug_info
  L4_2 = L4_2.start_get_sent_packets
  L3_2 = L3_2 - L4_2
  L4_2 = L11_1.instance
  L4_2 = L4_2.smartfox
  L5_2 = L4_2
  L4_2 = L4_2.get_sent_bytes
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.debug_info
  L5_2 = L5_2.start_get_sent_bytes
  L4_2 = L4_2 - L5_2
  L5_2 = os
  L5_2 = L5_2.time
  L5_2 = L5_2()
  L6_2 = A0_2.debug_info
  L6_2 = L6_2.start_time
  L5_2 = L5_2 - L6_2
  L6_2 = A0_2.debug_text
  L7_2 = string
  L7_2 = L7_2.format
  L8_2 = "in: %d (%.2f kb), out: %d (%.2f kb), avg: %.2f (%.2f kb/s)"
  L9_2 = L1_2
  L10_2 = L2_2 / 1024
  L11_2 = L3_2
  L12_2 = L4_2 / 1024
  L13_2 = L1_2 + L3_2
  L13_2 = L13_2 / L5_2
  L14_2 = L2_2 + L4_2
  L14_2 = L14_2 / 1024
  L14_2 = L14_2 / L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L6_2.caption = L7_2
end

L26_1.update_debug_text = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._started
  if L2_2 then
    L2_2 = L26_1.baseclass
    L2_2 = L2_2.update
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.update_debug_text
    L2_2(L3_2)
    L2_2 = A0_2._link_timer
    if L2_2 then
      L2_2 = A0_2._link_timer
      L2_2 = L2_2 + A1_2
      A0_2._link_timer = L2_2
      L2_2 = A0_2._link_timer
      if 0.5 < L2_2 then
        L2_2 = A0_2._link_widget
        L2_2 = L2_2.alpha
        if 0.5 < L2_2 then
          L2_2 = A0_2._link_widget
          L2_2.alpha = 0
          L2_2 = A0_2._bad_link
          if not L2_2 then
            L2_2 = A0_2._link_widget
            L2_2.visible = false
            A0_2._link_timer = nil
          else
            A0_2._link_timer = 0
          end
        else
          L2_2 = A0_2._link_widget
          L2_2.alpha = 1
          A0_2._link_timer = 0
        end
      end
    end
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

L26_1.update = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.manual_skill_locked_for
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.tick
    L3_2 = A1_2.manual_skill_locked_for
    if L2_2 < L3_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = A1_2.can_cast_manual
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A1_2.manual_skill_locked
      L2_2 = not L2_2
    end
  end
  return L2_2
end

L26_1.check_can_cast_manual = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.cast_manual_skill
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = false
  return L2_2
end

L26_1.on_hero_click = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._bad_link
  if not L1_2 then
    A0_2._link_timer = 0
    A0_2._bad_link = true
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = "bad-link"
    L1_2(L2_2)
    L1_2 = A0_2._link_widget
    L1_2.visible = true
    L1_2 = A0_2._link_widget
    L1_2.alpha = 0
  end
end

L26_1.show_bad_link = L34_1

function L34_1(A0_2)
  local L1_2
  A0_2._bad_link = false
end

L26_1.hide_bad_link = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.model
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.model
    L2_2 = L1_2
    L1_2 = L1_2.cancel
    L1_2(L2_2)
    L1_2 = A0_2.battle
    L1_2 = L1_2.model
    L2_2 = L1_2
    L1_2 = L1_2.get_log
    L1_2 = L1_2(L2_2)
    L2_2 = L10_1.battle_result_code
    L2_2 = L2_2.cancel
    L1_2.result = L2_2
    L2_2 = {}
    L3_2 = A0_2.battle
    L3_2 = L3_2.battle_id
    L2_2.battle_id = L3_2
    L2_2.log = L1_2
    L3_2 = L10_1.battle_result_code
    L3_2 = L3_2.cancel
    L2_2.result_code = L3_2
    L4_2 = A0_2
    L3_2 = A0_2.create_result_command
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L11_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
    else
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "failed set_pvp_battle_result"
      L4_2(L5_2)
    end
  end
  L1_2 = A0_2.root_thread
  if L1_2 then
    L1_2 = A0_2.root_thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.pop
      L0_3(L1_3)
    end
    
    L1_2(L2_2, L3_2)
  end
end

L26_1.on_cancel = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.set_pvp_arena_battle_result
  L3_2 = A1_2
  return L2_2(L3_2)
end

L26_1.create_result_command = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.start_pvp_arena_battle
  L3_2 = A1_2
  return L2_2(L3_2)
end

L26_1.create_start_command = L34_1

function L34_1(A0_2, A1_2)
  A1_2.type = "pvp_arena"
end

L26_1.fill_specific_data = L34_1

function L34_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L15_1.calc_rating_changes
  L5_2 = {}
  L6_2 = A1_2.hero_info
  L6_2 = L6_2.rating
  L5_2.r = L6_2
  L6_2 = A1_2.enemy_info
  L6_2 = L6_2.rating
  L5_2.b = L6_2
  L6_2 = L11_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.pvp_arena
  L6_2 = L6_2.league
  L5_2.league = L6_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.weak_bot
  L5_2.weak_bot = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L10_1.battle_result_code
  L5_2 = L5_2.win
  if A2_2 == L5_2 then
    L5_2 = A1_2.hero_info
    L6_2 = L4_2.r
    L6_2 = L6_2.win
    L5_2.rating = L6_2
    if not A3_2 or A3_2 == 0 then
      L5_2 = A1_2.enemy_info
      L6_2 = L4_2.b
      L6_2 = L6_2.lose
      L5_2.rating = L6_2
    end
  else
    L5_2 = L10_1.battle_result_code
    L5_2 = L5_2.lose
    if A2_2 == L5_2 then
      L5_2 = A1_2.hero_info
      L6_2 = L4_2.r
      L6_2 = L6_2.lose
      L5_2.rating = L6_2
      if not A3_2 or A3_2 == 0 then
        L5_2 = A1_2.enemy_info
        L6_2 = L4_2.b
        L6_2 = L6_2.win
        L5_2.rating = L6_2
      end
    end
  end
end

L26_1.update_ratings = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = A0_2.battle
  L2_2 = L2_2.model
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L1_2.dead_heroes = 0
  L3_2 = L0_1.copy
  L4_2 = L2_2.heroes
  L3_2 = L3_2(L4_2)
  L1_2.heroes = L3_2
  L1_2.alive_heroes = 0
  L3_2 = ipairs
  L4_2 = L1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 then
      L8_2 = L1_2.dead_heroes
      L8_2 = L8_2 + 1
      L1_2.dead_heroes = L8_2
    else
      L8_2 = L1_2.alive_heroes
      L8_2 = L8_2 + 1
      L1_2.alive_heroes = L8_2
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_specific_data
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
  L1_2.dead_enemies = 0
  L3_2 = L0_1.copy
  L4_2 = L2_2.enemies
  L3_2 = L3_2(L4_2)
  L1_2.enemies = L3_2
  L3_2 = ipairs
  L4_2 = L1_2.enemies
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.is_dead
    if L8_2 then
      L8_2 = L1_2.dead_enemies
      L8_2 = L8_2 + 1
      L1_2.dead_enemies = L8_2
    end
  end
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.get_client_log
  L3_2 = L3_2(L4_2)
  L2_2.client_log = L3_2
  L3_2 = A0_2.with_bot
  L2_2.with_bot = L3_2
  L3_2 = {}
  L4_2 = A0_2.battle
  L4_2 = L4_2.battle_id
  L3_2.battle_id = L4_2
  L3_2.log = L2_2
  L4_2 = L2_2.result
  L3_2.result_code = L4_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_info
  L4_2 = L4_2(L5_2)
  L1_2.hero_info = L4_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.get_enemy_info
  L4_2 = L4_2(L5_2)
  L1_2.enemy_info = L4_2
  L4_2 = A0_2.battle
  L4_2 = L4_2.battle_id
  L1_2.battle_id = L4_2
  L4_2 = L1_2.hero_info
  L5_2 = L1_2.hero_info
  L5_2 = L5_2.rating
  L4_2.start_rating = L5_2
  L4_2 = L1_2.enemy_info
  L5_2 = L1_2.enemy_info
  L5_2 = L5_2.rating
  L4_2.start_rating = L5_2
  L4_2 = L2_2.result
  L5_2 = L10_1.battle_result_code
  L5_2 = L5_2.win
  if L4_2 == L5_2 then
    L4_2 = L1_2.hero_info
    L4_2.is_win = true
    L4_2 = L1_2.hero_info
    L5_2 = math
    L5_2 = L5_2.max
    L6_2 = 1
    L7_2 = L1_2.dead_heroes
    L7_2 = 3 - L7_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.stars = L5_2
    L4_2 = L1_2.enemy_info
    L4_2.stars = 0
  else
    L4_2 = L2_2.result
    L5_2 = L10_1.battle_result_code
    L5_2 = L5_2.lose
    if L4_2 == L5_2 then
      L4_2 = L1_2.hero_info
      L4_2.stars = 0
      L4_2 = L1_2.enemy_info
      L5_2 = math
      L5_2 = L5_2.max
      L6_2 = 1
      L7_2 = L1_2.dead_enemies
      L7_2 = 3 - L7_2
      L5_2 = L5_2(L6_2, L7_2)
      L4_2.stars = L5_2
      L4_2 = L1_2.enemy_info
      L4_2.is_win = true
    else
      L4_2 = L1_2.enemy_info
      L4_2.is_win = false
      L4_2 = L1_2.hero_info
      L4_2.is_win = false
      L4_2 = L1_2.enemy_info
      L4_2.stars = 0
      L4_2 = L1_2.hero_info
      L4_2.stars = 0
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_ratings
  L6_2 = L1_2
  L7_2 = L2_2.result
  L8_2 = L2_2.clone_bot
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_result_command
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.close_room
  L5_2(L6_2)
  L5_2 = L25_1.send_gameplay_event
  if L5_2 then
    L5_2 = L25_1.send_gameplay_event
    L6_2 = "stop"
    L5_2(L6_2)
  end
  L5_2 = L11_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.execute_drop
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = {}
    L7_2 = A0_2._stat_mechanics
    L6_2.mechanics = L7_2
    L7_2 = L1_2.hero_info
    L7_2 = L7_2.rating
    L6_2.value = L7_2
    L7_2 = L1_2.alive_heroes
    L6_2.count = L7_2
    L7_2 = L33_1
    L8_2 = L1_2.enemy_info
    L8_2 = L8_2.uid
    L9_2 = L2_2.clone_bot
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.k1 = L7_2
    L7_2 = A0_2.with_bot
    if L7_2 then
      L7_2 = L1_2.enemy_info
      L7_2 = L7_2.start_rating
      if L7_2 then
        goto lbl_170
      end
    end
    L7_2 = L1_2.enemy_info
    L7_2 = L7_2.rating
    ::lbl_170::
    L6_2.k2 = L7_2
    L7_2 = L1_2.enemy_info
    L7_2 = L7_2.level
    L6_2.k3 = L7_2
    L7_2 = tostring
    L8_2 = A0_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.get_battle_legue
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L6_2.type = L7_2
    L7_2 = A0_2.battle
    L7_2 = L7_2.weak_bot
    if L7_2 then
      L7_2 = 1
      if L7_2 then
        goto lbl_188
      end
    end
    L7_2 = 0
    ::lbl_188::
    L6_2.item = L7_2
    L7_2 = L2_2.result
    L8_2 = L10_1.battle_result_code
    L8_2 = L8_2.win
    if L7_2 == L8_2 then
      L7_2 = L1_2.hero_info
      L7_2 = L7_2.stars
      L6_2.sub_type = L7_2
    end
    L7_2 = application
    L7_2 = L7_2.stat
    L8_2 = L7_2
    L7_2 = L7_2.send_event
    L9_2 = A0_2.battle
    L9_2 = L9_2.model
    L10_2 = L9_2
    L9_2 = L9_2.get_result_status_for_stats
    L11_2 = false
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = A0_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.get_lag_stat
    L7_2 = L7_2(L8_2)
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.send_event
    L10_2 = "pvp_health"
    L11_2 = {}
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L7_2.time
    L13_2 = L13_2 * 100
    L12_2 = L12_2(L13_2)
    L12_2 = L12_2 * 0.01
    L11_2.value = L12_2
    L12_2 = L7_2.count
    L11_2.count = L12_2
    L12_2 = A0_2._stat_mechanics
    L11_2.mechanics = L12_2
    L12_2 = L33_1
    L13_2 = L1_2.enemy_info
    L13_2 = L13_2.uid
    L14_2 = L2_2.clone_bot
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.k1 = L12_2
    L12_2 = L7_2.reset_udp
    if L12_2 then
      L12_2 = "tcp"
    end
    L11_2.k2 = L12_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = L7_2.ping
    if L8_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.send_event
      L10_2 = "sf_ping"
      L11_2 = {}
      L11_2.mechanics = "arena"
      L11_2.k1 = "battle"
      L12_2 = L7_2.ping
      L11_2.value = L12_2
      L8_2(L9_2, L10_2, L11_2)
    end
    L8_2 = L4_2.rewards
    if L8_2 then
      L8_2 = next
      L9_2 = L4_2.rewards
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L4_1.stat_rewards
        L9_2 = L4_2.rewards
        L10_2 = A0_2.mechanics
        L8_2(L9_2, L10_2)
      end
    end
    L8_2 = L11_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.force_commit
    L8_2(L9_2)
  else
    L6_2 = log
    L6_2 = L6_2.info
    L7_2 = "failed set_pvp_battle_result"
    L6_2(L7_2)
  end
  L6_2 = L1_2.hero_info
  L7_2 = L4_2.apply_arena_schield
  L6_2.arena_schield = L7_2
  L6_2 = L1_2.hero_info
  L7_2 = L11_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L7_2 = L7_2.pvp_arena
  L7_2 = L7_2.rating
  L6_2.rating = L7_2
  L1_2.log = L2_2
  L6_2 = L4_2.chest_reward_id
  L1_2.chest_id = L6_2
  L6_2 = L4_2.chest_level
  L1_2.chest_level = L6_2
  L6_2 = L4_2.chest_league
  L1_2.chest_league = L6_2
  L6_2 = A0_2.battle_type
  L1_2.battle_type = L6_2
  L1_2.my_log = true
  L6_2 = application
  L6_2 = L6_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L14_1
    L1_3 = L1_2
    L2_3 = L5_2
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.get_drop_resources
    L1_3 = L1_3(L2_3)
    L2_3 = next
    L3_3 = L1_3
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L1_3 = nil
    end
    L3_3 = L0_3
    L2_3 = L0_3.get_stars
    L2_3 = L2_3(L3_3)
    L3_3 = {}
    L4_3 = {}
    L5_3 = L4_2.added_souls
    L4_3.added_souls = L5_3
    L5_3 = L4_2.prev_rating
    L4_3.prev_rating = L5_3
    L5_3 = L4_2.chest_index
    if L5_3 then
      L5_3 = {}
      L6_3 = L4_2.chest_index
      L5_3.idx = L6_3
      L7_3 = L0_3
      L6_3 = L0_3.get_chest_pos
      L6_3 = L6_3(L7_3)
      L5_3.pos = L6_3
    end
    L4_3.chest = L5_3
    L5_3 = L0_3.dead_enemy_positions
    L4_3.dead_enemy_positions = L5_3
    L5_3 = L0_3.stars_amount
    L4_3.stars = L5_3
    L3_3.pvp_arena_battle_end = L4_3
    L4_3 = L0_3.show_improve_hero_id
    L3_3.show_improve_hero_id = L4_3
    L3_3.drop_resources = L1_3
    L4_3 = L1_2.type
    L3_3.battle_type = L4_3
    L4_3 = L9_1
    L5_3 = L4_3
    L4_3 = L4_3.pop_current
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
  end
  
  L6_2(L7_2, L8_2)
end

L26_1.on_complete = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.cancel_search
  L1_2(L2_2)
end

L26_1.on_app_deactivated = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = L26_1.baseclass
  L1_2 = L1_2.on_app_activated
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_app_activated
    L1_2(L2_2)
  end
end

L26_1.on_app_activated = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "pvp_arena:cancel_search"
  L1_2(L2_2)
  A0_2.canceled_search = true
end

L26_1.cancel_search = L34_1

function L34_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.object_to_ui
  L5_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = nil
  L6_2 = nil
  L7_2 = A2_2.model
  L7_2 = L7_2.self_camp
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  if L7_2 == L8_2 then
    L5_2 = A0_2.opponent_souls_label
    L7_2 = A0_2.battle
    L7_2 = L7_2.model
    L6_2 = L7_2.enemy_souls
  else
    L5_2 = A0_2.player_souls_label
    L7_2 = A0_2.battle
    L7_2 = L7_2.model
    L6_2 = L7_2.player_souls
  end
  L8_2 = L5_2
  L7_2 = L5_2.get_icon_pos
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2[1]
  L8_2 = L8_2 - 6
  L7_2[1] = L8_2
  L8_2 = L7_2[2]
  L8_2 = L8_2 - 6
  L7_2[2] = L8_2
  L8_2 = L19_1.play
  L9_2 = {}
  L9_2.modal = A0_2
  L9_2.count = 1
  L9_2.object = L3_2
  L9_2.start_pos = L4_2
  L9_2.end_pos = L7_2
  L9_2.time = 1
  L9_2.hide_time = 0.1
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.set_value
    L2_3 = L6_2
    L0_3(L1_3, L2_3)
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.animate
    L0_3(L1_3)
  end
  
  L9_2.on_end = L10_2
  L8_2(L9_2)
end

L26_1.on_unit_dead = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "send_emoji"
  L4_2 = A1_2.type
  L5_2 = A1_2.variant
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.send_emoji
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.close_emoji
  L2_2(L3_2)
  L2_2 = A0_2._emoji_count
  L2_2 = L2_2 - 1
  A0_2._emoji_count = L2_2
end

L26_1.send_emoji = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "anim"
  L3_2.variant = "compliment"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_compliment = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "anim"
  L3_2.variant = "sorrow"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_sorrow = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "anim"
  L3_2.variant = "fury"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_fury = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "anim"
  L3_2.variant = "joy"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_joy = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.1"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_1 = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.2"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_2 = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.3"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_3 = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.4"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_4 = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.5"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_5 = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.send_emoji
  L3_2 = {}
  L3_2.type = "text"
  L3_2.variant = "battle_emoji.6"
  L1_2(L2_2, L3_2)
end

L26_1.on_emoji_btn_6 = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._emoji_count
  if L2_2 then
    L2_2 = A0_2._emoji_count
    if not (L2_2 < 1) then
      goto lbl_35
    end
  end
  L2_2 = {}
  L3_2 = A1_2.absolutePosition
  L3_2 = L3_2.left
  L4_2 = A1_2.size
  L4_2 = L4_2.width
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2.absolutePosition
  L4_2 = L4_2.top
  L5_2 = A1_2.size
  L5_2 = L5_2.height
  L4_2 = L4_2 + L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = L20_1.play
  L4_2 = {}
  L4_2.modal = A0_2
  L5_2 = A0_2.root_thread
  L4_2.thread = L5_2
  L5_2 = TRSTR
  L5_2 = L5_2["battle_emoji.limit"]
  L4_2.text = L5_2
  L4_2.color = "#e80e0e"
  L4_2.pos = L2_2
  L5_2 = Sandbox
  L5_2 = L5_2.FontAlign
  L5_2 = L5_2.ALIGN_LEFT
  L4_2.align = L5_2
  L3_2(L4_2)
  do return end
  ::lbl_35::
  L2_2 = A0_2.pvp_gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "emoji_panel"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.visible
    if not L3_2 then
      L2_2.visible = true
      L4_2 = L0_1.new
      L5_2 = {}
      L6_2 = Sandbox
      L6_2 = L6_2.ControllerAlpha
      L7_2 = L2_2.Color
      L6_2 = L6_2(L7_2)
      L7_2 = L2_2.Color
      L7_2 = L7_2.Alpha
      L5_2.Begin = L7_2
      L5_2.End = 1
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L5_2 = L0_1.new
      L6_2 = {}
      L7_2 = A0_2._emoji_panel_pr
      if not L7_2 then
        L7_2 = Sandbox
        L7_2 = L7_2.Processor
        L7_2 = L7_2()
      end
      L6_2.Controller = L4_2
      L6_2.Time = 0.3
      L6_2[1] = L7_2
      L5_2 = L5_2(L6_2)
      A0_2._emoji_panel_pr = L5_2
      L5_2 = A0_2._emoji_panel_pr
      L5_2.OnEnd = nil
      L5_2 = A0_2._emoji_panel_pr
      L6_2 = L5_2
      L5_2 = L5_2.Start
      L5_2(L6_2)
      L5_2 = A0_2.root_thread
      L6_2 = L5_2
      L5_2 = L5_2.AddThread
      L7_2 = A0_2._emoji_panel_pr
      L5_2(L6_2, L7_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.close_emoji
      L4_2(L5_2)
    end
  end
end

L26_1.on_emoji_btn_open = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._emoji_disabled
  if L2_2 then
    A0_2._emoji_disabled = false
    A1_2.caption = "on"
  else
    A1_2.caption = "off"
    L3_2 = A0_2
    L2_2 = A0_2.disable_emoji
    L2_2(L3_2)
  end
end

L26_1.on_emoji_btn_disable = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_panel"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L0_1.new
    L3_2 = {}
    L4_2 = Sandbox
    L4_2 = L4_2.ControllerAlpha
    L5_2 = L1_2.Color
    L4_2 = L4_2(L5_2)
    L5_2 = L1_2.Color
    L5_2 = L5_2.Alpha
    L3_2.Begin = L5_2
    L3_2.End = 0
    L3_2[1] = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = L0_1.new
    L4_2 = {}
    L5_2 = A0_2._emoji_panel_pr
    if not L5_2 then
      L5_2 = Sandbox
      L5_2 = L5_2.Processor
      L5_2 = L5_2()
    end
    L4_2.Controller = L2_2
    L4_2.Time = 0.3
    
    function L6_2()
      local L0_3, L1_3
      L1_2.visible = false
    end
    
    L4_2.OnEnd = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    A0_2._emoji_panel_pr = L3_2
    L3_2 = A0_2._emoji_panel_pr
    L4_2 = L3_2
    L3_2 = L3_2.Start
    L3_2(L4_2)
    L3_2 = A0_2.root_thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    L5_2 = A0_2._emoji_panel_pr
    L3_2(L4_2, L5_2)
  end
end

L26_1.close_emoji = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.bind_emoji_speech
  L1_2(L2_2)
  L1_2 = pairs
  L2_2 = L26_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = type
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    if L6_2 == "function" then
      L6_2 = string
      L6_2 = L6_2.match
      L7_2 = L4_2
      L8_2 = "on_(emoji_btn_.+)"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L7_2 = A0_2.pvp_gui
        L8_2 = L7_2
        L7_2 = L7_2.findWidget
        L9_2 = L6_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L8_2 = log
          L8_2 = L8_2.error
          L9_2 = "not found emoji btn"
          L10_2 = L6_2
          L8_2(L9_2, L10_2)
        else
          L9_2 = L7_2
          L8_2 = L7_2.eventMouseButtonPressed
          
          function L10_2(A0_3)
            local L1_3, L2_3, L3_3
            L1_3 = L5_2
            L2_3 = A0_2
            L3_3 = A0_3
            L1_3(L2_3, L3_3)
          end
          
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L1_2 = A0_2.pvp_gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "emoji_btn_open"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
end

L26_1.bind_emoji_btns = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.settings
  L1_2 = L1_2.auto_start_available
  if not L1_2 then
    L1_2 = L11_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_area_unlock
    L3_2 = "pvp_autoplay"
    L1_2 = L1_2(L2_2, L3_2)
  end
  return L1_2
end

L26_1.is_autoplay_available = L34_1

function L34_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp_autoplay"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L4_2 = A0_2.notification_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "autoplay"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["battle.pvp_autoplay_popup"]
  L8_2.level = L3_2
  L8_2[1] = L9_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L26_1.on_autoplay_block_MouseButtonClick = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L26_1.is_speedup_available = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp_speedup"
  return L1_2(L2_2, L3_2)
end

L26_1.is_speedup_unlocked = L34_1

function L34_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L11_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "pvp_speedup"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L4_2 = A0_2.notification_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "speedup"
  L6_2 = L6_2(L7_2, L8_2)
  if L1_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["battle.pvp_speedup_popup.offline"]
    if L7_2 then
      goto lbl_26
    end
  end
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["battle.pvp_speedup_popup.locked"]
  L8_2.level = L3_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  ::lbl_26::
  L4_2(L5_2, L6_2, L7_2)
end

L26_1.on_speedup_block_MouseButtonClick = L34_1

function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.search_panels
  if not L2_2 then
    L2_2 = {}
    A0_2.search_panels = L2_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.search_panels
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L26_1.attach_search_panel = L34_1

function L34_1(A0_2)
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
  L1_2 = L26_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L1_2(L2_2)
end

L26_1.discard = L34_1

function L34_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_cancel
  L1_2(L2_2)
end

L26_1.surrender = L34_1

function L34_1(A0_2)
  local L1_2
end

L26_1.load_profile_settings = L34_1

function L34_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.speedup_manager
  L2_2 = L1_2
  L1_2 = L1_2.save_profile_speedup
  L1_2(L2_2)
end

L26_1.save_profile_speedup = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L11_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.set_user_profile_data
  L4_2 = "auto_battle"
  L5_2 = L1_2.stateSelected
  L2_2(L3_2, L4_2, L5_2)
end

L26_1.save_profile_autoplay = L34_1

function L34_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.speedup_manager
  L2_2 = L1_2
  L1_2 = L1_2.get_speedup
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.speedup_manager
  L2_2 = L2_2.default_speed
  if L1_2 == L2_2 then
    L2_2 = A0_2.speedup_manager
    L3_2 = L2_2
    L2_2 = L2_2.increase_speed
    L2_2(L3_2)
  else
    L2_2 = A0_2.speedup_manager
    L3_2 = L2_2
    L2_2 = L2_2.set_default_speed
    L2_2(L3_2)
  end
end

L26_1.on_speedup = L34_1

function L34_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.speedup = "speedup_battle"
  return L1_2
end

L26_1.get_profile_field = L34_1
return L26_1
