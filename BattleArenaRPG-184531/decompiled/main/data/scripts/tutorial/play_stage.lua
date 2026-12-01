local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L4_1 = "battle.tutorial_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.stage_battle"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.tutorial_fader"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.defs"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.battle.hero"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.stat_name = "campaign"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = "MainScene"
  L4_2 = "CampaignScene"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2._scene = L2_2
  A0_2.back_allow = true
  L2_2 = A1_2.stage_id
  A0_2._stage_id = L2_2
  L2_2 = "campaign_"
  L3_2 = A0_2._stage_id
  L2_2 = L2_2 .. L3_2
  A0_2._stat_name = L2_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L9_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.stages
    L3_2 = A0_2._stage_id
    L2_2 = L2_2[L3_2]
    L3_2 = L2_2
    L2_2 = L2_2.is_unlocked
    return L2_2(L3_2)
  end
  L2_2 = false
  return L2_2
end

L11_1.check_start = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.width
  L3_2 = A1_2 - 1
  L2_2 = L2_2 * L3_2
  L2_2 = L2_2 * 0.5
  L3_2 = A0_2.height
  L4_2 = A1_2 - 1
  L3_2 = L3_2 * L4_2
  L3_2 = L3_2 * 0.5
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.left
  L5_2 = L5_2 - L2_2
  L5_2 = L5_2 + 0.5
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2.top
  L6_2 = L6_2 - L3_2
  L6_2 = L6_2 + 0.5
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L6_2.x = L4_2
  L6_2.y = L5_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2.width
  L8_2 = L8_2 * A1_2
  L8_2 = L8_2 + 0.5
  L7_2 = L7_2(L8_2)
  L6_2.width = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2.height
  L8_2 = L8_2 * A1_2
  L8_2 = L8_2 + 0.5
  L7_2 = L7_2(L8_2)
  L6_2.height = L7_2
  return L6_2
end

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.stages
  L2_2 = A0_2._stage_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2
  L1_2 = L1_2.is_completed
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.complete
    L1_2(L2_2)
    return
  end
  L1_2 = require
  L2_2 = "map.campaign_map"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "window.campaign.battle_start_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "window.campaign.hero_choose_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = nil
  L6_2 = nil
  L7_2 = A0_2._stage_id
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    A0_3.disable_manual_scroll = true
    
    function L1_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4
      if A1_4 ~= 1 then
        return
      end
      L2_4 = L1_2.on_chapter_selected
      L3_4 = A0_4
      L4_4 = A1_4
      L2_4(L3_4, L4_4)
    end
    
    A0_3.on_chapter_selected = L1_3
    
    function L1_3(A0_4, A1_4)
      local L2_4
      L2_4 = A1_4 == 1
      return L2_4
    end
    
    A0_3.check_chapter_unlock = L1_3
    L1_3 = require
    L2_3 = "ui.scene_manager"
    L1_3 = L1_3(L2_3)
    L2_3 = L1_3
    L1_3 = L1_3.present
    L3_3 = "CampaignScene"
    L4_3 = {}
    L4_3.map = A0_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L2_1.current_scene
    L2_3 = L1_3
    L1_3 = L1_3.lock_buttons
    L3_3 = "select_stage_gui"
    L1_3(L2_3, L3_3)
    
    function L1_3(A0_4, A1_4)
      local L2_4
      L2_4 = L2_1.current_scene
      L2_4 = L2_4.select_stage_gui
      L5_2 = L2_4
      
      function L2_4(A0_5, A1_5)
        local L2_5
        L2_5 = L7_2
        L2_5 = A1_5 <= L2_5
        return L2_5
      end
      
      L5_2.is_stage_unlocked = L2_4
      
      function L2_4(A0_5, A1_5)
        local L2_5, L3_5, L4_5
        L2_5 = A1_5.id
        L3_5 = L7_2
        if L2_5 == L3_5 then
          L2_5 = L2_2
          L3_5 = {}
          L4_5 = L7_2
          L3_5.stage_id = L4_5
          L2_5 = L2_5(L3_5)
          L6_2 = L2_5
          L2_5 = A0_5
          
          function L3_5(A0_6)
            local L1_6, L2_6
            L2_6 = A0_6
            L1_6 = A0_6.close
            L1_6(L2_6)
            L1_6 = L2_5
            L2_6 = L1_6
            L1_6 = L1_6.close
            L1_6(L2_6)
          end
          
          L6_2.go_next = L3_5
        end
      end
      
      L5_2.show_detail = L2_4
    end
    
    A0_3.show_stage_select_popup = L1_3
  end
  
  function L9_2()
    local L0_3, L1_3, L2_3
    L0_3 = L1_2
    L0_3 = L0_3()
    L1_3 = L8_2
    L2_3 = L0_3
    L1_3(L2_3)
    L4_2 = L0_3
  end
  
  L10_2 = "select_stage_gui"
  L11_2 = L2_1.current_scene
  L11_2 = L11_2.name
  L11_2 = L11_2 ~= "CampaignScene"
  L12_2 = nil
  if L11_2 then
    L13_2 = L2_1.current_scene
    L13_2 = L13_2.map
    L14_2 = L13_2
    L13_2 = L13_2.scroll_and_lock
    L15_2 = "citadel"
    L13_2 = L13_2(L14_2, L15_2)
    L12_2 = L13_2
    L12_2.on_click = L9_2
  end
  L13_2 = L2_1.current_scene
  L14_2 = L13_2
  L13_2 = L13_2.lock_buttons
  L15_2 = L10_2 or L15_2
  if L11_2 or not L10_2 then
    L15_2 = nil
  end
  L13_2(L14_2, L15_2)
  L13_2 = A0_2.thread
  L14_2 = L13_2
  L13_2 = L13_2.AddThread
  
  function L15_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L0_3 = L6_1
    L1_3 = {}
    L2_3 = A0_2.thread
    L1_3.thread = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L11_2
    if L1_3 then
      L1_3 = L12_2
      L2_3 = L1_3
      L1_3 = L1_3.get_screen_rect
      L1_3 = L1_3(L2_3)
      L3_3 = L0_3
      L2_3 = L0_3.show_rect
      L4_3 = L1_3
      L2_3(L3_3, L4_3)
      L3_3 = L0_3
      L2_3 = L0_3.show_popup
      L4_3 = TRSTR
      L4_3 = L4_3["tutorial.open_campaign.open_citadel"]
      L5_3 = "left"
      L6_3 = {}
      L7_3 = L1_3.x
      L8_3 = L1_3.width
      L8_3 = L8_3 * 0.2
      L7_3 = L7_3 + L8_3
      L6_3.left = L7_3
      L7_3 = L1_3.y
      L8_3 = L1_3.height
      L8_3 = L8_3 * 0.5
      L7_3 = L7_3 + L8_3
      L6_3.top = L7_3
      L6_3.width = 1
      L6_3.height = 1
      L2_3(L3_3, L4_3, L5_3, L6_3)
      while true do
        L2_3 = L4_2
        if L2_3 then
          break
        end
        L2_3 = coroutine
        L2_3 = L2_3.yield
        L2_3()
      end
      L3_3 = L0_3
      L2_3 = L0_3.hide
      L2_3(L3_3)
      L3_3 = L0_3
      L2_3 = L0_3.close
      L2_3(L3_3)
      L2_3 = L6_1
      L3_3 = {}
      L4_3 = A0_2.thread
      L3_3.thread = L4_3
      L2_3 = L2_3(L3_3)
      L0_3 = L2_3
      L2_3 = L2_1.current_scene
      L3_3 = L2_3
      L2_3 = L2_3.lock_buttons
      L4_3 = L10_2
      L2_3(L3_3, L4_3)
      A0_2.back_allow = false
    else
      L1_3 = L2_1.current_scene
      L1_3 = L1_3.map
      L4_2 = L1_3
      L1_3 = L8_2
      L2_3 = L4_2
      L1_3(L2_3)
    end
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = A0_2._stat_name
    L4_3.k1 = "start"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.scroll_to_building
    L3_3 = 1
    L1_3(L2_3, L3_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.get_building_rect
    L3_3 = 1
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L0_3
    L2_3 = L0_3.show_rect
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = L2_1.current_scene
    L2_3 = L2_3.map
    L2_3.disable_manual_scroll = true
    while true do
      L2_3 = L5_2
      if L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L2_3 = application
    L2_3 = L2_3.stat
    L3_3 = L2_3
    L2_3 = L2_3.send_event
    L4_3 = "tutorial"
    L5_3 = {}
    L6_3 = A0_2._stat_name
    L5_3.k1 = "1"
    L5_3[1] = L6_3
    L2_3(L3_3, L4_3, L5_3)
    L3_3 = L0_3
    L2_3 = L0_3.hide
    L2_3(L3_3)
    L2_3 = L2_1.current_scene
    L2_3 = L2_3.map
    L3_3 = L2_3
    L2_3 = L2_3.set_selected
    L4_3 = 1
    L2_3(L3_3, L4_3)
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.show_stage
    L4_3 = L7_2
    L2_3(L3_3, L4_3)
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.allow_manual_scroll
    L4_3 = false
    L2_3(L3_3, L4_3)
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.allow_controls
    L4_3 = false
    L2_3(L3_3, L4_3)
    L2_3 = L5_2
    L3_3 = L2_3
    L2_3 = L2_3.get_stage_layout
    L4_3 = L7_2
    L2_3 = L2_3(L3_3, L4_3)
    while not L2_3 do
      L3_3 = coroutine
      L3_3 = L3_3.yield
      L3_3()
      L3_3 = L5_2
      L4_3 = L3_3
      L3_3 = L3_3.get_stage_layout
      L5_3 = L7_2
      L3_3 = L3_3(L4_3, L5_3)
      L2_3 = L3_3
    end
    L3_3 = L0_1.pause
    L4_3 = 0.25
    L3_3(L4_3)
    L4_3 = L0_3
    L3_3 = L0_3.show
    L5_3 = L2_3
    L3_3(L4_3, L5_3)
    L3_3 = L2_3.absoluteRect
    L4_3 = L3_3.bottom
    L4_3 = L4_3 - 5
    L3_3.bottom = L4_3
    L5_3 = L0_3
    L4_3 = L0_3.show_pointer_on_widget
    L7_3 = L2_3
    L6_3 = L2_3.findWidget
    L8_3 = "next"
    L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    while true do
      L4_3 = L6_2
      if L4_3 then
        break
      end
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3()
    end
    L4_3 = application
    L4_3 = L4_3.stat
    L5_3 = L4_3
    L4_3 = L4_3.send_event
    L6_3 = "tutorial"
    L7_3 = {}
    L8_3 = A0_2._stat_name
    L7_3.k1 = "2"
    L7_3[1] = L8_3
    L4_3(L5_3, L6_3, L7_3)
    L5_3 = L0_3
    L4_3 = L0_3.hide
    L4_3(L5_3)
    L4_3 = L6_2
    L5_3 = L4_3
    L4_3 = L4_3.show
    L4_3(L5_3)
    L4_3 = L6_2.root
    L5_3 = L4_3
    L4_3 = L4_3.findWindowButtonWidget
    L6_3 = "close"
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.enabled = false
    L4_3 = L5_2
    L5_3 = L4_3
    L4_3 = L4_3.close
    L4_3(L5_3)
    L5_3 = L0_3
    L4_3 = L0_3.align_hole
    L6_3 = L6_2.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "next"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3 = L6_3.absoluteRect
    L4_3(L5_3, L6_3)
    L5_3 = L0_3
    L4_3 = L0_3.scale_hole
    L6_3 = 1.5
    L4_3(L5_3, L6_3)
    L4_3 = L6_2
    L5_3 = L4_3
    L4_3 = L4_3.wait_close
    L4_3(L5_3)
    L5_3 = L0_3
    L4_3 = L0_3.hide
    L4_3(L5_3)
    L4_3 = application
    L4_3 = L4_3.stat
    L5_3 = L4_3
    L4_3 = L4_3.send_event
    L6_3 = "tutorial"
    L7_3 = {}
    L8_3 = A0_2._stat_name
    L7_3.k1 = "3"
    L7_3[1] = L8_3
    L4_3(L5_3, L6_3, L7_3)
    L4_3 = L3_2
    L5_3 = "campaign"
    L6_3 = {}
    L7_3 = L7_2
    L6_3.stage_id = L7_3
    L4_3 = L4_3(L5_3, L6_3)
    L4_3.hire_disabled = true
    L5_3 = require
    L6_3 = "client.tutorial"
    L5_3 = L5_3(L6_3)
    L5_3 = L5_3.get_fake_heroes
    L5_3 = L5_3()
    
    function L6_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = L10_1
      L3_4 = A1_4
      L2_4 = L2_4(L3_4)
      L2_4 = L2_4.gs
      return L2_4
    end
    
    L4_3.get_hero_gs = L6_3
    
    function L6_3(A0_4)
      local L1_4
      L1_4 = L5_3
      return L1_4
    end
    
    L4_3.get_campaign_heroes = L6_3
    
    function L6_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = assert
      L3_4 = L5_3[A1_4]
      return L2_4(L3_4)
    end
    
    L4_3.get_hero_model = L6_3
    L7_3 = L4_3
    L6_3 = L4_3.show
    L6_3(L7_3)
    L6_3 = L4_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWindowButtonWidget
    L8_3 = "close"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.enabled = false
    L6_3 = L4_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWindowButtonWidget
    L8_3 = "back"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.enabled = false
    L6_3 = L4_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "hero_choose_heroes"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.manualScroll = false
    L6_3 = ipairs
    L7_3 = L4_3.chosen_heroes_items
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = L10_3.layout
      L11_3.needMouse = false
    end
    L6_3 = pairs
    L7_3 = L4_3.tab_bar
    L7_3 = L7_3._tabs
    L6_3, L7_3, L8_3 = L6_3(L7_3)
    for L9_3, L10_3 in L6_3, L7_3, L8_3 do
      L11_3 = L10_3.button
      L11_3.needMouse = false
    end
    L6_3 = L4_3.root
    L7_3 = L6_3
    L6_3 = L6_3.findWidget
    L8_3 = "next"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.needMouse = false
    L6_3 = L0_1.pause
    L7_3 = 0.25
    L6_3(L7_3)
    L6_3 = nil
    L7_3 = pairs
    L8_3 = L5_3
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      if L6_3 then
        L6_3.enabled = false
      end
      L13_3 = L4_3
      L12_3 = L4_3.get_hero_widget
      L14_3 = L11_3.id
      L12_3 = L12_3(L13_3, L14_3)
      while not L12_3 do
        L13_3 = coroutine
        L13_3 = L13_3.yield
        L13_3()
        L14_3 = L4_3
        L13_3 = L4_3.get_hero_widget
        L15_3 = L11_3.id
        L13_3 = L13_3(L14_3, L15_3)
        L12_3 = L13_3
      end
      L6_3 = L12_3
      L14_3 = L0_3
      L13_3 = L0_3.show
      L15_3 = L12_3
      L13_3(L14_3, L15_3)
      L14_3 = L0_3
      L13_3 = L0_3.scale_hole
      L15_3 = 1.5
      L13_3(L14_3, L15_3)
      while true do
        L13_3 = L0_1.ifind
        L14_3 = L4_3.chosen_heroes
        
        function L15_3(A0_4)
          local L1_4, L2_4
          L1_4 = A0_4.id
          L2_4 = L11_3.id
          L1_4 = L1_4 == L2_4
          return L1_4
        end
        
        L13_3 = L13_3(L14_3, L15_3)
        if L13_3 then
          break
        end
        L13_3 = coroutine
        L13_3 = L13_3.yield
        L13_3()
      end
      L14_3 = L0_3
      L13_3 = L0_3.hide
      L13_3(L14_3)
    end
    L6_3.enabled = false
    L7_3 = L4_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "next"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = true
    L7_3 = L7_1.get_view
    L8_3 = L4_3.root
    L9_3 = "next"
    L7_3 = L7_3(L8_3, L9_3)
    L8_3 = L7_3.absoluteRect
    L10_3 = L0_3
    L9_3 = L0_3.show_rect
    L11_3 = L12_1
    L12_3 = L8_3
    L13_3 = 2.5
    L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3 = L11_3(L12_3, L13_3)
    L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L10_3 = L4_3
    L9_3 = L4_3.wait_close
    L9_3(L10_3)
    L9_3 = application
    L9_3 = L9_3.stat
    L10_3 = L9_3
    L9_3 = L9_3.send_event
    L11_3 = "tutorial"
    L12_3 = {}
    L13_3 = A0_2._stat_name
    L12_3.k1 = "4"
    L12_3[1] = L13_3
    L9_3(L10_3, L11_3, L12_3)
    L10_3 = L0_3
    L9_3 = L0_3.hide
    L9_3(L10_3)
    L10_3 = L0_3
    L9_3 = L0_3.close
    L9_3(L10_3)
    L9_3 = {}
    L10_3 = pairs
    L11_3 = L5_3
    L10_3, L11_3, L12_3 = L10_3(L11_3)
    for L13_3, L14_3 in L10_3, L11_3, L12_3 do
      L16_3 = L14_3
      L15_3 = L14_3.dump
      L15_3 = L15_3(L16_3)
      if L15_3 then
        L16_3 = L5_1.unit_type
        L16_3 = L16_3.hero
        L15_3.type = L16_3
        L16_3 = table
        L16_3 = L16_3.insert
        L17_3 = L9_3
        L18_3 = L15_3
        L16_3(L17_3, L18_3)
      end
    end
    L10_3 = L2_1.current_scene
    L11_3 = L10_3
    L10_3 = L10_3.unlock_buttons
    L10_3(L11_3)
    L10_3 = A0_2
    L11_3 = A0_2._stage_id
    L12_3 = L2_1.current_scene
    L13_3 = L12_3
    L12_3 = L12_3.do_play_battle
    L14_3 = L11_3
    L15_3 = L9_3
    L12_3 = L12_3(L13_3, L14_3, L15_3)
    if L12_3 then
      L12_3 = L2_1.current_scene
      
      function L13_3(A0_4)
        local L1_4
        L1_4 = false
        return L1_4
      end
      
      L12_3.allow_cancel_battle = L13_3
      
      function L13_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        L1_4 = application
        L1_4 = L1_4.stat
        L2_4 = L1_4
        L1_4 = L1_4.send_event
        L3_4 = "tutorial"
        L4_4 = {}
        L5_4 = L10_3._stat_name
        L4_4.k1 = "5"
        L4_4[1] = L5_4
        L1_4(L2_4, L3_4, L4_4)
        L1_4 = L9_1.instance
        L1_4 = L1_4.model
        L1_4 = L1_4.stages
        L2_4 = L11_3
        L1_4 = L1_4[L2_4]
        L2_4 = L1_4
        L1_4 = L1_4.is_completed
        L1_4 = L1_4(L2_4)
        if L1_4 then
          L1_4 = L10_3
          L2_4 = L1_4
          L1_4 = L1_4.complete
          L1_4(L2_4)
        else
          L1_4 = L10_3
          L2_4 = L1_4
          L1_4 = L1_4.start
          L1_4(L2_4)
        end
      end
      
      L12_3.check_after_complete = L13_3
      
      function L13_3(A0_4, A1_4, A2_4)
        local L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4, L11_4, L12_4, L13_4, L14_4, L15_4
        L3_4 = L6_1
        L4_4 = {}
        L5_4 = A0_4.battle
        L5_4 = L5_4.thread
        L4_4.thread = L5_4
        L3_4 = L3_4(L4_4)
        L4_4 = require
        L5_4 = "window.battle_lose_modal"
        L4_4 = L4_4(L5_4)
        L5_4 = require
        L6_4 = "window.battle_end_modal"
        L5_4 = L5_4(L6_4)
        L6_4 = A0_4.battle
        L6_4 = L6_4.model
        L7_4 = L6_4
        L6_4 = L6_4.is_win
        L6_4 = L6_4(L7_4)
        if L6_4 then
          L6_4 = L5_4
          L7_4 = "stage"
          L8_4 = A1_4
          L9_4 = A2_4
          L6_4 = L6_4(L7_4, L8_4, L9_4)
          L8_4 = L6_4
          L7_4 = L6_4.show
          L7_4(L8_4)
          L7_4 = L6_4.root
          L8_4 = L7_4
          L7_4 = L7_4.findWidget
          L9_4 = "next"
          L7_4 = L7_4(L8_4, L9_4)
          L7_4.enabled = false
          L7_4 = L6_4.root
          L8_4 = L7_4
          L7_4 = L7_4.setUserString
          L9_4 = "OnOutsidePressed"
          L10_4 = nil
          L7_4(L8_4, L9_4, L10_4)
          L8_4 = L3_4
          L7_4 = L3_4.hide_pointer
          L7_4(L8_4)
          L7_4 = L6_4.root
          L8_4 = L7_4
          L7_4 = L7_4.findWidget
          L9_4 = "next"
          L7_4 = L7_4(L8_4, L9_4)
          L7_4 = L7_4.absoluteRect
          L8_4 = L7_4.top
          L8_4 = L8_4 - 5
          L7_4.top = L8_4
          while true do
            L8_4 = L6_4.animation_thread
            if not L8_4 then
              break
            end
            L8_4 = coroutine
            L8_4 = L8_4.yield
            L8_4()
          end
          L8_4 = L6_4.root
          L9_4 = L8_4
          L8_4 = L8_4.findWidget
          L10_4 = "next"
          L8_4 = L8_4(L9_4, L10_4)
          L8_4.enabled = true
          L8_4 = L6_4.root
          L9_4 = L8_4
          L8_4 = L8_4.findWidget
          L10_4 = "loot_list"
          L8_4 = L8_4(L9_4, L10_4)
          L8_4 = L8_4.absoluteRect
          L9_4 = L6_4.root
          L10_4 = L9_4
          L9_4 = L9_4.findWidget
          L11_4 = "next"
          L9_4 = L9_4(L10_4, L11_4)
          L9_4 = L9_4.absoluteRect
          L10_4 = L8_4.left
          L11_4 = L8_4.width
          L11_4 = L11_4 / 2
          L10_4 = L10_4 + L11_4
          L11_4 = L8_4.height
          L11_4 = L11_4 / 2
          L10_4 = L10_4 - L11_4
          L8_4.left = L10_4
          L10_4 = L9_4.left
          L11_4 = L9_4.width
          L10_4 = L10_4 + L11_4
          L8_4.right = L10_4
          L10_4 = L9_4.top
          L11_4 = L9_4.height
          L10_4 = L10_4 + L11_4
          L8_4.bottom = L10_4
          L11_4 = L3_4
          L10_4 = L3_4.align_hole
          L12_4 = L8_4
          L10_4(L11_4, L12_4)
          L10_4 = L10_3._next
          L10_4 = L10_4._class_name
          if L10_4 == "heroes_usage" then
            L11_4 = L3_4
            L10_4 = L3_4.show_popup
            L12_4 = TRSTR
            L12_4 = L12_4["tutorial.open_campaign.got_items"]
            L13_4 = "top"
            L14_4 = L7_4
            L15_4 = 0
            L10_4(L11_4, L12_4, L13_4, L14_4, L15_4)
          end
          L11_4 = L3_4
          L10_4 = L3_4.show_pointer
          L12_4 = L9_4
          L10_4(L11_4, L12_4)
          L11_4 = L6_4
          L10_4 = L6_4.wait_close
          L10_4(L11_4)
          L11_4 = L6_4
          L10_4 = L6_4.get_drop_resources
          L10_4 = L10_4(L11_4)
          L11_4 = next
          L12_4 = L10_4
          L11_4 = L11_4(L12_4)
          if not L11_4 then
            L10_4 = nil
          end
          L12_4 = A0_4
          L11_4 = A0_4.pop
          L13_4 = {}
          L15_4 = L6_4
          L14_4 = L6_4.get_stars
          L14_4 = L14_4(L15_4)
          L13_4.stars = L14_4
          L15_4 = L6_4
          L14_4 = L6_4.get_drop_rewards
          L14_4 = L14_4(L15_4)
          L13_4.drop_rewards = L14_4
          L13_4.drop_resources = L10_4
          L14_4 = L11_3
          L13_4.stage_id = L14_4
          L13_4.show_current_stage = true
          L13_4.battle_type = "campaign"
          L11_4(L12_4, L13_4)
        else
          L6_4 = L4_4
          L7_4 = "stage"
          L8_4 = A1_4
          L6_4 = L6_4(L7_4, L8_4)
          L8_4 = L6_4
          L7_4 = L6_4.show
          L7_4(L8_4)
          L8_4 = L3_4
          L7_4 = L3_4.show
          L9_4 = L6_4.root
          L10_4 = "next"
          L7_4(L8_4, L9_4, L10_4)
          L8_4 = L6_4
          L7_4 = L6_4.wait_close
          L7_4(L8_4)
        end
        L7_4 = A0_4
        L6_4 = A0_4.check_after_complete
        L6_4(L7_4)
        L7_4 = L3_4
        L6_4 = L3_4.close
        L6_4(L7_4)
        L3_4 = nil
      end
      
      L12_3.show_final_window = L13_3
    end
  end
  
  L13_2(L14_2, L15_2)
end

L11_1.start = L13_1
return L11_1
