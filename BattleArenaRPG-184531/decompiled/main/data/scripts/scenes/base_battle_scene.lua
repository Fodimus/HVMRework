local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_with_transition"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "battle.battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "battle.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "battle.hero_button"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "battle.titan_button"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.message_box"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.battle_pause_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.vip_offer.vip_offer_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.hero_cell"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.context"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.constants"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.time"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "utils.animation"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "ui.notification_popup"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "ui.utils"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "ui.alpha_fade"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "platform.social"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "bit32"
L23_1 = L23_1(L24_1)
L24_1 = "[battle]"
L25_1 = _G
L25_1.collision_resolve = false
L25_1 = L0_1.class
L26_1 = L1_1
L25_1 = L25_1(L26_1)
L25_1.name = "BaseBattleScene"

function L26_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L1_2.fullscreen = true
  L1_2.name = "ui/battle/base_screen.layout"
  A0_2.layout = L1_2
end

L25_1._init = L26_1

function L26_1(A0_2, A1_2)
  return A1_2
end

L25_1.transition_effect = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = error
  L2_2 = "need override: create_battle"
  L1_2(L2_2)
end

L25_1.create_battle = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = {}
  A0_2.heroes_data = L3_2
  L3_2 = L14_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = L8_2.type
    L11_2 = L16_1.unit_type
    L11_2 = L11_2.hero
    if L10_2 == L11_2 then
      L10_2 = L14_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.heroes
      L11_2 = L8_2.id
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2
      L10_2 = L10_2.dump
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    else
      L10_2 = L8_2.type
      L11_2 = L16_1.unit_type
      L11_2 = L11_2.mercenary
      if L10_2 == L11_2 then
        L10_2 = L14_1.instance
        L10_2 = L10_2.model
        L10_2 = L10_2.mercenaries
        L10_2 = L10_2[A2_2]
        L11_2 = L10_2
        L10_2 = L10_2.dump
        L10_2 = L10_2(L11_2)
        L9_2 = L10_2
      else
        L10_2 = L8_2.type
        L11_2 = L16_1.unit_type
        L11_2 = L11_2.pet
        if L10_2 == L11_2 then
          L10_2 = L14_1.instance
          L10_2 = L10_2.model
          L10_2 = L10_2.pets
          L11_2 = L8_2.id
          L10_2 = L10_2[L11_2]
          L11_2 = L10_2
          L10_2 = L10_2.dump
          L10_2 = L10_2(L11_2)
          L9_2 = L10_2
        else
          L10_2 = L8_2.type
          L11_2 = L16_1.unit_type
          L11_2 = L11_2.titan
          if L10_2 == L11_2 then
            L10_2 = L14_1.instance
            L10_2 = L10_2.model
            L10_2 = L10_2.titans
            L11_2 = L8_2.id
            L10_2 = L10_2[L11_2]
            L11_2 = L10_2
            L10_2 = L10_2.dump
            L10_2 = L10_2(L11_2)
            L9_2 = L10_2
          end
        end
      end
    end
    if L9_2 then
      L10_2 = L8_2.type
      L9_2.type = L10_2
      L9_2.selected_at = L3_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.heroes_data
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L25_1.load_heroes_data = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.back_timer
  if L2_2 then
    L2_2 = A0_2.back_timer
  end
  if A1_2 >= L2_2 or A1_2 < 0 then
    return
  end
  A0_2.back_timer = A1_2
  L2_2 = A0_2.time_label
  L3_2 = {}
  L4_2 = L2_2.absolutePosition
  L4_2 = L4_2.left
  L5_2 = L2_2.size
  L5_2 = L5_2.width
  L6_2 = tostring
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L6_2 = #L6_2
  L6_2 = 10 * L6_2
  L5_2 = L5_2 - L6_2
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L5_2 = 50
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = Sandbox
  L5_2 = L5_2.TextDrawAttributes
  L5_2 = L5_2()
  L7_2 = L5_2
  L6_2 = L5_2.SetPassColor
  L8_2 = "Main"
  L9_2 = "#ffffff"
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2
  L6_2 = L5_2.SetPassColor
  L8_2 = "Outline"
  L9_2 = Sandbox
  L9_2 = L9_2.Color
  L10_2 = 0.5
  L11_2 = 0
  L12_2 = 0
  L13_2 = 1
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L7_2 = L5_2
  L6_2 = L5_2.SetPassColor
  L8_2 = "Shadow"
  L9_2 = Sandbox
  L9_2 = L9_2.Color
  L10_2 = 0
  L11_2 = 0
  L12_2 = 0
  L13_2 = 0.75
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.Label
  L8_2 = L8_2()
  L9_2 = fonts
  L9_2 = L9_2.ng_main_24_ol_sh
  L7_2.Font = L9_2
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L7_2.Text = L9_2
  L7_2.DrawAttributes = L5_2
  L9_2 = Sandbox
  L9_2 = L9_2.FontAlign
  L9_2 = L9_2.ALIGN_CENTER
  L7_2.Align = L9_2
  L9_2 = {}
  L10_2 = 0
  L11_2 = fonts
  L11_2 = L11_2.ng_main_24_ol_sh
  L11_2 = L11_2.Height
  L11_2 = L11_2 / 2
  L12_2 = fonts
  L12_2 = L12_2.ng_main_24_ol_sh
  L12_2 = L12_2.Baseline
  L11_2 = L11_2 - L12_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2.Pos = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Container
  L7_2 = L7_2()
  L9_2 = L7_2
  L8_2 = L7_2.AddObject
  L10_2 = L6_2
  L8_2(L9_2, L10_2)
  L7_2.Translate = L3_2
  L9_2 = L4_2
  L8_2 = L4_2.AddObject
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = L18_1.build_sequency
  L9_2 = {}
  L10_2 = {}
  L11_2 = {}
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.ControllerElastic
  L14_2 = L0_1.new
  L15_2 = {}
  L16_2 = Sandbox
  L16_2 = L16_2.ControllerTranslate
  L18_2 = L7_2
  L17_2 = L7_2.GetTransformModificator
  L17_2, L18_2, L19_2 = L17_2(L18_2)
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  L17_2 = {}
  L18_2 = L3_2[1]
  L19_2 = 15
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L15_2.Begin = L17_2
  L15_2.End = L3_2
  L15_2[1] = L16_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L12_2.Phases = 1
  L12_2.Hard = 8
  L12_2[1] = L13_2
  L13_2 = {}
  L14_2 = Sandbox
  L14_2 = L14_2.ControllerScale
  L16_2 = L7_2
  L15_2 = L7_2.GetTransformModificator
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L15_2 = L7_2.Scale
  L13_2.Begin = L15_2
  L15_2 = L7_2.Scale
  L15_2 = L15_2 * 2
  L13_2.End = L15_2
  L13_2[1] = L14_2
  L14_2 = {}
  L15_2 = Sandbox
  L15_2 = L15_2.ControllerAlpha
  L17_2 = L7_2
  L16_2 = L7_2.GetColorModificator
  L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L14_2.Begin = 1
  L14_2.End = 0
  L14_2[1] = L15_2
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L11_2[3] = L14_2
  L10_2.time = 0.7
  L10_2[1] = L11_2
  L9_2[1] = L10_2
  L8_2 = L8_2(L9_2)
  L10_2 = L8_2
  L9_2 = L8_2.Start
  L9_2(L10_2)
  L9_2 = A0_2.root_thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
  if A1_2 == 0 then
    L10_2 = L4_2
    L9_2 = L4_2.RemoveObject
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
  end
end

L25_1.show_counter = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = A2_2
  end
end

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L14_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.is_screen_preview
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = false
  L2_2 = false
  L3_2 = true
  if L1_2 then
    L4_2 = L26_1
    L5_2 = A0_2.gui
    L6_2 = "heroes_bg"
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = L26_1
    L5_2 = A0_2.gui
    L6_2 = "heroes"
    L7_2 = false
    L4_2(L5_2, L6_2, L7_2)
  end
  L4_2 = L26_1
  L5_2 = A0_2.gui
  L6_2 = "autoplay"
  L7_2 = false
  L4_2(L5_2, L6_2, L7_2)
  if L2_2 then
    L4_2 = A0_2.battle
    L4_2 = L4_2.autoplay
    if not L4_2 then
      L4_2 = A0_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.toggle_autoplay
      L4_2(L5_2)
    end
  end
  if L1_2 then
    L4_2 = pairs
    L5_2 = A0_2.heroes_buttons
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L8_2
      L9_2 = L8_2.dead
      L9_2(L10_2)
    end
    L4_2 = {}
    A0_2.heroes_buttons = L4_2
  end
  L4_2 = A0_2.battle
  L4_2 = L4_2.popups
  L4_2 = L4_2.container
  L4_2.Visible = false
end

L25_1.setup_screen_preview = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.gold_value = 0
  A0_2.loot_collected = 0
  A0_2.hide_parameters = false
  L1_2 = L14_1.instance
  L1_2 = L1_2.checkers_queue
  L2_2 = L1_2
  L1_2 = L1_2.lock
  L1_2(L2_2)
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.pause = false
  L2_2 = A0_2
  L1_2 = A0_2.create_battle
  L1_2(L2_2)
  L1_2 = A0_2.root_container
  L2_2 = L1_2
  L1_2 = L1_2.AddObject
  L3_2 = A0_2.battle
  L3_2 = L3_2.screen_scene
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = A0_2.battle
  L3_2 = L3_2.thread
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  L1_2.ui = A0_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.start
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_modificator_btns
  L1_2(L2_2)
  L1_2 = L19_1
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
  L1_2 = L19_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup2.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_auras
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_heroes_buttons
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonPressed
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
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
  
  L1_2(L2_2, L3_2)
  L1_2 = collectgarbage
  L2_2 = "collect"
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.FrameInterval = 1
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.ScreenKeepOn = true
  L2_2 = A0_2
  L1_2 = A0_2.setup_music
  L3_2 = true
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_collision
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.process_speedup
  L3_2 = 1
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_screen_preview
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_enter_to_battle_screen
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_profile_settings
  L1_2(L2_2)
end

L25_1.present = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.system_edges_supported
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L24_1
    L3_2 = "set system edges"
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.SetSystemEdges
    L3_2 = false
    L4_2 = false
    L5_2 = false
    L6_2 = true
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
end

L25_1.on_enter_to_battle_screen = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "autoplay"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "speedup"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "speedup_block"
  L4_2 = L4_2(L5_2, L6_2)
  if L1_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_autoplay_visible
    L5_2 = L5_2(L6_2)
    L1_2.visible = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.is_autoplay_available
    L5_2 = L5_2(L6_2)
    L2_2.enabled = L5_2
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.is_speedup_visible
    L5_2 = L5_2(L6_2)
    L4_2.visible = L5_2
    L6_2 = A0_2
    L5_2 = A0_2.is_speedup_available
    L5_2 = L5_2(L6_2)
    L3_2.enabled = L5_2
  end
end

L25_1.setup_modificator_btns = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = application
  L1_2 = L1_2.system_edges_supported
  if L1_2 then
    L1_2 = log
    L1_2 = L1_2.info
    L2_2 = L24_1
    L3_2 = "reset system edges"
    L1_2(L2_2, L3_2)
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.SetSystemEdges
    L3_2 = false
    L4_2 = false
    L5_2 = false
    L6_2 = false
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  end
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.heroes_buttons
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.heroes_buttons
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.destroy
      L6_2(L7_2)
    end
  end
  L1_2 = {}
  A0_2.heroes_buttons = L1_2
  L1_2 = L5_1
  L2_2 = L1_2
  L1_2 = L1_2.drop_cache
  L1_2(L2_2)
  L1_2 = L14_1.instance
  L1_2 = L1_2.checkers_queue
  L2_2 = L1_2
  L1_2 = L1_2.unlock
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = application
  L2_2 = L2_2.ui_frame_interval
  L1_2.FrameInterval = L2_2
  L1_2 = application
  L1_2 = L1_2.app
  L1_2.ScreenKeepOn = false
  L2_2 = A0_2
  L1_2 = A0_2.setup_music
  L3_2 = false
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skill_popup
  if L1_2 then
    L1_2 = A0_2.skill_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.discard
  L2_2 = A0_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
end

L25_1.discard = L27_1

function L27_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.get_speedup
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_10
    end
  end
  L1_2 = 1
  ::lbl_10::
  return L1_2
end

L25_1.get_speedup = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.battle
  if L2_2 then
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.set_speedup
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "speedup"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A1_2 ~= 1
    L2_2.stateSelected = L3_2
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "speedup"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = "x"
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    L3_2.caption = L4_2
    if A1_2 == 4 then
      L3_2 = "#FFD450"
      if L3_2 then
        goto lbl_38
      end
    end
    if A1_2 == 2 then
      L3_2 = "#00FFFF"
      if L3_2 then
        goto lbl_38
      end
    end
    L3_2 = "#FFFFFF"
    ::lbl_38::
    L4_2 = A0_2.gui
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "speedup"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.textColour = L3_2
  end
end

L25_1.process_speedup = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "collision"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = _G
    L2_2 = L2_2.collision_resolve
    L1_2.stateSelected = L2_2
  end
end

L25_1.process_collision = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_autoplay
  L1_2(L2_2)
end

L25_1.on_autoplay_MouseButtonClick = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_speedup
  L1_2 = L1_2(L2_2)
  if L1_2 == 1 then
    L3_2 = A0_2
    L2_2 = A0_2.process_speedup
    L4_2 = 2
    L2_2(L3_2, L4_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.process_speedup
    L4_2 = 1
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.save_profile_speedup
  L2_2(L3_2)
end

L25_1.on_speedup = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_speedup
  L1_2(L2_2)
end

L25_1.on_speedup_MouseButtonClick = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "autoplay"
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L4_2 = A0_2.notification_popup
    if L4_2 then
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
      L9_2 = L9_2["battle.autoplay_popup"]
      L8_2.level = L3_2
      L8_2[1] = L9_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    end
  end
end

L25_1.on_autoplay_block_MouseButtonClick = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_speedup_available
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.on_pause
    L3_2 = "vip_offer"
    L1_2(L2_2, L3_2)
  end
end

L25_1.on_speedup_block_MouseButtonClick = L27_1

function L27_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = _G
  L2_2 = _G
  L2_2 = L2_2.collision_resolve
  L2_2 = not L2_2
  L1_2.collision_resolve = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.process_collision
  L1_2(L2_2)
end

L25_1.on_collision_MouseButtonClick = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.on_touch
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_mouse_down = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.on_touch_move
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_mouse_move = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.on_touch_up
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L25_1.on_mouse_up = L27_1

function L27_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.complete
  L1_2 = not L1_2
  return L1_2
end

L25_1.allow_cancel_battle = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 and A1_2 == "vip_offer" then
    L2_2 = L12_1
    return L2_2()
  else
    L2_2 = L11_1
    L3_2 = A0_2.battle
    L3_2 = L3_2.model
    L5_2 = A0_2
    L4_2 = A0_2.allow_cancel_battle
    L4_2, L5_2 = L4_2(L5_2)
    return L2_2(L3_2, L4_2, L5_2)
  end
end

L25_1.create_pause_window = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.setup_music
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.pause_window
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.create_pause_window
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.pause_window = L2_2
    L2_2 = A0_2.pause_window
    L3_2 = L2_2
    L2_2 = L2_2.show
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.process_pause_window
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.root_thread
  L3_2 = L2_2
  L2_2 = L2_2.RemoveThread
  L4_2 = A0_2.battle
  L4_2 = L4_2.thread
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.reset_target
  L2_2(L3_2)
  L2_2 = L22_1.send_gameplay_event
  if L2_2 then
    L2_2 = L22_1.send_gameplay_event
    L3_2 = "stop"
    L2_2(L3_2)
  end
end

L25_1.on_pause = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.pause_window
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A1_2
    if L0_3 then
      L0_3 = A1_2
      if L0_3 == "vip_offer" then
        L0_3 = A0_2.root_thread
        L1_3 = L0_3
        L0_3 = L0_3.AddThread
        L2_3 = A0_2.battle
        L2_3 = L2_3.thread
        L0_3(L1_3, L2_3)
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_modificator_btns
        L0_3(L1_3)
        L0_3 = A0_2.pause_window
        L0_3 = L0_3.accepted
        if L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.is_speedup_available
          L0_3 = L0_3(L1_3)
          if L0_3 then
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.on_speedup
            L0_3(L1_3)
          end
        end
    end
    else
      L0_3 = A0_2.pause_window
      L0_3 = L0_3.continue
      if L0_3 then
        L0_3 = L22_1.send_gameplay_event
        if L0_3 then
          L0_3 = L22_1.send_gameplay_event
          L1_3 = "start"
          L0_3(L1_3)
        end
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_music
        L2_3 = true
        L0_3(L1_3, L2_3)
        L0_3 = A0_2.root_thread
        L1_3 = L0_3
        L0_3 = L0_3.AddThread
        L2_3 = A0_2.battle
        L2_3 = L2_3.thread
        L0_3(L1_3, L2_3)
      else
        L0_3 = A0_2.battle
        L0_3 = L0_3.complete
        if not L0_3 then
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_cancel
          L0_3(L1_3)
        end
      end
    end
    A0_2.pause_window = nil
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.process_pause_window = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L1_2.autoplay = false
  L2_2 = A0_2
  L1_2 = A0_2.on_autoplay
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.enabled = false
end

L25_1.force_autoplay = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.toggle_autoplay
  L1_2(L2_2)
  L1_2 = A0_2.gui
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "autoplay"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.battle
  L2_2 = L2_2.autoplay
  L1_2.stateSelected = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.save_profile_autoplay
  L1_2(L2_2)
end

L25_1.on_autoplay = L27_1

function L27_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 30
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L2_2 < L3_2 then
    L3_2 = "#ffffff"
    if L3_2 then
      goto lbl_12
    end
  end
  L3_2 = "#ff0000"
  ::lbl_12::
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 0
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L6_2 = L17_1.format_time
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 .. L6_2
  return L5_2
end

L25_1.format_time = L27_1

function L27_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._active_use_hero_button
  if L1_2 then
    L1_2 = MyGUI
    L1_2 = L1_2.InputManager
    L1_2 = L1_2.getInstancePtr
    L1_2 = L1_2()
    L2_2 = L1_2
    L1_2 = L1_2.getMousePosition
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.set_target_select
    L4_2 = A0_2._active_use_hero_button
    L5_2 = L4_2
    L4_2 = L4_2.get_hero
    L4_2 = L4_2(L5_2)
    L5_2 = Sandbox
    L5_2 = L5_2.Vector2f
    L6_2 = L1_2.left
    L7_2 = L1_2.top
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = A0_2._active_use_hero_button
    L7_2 = L6_2
    L6_2 = L6_2.get_button
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.absoluteRect
    L7_2 = L6_2
    L6_2 = L6_2.insidef
    L8_2 = L1_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  end
end

L25_1.update_select_target_position = L27_1
L27_1 = {}

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L25_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_select_target_position
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  if not L3_2 then
    L3_2 = L27_1
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.time_label
  if L2_2 then
    L2_2 = A0_2.battle
    if L2_2 then
      L2_2 = A0_2.last_time
      L3_2 = A0_2.battle
      L3_2 = L3_2.model
      L3_2 = L3_2.time
      if L2_2 ~= L3_2 then
        L2_2 = A0_2.battle
        L2_2 = L2_2.model
        L2_2 = L2_2.time
        A0_2.last_time = L2_2
        L2_2 = A0_2.time_label
        L4_2 = A0_2
        L3_2 = A0_2.format_time
        L5_2 = A0_2.last_time
        L3_2 = L3_2(L4_2, L5_2)
        L2_2.caption = L3_2
        L2_2 = math
        L2_2 = L2_2.floor
        L3_2 = A0_2.last_time
        L2_2 = L2_2(L3_2)
        if L2_2 < 10 then
          L4_2 = A0_2
          L3_2 = A0_2.show_counter
          L5_2 = L2_2
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_start_transition
  L2_2(L3_2)
end

L25_1.update = L28_1

function L28_1(A0_2, A1_2)
end

L25_1.on_hero_click = L28_1

function L28_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.can_cast_manual
  if L2_2 then
    L2_2 = A0_2.battle
    L2_2 = L2_2.model
    L2_2 = L2_2.running
    if L2_2 then
      L2_2 = A0_2.battle
      L2_2 = L2_2.active
    end
  end
  return L2_2
end

L25_1.check_can_cast_manual = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L25_1.is_autoplay_visible = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L25_1.is_speedup_visible = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "autoplay"
  return L1_2(L2_2, L3_2)
end

L25_1.is_autoplay_available = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L14_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "speedup"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = L14_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.get_vip_level_settings
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.speedup_available
  end
  return L1_2
end

L25_1.is_speedup_available = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonPressed
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.can_cast
    L0_3 = L0_3(L1_3)
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.allow_manual_cast
      L0_3 = L0_3(L1_3)
      if L0_3 then
        L0_3 = A1_2
        L1_3 = L0_3
        L0_3 = L0_3.get_hero
        L0_3 = L0_3(L1_3)
        if L0_3 then
          L0_3 = A0_2.battle
          L1_3 = L0_3
          L0_3 = L0_3.activate_use_hero
          L2_3 = A1_2
          L3_3 = L2_3
          L2_3 = L2_3.get_hero
          L2_3 = L2_3(L3_3)
          L2_3 = L2_3.model
          L3_3 = A1_2
          L4_3 = L3_3
          L3_3 = L3_3.get_button_pos
          L3_3, L4_3 = L3_3(L4_3)
          L0_3(L1_3, L2_3, L3_3, L4_3)
          L0_3 = A1_2
          A0_2._active_use_hero_button = L0_3
          L0_3 = A1_2
          L1_3 = L0_3
          L0_3 = L0_3.start_select_manual_target
          L0_3(L1_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.mouse_button_release
    L5_3 = A1_2
    L6_3 = A0_3
    L7_3 = A1_3
    L8_3 = A2_3
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
end

L25_1.set_hero_button_click = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = true
  A0_2._active_use_hero_button = nil
  L7_2 = A1_2
  L6_2 = A1_2.is_destroyed
  L6_2 = L6_2(L7_2)
  if L6_2 then
    return
  end
  L7_2 = A1_2
  L6_2 = A1_2.get_hero
  L6_2 = L6_2(L7_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.allow_manual_cast
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.check_can_cast_manual
      L9_2 = A1_2
      L8_2 = A1_2.get_hero
      L8_2 = L8_2(L9_2)
      L8_2 = L8_2.model
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L6_2 = A2_2.absoluteRect
        L7_2 = L6_2
        L6_2 = L6_2.inside
        L8_2 = {}
        L9_2 = A3_2
        L10_2 = A4_2
        L8_2[1] = L9_2
        L8_2[2] = L10_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L6_2 = A0_2.battle
          L7_2 = L6_2
          L6_2 = L6_2.deactivate_use_hero
          L6_2 = L6_2(L7_2)
          L5_2 = L6_2
        end
        if L5_2 then
          L7_2 = A0_2
          L6_2 = A0_2.on_hero_click
          L9_2 = A1_2
          L8_2 = A1_2.get_hero
          L8_2 = L8_2(L9_2)
          L8_2 = L8_2.model
          L6_2 = L6_2(L7_2, L8_2)
          L8_2 = A1_2
          L7_2 = A1_2.use
          L7_2(L8_2)
        else
          L7_2 = A1_2
          L6_2 = A1_2.animate_cancel
          L6_2(L7_2)
          L7_2 = A1_2
          L6_2 = A1_2.reset_select_manual_target
          L6_2(L7_2)
        end
    end
  end
  else
    L7_2 = A1_2
    L6_2 = A1_2.animate_cancel
    L6_2(L7_2)
    L7_2 = A1_2
    L6_2 = A1_2.reset_select_manual_target
    L6_2(L7_2)
  end
  L6_2 = A0_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.deactivate_use_hero
  L6_2(L7_2)
end

L25_1.mouse_button_release = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2._active_use_hero_button
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.allow_manual_cast
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = nil
  L3_2 = pairs
  L4_2 = A0_2.heroes_buttons
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2._hero_idx
    if L8_2 then
      L8_2 = L7_2._hero_idx
      if L8_2 == A1_2 then
        L2_2 = L7_2
        break
      end
    end
  end
  if not L2_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_hero
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.get_button
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = L4_2.enabled
  if not L5_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.check_can_cast_manual
  L7_2 = L3_2.model
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.animate_cancel
    L5_2(L6_2)
    return
  end
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.deactivate_use_hero
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.on_hero_click
    L8_2 = L3_2.model
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L2_2
    L7_2 = L2_2.use
    L7_2(L8_2)
  else
    L7_2 = L2_2
    L6_2 = L2_2.animate_cancel
    L6_2(L7_2)
    L7_2 = L2_2
    L6_2 = L2_2.reset_select_manual_target
    L6_2(L7_2)
  end
end

L25_1.on_hero_key_pressed = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = tonumber
  L6_2 = A1_2
  L5_2 = A1_2.getUserString
  L7_2 = "HorizSpcae"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A2_2 - L4_2
  L7_2 = A1_2.top
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.position = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = L4_2 * 2
  L6_2 = A3_2 + L6_2
  L7_2 = A1_2.height
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.size = L5_2
end

L25_1.setup_hero_bg = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A0_2.battle
  L4_2 = L4_2.units
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.model
    L8_2 = L8_2.self_camp
    if L8_2 == A1_2 then
      L8_2 = L7_2.model
      L9_2 = L8_2
      L8_2 = L8_2.is_pet
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L2_2
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.def
    L2_3 = L2_3.basic_skill
    L2_3 = L2_3.max_range
    L3_3 = A1_3.def
    L3_3 = L3_3.basic_skill
    L3_3 = L3_3.max_range
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L25_1.get_sorted_heroes = L28_1

function L28_1(A0_2)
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
  L4_2.button_layout = "ui/hero_cell/battle_hero.layout"
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.heroes_buttons = L2_2
end

L25_1.setup_heroes_buttons = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.heroes_buttons
  if not L1_2 then
    return
  end
  L1_2 = assert
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "heroes"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = A0_2
  L2_2 = A0_2.realign_heroes_buttons_impl
  L4_2 = {}
  L5_2 = A0_2.heroes_buttons
  L4_2.buttons = L5_2
  L4_2.container = L1_2
  L5_2 = tonumber
  L7_2 = L1_2
  L6_2 = L1_2.getUserString
  L8_2 = "HeroSpace"
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2.hero_space = L5_2
  L5_2 = A0_2._start_heroes_align
  L4_2.start_align = L5_2
  L5_2 = A0_2._next_heroes_align
  L4_2.next_align = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = L14_1.instance
  L2_2 = L2_2.advisor
  if L2_2 then
    L2_2 = L14_1.instance
    L2_2 = L2_2.advisor
    L3_2 = L2_2
    L2_2 = L2_2.recreate_last
    L2_2(L3_2)
  end
end

L25_1.realign_hero_buttons = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A3_2.container
  L5_2 = #A1_2
  L6_2 = A2_2.width
  L6_2 = L5_2 * L6_2
  L7_2 = L5_2 - 1
  L8_2 = A3_2.hero_space
  L7_2 = L7_2 * L8_2
  L6_2 = L6_2 + L7_2
  L7_2 = application
  L7_2 = L7_2.size
  L7_2 = L7_2.rect
  L7_2 = L7_2.w
  L7_2 = L7_2 - L6_2
  L7_2 = L7_2 / 2
  L8_2 = L7_2 + L6_2
  L9_2 = L4_2.width
  if L8_2 > L9_2 then
    L8_2 = L4_2.width
    L7_2 = L8_2 - L6_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.setup_hero_bg
  L10_2 = A0_2.gui
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "heroes_bg"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2
  L12_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  return L7_2
end

L25_1._start_heroes_align = L28_1

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A2_2.position
  L5_2 = A1_2 - 6
  L4_2.left = L5_2
  A2_2.position = L4_2
  L5_2 = A2_2.width
  L5_2 = A1_2 + L5_2
  L6_2 = A3_2.hero_space
  A1_2 = L5_2 + L6_2
  return A1_2
end

L25_1._next_heroes_align = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = {}
  L3_2 = A1_2.heroes
  L4_2 = A1_2.container
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2
    L12_2 = assert
    L13_2 = MyGUI
    L13_2 = L13_2.LayoutManager
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.loadLayout
    L15_2 = A1_2.button_layout
    L16_2 = ""
    L17_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = L13_2[1]
    L12_2 = L12_2(L13_2)
    if not L5_2 then
      L13_2 = A1_2.start_align
      L14_2 = A0_2
      L15_2 = L3_2
      L16_2 = L12_2
      L17_2 = A1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L5_2 = L13_2
    end
    L13_2 = A1_2.next_align
    L14_2 = A0_2
    L15_2 = L5_2
    L16_2 = L12_2
    L17_2 = A1_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L5_2 = L13_2
    L14_2 = A0_2
    L13_2 = A0_2.find_hero_bnt_class
    L15_2 = L11_2
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L13_2
    L15_2 = L12_2
    L16_2 = L11_2
    L17_2 = A0_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = A0_2.hide_parameters
    if L15_2 then
      L15_2 = L25_1
      L16_2 = L15_2
      L15_2 = L15_2.hide_hero_parameters
      L17_2 = L12_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L16_2 = A0_2
    L15_2 = A0_2.update_hero_widget
    L17_2 = L12_2
    L18_2 = L11_2
    L15_2(L16_2, L17_2, L18_2)
    L14_2._hero_idx = L9_2
    L15_2 = L10_2.id
    L2_2[L15_2] = L14_2
  end
  return L2_2
end

L25_1.setup_heroes_buttons_impl = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = L6_1
  return L1_2
end

L25_1.find_hero_bnt_class = L28_1

function L28_1(A0_2, A1_2, A2_2)
end

L25_1.update_hero_widget = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "realign_heroes_buttons_impl"
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2.buttons
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L2_2
    L11_2 = L7_2
    L10_2 = L7_2.get_hero
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  end
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.model
    L2_3 = L2_3.def
    L2_3 = L2_3.basic_skill
    L2_3 = L2_3.max_range
    L3_3 = A1_3.model
    L3_3 = L3_3.def
    L3_3 = L3_3.basic_skill
    L3_3 = L3_3.max_range
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.container
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A1_2.buttons
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L11_2 = L10_2
    L10_2 = L10_2.get_layout
    L10_2 = L10_2(L11_2)
    if not L4_2 then
      L11_2 = A1_2.start_align
      L12_2 = A0_2
      L13_2 = L2_2
      L14_2 = L10_2
      L15_2 = A1_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
      L4_2 = L11_2
    end
    L11_2 = A1_2.next_align
    L12_2 = A0_2
    L13_2 = L4_2
    L14_2 = L10_2
    L15_2 = A1_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L4_2 = L11_2
  end
end

L25_1.realign_heroes_buttons_impl = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A2_2._glow_frame
  L4_2 = L3_2
  L3_2 = L3_2.disable_glow
  L3_2(L4_2)
  L3_2 = L13_1.hide_parameters
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_cell"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
end

L25_1.hide_hero_parameters = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.active
  if L1_2 then
    L1_2 = A0_2.battle
    L1_2 = L1_2.autoplay
    L1_2 = not L1_2
  end
  return L1_2
end

L25_1.allow_manual_cast = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    if L6_2 then
      L7_2 = L6_2._hero
      if L7_2 then
        L7_2 = L6_2._hero
        L7_2 = L7_2.model
        if L7_2 then
          L7_2 = L6_2._hero
          L7_2 = L7_2.model
          if A1_2 == L7_2 then
            return L6_2
          end
        end
      end
    end
  end
  L2_2 = nil
  return L2_2
end

L25_1.find_hero_button = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.model
  L2_2 = L1_2
  L1_2 = L1_2.end_battle
  L3_2 = L16_1.battle_result_code
  L3_2 = L3_2.cancel
  L1_2(L2_2, L3_2)
end

L25_1.on_cancel = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.battle_theme
  if L2_2 ~= A1_2 then
    A0_2.battle_theme = A1_2
    L2_2 = application
    L3_2 = L2_2
    L2_2 = L2_2.play_music
    L4_2 = "sound/"
    L5_2 = L0_1.iif
    L6_2 = A0_2.battle_theme
    L7_2 = "battle_theme"
    L8_2 = "city_music"
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = ".mp3"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L5_2 = true
    L2_2(L3_2, L4_2, L5_2)
  end
end

L25_1.setup_music = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = true
    return L2_2
  else
    L2_2 = A0_2.allow_pause_battle
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.on_pause
      L2_2(L3_2)
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = false
  return L2_2
end

L25_1.on_back_pressed = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.LocalToGlobal
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L4_2 = L2_2.x
  L5_2 = L2_2.y
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  return L3_2
end

L25_1.object_to_ui_pos = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2
  L2_2 = A1_2.LocalToGlobal
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.LocalToGlobal
  L5_2 = {}
  L6_2 = 1
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.AddObject
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = math
  L5_2 = L5_2.abs
  L6_2 = L3_2.x
  L7_2 = L2_2.x
  L6_2 = L6_2 - L7_2
  L5_2 = L5_2(L6_2)
  L4_2.Scale = L5_2
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  A1_2.Pos = L5_2
  L5_2 = L4_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L25_1.object_to_ui = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2._lock_update_auras
  if L2_2 then
    L2_2 = A0_2._lock_update_auras
    L2_2.need_update = true
    L2_2 = A0_2._lock_update_auras
    L2_2.extra_positive = A1_2
    return
  end
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = {}
  end
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = table
    L3_3 = L3_3.insert
    L4_3 = A0_3
    L5_3 = {}
    L6_3 = A1_3.def
    L6_3 = L6_3.id
    L5_3.unit_id = L6_3
    L5_3.skill = A2_3
    L6_3 = A1_3.def
    L6_3 = L6_3.unit_type
    L5_3.unit_type = L6_3
    L3_3(L4_3, L5_3)
  end
  
  L4_2 = {}
  L5_2 = {}
  L4_2.positive = L5_2
  L5_2 = {}
  L4_2.negative = L5_2
  L5_2 = {}
  L6_2 = {}
  L5_2.positive = L6_2
  L6_2 = {}
  L5_2.negative = L6_2
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = ipairs
    L11_2 = L9_2.aura_skill_list
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L3_2
      L16_2 = L4_2.positive
      L17_2 = L9_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L10_2 = ipairs
    L11_2 = L9_2.negative_aura_skill_list
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L3_2
      L16_2 = L5_2.negative
      L17_2 = L9_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  L8_2 = L8_2 * -1
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = ipairs
    L11_2 = L9_2.aura_skill_list
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L3_2
      L16_2 = L5_2.positive
      L17_2 = L9_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
    L10_2 = ipairs
    L11_2 = L9_2.negative_aura_skill_list
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L3_2
      L16_2 = L4_2.negative
      L17_2 = L9_2
      L18_2 = L14_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L6_2 = A0_2.battle
  L6_2 = L6_2.model
  L7_2 = L6_2
  L6_2 = L6_2.get_pets_list
  L8_2 = A0_2.battle
  L8_2 = L8_2.model
  L8_2 = L8_2.player_camp
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = ipairs
    L13_2 = L11_2.aura_skill_list
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L3_2
      L18_2 = L4_2.positive
      L19_2 = L11_2
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    end
    L12_2 = ipairs
    L13_2 = L11_2.negative_aura_skill_list
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L3_2
      L18_2 = L5_2.negative
      L19_2 = L11_2
      L20_2 = L16_2
      L17_2(L18_2, L19_2, L20_2)
    end
  end
  L7_2 = A0_2.battle
  L7_2 = L7_2.model
  L8_2 = L7_2
  L7_2 = L7_2.get_pets_list
  L9_2 = A0_2.battle
  L9_2 = L9_2.model
  L9_2 = L9_2.player_camp
  L9_2 = L9_2 * -1
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = ipairs
  L9_2 = L7_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = ipairs
    L14_2 = L12_2.aura_skill_list
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L3_2
      L19_2 = L5_2.positive
      L20_2 = L12_2
      L21_2 = L17_2
      L18_2(L19_2, L20_2, L21_2)
    end
    L13_2 = ipairs
    L14_2 = L12_2.negative_aura_skill_list
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L3_2
      L19_2 = L4_2.negative
      L20_2 = L12_2
      L21_2 = L17_2
      L18_2(L19_2, L20_2, L21_2)
    end
  end
  L8_2 = A0_2.gui
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "player_auras"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.gui
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "opponent_auras"
  L9_2 = L9_2(L10_2, L11_2)
  if not L8_2 or not L9_2 then
    return
  end
  L11_2 = L8_2
  L10_2 = L8_2.destroyAllChilds
  L10_2(L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = 30
  
  function L11_2(A0_3, A1_3, A2_3, A3_3, A4_3, A5_3)
    local L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3
    L6_3 = ipairs
    L7_3 = A0_3
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L12_3 = A1_3
      L11_3 = A1_3.createWidget
      L13_3 = "MaskImageWidget"
      L14_3 = "ng_common_skill_icon_small"
      L15_3 = MyGUI
      L15_3 = L15_3.IntCoord
      L16_3 = L10_2
      L16_3 = L16_3 * A4_3
      L17_3 = L9_3 - 1
      L16_3 = L16_3 * L17_3
      L16_3 = A2_3 + L16_3
      L17_3 = A3_3
      L18_3 = 25
      L19_3 = 22
      L15_3 = L15_3(L16_3, L17_3, L18_3, L19_3)
      L16_3 = MyGUI
      L16_3 = L16_3.Align
      L16_3 = L16_3()
      L17_3 = "skill"
      L11_3 = L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3)
      L12_3 = L15_1.get_skill_icon
      L13_3 = L10_3.skill
      L13_3 = L13_3.group_def
      L13_3 = L13_3.icon
      L12_3 = L12_3(L13_3)
      L11_3.image = L12_3
      L13_3 = L11_3
      L12_3 = L11_3.findSkinWidget
      L14_3 = "frame"
      L12_3 = L12_3(L13_3, L14_3)
      L12_3.colour = A5_3
      L12_3 = require
      L13_3 = "window.actions.hero_skill_list_class"
      L12_3 = L12_3(L13_3)
      L13_3 = require
      L14_3 = "window.pets.pet_skill_class_obj"
      L13_3 = L13_3(L14_3)
      L15_3 = L11_3
      L14_3 = L11_3.eventMouseButtonPressed
      
      function L16_3()
        local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
        L0_4 = L10_3.unit_type
        L1_4 = L16_1.unit_type
        L1_4 = L1_4.pet
        if L0_4 == L1_4 then
          L0_4 = L13_3
          if L0_4 then
            goto lbl_10
          end
        end
        L0_4 = L12_3
        ::lbl_10::
        L1_4 = A0_2.skill_popup
        if L1_4 then
          L1_4 = A0_2.skill_popup
          L2_4 = L1_4
          L1_4 = L1_4.show_on_widget
          L3_4 = L11_3
          L4_4 = {}
          L5_4 = L15_1.get_unit_name
          L6_4 = L10_3.unit_id
          L5_4 = L5_4(L6_4)
          L4_4.name = L5_4
          L5_4 = TRSTR
          L6_4 = "skill."
          L7_4 = L10_3.skill
          L7_4 = L7_4.def
          L7_4 = L7_4.id
          L8_4 = ".name"
          L6_4 = L6_4 .. L7_4 .. L8_4
          L5_4 = L5_4[L6_4]
          L6_4 = ". "
          L7_4 = L0_4.create_skill_stat
          L8_4 = L10_3.skill
          L7_4 = L7_4(L8_4)
          L5_4 = L5_4 .. L6_4 .. L7_4
          L4_4.description = L5_4
          L1_4(L2_4, L3_4, L4_4)
        end
      end
      
      L14_3(L15_3, L16_3)
    end
  end
  
  L12_2 = L11_2
  L13_2 = L4_2.positive
  L14_2 = L8_2
  L15_2 = 5
  L16_2 = 5
  L17_2 = 1
  L18_2 = "#00ff00"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L12_2 = L4_2.positive
  L12_2 = #L12_2
  if not (0 < L12_2) then
    L12_2 = L2_2[1]
    if not L12_2 then
      goto lbl_196
    end
  end
  L12_2 = 30
  ::lbl_196::
  if not L12_2 then
    L12_2 = 5
  end
  L13_2 = L11_2
  L14_2 = L4_2.negative
  L15_2 = L8_2
  L16_2 = 5
  L17_2 = L12_2
  L18_2 = 1
  L19_2 = "#ff0000"
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2 = L11_2
  L14_2 = L5_2.positive
  L15_2 = L9_2
  L16_2 = 200
  L17_2 = 5
  L18_2 = -1
  L19_2 = "#00ff00"
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L13_2 = L5_2.positive
  L13_2 = #L13_2
  if not (0 < L13_2) then
    L13_2 = L2_2[2]
    if not L13_2 then
      goto lbl_223
    end
  end
  L13_2 = 30
  ::lbl_223::
  if not L13_2 then
    L13_2 = 5
  end
  L14_2 = L11_2
  L15_2 = L5_2.negative
  L16_2 = L9_2
  L17_2 = 200
  L18_2 = L13_2
  L19_2 = -1
  L20_2 = "#ff0000"
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L14_2 = {}
  L15_2 = L4_2.positive
  L15_2 = #L15_2
  L16_2 = L5_2.positive
  L16_2 = #L16_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L15_2 = L4_2
  return L14_2, L15_2
end

L25_1.update_auras = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L1_2(L2_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.realign_hero_buttons
  L1_2(L2_2)
end

L25_1.on_screen_resize = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "player_auras"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "opponent_auras"
  L3_2 = L3_2(L4_2, L5_2)
  if not L2_2 or not L3_2 then
    return
  end
  L4_2 = {}
  A0_2._lock_update_auras = L4_2
  L6_2 = A0_2
  L5_2 = A0_2.start_thread
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3._show_auras_thread
    L2_3 = A1_2
    L0_3(L1_3, L2_3)
  end
  
  L5_2(L6_2, L7_2)
end

L25_1.show_auras = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2._lock_update_auras
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_auras"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_auras"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L20_1.get_childs
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L10_2.visible = false
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.left
    L3_3 = A1_3.left
    if L2_3 == L3_3 then
      L2_3 = A0_3.top
      L3_3 = A1_3.top
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.left
    L3_3 = A1_3.left
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L20_1.get_childs
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L11_2.visible = false
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.left
    L3_3 = A1_3.left
    if L2_3 == L3_3 then
      L2_3 = A0_3.top
      L3_3 = A1_3.top
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.left
    L3_3 = A1_3.left
    L2_3 = not (L2_3 < L3_3)
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = 1
  if A1_2 then
    L8_2 = L0_1.pause
    L9_2 = A1_2
    L8_2(L9_2)
  end
  while true do
    L8_2 = L5_2[L7_2]
    L9_2 = L6_2[L7_2]
    if not (L8_2 or L9_2) then
      break
    end
    if L7_2 ~= 1 then
      L10_2 = L0_1.pause
      L11_2 = 0.1
      L10_2(L11_2)
    end
    if L8_2 then
      L10_2 = L21_1
      L11_2 = L8_2
      L10_2 = L10_2(L11_2)
      L10_2.speed = 4
      L12_2 = L10_2
      L11_2 = L10_2.show
      L11_2(L12_2)
    end
    if L9_2 then
      L10_2 = L21_1
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      L10_2.speed = 4
      L12_2 = L10_2
      L11_2 = L10_2.show
      L11_2(L12_2)
    end
    L7_2 = L7_2 + 1
  end
  L8_2 = L2_2.need_update
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.update_auras
    L10_2 = L2_2.extra_positive
    L8_2(L9_2, L10_2)
  end
  A0_2._lock_update_auras = nil
end

L25_1._show_auras_thread = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_BACK
  if A1_2 == L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.on_back_pressed
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = GHL
  L3_2 = L3_2.Key
  L3_2 = L3_2.KEY_1
  if A1_2 >= L3_2 then
    L3_2 = GHL
    L3_2 = L3_2.Key
    L3_2 = L3_2.KEY_5
    if A1_2 <= L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.on_hero_key_pressed
      L5_2 = GHL
      L5_2 = L5_2.Key
      L5_2 = L5_2.KEY_1
      L5_2 = A1_2 - L5_2
      L5_2 = L5_2 + 1
      L3_2(L4_2, L5_2)
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L25_1.on_key_down = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.battle
  if L2_2 then
    L2_2 = A0_2.battle
    L3_2 = L2_2
    L2_2 = L2_2.resources_loaded
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = L24_1
      L4_2 = "background loading"
      L2_2(L3_2, L4_2)
      A0_2._transition_processor = A1_2
  end
  else
    L2_2 = L25_1.baseclass
    L2_2 = L2_2.start_transition
    L3_2 = A0_2
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L25_1.start_transition = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._transition_processor
  if L1_2 then
    L1_2 = A0_2.battle
    if L1_2 then
      L1_2 = A0_2.battle
      L2_2 = L1_2
      L1_2 = L1_2.resources_loaded
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = log
        L1_2 = L1_2.info
        L2_2 = L24_1
        L3_2 = "background resources loaded"
        L1_2(L2_2, L3_2)
        L1_2 = L25_1.baseclass
        L1_2 = L1_2.start_transition
        L2_2 = A0_2
        L3_2 = A0_2._transition_processor
        L1_2(L2_2, L3_2)
        A0_2._transition_processor = nil
      end
    end
  end
end

L25_1.check_start_transition = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = L25_1.baseclass
  L1_2 = L1_2.on_app_deactivated
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.allow_pause_battle
  if L1_2 then
    L1_2 = A0_2.pause_window
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.on_pause
      L1_2(L2_2)
    end
  end
end

L25_1.on_app_deactivated = L28_1

function L28_1(A0_2, A1_2)
end

L25_1.on_update_hp_info = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L9_1.get_unit_model
  L3_2 = L14_1.instance
  L3_2 = L3_2.model
  L4_2 = A1_2.id
  return L2_2(L3_2, L4_2)
end

L25_1.get_unit_model = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L24_1
  L3_2 = "show preload interface"
  L1_2(L2_2, L3_2)
  L1_2 = battle
  L1_2 = L1_2.BusyIndicator
  if not L1_2 then
    return
  end
  L1_2 = L0_1.new
  L2_2 = {}
  L3_2 = battle
  L3_2 = L3_2.BusyIndicator
  L3_2 = L3_2()
  L4_2 = images
  L4_2 = L4_2.busy
  L4_2 = L4_2.indicator
  L2_2.img = L4_2
  L2_2.r1 = 50
  L2_2.r2 = 70
  L2_2.period = 0.1
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 / 2
  L6_2 = application
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L6_2 = L6_2 / 2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2.pos = L4_2
  L2_2.scale = 1
  L2_2.clr = "#6DBCE5"
  L2_2.appear_time = 0.5
  L2_2[1] = L3_2
  L1_2 = L1_2(L2_2)
  A0_2._busy_indicator = L1_2
  L1_2 = A0_2._busy_indicator
  L1_2.Order = 1000
  L2_2 = A0_2
  L1_2 = A0_2.get_effects_scene
  L1_2 = L1_2(L2_2)
  L1_2.Color = "#969696"
  L3_2 = L1_2
  L2_2 = L1_2.AddObject
  L4_2 = A0_2._busy_indicator
  L2_2(L3_2, L4_2)
end

L25_1.show_preload_interface = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L24_1
  L3_2 = "hide preload interface"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._busy_indicator
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_effects_scene
    L1_2 = L1_2(L2_2)
    L1_2.Color = "#ffffff"
    L1_2 = A0_2._busy_indicator
    L2_2 = L1_2
    L1_2 = L1_2.RemoveFromScene
    L1_2(L2_2)
    A0_2._busy_indicator = nil
  end
end

L25_1.hide_preload_interface = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.profile_field
  if not L1_2 then
    return
  end
  L1_2 = L14_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = A0_2.profile_field
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2.auto_battle
  if not L3_2 then
    L3_2 = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.is_autoplay_available
  L4_2 = L4_2(L5_2)
  if not L4_2 or not L3_2 then
    L3_2 = false
  end
  L4_2 = A0_2.battle
  L4_2.autoplay = L3_2
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "autoplay"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.stateSelected = L3_2
  L4_2 = L2_2.speedup
  if L4_2 then
    L4_2 = 2
    if L4_2 then
      goto lbl_37
    end
  end
  L4_2 = 1
  ::lbl_37::
  L6_2 = A0_2
  L5_2 = A0_2.is_speedup_available
  L5_2 = L5_2(L6_2)
  if not L5_2 or not L4_2 then
    L4_2 = 1
  end
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.set_speedup
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "speedup"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2 ~= 1
  L5_2.stateSelected = L6_2
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "speedup"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "x"
  L7_2 = L4_2
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  if L4_2 == 2 then
    L5_2 = "#00FFFF"
    if L5_2 then
      goto lbl_71
    end
  end
  L5_2 = "#FFFFFF"
  ::lbl_71::
  L6_2 = A0_2.gui
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "speedup"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.setProperty
  L8_2 = "TextColour"
  L9_2 = L5_2
  L6_2(L7_2, L8_2, L9_2)
end

L25_1.load_profile_settings = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.profile_field
  if not L1_2 then
    return
  end
  L1_2 = L14_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = A0_2.profile_field
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "speedup"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.stateSelected
  L2_2.speedup = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.set_user_profile_data
  L5_2 = A0_2.profile_field
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L25_1.save_profile_speedup = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.profile_field
  if not L1_2 then
    return
  end
  L1_2 = L14_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.get_user_profile_data
  L4_2 = A0_2.profile_field
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "autoplay"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = L3_2.stateSelected
  L2_2.auto_battle = L3_2
  L4_2 = L1_2
  L3_2 = L1_2.set_user_profile_data
  L5_2 = A0_2.profile_field
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L25_1.save_profile_autoplay = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = A0_2.profile_field
  return L1_2
end

L25_1.get_profile_field = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.battle
  L1_2 = L1_2.stages_count
  if not L1_2 then
    L1_2 = 0
  end
  L2_2 = A0_2.battle
  L2_2 = L2_2.stage_current
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2.stage_gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "wave_container"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2.wave_icons
    if L4_2 then
      L4_2 = A0_2.wave_icons_count
      if L4_2 == L1_2 then
        goto lbl_70
      end
    end
    L4_2 = {}
    A0_2.wave_icons = L4_2
    A0_2.wave_icons_count = L1_2
    L4_2 = 1
    L5_2 = L1_2
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = L3_2
      L8_2 = L3_2.createWidget
      L10_2 = "ImageWidget"
      L11_2 = "ng_common_image_keep_aspect"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = 0
      L14_2 = 0
      L15_2 = 16
      L16_2 = 20
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L13_2 = L13_2()
      L14_2 = "wave_"
      L15_2 = L7_2
      L14_2 = L14_2 .. L15_2
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L10_2 = L8_2
      L9_2 = L8_2.createWidget
      L11_2 = "Widget"
      L12_2 = "nx_common_choose_tick"
      L13_2 = MyGUI
      L13_2 = L13_2.IntCoord
      L14_2 = 4
      L15_2 = 6
      L16_2 = 16
      L17_2 = 12
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L14_2 = L14_2()
      L15_2 = "tick"
      L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L9_2.visible = false
      L9_2.colour = "#67e600"
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.wave_icons
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
    ::lbl_70::
    L4_2 = 24
    L5_2 = 24
    L6_2 = 32
    L7_2 = 32
    L8_2 = L3_2.width
    L8_2 = L8_2 / L1_2
    L9_2 = ipairs
    L10_2 = A0_2.wave_icons
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L14_2 = L12_2 == L2_2
      L15_2 = L6_2 or L15_2
      if not L14_2 or not L6_2 then
        L15_2 = L4_2
      end
      L16_2 = L7_2 or L16_2
      if not L14_2 or not L7_2 then
        L16_2 = L5_2
      end
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L3_2.height
      L18_2 = L18_2 - L16_2
      L18_2 = L18_2 / 2
      L18_2 = L18_2 - 5
      L17_2 = L17_2(L18_2)
      L18_2 = math
      L18_2 = L18_2.floor
      L19_2 = L12_2 - 0.5
      L19_2 = L8_2 * L19_2
      L20_2 = L15_2 / 2
      L19_2 = L19_2 - L20_2
      L18_2 = L18_2(L19_2)
      if L1_2 == 2 then
        L19_2 = nil
        if L12_2 == 1 then
          L19_2 = 5
        else
          L19_2 = -5
        end
        L18_2 = L18_2 + L19_2
      end
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = L18_2
      L21_2 = L17_2
      L19_2 = L19_2(L20_2, L21_2)
      L13_2.position = L19_2
      L19_2 = MyGUI
      L19_2 = L19_2.IntSize
      L20_2 = L15_2
      L21_2 = L16_2
      L19_2 = L19_2(L20_2, L21_2)
      L13_2.size = L19_2
      if L2_2 > L12_2 then
        L19_2 = images
        L19_2 = L19_2.icons
        L19_2 = L19_2.completed_wave_icon
        L13_2.image = L19_2
      elseif L14_2 then
        L19_2 = images
        L19_2 = L19_2.icons
        L19_2 = L19_2.current_wave_icon
        L13_2.image = L19_2
      else
        L19_2 = images
        L19_2 = L19_2.icons
        L19_2 = L19_2.not_completed_wave_icon
        L13_2.image = L19_2
      end
      L20_2 = L13_2
      L19_2 = L13_2.findWidget
      L21_2 = "tick"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L2_2 > L12_2
      L19_2.visible = L20_2
    end
  end
end

L25_1.update_stage_progress = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.heroes_buttons
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.hero
    if L6_2 then
      L6_2 = A0_2.battle
      L7_2 = L6_2
      L6_2 = L6_2.find_unit
      L8_2 = L5_2.hero
      L8_2 = L8_2.model
      L8_2 = L8_2.unit_id
      L6_2 = L6_2(L7_2, L8_2)
      L5_2.hero = L6_2
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_stage_progress
  L1_2(L2_2)
end

L25_1.show_next_wave = L28_1
return L25_1
