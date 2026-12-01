local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.cut.battle"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.cut.async"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.cut.pointer"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "ui.scene_base"
L5_1, L6_1, L7_1, L8_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1, L7_1, L8_1)
L5_1 = require
L6_1 = "ui.anim.edge_show"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "tutorial.tutorial_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "scenes.base_battle_scene"
L7_1 = L7_1(L8_1)
L8_1 = L7_1.setup_heroes_buttons_impl
L4_1.setup_heroes_buttons_impl = L8_1
L8_1 = L7_1._start_heroes_align
L4_1._start_heroes_align = L8_1
L8_1 = L7_1._next_heroes_align
L4_1._next_heroes_align = L8_1
L8_1 = L7_1.setup_hero_bg
L4_1.setup_hero_bg = L8_1
L8_1 = L7_1.realign_hero_buttons
L4_1.realign_hero_buttons = L8_1
L8_1 = L7_1.realign_heroes_buttons_impl
L4_1.realign_heroes_buttons_impl = L8_1
L8_1 = L7_1.on_back_pressed
L4_1.on_back_pressed = L8_1
L8_1 = L7_1.on_key_down
L4_1.on_key_down = L8_1
L8_1 = L7_1.setup_music
L4_1.setup_music = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  A0_2._config = A1_2
  L2_2 = {}
  L2_2.fullscreen = true
  L3_2 = A1_2.layout
  L2_2.name = L3_2
  A0_2.layout = L2_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A0_2.gui
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "_Main"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L6_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tutorial/npc_popup_text.layout"
  L7_2 = ""
  L8_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.skin_prefix = "ng_speech_popup"
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.npc_popup = L3_2
  L3_2 = L6_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/tutorial/use_skill_popup.layout"
  L7_2 = ""
  L8_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.hint_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.create_battle
  L3_2(L4_2)
  L3_2 = A0_2.root_container
  L4_2 = L3_2
  L3_2 = L3_2.AddObject
  L5_2 = A0_2.battle
  L5_2 = L5_2.screen_scene
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root_thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.play_thread
  L3_2(L4_2, L5_2)
  L3_2 = collectgarbage
  L4_2 = "collect"
  L3_2(L4_2)
  L3_2 = application
  L3_2 = L3_2.app
  L3_2.FrameInterval = 1
  L3_2 = application
  L4_2 = L3_2
  L3_2 = L3_2.play_music
  L5_2 = "sound/battle_theme.mp3"
  L6_2 = true
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = setmetatable
  L4_2 = {}
  L4_2.scene = A0_2
  L5_2 = A0_2.battle
  L4_2.battle = L5_2
  L5_2 = L0_1.pause
  L4_2.pause = L5_2
  L5_2 = log
  L5_2 = L5_2.info
  L4_2.print = L5_2
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.get_camera
  L5_2 = L5_2(L6_2)
  L4_2.camera = L5_2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = L2_1
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L3_3 = L1_3
    L2_3 = L1_3.play
    L4_3 = A0_2.play_thread
    L2_3(L3_3, L4_3)
    return L1_3
  end
  
  L4_2.async = L5_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_2.play_thread
    L1_3.Speed = A0_3
  end
  
  L4_2.speed = L5_2
  L5_2 = {}
  L6_2 = _G
  L5_2.__index = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._config
  L4_2 = L4_2.scenario
  L5_2 = A0_2.play_thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = assert
    L1_3 = loadfile
    L2_3 = L4_2
    L3_3 = "bt"
    L4_3 = L3_2
    L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3, L3_3, L4_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    L1_3 = L0_3
    L1_3()
    L1_3 = log
    L1_3 = L1_3.info
    L2_3 = "cut scene"
    L3_3 = L4_2
    L4_3 = "completed"
    L1_3(L2_3, L3_3, L4_3)
    A0_2._completed = true
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.eventMouseButtonReleased
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    A0_2._clicked = true
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = L3_1
  L6_2 = A0_2.gui
  L7_2 = A0_2.play_thread
  L5_2 = L5_2(L6_2, L7_2)
  A0_2._pointer = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_music
  L7_2 = true
  L5_2(L6_2, L7_2)
end

L4_1.present = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.allow_cancel_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Sandbox
  L1_2 = L1_2.ThreadsMgr
  L1_2 = L1_2()
  A0_2.play_thread = L1_2
  L1_2 = L1_1
  L2_2 = A0_2._config
  L3_2 = A0_2
  L4_2 = A0_2.play_thread
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.battle = L1_2
end

L4_1.create_battle = L8_1

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.battle
  if L1_2 then
    L1_2 = A0_2.battle
    L2_2 = L1_2
    L1_2 = L1_2.on_screen_resize
    L3_2 = ...
    L1_2(L2_2, L3_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.realign_hero_buttons
  L1_2(L2_2)
end

L4_1.on_screen_resize = L8_1

function L8_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = ...
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2 = A0_2._active_popup
  if L2_2 then
    L2_2 = A0_2._active_popup
    L3_2 = L2_2
    L2_2 = L2_2.update
    L2_2(L3_2)
  end
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L4_1.update = L8_1

function L8_1(A0_2)
  local L1_2
  while true do
    L1_2 = A0_2._completed
    if L1_2 then
      break
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

L4_1.wait_complete = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  A0_2._clicked = false
  while true do
    L2_2 = A0_2._clicked
    if not (not L2_2 and 0 < A1_2) then
      break
    end
    L2_2 = coroutine
    L2_2 = L2_2.yield
    L2_2 = L2_2()
    A1_2 = A1_2 - L2_2
  end
end

L4_1.wait_click = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._clicked_hero = nil
  while true do
    L3_2 = A0_2._clicked_hero
    if L3_2 then
      L3_2 = A0_2._clicked_hero
    end
    if not (L3_2 ~= A1_2 and (not A2_2 or 0 < A2_2)) then
      break
    end
    L3_2 = coroutine
    L3_2 = L3_2.yield
    L3_2 = L3_2()
    A2_2 = A2_2 - L3_2
  end
end

L4_1.wait_hero_button_click = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.model
  while true do
    L5_2 = L3_2
    L4_2 = L3_2.is_alive
    L4_2 = L4_2(L5_2)
    if not (L4_2 and (not A2_2 or 0 < A2_2)) then
      break
    end
    L4_2 = A0_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.process_ticks
    L6_2 = 1
    L4_2(L5_2, L6_2)
    A2_2 = A2_2 - 1
  end
end

L4_1.wait_unit_die = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = assert
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cinema_top"
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = assert
  L5_2 = A0_2.gui
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "cinema_bottom"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if A2_2 then
    L5_2 = {}
    L6_2 = L3_2.width
    L7_2 = A2_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L3_2.size = L5_2
    L5_2 = {}
    L6_2 = L4_2.width
    L7_2 = A2_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.size = L5_2
    L5_2 = {}
    L6_2 = L4_2.left
    L7_2 = A0_2.gui
    L7_2 = L7_2.height
    L7_2 = L7_2 - A2_2
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L4_2.position = L5_2
  end
  L5_2 = L5_1.show_up
  L6_2 = L4_2
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = 0.5
  end
  L5_2(L6_2, L7_2)
  L5_2 = L5_1.show_down
  L6_2 = L3_2
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = 0.5
  end
  L5_2(L6_2, L7_2)
end

L4_1.show_cinema_borders = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = assert
  L3_2 = A0_2.gui
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cinema_top"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = assert
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "cinema_bottom"
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L5_1.hide_down
  L5_2 = L3_2
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 0.5
  end
  L4_2(L5_2, L6_2)
  L4_2 = L5_1.hide_up
  L5_2 = L2_2
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    L6_2 = 0.5
  end
  L4_2(L5_2, L6_2)
end

L4_1.hide_cinema_borders = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = assert
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = A0_2.gui
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "heroes_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_heroes_buttons_impl
  L7_2 = {}
  L7_2.heroes = A1_2
  L7_2.container = L3_2
  L8_2 = tonumber
  L10_2 = L3_2
  L9_2 = L3_2.getUserString
  L11_2 = "HeroSpace"
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.hero_space = L8_2
  L7_2.button_layout = "ui/hero_cell/battle_hero.layout"
  L8_2 = A0_2._start_heroes_align
  L7_2.start_align = L8_2
  L8_2 = A0_2._next_heroes_align
  L7_2.next_align = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.heroes_buttons = L5_2
  L3_2.visible = true
  L5_2 = L5_1.show_drop_up
  L6_2 = L3_2
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = 0.5
  end
  L5_2(L6_2, L7_2)
  L4_2.visible = true
  L5_2 = L5_1.show_drop_up
  L6_2 = L4_2
  L7_2 = A2_2 or L7_2
  if not A2_2 then
    L7_2 = 0.5
  end
  L5_2(L6_2, L7_2)
end

L4_1.show_battle_butons = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.heroes_buttons
  if L2_2 then
    L2_2 = assert
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "heroes"
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "heroes_bg"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L5_1.hide_down
    L5_2 = L2_2
    L6_2 = A1_2 or L6_2
    if not A1_2 then
      L6_2 = 0.5
    end
    L4_2(L5_2, L6_2)
    L4_2 = L5_1.hide_down
    L5_2 = L3_2
    L6_2 = A1_2 or L6_2
    if not A1_2 then
      L6_2 = 0.5
    end
    L4_2(L5_2, L6_2)
  end
end

L4_1.hide_battle_butons = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = assert
  L6_2 = A0_2._active_popup
  L6_2 = not L6_2
  L5_2(L6_2)
  L5_2 = A4_2 or L5_2
  if not A4_2 then
    L5_2 = "right"
  end
  L6_2 = A1_2.root
  L7_2 = L6_2
  L6_2 = L6_2.LocalToGlobal
  L9_2 = A1_2
  L8_2 = A1_2.get_speech_pos
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L7_2 = MyGUI
  L7_2 = L7_2.IntRect
  L8_2 = L6_2.x
  L9_2 = L6_2.y
  L10_2 = L6_2.x
  L11_2 = L6_2.y
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = A0_2.npc_popup
  L9_2 = L8_2
  L8_2 = L8_2.show
  L10_2 = A0_2.npc_popup
  L11_2 = L10_2
  L10_2 = L10_2.align
  L12_2 = "top"
  L13_2 = L7_2
  L14_2 = nil
  L15_2 = L5_2
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = A2_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = {}
  L8_2.this = A0_2
  L8_2.unit = A1_2
  
  function L9_2(A0_3, ...)
    local L1_3, L2_3
    L1_3 = A0_3.this
    L1_3 = L1_3.npc_popup
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = A0_3.this
    L2_3 = L1_3
    L1_3 = L1_3.on_popup_closed
    L1_3(L2_3)
  end
  
  L8_2.close = L9_2
  
  function L9_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = A0_3.unit
    L1_3 = L1_3.root
    L2_3 = L1_3
    L1_3 = L1_3.LocalToGlobal
    L3_3 = A0_3.unit
    L4_3 = L3_3
    L3_3 = L3_3.get_speech_pos
    L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
    L2_3 = MyGUI
    L2_3 = L2_3.IntRect
    L3_3 = L1_3.x
    L4_3 = L1_3.y
    L5_3 = L1_3.x
    L6_3 = L1_3.y
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = A0_3.this
    L3_3 = L3_3.npc_popup
    L4_3 = L3_3
    L3_3 = L3_3.realign
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
  end
  
  L8_2.update = L9_2
  A0_2._active_popup = L8_2
  return L8_2
end

L4_1.show_unit_popup = L8_1

function L8_1(A0_2)
  local L1_2
  A0_2._active_popup = nil
end

L4_1.on_popup_closed = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_can_cast_manual_button_activate
  return L2_2(L3_2)
end

L4_1.check_can_cast_manual = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.attack
  L4_2 = "ult"
  L2_2(L3_2, L4_2)
end

L4_1.on_hero_click = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.get_button
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.eventMouseButtonClick
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.get_hero
    L0_3 = L0_3(L1_3)
    A0_2._clicked_hero = L0_3
    L1_3 = A0_2.battle
    L2_3 = L1_3
    L1_3 = L1_3.is_battle_mode
    L1_3 = L1_3(L2_3)
    if L1_3 and L0_3 then
      L1_3 = A1_2
      L2_3 = L1_3
      L1_3 = L1_3.can_cast
      L1_3 = L1_3(L2_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.check_can_cast_manual
        L3_3 = L0_3
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_hero_click
          L3_3 = L0_3
          L1_3(L2_3, L3_3)
          L1_3 = A1_2
          L2_3 = L1_3
          L1_3 = L1_3.use
          L1_3(L2_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L4_1.set_hero_button_click = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = pairs
  L3_2 = A0_2.heroes_buttons
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_hero
    L7_2 = L7_2(L8_2)
    if L7_2 == A1_2 then
      L8_2 = L6_2
      L7_2 = L6_2.get_layout
      return L7_2(L8_2)
    end
  end
end

L4_1.get_hero_button = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = A0_2._active_popup
  L3_2 = not L3_2
  L2_2(L3_2)
  L2_2 = A1_2.side
  if not L2_2 then
    L2_2 = "center"
  end
  L3_2 = A0_2.hint_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2.target
  L6_2 = L0_1.format
  L7_2 = A1_2.text
  L6_2, L7_2 = L6_2(L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = {}
  L3_2.this = A0_2
  L4_2 = A1_2.target
  L3_2.target = L4_2
  
  function L4_2(A0_3, ...)
    local L1_3, L2_3
    L1_3 = A0_3.this
    L1_3 = L1_3.hint_popup
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = A0_3.this
    L2_3 = L1_3
    L1_3 = L1_3.on_popup_closed
    L1_3(L2_3)
  end
  
  L3_2.close = L4_2
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_3.target
    L1_3 = L1_3.absoluteRect
    L2_3 = A0_3.this
    L2_3 = L2_3.hint_popup
    L3_3 = L2_3
    L2_3 = L2_3.realign
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
  end
  
  L3_2.update = L4_2
  A0_2._active_popup = L3_2
  return L3_2
end

L4_1.show_popup = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._pointer
  L3_2 = L2_2
  L2_2 = L2_2.show
  L4_2 = A1_2.absoluteRect
  L2_2(L3_2, L4_2)
end

L4_1.show_pointer = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._pointer
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L4_1.hide_pointer = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2.active = true
end

L4_1.battle_active = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2.battle
  L1_2.active = false
end

L4_1.battle_deactive = L8_1
return L4_1
