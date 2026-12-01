local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.base_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.tutorial_fader"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.chest.chest_opening_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.back_allow = true

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L8_1.check_start = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.current_scene
  L1_2 = L1_2.map
  L2_2 = L1_2
  L1_2 = L1_2.scroll_and_lock
  L3_2 = "arsenal"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.current_scene
  L2_2 = L2_2.root_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.current_scene
  L3_2 = L3_2.map
  L3_2 = L3_2.on_mouse_down
  L4_2 = L2_1.current_scene
  L4_2 = L4_2.map
  L4_2.disable_manual_scroll = true
  L4_2 = L2_1.current_scene
  L4_2 = L4_2.map
  
  function L5_2(...)
    local L0_3, L1_3
    L0_3 = log
    L0_3 = L0_3.debug
    L1_3 = "press stub"
    L0_3(L1_3)
  end
  
  L4_2.on_mouse_down = L5_2
  L4_2 = L2_1.current_scene
  L5_2 = L4_2
  L4_2 = L4_2.lock_buttons
  L4_2(L5_2)
  L4_2 = {}
  L5_2 = L2_2.Translate
  L5_2 = L5_2.x
  L5_2 = L5_2 + 100
  L6_2 = L2_2.Translate
  L6_2 = L6_2.y
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = L2_2.Translate
  L6_2 = L6_2.x
  L7_2 = L2_2.Translate
  L7_2 = L7_2.y
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L0_1.new
  L7_2 = {}
  L8_2 = Sandbox
  L8_2 = L8_2.ControllerElastic
  L9_2 = L0_1.new
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.ControllerTranslate
  L12_2 = L2_2
  L11_2 = L11_2(L12_2)
  L10_2.Begin = L4_2
  L10_2.End = L5_2
  L10_2[1] = L11_2
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L7_2.Phases = 1
  L7_2.Hard = 8
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = L0_1.new
  L8_2 = {}
  L9_2 = Sandbox
  L9_2 = L9_2.Processor
  L9_2 = L9_2()
  L8_2.Time = 1.5
  L8_2.Loop = false
  L8_2.Controller = L6_2
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = nil
    L6_2 = L0_3
  end
  
  L8_2.OnEnd = L10_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L9_2 = L7_2
  L8_2 = L7_2.Start
  L8_2(L9_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = {}
  
  function L9_2(A0_3)
    local L1_3, L2_3
    while true do
      L1_3 = L6_2
      if L1_3 == nil then
        break
      end
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3()
    end
    L1_3 = L2_1.current_scene
    L1_3 = L1_3.map
    L2_3 = L3_2
    L1_3.on_mouse_down = L2_3
    L1_3 = L2_1.current_scene
    L1_3 = L1_3.map
    L1_3.disable_manual_scroll = nil
    L1_3 = L1_2
    return L1_3
  end
  
  L8_2.get = L9_2
  return L8_2
end

L8_1.city_enter_animation = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.chest.chests_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A1_3.id
    if L2_3 ~= 1 then
      L2_3 = A1_3.id
      if L2_3 ~= 2 then
        goto lbl_13
      end
    end
    A1_3.available_today = 1
    L2_3 = A1_3.opened
    L2_3 = not L2_3
    A1_3.free_available = L2_3
    A1_3.cooldown = nil
    goto lbl_17
    ::lbl_13::
    L2_3 = L1_2.update_chest_info
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    ::lbl_17::
  end
  
  L2_2.update_chest_info = L4_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L2_3 = ipairs
    L3_3 = A0_3.chests
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L7_3 = L6_3.chest_w
      L9_3 = L7_3
      L8_3 = L7_3.findWidget
      L10_3 = "buy_1"
      L8_3 = L8_3(L9_3, L10_3)
      L8_3.needMouse = false
      L9_3 = L7_3
      L8_3 = L7_3.findWidget
      L10_3 = "buy_pack"
      L8_3 = L8_3(L9_3, L10_3)
      L8_3.needMouse = false
      L9_3 = L7_3
      L8_3 = L7_3.findWidget
      L10_3 = "open_free"
      L8_3 = L8_3(L9_3, L10_3)
      L8_3.needMouse = false
    end
    if A1_3 then
      L2_3 = A0_3.chests
      L2_3 = L2_3[A1_3]
      L2_3 = L2_3.chest_w
      L4_3 = L2_3
      L3_3 = L2_3.findWidget
      L5_3 = "open_free"
      L3_3 = L3_3(L4_3, L5_3)
      L3_3.needMouse = true
    end
  end
  
  L2_2.lock_buttons = L4_2
  L4_2 = nil
  L5_2 = false
  
  function L6_2(A0_3, A1_3)
    L4_2 = A1_3
  end
  
  L2_2.on_chest_click = L6_2
  
  function L6_2(A0_3, A1_3)
  end
  
  L2_2.on_chest_buy1_click = L6_2
  
  function L6_2(A0_3, A1_3)
  end
  
  L2_2.on_chest_buy_pack_click = L6_2
  
  function L6_2(A0_3, A1_3)
    L4_2 = A1_3
  end
  
  L2_2.on_chest_open_free_click = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
    if A2_3 then
      return
    end
  end
  
  L2_2.get_chest = L6_2
  L6_2 = L5_1
  L7_2 = {}
  L8_2 = A0_2.thread
  L7_2.thread = L8_2
  L6_2 = L6_2(L7_2)
  
  function L7_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    A1_3.opened = true
    L4_3 = {}
    L5_3 = A1_3.object
    L6_3 = L5_3
    L5_3 = L5_3.get_absolute_position
    L5_3 = L5_3(L6_3)
    L4_3.chest_pos = L5_3
    L5_3 = A1_3.object
    L6_3 = L5_3
    L5_3 = L5_3.get_scale
    L5_3 = L5_3(L6_3)
    L4_3.scale = L5_3
    L4_3.league = 0
    L5_3 = #A2_3
    L5_3 = 1 < L5_3 and L5_3
    L4_3.multiple_chests = L5_3
    L5_3 = A1_3.pack_price
    L4_3.pack_price = L5_3
    L5_3 = A1_3.pack_size
    L4_3.pack_size = L5_3
    L5_3 = A1_3.price
    L4_3.price = L5_3
    L5_3 = A1_3.id
    L4_3.id = L5_3
    L5_3 = A1_3.currency
    L4_3.currency = L5_3
    L5_3 = A1_3.type
    L4_3.type = L5_3
    L5_3 = A1_3.object
    L6_3 = L5_3
    L5_3 = L5_3.hide
    L5_3(L6_3)
    L5_3 = L6_1
    L6_3 = L4_3
    L7_3 = A2_3
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = false
    
    function L7_3(A0_4)
      local L1_4
      L1_4 = true
      L6_3 = L1_4
      L1_4 = {}
      return L1_4
    end
    
    L5_3.accept_hero = L7_3
    
    function L7_3(A0_4)
      local L1_4
      return
    end
    
    L5_3.skip_animation = L7_3
    L8_3 = L5_3
    L7_3 = L5_3.show
    L7_3(L8_3)
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "more"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = false
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "next"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = false
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "close"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = false
    L7_3 = pairs
    L8_3 = L5_3.resource_labels
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L12_3 = L11_3._root
      L12_3.needMouse = false
    end
    while not L6_3 do
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L7_3()
    end
    L7_3 = L0_1.pause
    L8_3 = 0.1
    L7_3(L8_3)
    L7_3 = require
    L8_3 = "window.new_hero_modal"
    L7_3 = L7_3(L8_3)
    L8_3 = A3_3
    L9_3 = true
    L7_3 = L7_3(L8_3, L9_3)
    L9_3 = L7_3
    L8_3 = L7_3.show
    L8_3(L9_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.show
    L8_3(L9_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.force_hide_pointer
    L8_3(L9_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.hide_hole
    L8_3(L9_3)
    while true do
      L8_3 = L7_3.window_animation_completed
      if L8_3 then
        break
      end
      L8_3 = coroutine
      L8_3 = L8_3.yield
      L8_3()
    end
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.show_pointer
    L10_3 = L7_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "share"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3 = L10_3.absoluteRect
    L8_3(L9_3, L10_3)
    L9_3 = L7_3
    L8_3 = L7_3.wait_close
    L8_3(L9_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    L8_3 = A1_3.object
    L9_3 = L8_3
    L8_3 = L8_3.show
    L8_3(L9_3)
    L9_3 = L5_3
    L8_3 = L5_3.close
    L8_3(L9_3)
  end
  
  L2_2.animate_open = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.city_enter_animation
  L7_2 = L7_2(L8_2)
  L8_2 = A0_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L7_2
    L1_3 = L0_3
    L0_3 = L0_3.get
    L0_3 = L0_3(L1_3)
    L1_3 = false
    L2_3 = L0_3.on_click
    
    function L3_3()
      local L0_4, L1_4
      L0_4 = true
      L1_3 = L0_4
    end
    
    L0_3.on_click = L3_3
    L3_3 = L6_2
    L4_3 = L3_3
    L3_3 = L3_3.show_rect
    L6_3 = L0_3
    L5_3 = L0_3.get_screen_rect
    L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L5_3(L6_3)
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L3_3 = L6_2
    L4_3 = L3_3
    L3_3 = L3_3.scale_hole
    L5_3 = 1.2
    L3_3(L4_3, L5_3)
    L3_3 = L6_2
    L4_3 = L3_3
    L3_3 = L3_3.show_popup
    L5_3 = TRSTR
    L5_3 = L5_3["tutorial.open_chests.free_chest_open"]
    L6_3 = "bottom"
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = application
    L3_3 = L3_3.stat
    L4_3 = L3_3
    L3_3 = L3_3.send_event
    L5_3 = "tutorial"
    L6_3 = {}
    L7_3 = "dock_chest"
    L6_3.k1 = "start"
    L6_3[1] = L7_3
    L3_3(L4_3, L5_3, L6_3)
    while not L1_3 do
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3()
    end
    L3_3 = application
    L3_3 = L3_3.stat
    L4_3 = L3_3
    L3_3 = L3_3.send_event
    L5_3 = "tutorial"
    L6_3 = {}
    L7_3 = "dock_chest"
    L6_3.k1 = "1"
    L6_3[1] = L7_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.show
    L3_3(L4_3)
    L3_3 = L2_1.current_scene
    L4_3 = L3_3
    L3_3 = L3_3.unlock_buttons
    L3_3(L4_3)
    L3_3 = L6_2
    L4_3 = L3_3
    L3_3 = L3_3.hide
    L3_3(L4_3)
    L0_3.on_click = L2_3
    L3_3 = L2_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWindowButtonWidget
    L5_3 = "close"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.enabled = false
    L3_3 = L2_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWindowButtonWidget
    L5_3 = "close"
    L3_3 = L3_3(L4_3, L5_3)
    L3_3.visible = false
    L3_3 = L2_2
    L4_3 = L3_3
    L3_3 = L3_3.lock_buttons
    L5_3 = 1
    L3_3(L4_3, L5_3)
    L3_3 = L7_1.get_view
    L4_3 = L2_2.root
    L5_3 = "chest_1"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L6_2
    L5_3 = L4_3
    L4_3 = L4_3.align_hole
    L6_3 = L3_3.absoluteRect
    L7_3 = nil
    L9_3 = L3_3
    L8_3 = L3_3.findWidget
    L10_3 = "open_free"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3 = L8_3.absoluteRect
    L4_3(L5_3, L6_3, L7_3, L8_3)
    L4_3 = L6_2
    L5_3 = L4_3
    L4_3 = L4_3.show_popup
    L6_3 = TRSTR
    L6_3 = L6_3["tutorial.open_chests.open_bronze_chest"]
    L7_3 = "right"
    L4_3(L5_3, L6_3, L7_3)
    while true do
      L4_3 = L4_2
      if L4_3 then
        L4_3 = L4_2.id
        if L4_3 == 1 then
          break
        end
      end
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3()
    end
    L4_3 = L6_2
    L5_3 = L4_3
    L4_3 = L4_3.hide
    L4_3(L5_3)
    L4_3 = L3_1.initial_world_heroes
    L4_3 = L4_3.by_no
    L4_3 = L4_3[2]
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.animate_open
    L7_3 = L4_2
    L8_3 = {}
    L9_3 = {}
    L10_3 = {}
    L11_3 = L4_1.reward_type
    L11_3 = L11_3.hero
    L10_3.type = L11_3
    L11_3 = L4_3.id
    L10_3.id = L11_3
    L10_3.amount = 1
    L9_3[1] = L10_3
    L8_3[1] = L9_3
    L9_3 = {}
    L10_3 = L4_3.id
    L9_3.id = L10_3
    L10_3 = L4_3.rank
    L9_3.rank = L10_3
    L10_3 = L4_3.level
    L9_3.level = L10_3
    L10_3 = L4_3.stars
    L9_3.stars = L10_3
    L5_3(L6_3, L7_3, L8_3, L9_3)
    L5_3 = application
    L5_3 = L5_3.stat
    L6_3 = L5_3
    L5_3 = L5_3.send_event
    L7_3 = "tutorial"
    L8_3 = {}
    L9_3 = "dock_chest"
    L8_3.k1 = "2"
    L8_3[1] = L9_3
    L5_3(L6_3, L7_3, L8_3)
    L5_3 = nil
    L4_2 = L5_3
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.update_content
    L5_3(L6_3)
    L5_3 = L2_2
    L6_3 = L5_3
    L5_3 = L5_3.lock_buttons
    L7_3 = 2
    L5_3(L6_3, L7_3)
    L5_3 = L7_1.get_view
    L6_3 = L2_2.root
    L7_3 = "chest_2"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L6_2
    L7_3 = L6_3
    L6_3 = L6_3.align_hole
    L8_3 = L5_3.absoluteRect
    L9_3 = nil
    L11_3 = L5_3
    L10_3 = L5_3.findWidget
    L12_3 = "open_free"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3 = L10_3.absoluteRect
    L6_3(L7_3, L8_3, L9_3, L10_3)
    L6_3 = L6_2
    L7_3 = L6_3
    L6_3 = L6_3.show_popup
    L8_3 = TRSTR
    L8_3 = L8_3["tutorial.open_chests.open_silver_chest"]
    L9_3 = "right"
    L6_3(L7_3, L8_3, L9_3)
    while true do
      L6_3 = L4_2
      if L6_3 then
        L6_3 = L4_2.id
        if L6_3 == 2 then
          break
        end
      end
      L6_3 = coroutine
      L6_3 = L6_3.yield
      L6_3()
    end
    L6_3 = L6_2
    L7_3 = L6_3
    L6_3 = L6_3.hide
    L6_3(L7_3)
    L6_3 = L3_1.initial_world_heroes
    L6_3 = L6_3.by_no
    L6_3 = L6_3[3]
    L7_3 = L2_2
    L8_3 = L7_3
    L7_3 = L7_3.animate_open
    L9_3 = L4_2
    L10_3 = {}
    L11_3 = {}
    L12_3 = {}
    L13_3 = L4_1.reward_type
    L13_3 = L13_3.hero
    L12_3.type = L13_3
    L13_3 = L6_3.id
    L12_3.id = L13_3
    L12_3.amount = 1
    L11_3[1] = L12_3
    L10_3[1] = L11_3
    L11_3 = {}
    L12_3 = L6_3.id
    L11_3.id = L12_3
    L12_3 = L6_3.rank
    L11_3.rank = L12_3
    L12_3 = L6_3.level
    L11_3.level = L12_3
    L12_3 = L6_3.stars
    L11_3.stars = L12_3
    L7_3(L8_3, L9_3, L10_3, L11_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "dock_chest"
    L10_3.k1 = "3"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = L2_2
    L8_3 = L7_3
    L7_3 = L7_3.update_content
    L7_3(L8_3)
    L7_3 = L2_2.root
    L8_3 = L7_3
    L7_3 = L7_3.findWindowButtonWidget
    L9_3 = "close"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = true
    L7_3 = L2_2.root
    L8_3 = L7_3
    L7_3 = L7_3.findWindowButtonWidget
    L9_3 = "close"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.visible = true
    L7_3 = L6_2
    L8_3 = L7_3
    L7_3 = L7_3.show
    L9_3 = L2_2.root
    L10_3 = L9_3
    L9_3 = L9_3.findWindowButtonWidget
    L11_3 = "close"
    L9_3, L10_3, L11_3, L12_3, L13_3 = L9_3(L10_3, L11_3)
    L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
    L7_3 = L6_2
    L8_3 = L7_3
    L7_3 = L7_3.scale_hole
    L9_3 = 3
    L7_3(L8_3, L9_3)
    L7_3 = L2_2
    L8_3 = L7_3
    L7_3 = L7_3.wait_close
    L7_3(L8_3)
    L7_3 = application
    L7_3 = L7_3.stat
    L8_3 = L7_3
    L7_3 = L7_3.send_event
    L9_3 = "tutorial"
    L10_3 = {}
    L11_3 = "dock_chest"
    L10_3.k1 = "4"
    L10_3[1] = L11_3
    L7_3(L8_3, L9_3, L10_3)
    L7_3 = L6_2
    L8_3 = L7_3
    L7_3 = L7_3.close
    L7_3(L8_3)
    L7_3 = A0_2
    L8_3 = L7_3
    L7_3 = L7_3.complete
    L7_3(L8_3)
  end
  
  L8_2(L9_2, L10_2)
end

L8_1.start = L9_1
return L8_1
