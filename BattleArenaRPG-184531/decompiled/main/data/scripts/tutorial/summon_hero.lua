local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.mehanics_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = "MainScene"
  L3_2 = "CampaignScene"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2._scene = L1_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_hero_for_summon
  return L2_2(L3_2)
end

L4_1.check_mehanics_ready = L5_1

function L5_1(A0_2)
  local L1_2
  while true do
    L1_2 = L2_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L1_2 = L2_1.current_scene
      L1_2 = L1_2.top_modal
      L1_2 = L1_2.is_a
      L1_2 = L1_2[A0_2]
      if L1_2 then
        L1_2 = L2_1.current_scene
        L1_2 = L1_2.top_modal
        return L1_2
      end
    end
    L1_2 = coroutine
    L1_2 = L1_2.yield
    L1_2()
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWindowButtonWidget
  L4_2 = "close"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L3_2 = A1_2
  L2_2 = A1_2.set_manual_scroll
  L4_2 = true
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.complete
  L2_2(L3_2)
end

L4_1.finish = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.heroes_info.heroes_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "window.hero_info.hero_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "client.context"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "client.utils"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "window.new_hero_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "window.inventory.modal"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "window.inventory.use_exp_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = 169
  L9_2 = L2_1.current_scene
  L11_2 = L9_2
  L10_2 = L9_2.lock_buttons
  L12_2 = "heroes"
  L10_2(L11_2, L12_2)
  L10_2 = L2_1.current_scene
  L10_2 = L10_2.map
  L10_2 = L10_2.on_mouse_down
  L11_2 = L9_2.map
  
  function L12_2()
    local L0_3, L1_3
  end
  
  L11_2.on_mouse_down = L12_2
  
  function L11_2()
    local L0_3, L1_3
    L0_3 = L9_2.name
    L1_3 = L2_1.current_scene
    L1_3 = L1_3.name
    if L0_3 == L1_3 then
      L0_3 = L9_2
      L1_3 = L0_3
      L0_3 = L0_3.unlock_buttons
      L0_3(L1_3)
      L0_3 = L9_2.map
      L1_3 = L10_2
      L0_3.on_mouse_down = L1_3
    end
  end
  
  L12_2 = application
  L12_2 = L12_2.thread
  L13_2 = L12_2
  L12_2 = L12_2.AddThread
  
  function L14_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3, L22_3, L23_3
    L0_3 = L3_2.instance
    L0_3 = L0_3.advisor
    L1_3 = L0_3
    L0_3 = L0_3.show
    L2_3 = L2_1.current_scene
    L2_3 = L2_3.gui
    L3_3 = "heroes"
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L3_2.instance
    L0_3 = L0_3.advisor
    L1_3 = L0_3
    L0_3 = L0_3.show_popup
    L2_3 = TRSTR
    L2_3 = L2_3["tutorial.summon_hero.you_can_summon_new_hero"]
    L3_3 = "top"
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "summon_hero"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L5_1
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L1_3 = L3_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L11_2
    L1_3()
    L2_3 = L0_3
    L1_3 = L0_3.set_manual_scroll
    L3_3 = false
    L1_3(L2_3, L3_3)
    L1_3 = L0_3.root
    L2_3 = L1_3
    L1_3 = L1_3.findWindowButtonWidget
    L3_3 = "close"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.enabled = false
    L2_3 = L0_3
    L1_3 = L0_3.get_ready_for_summon_hero
    L1_3 = L1_3(L2_3)
    while not L1_3 do
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
      L3_3 = L0_3
      L2_3 = L0_3.get_ready_for_summon_hero
      L2_3 = L2_3(L3_3)
      L1_3 = L2_3
    end
    L3_3 = L0_3
    L2_3 = L0_3.get_not_opened_hero_widget
    L4_3 = L1_3.id
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L1_3.id
    L4_3 = L3_2.instance
    L4_3 = L4_3.advisor
    L5_3 = L4_3
    L4_3 = L4_3.show
    L6_3 = L2_3
    L4_3(L5_3, L6_3)
    L4_3 = L3_2.instance
    L4_3 = L4_3.advisor
    L5_3 = L4_3
    L4_3 = L4_3.show_popup
    L6_3 = TRSTR
    L6_3 = L6_3["tutorial.summon_hero.all_stones_of_this_hero_are_assemble"]
    L7_3 = "bottom"
    L4_3(L5_3, L6_3, L7_3)
    
    function L4_3(A0_4, A1_4, A2_4)
      local L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4
      
      function L3_4(...)
        local L0_5, L1_5
      end
      
      L0_3.on_not_opened_hero_click = L3_4
      L3_4 = L3_2.instance
      L3_4 = L3_4.advisor
      L4_4 = L3_4
      L3_4 = L3_4.hide
      L3_4(L4_4)
      L3_4 = L3_1.unlock_hero
      L4_4 = {}
      L5_4 = L3_3
      L4_4.hero_id = L5_4
      L3_4 = L3_4(L4_4)
      L4_4 = L3_2.instance
      L5_4 = L4_4
      L4_4 = L4_4.execute
      L6_4 = L3_4
      L4_4 = L4_4(L5_4, L6_4)
      if L4_4 then
        L4_4 = application
        L4_4 = L4_4.stat
        L5_4 = L4_4
        L4_4 = L4_4.send_event
        L6_4 = "tutorial"
        L7_4 = {}
        L8_4 = "summon_hero"
        L7_4.k1 = "1"
        L7_4[1] = L8_4
        L4_4(L5_4, L6_4, L7_4)
        L4_4 = L3_2.instance
        L4_4 = L4_4.model
        L4_4 = L4_4.heroes
        L5_4 = L3_3
        L4_4 = L4_4[L5_4]
        L6_4 = L4_4
        L5_4 = L4_4.get_stones_for_open
        L5_4 = L5_4(L6_4)
        L6_4 = L4_2.spent_items_stat
        L7_4 = {}
        L8_4 = {}
        L9_4 = L4_4.def
        L9_4 = L9_4.soul_stone_id
        L8_4.id = L9_4
        L8_4.amount = L5_4
        L7_4[1] = L8_4
        L8_4 = {}
        L9_4 = "collect_hero"
        L10_4 = tostring
        L11_4 = L3_3
        L10_4 = L10_4(L11_4)
        L8_4.k1 = L10_4
        L8_4[1] = L9_4
        L6_4(L7_4, L8_4)
        L6_4 = L0_3
        L7_4 = L6_4
        L6_4 = L6_4.start_thread
        
        function L8_4()
          local L0_5, L1_5, L2_5
          L0_5 = L3_2.instance
          L1_5 = L0_5
          L0_5 = L0_5.force_checker
          L2_5 = "new_hero"
          L0_5(L1_5, L2_5)
          L0_5 = L0_3
          L1_5 = L0_5
          L0_5 = L0_5.rebuild_and_update
          L0_5(L1_5)
          L0_3.on_not_opened_hero_click = nil
        end
        
        L6_4(L7_4, L8_4)
      end
    end
    
    L0_3.on_not_opened_hero_click = L4_3
    L4_3 = L5_1
    L5_3 = L5_2
    L4_3 = L4_3(L5_3)
    
    function L5_3()
      local L0_4, L1_4
    end
    
    L4_3.on_window_close_pressed = L5_3
    while true do
      L5_3 = L4_3.window_animation_completed
      if L5_3 then
        break
      end
      L5_3 = coroutine
      L5_3 = L5_3.yield
      L5_3()
    end
    L5_3 = L4_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "share"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L3_2.instance
    L6_3 = L6_3.advisor
    L7_3 = L6_3
    L6_3 = L6_3.show
    L8_3 = L5_3
    L6_3(L7_3, L8_3)
    L7_3 = L5_3
    L6_3 = L5_3.eventMouseButtonClick
    
    function L8_3()
      local L0_4, L1_4
      L0_4 = L4_3
      L1_4 = L0_4
      L0_4 = L0_4.close
      L0_4(L1_4)
      L0_4 = L3_2.instance
      L0_4 = L0_4.advisor
      L1_4 = L0_4
      L0_4 = L0_4.hide
      L0_4(L1_4)
    end
    
    L6_3(L7_3, L8_3)
    L6_3 = L5_1
    L7_3 = L1_2
    L6_3 = L6_3(L7_3)
    L0_3 = L6_3
    L6_3 = L3_2.instance
    L6_3 = L6_3.model
    L6_3 = L6_3.inventory
    L7_3 = L6_3
    L6_3 = L6_3.get_items_count
    L8_3 = L8_2
    L6_3 = L6_3(L7_3, L8_3)
    if L6_3 == 0 then
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.finish
      L8_3 = L0_3
      L6_3(L7_3, L8_3)
      return
    end
    L7_3 = L0_3
    L6_3 = L0_3.get_opened_hero_widget
    L8_3 = L3_3
    L6_3 = L6_3(L7_3, L8_3)
    while not L6_3 do
      L7_3 = coroutine
      L7_3 = L7_3.yield
      L7_3()
      L8_3 = L0_3
      L7_3 = L0_3.get_opened_hero_widget
      L9_3 = L3_3
      L7_3 = L7_3(L8_3, L9_3)
      L6_3 = L7_3
    end
    L7_3 = L3_2.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.show
    L9_3 = L6_3
    L7_3(L8_3, L9_3)
    L7_3 = L3_2.instance
    L7_3 = L7_3.advisor
    L8_3 = L7_3
    L7_3 = L7_3.show_popup
    L9_3 = TRSTR
    L9_3 = L9_3["tutorial.summon_hero.you_can_increase_unit_level"]
    L10_3 = nil
    L11_3 = L6_3.absoluteRect
    L7_3(L8_3, L9_3, L10_3, L11_3)
    L7_3 = L5_1
    L8_3 = L2_2
    L7_3 = L7_3(L8_3)
    L8_3 = L7_3.root
    L9_3 = L8_3
    L8_3 = L8_3.findWindowButtonWidget
    L10_3 = "close"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.enabled = false
    L8_3 = L3_2.instance
    L8_3 = L8_3.advisor
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    L8_3 = application
    L8_3 = L8_3.stat
    L9_3 = L8_3
    L8_3 = L8_3.send_event
    L10_3 = "tutorial"
    L11_3 = {}
    L12_3 = "summon_hero"
    L11_3.k1 = "2"
    L11_3[1] = L12_3
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = L7_3.root
    L9_3 = L8_3
    L8_3 = L8_3.findWidget
    L10_3 = "getexp"
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = L3_2.instance
    L9_3 = L9_3.advisor
    L10_3 = L9_3
    L9_3 = L9_3.show
    L11_3 = L8_3
    L9_3(L10_3, L11_3)
    L9_3 = L5_1
    L10_3 = L6_2
    L9_3 = L9_3(L10_3)
    L10_3 = L9_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWindowButtonWidget
    L12_3 = "close"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.enabled = false
    L10_3 = L3_2.instance
    L10_3 = L10_3.advisor
    L11_3 = L10_3
    L10_3 = L10_3.hide
    L10_3(L11_3)
    L10_3 = application
    L10_3 = L10_3.stat
    L11_3 = L10_3
    L10_3 = L10_3.send_event
    L12_3 = "tutorial"
    L13_3 = {}
    L14_3 = "summon_hero"
    L13_3.k1 = "3"
    L13_3[1] = L14_3
    L10_3(L11_3, L12_3, L13_3)
    while true do
      L11_3 = L9_3
      L10_3 = L9_3.get_selected_item_id
      L10_3 = L10_3(L11_3)
      if not L10_3 then
        L10_3 = 0
      end
      L11_3 = L8_2
      if L10_3 == L11_3 then
        break
      end
      L11_3 = L9_3
      L10_3 = L9_3.get_item_widget_with_id
      L12_3 = L8_2
      L10_3 = L10_3(L11_3, L12_3)
      if L10_3 then
        L11_3 = L3_2.instance
        L11_3 = L11_3.advisor
        L12_3 = L11_3
        L11_3 = L11_3.show
        L13_3 = L10_3
        L11_3(L12_3, L13_3)
        while true do
          L12_3 = L9_3
          L11_3 = L9_3.get_selected_item_id
          L11_3 = L11_3(L12_3)
          if not L11_3 then
            L11_3 = 0
          end
          L12_3 = L8_2
          if L11_3 == L12_3 then
            break
          end
          L11_3 = coroutine
          L11_3 = L11_3.yield
          L11_3()
        end
        L11_3 = L3_2.instance
        L11_3 = L11_3.advisor
        L12_3 = L11_3
        L11_3 = L11_3.hide
        L11_3(L12_3)
      else
        L11_3 = coroutine
        L11_3 = L11_3.yield
        L11_3()
      end
    end
    L10_3 = L9_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "item_action"
    L10_3 = L10_3(L11_3, L12_3)
    L11_3 = L3_2.instance
    L11_3 = L11_3.advisor
    L12_3 = L11_3
    L11_3 = L11_3.show
    L13_3 = L10_3
    L11_3(L12_3, L13_3)
    L11_3 = L5_1
    L12_3 = L7_2
    L11_3 = L11_3(L12_3)
    L12_3 = L11_3.root
    L13_3 = L12_3
    L12_3 = L12_3.findWindowButtonWidget
    L14_3 = "close"
    L12_3 = L12_3(L13_3, L14_3)
    L12_3.enabled = false
    L12_3 = L3_2.instance
    L12_3 = L12_3.advisor
    L13_3 = L12_3
    L12_3 = L12_3.hide
    L12_3(L13_3)
    L12_3 = application
    L12_3 = L12_3.stat
    L13_3 = L12_3
    L12_3 = L12_3.send_event
    L14_3 = "tutorial"
    L15_3 = {}
    L16_3 = "summon_hero"
    L15_3.k1 = "4"
    L15_3[1] = L16_3
    L12_3(L13_3, L14_3, L15_3)
    L12_3 = L11_3.root
    L13_3 = L12_3
    L12_3 = L12_3.findWidget
    L14_3 = "heroes_list"
    L12_3 = L12_3(L13_3, L14_3)
    L12_3.manualScroll = false
    L14_3 = L12_3
    L13_3 = L12_3.getWidgetByIndex
    L15_3 = L11_3.selected_index
    L13_3 = L13_3(L14_3, L15_3)
    L14_3 = L3_2.instance
    L14_3 = L14_3.advisor
    L15_3 = L14_3
    L14_3 = L14_3.show
    L16_3 = L13_3
    L14_3(L15_3, L16_3)
    L14_3 = L3_2.instance
    L14_3 = L14_3.advisor
    L15_3 = L14_3
    L14_3 = L14_3.show_popup
    L16_3 = TRSTR
    L16_3 = L16_3["tutorial.summon_hero.use_exp"]
    L17_3 = "top"
    L18_3 = L13_3.absoluteRect
    L14_3(L15_3, L16_3, L17_3, L18_3)
    L14_3 = A0_2
    
    function L15_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = L3_2.instance
      L0_4 = L0_4.advisor
      L1_4 = L0_4
      L0_4 = L0_4.hide
      L0_4(L1_4)
      L0_4 = L11_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWindowButtonWidget
      L2_4 = "close"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.enabled = true
      L1_4 = L3_2.instance
      L1_4 = L1_4.advisor
      L2_4 = L1_4
      L1_4 = L1_4.show
      L3_4 = L0_4
      L1_4(L2_4, L3_4)
    end
    
    L16_3 = L11_3.use_item
    
    function L17_3(A0_4, ...)
      local L1_4, L2_4, L3_4
      L1_4 = L16_3
      L2_4 = A0_4
      L3_4 = ...
      L1_4(L2_4, L3_4)
      L1_4 = L11_3._tap_helper
      L2_4 = L1_4
      L1_4 = L1_4.stop_using
      L1_4(L2_4)
      L1_4 = L15_3
      L1_4()
    end
    
    L11_3.use_item = L17_3
    L17_3 = L11_3.add_level
    
    function L18_3(A0_4, ...)
      local L1_4, L2_4, L3_4
      L1_4 = L17_3
      L2_4 = A0_4
      L3_4 = ...
      L1_4(L2_4, L3_4)
      L1_4 = L15_3
      L1_4()
    end
    
    L11_3.add_level = L18_3
    L18_3 = L5_1
    L19_3 = L6_2
    L18_3 = L18_3(L19_3)
    L9_3 = L18_3
    L18_3 = L3_2.instance
    L18_3 = L18_3.advisor
    L19_3 = L18_3
    L18_3 = L18_3.hide
    L18_3(L19_3)
    L18_3 = L9_3.root
    L19_3 = L18_3
    L18_3 = L18_3.findWindowButtonWidget
    L20_3 = "close"
    L18_3 = L18_3(L19_3, L20_3)
    L18_3.enabled = true
    L19_3 = L3_2.instance
    L19_3 = L19_3.advisor
    L20_3 = L19_3
    L19_3 = L19_3.show
    L21_3 = L18_3
    L19_3(L20_3, L21_3)
    L19_3 = L5_1
    L20_3 = L2_2
    L19_3 = L19_3(L20_3)
    L7_3 = L19_3
    L19_3 = L7_3.root
    L20_3 = L19_3
    L19_3 = L19_3.findWindowButtonWidget
    L21_3 = "close"
    L19_3 = L19_3(L20_3, L21_3)
    L19_3.enabled = true
    L19_3 = L3_2.instance
    L19_3 = L19_3.advisor
    L20_3 = L19_3
    L19_3 = L19_3.hide
    L19_3(L20_3)
    L19_3 = L3_2.instance
    L19_3 = L19_3.advisor
    L20_3 = L19_3
    L19_3 = L19_3.close
    L19_3(L20_3)
    L19_3 = application
    L19_3 = L19_3.stat
    L20_3 = L19_3
    L19_3 = L19_3.send_event
    L21_3 = "tutorial"
    L22_3 = {}
    L23_3 = "summon_hero"
    L22_3.k1 = "5"
    L22_3[1] = L23_3
    L19_3(L20_3, L21_3, L22_3)
    L20_3 = L14_3
    L19_3 = L14_3.finish
    L21_3 = L0_3
    L19_3(L20_3, L21_3)
  end
  
  L12_2(L13_2, L14_2)
end

L4_1.start = L6_1
return L4_1
