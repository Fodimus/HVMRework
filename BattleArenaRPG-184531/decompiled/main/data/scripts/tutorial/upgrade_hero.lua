local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "ui.tutorial_fader"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.baseclass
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

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.has_hero_for_upgrade
  return L2_2(L3_2)
end

L5_1.check_mehanics_ready = L6_1

function L6_1(A0_2)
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

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWindowButtonWidget
  L5_2 = "close"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L3_2 = A1_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "recipe"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.enabled = false
  L4_2 = A2_2
  L3_2 = A2_2.show
  L5_2 = A1_2.root
  L6_2 = "equip"
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A1_2
  L3_2 = A1_2.wait_close
  L3_2(L4_2)
  L4_2 = A2_2
  L3_2 = A2_2.hide
  L3_2(L4_2)
end

L5_1.do_equip_item = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L5_1.baseclass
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
  L4_2 = "window.hero_item.hero_item_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "alerts.quality_up"
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.current_scene
  L7_2 = L5_2
  L6_2 = L5_2.lock_buttons
  L8_2 = "heroes"
  L6_2(L7_2, L8_2)
  L6_2 = L2_1.current_scene
  L6_2 = L6_2.map
  L6_2 = L6_2.on_mouse_down
  L7_2 = L5_2.map
  
  function L8_2()
    local L0_3, L1_3
  end
  
  L7_2.on_mouse_down = L8_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L5_2.map
    L1_3 = L6_2
    L0_3.on_mouse_down = L1_3
  end
  
  L8_2 = L3_1
  L8_2 = L8_2()
  L10_2 = L8_2
  L9_2 = L8_2.show
  L11_2 = L2_1.current_scene
  L11_2 = L11_2.gui
  L12_2 = "heroes"
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = L8_2
  L9_2 = L8_2.show_popup
  L11_2 = TRSTR
  L11_2 = L11_2["tutorial.let_us_upgrade_hero"]
  L12_2 = "top"
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = application
  L9_2 = L9_2.thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  
  function L11_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3
    L0_3 = L6_1
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L1_3 = L8_2
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L7_2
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
    L1_3 = L0_3.get_ready_for_upgrade_hero_widget
    L1_3 = L1_3(L2_3)
    while not L1_3 do
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
      L3_3 = L0_3
      L2_3 = L0_3.get_ready_for_upgrade_hero_widget
      L2_3 = L2_3(L3_3)
      L1_3 = L2_3
    end
    L2_3 = L8_2
    L3_3 = L2_3
    L2_3 = L2_3.show
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = L6_1
    L3_3 = L2_2
    L2_3 = L2_3(L3_3)
    
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      L1_4 = 1
      L2_4 = 6
      L3_4 = 1
      for L4_4 = L1_4, L2_4, L3_4 do
        L5_4 = L4_1.get_view
        L6_4 = L2_3.root
        L7_4 = "equip_"
        L8_4 = L4_4
        L7_4 = L7_4 .. L8_4
        L5_4 = L5_4(L6_4, L7_4)
        L6_4 = A0_4 or L6_4
        L6_4 = A0_4 and L4_4 == A0_4
        L5_4.needMouse = L6_4
      end
    end
    
    function L4_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4
      L0_4 = 1
      L1_4 = 6
      L2_4 = 1
      for L3_4 = L0_4, L1_4, L2_4 do
        L4_4 = L4_1.get_view
        L5_4 = L2_3.root
        L6_4 = "equip_"
        L7_4 = L3_4
        L6_4 = L6_4 .. L7_4
        L4_4 = L4_4(L5_4, L6_4)
        L4_4.needMouse = true
      end
    end
    
    L6_3 = L2_3
    L5_3 = L2_3.set_change_hero_enabled
    L7_3 = false
    L5_3(L6_3, L7_3)
    L5_3 = L2_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWindowButtonWidget
    L7_3 = "close"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.enabled = false
    L5_3 = L2_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "getexp"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.needMouse = false
    L5_3 = L2_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "get_herostone"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.needMouse = false
    L5_3 = L2_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "evolution"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.needMouse = false
    L5_3 = L2_3.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "upgrade"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.needMouse = false
    L5_3 = L2_3.show_skill_popup
    L6_3 = L2_3.show_error_popup
    
    function L7_3()
      local L0_4, L1_4
    end
    
    L2_3.show_skill_popup = L7_3
    
    function L7_3()
      local L0_4, L1_4
    end
    
    L2_3.show_error_popup = L7_3
    L7_3 = L2_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "skill_list"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = false
    L8_3 = L2_3.root
    L9_3 = L8_3
    L8_3 = L8_3.findWidget
    L10_3 = "goto_skills"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.needMouse = false
    L8_3 = L2_3.root
    L9_3 = L8_3
    L8_3 = L8_3.findWidget
    L10_3 = "goto_info"
    L8_3 = L8_3(L9_3, L10_3)
    L8_3.needMouse = false
    L8_3 = L3_3
    L8_3()
    L8_3 = L8_2
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    L9_3 = L2_3
    L8_3 = L2_3.get_hero_model
    L8_3 = L8_3(L9_3)
    while true do
      L10_3 = L8_3
      L9_3 = L8_3.all_equip_collected
      L9_3 = L9_3(L10_3)
      if L9_3 then
        break
      end
      L10_3 = L8_3
      L9_3 = L8_3.get_equip
      L9_3 = L9_3(L10_3)
      L10_3 = 1
      L11_3 = #L9_3
      L12_3 = 1
      for L13_3 = L10_3, L11_3, L12_3 do
        L14_3 = L9_3[L13_3]
        L14_3 = L14_3.id
        if L14_3 == 0 then
          L14_3 = L3_3
          L15_3 = L13_3
          L14_3(L15_3)
          L14_3 = L8_2
          L15_3 = L14_3
          L14_3 = L14_3.show
          L16_3 = L2_3.root
          L17_3 = "Items"
          L18_3 = "equip_"
          L19_3 = L13_3
          L18_3 = L18_3 .. L19_3
          L14_3(L15_3, L16_3, L17_3, L18_3)
          L14_3 = L6_1
          L15_3 = L3_2
          L14_3 = L14_3(L15_3)
          L15_3 = L8_2
          L16_3 = L15_3
          L15_3 = L15_3.hide
          L15_3(L16_3)
          L15_3 = A0_2
          L16_3 = L15_3
          L15_3 = L15_3.do_equip_item
          L17_3 = L14_3
          L18_3 = L8_2
          L15_3(L16_3, L17_3, L18_3)
          L15_3 = L3_3
          L15_3()
          break
        end
      end
      L10_3 = coroutine
      L10_3 = L10_3.yield
      L10_3()
    end
    L9_3 = L2_3.root
    L10_3 = L9_3
    L9_3 = L9_3.findWidget
    L11_3 = "upgrade"
    L9_3 = L9_3(L10_3, L11_3)
    L9_3.needMouse = true
    L9_3 = L8_2
    L10_3 = L9_3
    L9_3 = L9_3.show
    L11_3 = L2_3.root
    L12_3 = "upgrade"
    L9_3(L10_3, L11_3, L12_3)
    L9_3 = L2_3.on_upgrade_MouseButtonClick
    L10_3 = L2_3.upgrade_hero
    L2_3.on_upgrade_MouseButtonClick = L10_3
    L10_3 = L6_1
    L11_3 = L4_2
    L10_3(L11_3)
    L11_3 = L2_3
    L10_3 = L2_3.set_change_hero_enabled
    L12_3 = true
    L10_3(L11_3, L12_3)
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWindowButtonWidget
    L12_3 = "close"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.enabled = true
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "getexp"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.needMouse = true
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "get_herostone"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.needMouse = true
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "evolution"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.needMouse = true
    L2_3.show_skill_popup = L5_3
    L2_3.show_error_popup = L6_3
    L7_3.needMouse = true
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "goto_skills"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.needMouse = true
    L10_3 = L2_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWidget
    L12_3 = "goto_info"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.needMouse = true
    L10_3 = L4_3
    L10_3()
    L2_3.on_upgrade_MouseButtonClick = L9_3
    L10_3 = application
    L10_3 = L10_3.stat
    L11_3 = L10_3
    L10_3 = L10_3.send_event
    L12_3 = "tutorial"
    L13_3 = {}
    L14_3 = "improve_hero_rank"
    L13_3.k1 = "done"
    L13_3[1] = L14_3
    L10_3(L11_3, L12_3, L13_3)
    L10_3 = L8_2
    L11_3 = L10_3
    L10_3 = L10_3.hide
    L10_3(L11_3)
    L11_3 = L0_3
    L10_3 = L0_3.set_manual_scroll
    L12_3 = true
    L10_3(L11_3, L12_3)
    L10_3 = L0_3.root
    L11_3 = L10_3
    L10_3 = L10_3.findWindowButtonWidget
    L12_3 = "close"
    L10_3 = L10_3(L11_3, L12_3)
    L10_3.enabled = true
    L10_3 = L8_2
    L11_3 = L10_3
    L10_3 = L10_3.close
    L10_3(L11_3)
    L10_3 = A0_2
    L11_3 = L10_3
    L10_3 = L10_3.complete
    L10_3(L11_3)
  end
  
  L9_2(L10_2, L11_2)
end

L5_1.start = L7_1
return L5_1
