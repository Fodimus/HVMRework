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
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.hero"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.tutorial_sound_btn"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = "MainScene"
  L3_2 = "CampaignScene"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2._scene = L1_2
  A0_2.back_allow = true
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L10_1.check_start = L11_1

function L11_1(A0_2, A1_2)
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

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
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
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L1_2
    L0_3 = L0_3()
    L0_3.disable_manual_scroll = true
    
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
    
    L0_3.on_chapter_selected = L1_3
    
    function L1_3(A0_4, A1_4)
      local L2_4
      L2_4 = A1_4 == 1
      return L2_4
    end
    
    L0_3.check_chapter_unlock = L1_3
    
    function L1_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4, L5_4
      if not A1_4 or A1_4 == 1 then
        L2_4 = L7_1.instance
        L2_4 = L2_4.model
        L2_4 = L2_4.stages
        L2_4 = L2_4[1]
        L3_4 = setmetatable
        L4_4 = {}
        L4_4.stars = 0
        L5_4 = {}
        L5_4.__index = L2_4
        return L3_4(L4_4, L5_4)
      else
        L2_4 = L7_1.instance
        L2_4 = L2_4.model
        L2_4 = L2_4.stages
        L3_4 = A1_4 or L3_4
        if not A1_4 then
          L3_4 = 1
        end
        L2_4 = L2_4[L3_4]
        return L2_4
      end
    end
    
    L2_3 = require
    L3_3 = "ui.scene_manager"
    L2_3 = L2_3(L3_3)
    L3_3 = L2_3
    L2_3 = L2_3.present
    L4_3 = "CampaignScene"
    L5_3 = {}
    L5_3.map = L0_3
    L2_3(L3_3, L4_3, L5_3)
    
    function L2_3(A0_4, A1_4)
      local L2_4
      L2_4 = L2_1.current_scene
      L2_4 = L2_4.select_stage_gui
      L5_2 = L2_4
      L2_4 = L1_3
      L5_2.get_stage_info = L2_4
      
      function L2_4(A0_5, A1_5)
        local L2_5
        L2_5 = A1_5 == 1
        return L2_5
      end
      
      L5_2.is_stage_unlocked = L2_4
      
      function L2_4(A0_5, A1_5)
        local L2_5, L3_5
        L2_5 = A1_5.id
        if L2_5 == 1 then
          L2_5 = L2_2
          L3_5 = {}
          L3_5.stage_id = 1
          L2_5 = L2_5(L3_5)
          L6_2 = L2_5
          L2_5 = L1_3
          L6_2.get_stage_info = L2_5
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
    
    L0_3.show_stage_select_popup = L2_3
    L4_2 = L0_3
  end
  
  open_campaign_window = L7_2
  L7_2 = "select_stage_gui"
  L8_2 = L2_1.current_scene
  L8_2 = L8_2.name
  L8_2 = L8_2 ~= "CampaignScene"
  L9_2 = nil
  if L8_2 then
    L10_2 = L2_1.current_scene
    L10_2 = L10_2.map
    L11_2 = L10_2
    L10_2 = L10_2.scroll_and_lock
    L12_2 = "citadel"
    L10_2 = L10_2(L11_2, L12_2)
    L9_2 = L10_2
    L10_2 = open_campaign_window
    L9_2.on_click = L10_2
  end
  L10_2 = L2_1.current_scene
  L11_2 = L10_2
  L10_2 = L10_2.lock_buttons
  L12_2 = L7_2 or L12_2
  if L8_2 or not L7_2 then
    L12_2 = nil
  end
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.thread
  L11_2 = L10_2
  L10_2 = L10_2.AddThread
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3
    L0_3 = L8_2
    if L0_3 then
      L0_3 = L9_2
      L1_3 = L0_3
      L0_3 = L0_3.get_screen_rect
      L0_3 = L0_3(L1_3)
      L1_3 = L7_1.instance
      L1_3 = L1_3.advisor
      L2_3 = L1_3
      L1_3 = L1_3.make_rect_advice
      L3_3 = L0_3
      L1_3(L2_3, L3_3)
      L1_3 = L7_1.instance
      L1_3 = L1_3.advisor
      L2_3 = L1_3
      L1_3 = L1_3.show_popup
      L3_3 = TRSTR
      L3_3 = L3_3["tutorial.open_campaign.open_citadel"]
      L4_3 = "left"
      L5_3 = {}
      L6_3 = L0_3.x
      L7_3 = L0_3.width
      L7_3 = L7_3 * 0.2
      L6_3 = L6_3 + L7_3
      L5_3.left = L6_3
      L6_3 = L0_3.y
      L7_3 = L0_3.height
      L7_3 = L7_3 * 0.5
      L6_3 = L6_3 + L7_3
      L5_3.top = L6_3
      L5_3.width = 1
      L5_3.height = 1
      L1_3(L2_3, L3_3, L4_3, L5_3)
      L1_3 = application
      L1_3 = L1_3.stat
      L2_3 = L1_3
      L1_3 = L1_3.send_event
      L3_3 = "tutorial"
      L4_3 = {}
      L5_3 = "campaign"
      L4_3.k1 = "start"
      L4_3[1] = L5_3
      L1_3(L2_3, L3_3, L4_3)
      while true do
        L1_3 = L4_2
        if L1_3 then
          break
        end
        L1_3 = coroutine
        L1_3 = L1_3.yield
        L1_3()
      end
      L1_3 = application
      L1_3 = L1_3.stat
      L2_3 = L1_3
      L1_3 = L1_3.send_event
      L3_3 = "tutorial"
      L4_3 = {}
      L5_3 = "campaign"
      L4_3.k1 = "1"
      L4_3[1] = L5_3
      L1_3(L2_3, L3_3, L4_3)
      L1_3 = L7_1.instance
      L1_3 = L1_3.advisor
      L2_3 = L1_3
      L1_3 = L1_3.cleanup
      L1_3(L2_3)
      L1_3 = L2_1.current_scene
      L2_3 = L1_3
      L1_3 = L1_3.lock_buttons
      L3_3 = L7_2
      L1_3(L2_3, L3_3)
      A0_2.back_allow = false
    end
    L0_3 = L2_1.current_scene
    L0_3 = L0_3.map
    L1_3 = L0_3
    L0_3 = L0_3.find_building
    L2_3 = 1
    L0_3 = L0_3(L1_3, L2_3)
    L0_3._is_unlocked = false
    L2_3 = L0_3
    L1_3 = L0_3.update_visual_state
    L1_3(L2_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.move_to_building
    L3_3 = 3
    L1_3(L2_3, L3_3)
    L1_3 = L0_1.pause
    L2_3 = 0.5
    L1_3(L2_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.scroll_to_building
    L3_3 = 1
    L1_3(L2_3, L3_3)
    L1_3 = L2_1.current_scene
    L2_3 = L1_3
    L1_3 = L1_3.animate_open_chapter
    L3_3 = 1
    L4_3 = false
    L5_3 = true
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait
    L2_3(L3_3)
    L2_3 = L4_2
    L3_3 = L2_3
    L2_3 = L2_3.get_building_rect
    L4_3 = 1
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = L7_1.instance
    L3_3 = L3_3.advisor
    L4_3 = L3_3
    L3_3 = L3_3.make_rect_advice
    L5_3 = L4_2
    L6_3 = 1
    L7_3 = true
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = L7_1.instance
    L3_3 = L3_3.advisor
    L4_3 = L3_3
    L3_3 = L3_3.show_popup
    L5_3 = TRSTR
    L5_3 = L5_3["tutorial.open_campaign.select_region"]
    L6_3 = "right"
    L7_3 = {}
    L8_3 = L2_3.x
    L9_3 = L2_3.width
    L9_3 = L9_3 * 0.75
    L8_3 = L8_3 + L9_3
    L7_3.left = L8_3
    L8_3 = L2_3.y
    L9_3 = L2_3.height
    L9_3 = L9_3 * 0.5
    L8_3 = L8_3 + L9_3
    L7_3.top = L8_3
    L7_3.width = 1
    L7_3.height = 1
    L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = L2_1.current_scene
    L3_3 = L3_3.map
    L3_3.disable_manual_scroll = true
    while true do
      L3_3 = L5_2
      if L3_3 then
        break
      end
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
    L7_3 = "campaign"
    L6_3.k1 = "2"
    L6_3[1] = L7_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = L7_1.instance
    L3_3 = L3_3.advisor
    L4_3 = L3_3
    L3_3 = L3_3.hide
    L3_3(L4_3)
    L3_3 = L2_1.current_scene
    L3_3 = L3_3.map
    L4_3 = L3_3
    L3_3 = L3_3.set_selected
    L5_3 = 1
    L3_3(L4_3, L5_3)
    L3_3 = L5_2
    L4_3 = L3_3
    L3_3 = L3_3.show_stage
    L5_3 = 1
    L3_3(L4_3, L5_3)
    L3_3 = L5_2
    L4_3 = L3_3
    L3_3 = L3_3.allow_manual_scroll
    L5_3 = false
    L3_3(L4_3, L5_3)
    L3_3 = L5_2
    L4_3 = L3_3
    L3_3 = L3_3.allow_controls
    L5_3 = false
    L3_3(L4_3, L5_3)
    L3_3 = L5_2
    L4_3 = L3_3
    L3_3 = L3_3.get_stage_layout
    L5_3 = 1
    L3_3 = L3_3(L4_3, L5_3)
    while not L3_3 do
      L4_3 = coroutine
      L4_3 = L4_3.yield
      L4_3()
      L4_3 = L5_2
      L5_3 = L4_3
      L4_3 = L4_3.get_stage_layout
      L6_3 = 1
      L4_3 = L4_3(L5_3, L6_3)
      L3_3 = L4_3
    end
    L4_3 = L0_1.pause
    L5_3 = 0.25
    L4_3(L5_3)
    L4_3 = L7_1.instance
    L4_3 = L4_3.advisor
    L5_3 = L4_3
    L4_3 = L4_3.show
    L6_3 = L3_3
    L4_3(L5_3, L6_3)
    L4_3 = L3_3.absoluteRect
    L5_3 = L4_3.bottom
    L5_3 = L5_3 - 5
    L4_3.bottom = L5_3
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.show_popup
    L7_3 = TRSTR
    L7_3 = L7_3["tutorial.open_campaign.select_stage"]
    L8_3 = "bottom"
    L9_3 = L4_3
    L5_3(L6_3, L7_3, L8_3, L9_3)
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.show_pointer
    L8_3 = L3_3
    L7_3 = L3_3.findWidget
    L9_3 = "next"
    L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L7_3(L8_3, L9_3)
    L5_3(L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
    while true do
      L5_3 = L6_2
      if L5_3 then
        break
      end
      L5_3 = coroutine
      L5_3 = L5_3.yield
      L5_3()
    end
    L5_3 = application
    L5_3 = L5_3.stat
    L6_3 = L5_3
    L5_3 = L5_3.send_event
    L7_3 = "tutorial"
    L8_3 = {}
    L9_3 = "campaign"
    L8_3.k1 = "3"
    L8_3[1] = L9_3
    L5_3(L6_3, L7_3, L8_3)
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.hide
    L5_3(L6_3)
    L5_3 = L6_2
    L6_3 = L5_3
    L5_3 = L5_3.show
    L5_3(L6_3)
    L5_3 = L6_2.root
    L6_3 = L5_3
    L5_3 = L5_3.findWindowButtonWidget
    L7_3 = "close"
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.enabled = false
    L5_3 = L5_2
    L6_3 = L5_3
    L5_3 = L5_3.close
    L5_3(L6_3)
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.align_hole
    L7_3 = L6_2.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "next"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3 = L7_3.absoluteRect
    L5_3(L6_3, L7_3)
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.scale_hole
    L7_3 = 1.5
    L5_3(L6_3, L7_3)
    L5_3 = L6_2
    L6_3 = L5_3
    L5_3 = L5_3.wait_close
    L5_3(L6_3)
    L5_3 = L7_1.instance
    L5_3 = L5_3.advisor
    L6_3 = L5_3
    L5_3 = L5_3.hide
    L5_3(L6_3)
    L5_3 = application
    L5_3 = L5_3.stat
    L6_3 = L5_3
    L5_3 = L5_3.send_event
    L7_3 = "tutorial"
    L8_3 = {}
    L9_3 = "campaign"
    L8_3.k1 = "4"
    L8_3[1] = L9_3
    L5_3(L6_3, L7_3, L8_3)
    L5_3 = L3_2
    L6_3 = "campaign"
    L7_3 = {}
    L7_3.stage_id = 1
    L5_3 = L5_3(L6_3, L7_3)
    L5_3.hire_disabled = true
    L6_3 = require
    L7_3 = "client.tutorial"
    L6_3 = L6_3(L7_3)
    L6_3 = L6_3.get_fake_heroes
    L6_3 = L6_3()
    
    function L7_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = L8_1
      L3_4 = A1_4
      L2_4 = L2_4(L3_4)
      L2_4 = L2_4.gs
      return L2_4
    end
    
    L5_3.get_hero_gs = L7_3
    
    function L7_3(A0_4)
      local L1_4
      L1_4 = L6_3
      return L1_4
    end
    
    L5_3.get_campaign_heroes = L7_3
    
    function L7_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = assert
      L3_4 = L6_3[A1_4]
      return L2_4(L3_4)
    end
    
    L5_3.get_hero_model = L7_3
    
    function L7_3(A0_4)
      local L1_4
      L1_4 = {}
      A0_4.chosen_heroes = L1_4
    end
    
    L5_3.load_saved_heroes = L7_3
    L8_3 = L5_3
    L7_3 = L5_3.show
    L7_3(L8_3)
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWindowButtonWidget
    L9_3 = "close"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = false
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWindowButtonWidget
    L9_3 = "back"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.enabled = false
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "hero_choose_heroes"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.manualScroll = false
    L7_3 = ipairs
    L8_3 = L5_3.chosen_heroes_items
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L12_3 = L11_3.layout
      L12_3.needMouse = false
    end
    L7_3 = pairs
    L8_3 = L5_3.tab_bar
    L8_3 = L8_3._tabs
    L7_3, L8_3, L9_3 = L7_3(L8_3)
    for L10_3, L11_3 in L7_3, L8_3, L9_3 do
      L12_3 = L11_3.button
      L12_3.needMouse = false
    end
    L7_3 = L5_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "next"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = false
    L7_3 = L0_1.pause
    L8_3 = 0.25
    L7_3(L8_3)
    L7_3 = nil
    L8_3 = 5
    L9_3 = pairs
    L10_3 = L6_3
    L9_3, L10_3, L11_3 = L9_3(L10_3)
    for L12_3, L13_3 in L9_3, L10_3, L11_3 do
      if L7_3 then
        L7_3.enabled = false
      end
      L15_3 = L5_3
      L14_3 = L5_3.get_hero_widget
      L16_3 = L13_3.id
      L14_3 = L14_3(L15_3, L16_3)
      while not L14_3 do
        L15_3 = coroutine
        L15_3 = L15_3.yield
        L15_3()
        L16_3 = L5_3
        L15_3 = L5_3.get_hero_widget
        L17_3 = L13_3.id
        L15_3 = L15_3(L16_3, L17_3)
        L14_3 = L15_3
      end
      L7_3 = L14_3
      L15_3 = L7_1.instance
      L15_3 = L15_3.advisor
      L16_3 = L15_3
      L15_3 = L15_3.show
      L17_3 = L14_3
      L15_3(L16_3, L17_3)
      L15_3 = L7_1.instance
      L15_3 = L15_3.advisor
      L16_3 = L15_3
      L15_3 = L15_3.scale_hole
      L17_3 = 1.5
      L15_3(L16_3, L17_3)
      L15_3 = L7_1.instance
      L15_3 = L15_3.advisor
      L16_3 = L15_3
      L15_3 = L15_3.show_popup
      L17_3 = TRSTR
      L17_3 = L17_3["tutorial.open_campaign.choose_heroes"]
      L18_3 = "right"
      L19_3 = L14_3.absoluteRect
      L15_3(L16_3, L17_3, L18_3, L19_3)
      while true do
        L15_3 = L0_1.ifind
        L16_3 = L5_3.chosen_heroes
        
        function L17_3(A0_4)
          local L1_4, L2_4
          L1_4 = A0_4.id
          L2_4 = L13_3.id
          L1_4 = L1_4 == L2_4
          return L1_4
        end
        
        L15_3 = L15_3(L16_3, L17_3)
        if L15_3 then
          break
        end
        L15_3 = coroutine
        L15_3 = L15_3.yield
        L15_3()
      end
      L15_3 = application
      L15_3 = L15_3.stat
      L16_3 = L15_3
      L15_3 = L15_3.send_event
      L17_3 = "tutorial"
      L18_3 = {}
      L19_3 = "campaign"
      L20_3 = tostring
      L21_3 = L8_3
      L20_3 = L20_3(L21_3)
      L18_3.k1 = L20_3
      L18_3[1] = L19_3
      L15_3(L16_3, L17_3, L18_3)
      L8_3 = L8_3 + 1
      L15_3 = L7_1.instance
      L15_3 = L15_3.advisor
      L16_3 = L15_3
      L15_3 = L15_3.hide
      L15_3(L16_3)
    end
    L7_3.enabled = false
    L9_3 = L5_3.root
    L10_3 = L9_3
    L9_3 = L9_3.findWidget
    L11_3 = "next"
    L9_3 = L9_3(L10_3, L11_3)
    L9_3.needMouse = true
    L9_3 = L5_1.get_view
    L10_3 = L5_3.root
    L11_3 = "next"
    L9_3 = L9_3(L10_3, L11_3)
    L10_3 = L9_3.absoluteRect
    L11_3 = L7_1.instance
    L11_3 = L11_3.advisor
    L12_3 = L11_3
    L11_3 = L11_3.make_rect_advice
    L13_3 = L11_1
    L14_3 = L10_3
    L15_3 = 2.5
    L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3 = L13_3(L14_3, L15_3)
    L11_3(L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3, L19_3, L20_3, L21_3)
    L11_3 = L7_1.instance
    L11_3 = L11_3.advisor
    L12_3 = L11_3
    L11_3 = L11_3.show_popup
    L13_3 = TRSTR
    L13_3 = L13_3["tutorial.open_campaign.tap_to_continue"]
    L14_3 = "top"
    L11_3(L12_3, L13_3, L14_3)
    L12_3 = L5_3
    L11_3 = L5_3.wait_close
    L11_3(L12_3)
    L11_3 = application
    L11_3 = L11_3.stat
    L12_3 = L11_3
    L11_3 = L11_3.send_event
    L13_3 = "tutorial"
    L14_3 = {}
    L15_3 = "campaign"
    L14_3.k1 = "8"
    L14_3[1] = L15_3
    L11_3(L12_3, L13_3, L14_3)
    L11_3 = L7_1.instance
    L11_3 = L11_3.advisor
    L12_3 = L11_3
    L11_3 = L11_3.hide
    L11_3(L12_3)
    L11_3 = L7_1.instance
    L11_3 = L11_3.advisor
    L12_3 = L11_3
    L11_3 = L11_3.close
    L11_3(L12_3)
    L11_3 = L2_1.current_scene
    L12_3 = L11_3
    L11_3 = L11_3.unlock_buttons
    L11_3(L12_3)
    L11_3 = A0_2
    L12_3 = L11_3
    L11_3 = L11_3.do_battle_scene
    L13_3 = L6_3
    L11_3(L12_3, L13_3)
    L11_3 = A0_2
    L12_3 = L11_3
    L11_3 = L11_3.complete
    L11_3(L12_3)
  end
  
  L10_2(L11_2, L12_2)
end

L10_1.start = L12_1
L12_1 = require
L13_1 = "model.random"
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2
  L2_2 = {}
  L2_2.stage = A0_2
  L2_2.battle_layout = "ui/battle/stage_screen_updated.layout"
  L3_2 = L6_1.initial_world_heroes
  L3_2 = L3_2.by_no
  L3_2 = L3_2[1]
  L3_2 = L3_2.id
  L4_2 = require
  L5_2 = "model.battle.stage_battle"
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.create_stage_battle
  L5_2 = {}
  L5_2.id = 1
  L6_2 = L6_1.stages
  L6_2 = L6_2.by_id
  L6_2 = L6_2[1]
  L5_2.def = L6_2
  L5_2.stars = 0
  L6_2 = L12_1
  L7_2 = 100500
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2)
  A0_2.battle_model = L4_2
  L4_2 = L3_1
  L5_2 = A0_2.battle_model
  L4_2 = L4_2(L5_2)
  A0_2.battle = L4_2
  L4_2 = A0_2.battle
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = pairs
    L3_3 = A0_3.units
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    for L5_3, L6_3 in L2_3, L3_3, L4_3 do
      L8_3 = L6_3
      L7_3 = L6_3.update
      L9_3 = A1_3
      L7_3(L8_3, L9_3)
      L7_3 = L6_3.model
      L7_3 = L7_3.forwarded
      if L7_3 then
        L7_3 = L6_3.root
        L7_3.Order = 1000
      end
    end
  end
  
  L4_2.process_units = L5_2
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.set_monsters_money
  L6_2 = 100
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = pairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.dump
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L4_1.unit_type
      L11_2 = L11_2.hero
      L10_2.type = L11_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = A0_2.battle_model
  L6_2 = L5_2
  L5_2 = L5_2.init_left_camp
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = ipairs
  L6_2 = A0_2.battle_model
  L6_2 = L6_2.alive_camps
  L7_2 = L4_1.camp
  L7_2 = L7_2.left
  L6_2 = L6_2[L7_2]
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L9_2.btn_idx = L8_2
  end
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.stage
    L1_3 = L1_3.battle
    return L1_3
  end
  
  L2_2.create_battle = L5_2
  L5_2 = nil
  
  function L6_2(A0_3, A1_3)
    L5_2 = A1_3
  end
  
  L2_2.on_show_next_wave_btn = L6_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = nil
    L5_2 = L1_3
  end
  
  L2_2.on_hide_next_wave_btn = L6_2
  L6_2 = require
  L7_2 = "scenes.stage_battle_scene"
  L6_2 = L6_2(L7_2)
  L7_2 = L7_1.instance
  L7_2 = L7_2.advisor
  L8_2 = L7_2
  L7_2 = L7_2.hide
  L7_2(L8_2)
  L7_2 = 1
  
  function L8_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.stage
    L1_3 = L1_3.battle_model
    L1_3.tutorial_complete = true
    L1_3 = A0_3.stage
    L1_3 = L1_3.scene
    L2_3 = L1_3
    L1_3 = L1_3.hide_popup
    L1_3(L2_3)
  end
  
  L2_2.on_complete = L8_2
  L8_2 = 0
  L9_2 = 0
  L10_2 = {}
  L11_2 = {}
  L12_2 = 100
  
  function L13_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L3_3 = A1_3
    L2_3 = A1_3.emmit_cast_manual_skill
    L4_3 = A0_3.stage
    L4_3 = L4_3.battle
    L5_3 = L4_3
    L4_3 = L4_3.get_target_position
    L4_3, L5_3 = L4_3(L5_3)
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = A0_3.stage
    L2_3 = L2_3.scene
    L3_3 = L2_3
    L2_3 = L2_3.hide_popup
    L2_3(L3_3)
    L2_3 = A0_3.stage
    L2_3 = L2_3.battle_model
    L2_3 = L2_3.tick
    L2_3 = L2_3 + 40
    L8_2 = L2_3
    L2_3 = A0_3.stage
    L2_3 = L2_3.battle_model
    L2_3 = L2_3.tick
    L3_3 = L12_2
    L2_3 = L2_3 + L3_3
    L9_2 = L2_3
    L2_3 = A0_3.force_use_ult
    if L2_3 then
      L2_3 = A0_3.stage
      L2_3 = L2_3.scene
      L3_3 = L2_3
      L2_3 = L2_3.resume_battle
      L2_3(L3_3)
      L2_3 = L7_1.instance
      L2_3 = L2_3.advisor
      L3_3 = L2_3
      L2_3 = L2_3.hide
      L2_3(L3_3)
    end
    L10_2[A1_3] = true
    A0_3.force_use_ult = false
  end
  
  L2_2.on_hero_click = L13_2
  L13_2 = false
  
  function L14_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_3.stage
    L2_3 = L2_3.battle_model
    L2_3 = L2_3.tick
    if L2_3 == 3 then
      L2_3 = 40
      L8_2 = L2_3
      L2_3 = 40
      L9_2 = L2_3
    end
    L2_3 = A1_3.can_cast_manual
    if L2_3 then
      L2_3 = A0_3.stage
      L2_3 = L2_3.battle_model
      L2_3 = L2_3.running
      if L2_3 then
        L2_3 = A0_3.stage
        L2_3 = L2_3.battle_model
        L2_3 = L2_3.delegate
        L2_3 = L2_3.active
      end
    end
    if L2_3 then
      L3_3 = L8_2
      L4_3 = A0_3.stage
      L4_3 = L4_3.battle_model
      L4_3 = L4_3.tick
      if L3_3 < L4_3 then
        L3_3 = L13_2
        if L3_3 then
          L3_3 = A0_3.force_use_ult
          if not L3_3 then
            A0_3.force_use_ult = true
            L3_3 = A0_3.stage
            L3_3 = L3_3.scene
            L4_3 = L3_3
            L3_3 = L3_3.show_popup_bottom
            L5_3 = TRSTR
            L5_3 = L5_3["tutorial.touch_to_use_skill"]
            L6_3 = A1_3
            L3_3(L4_3, L5_3, L6_3)
            L3_3 = A0_3.stage
            L3_3 = L3_3.battle_model
            L3_3 = L3_3.tick
            L8_2 = L3_3
            L3_3 = A0_3.stage
            L3_3 = L3_3.scene
            L4_3 = L3_3
            L3_3 = L3_3.pause_battle
            L3_3(L4_3)
            L3_3 = assert
            L4_3 = A0_3.stage
            L4_3 = L4_3.scene
            L5_3 = L4_3
            L4_3 = L4_3.find_hero_button
            L6_3 = A1_3
            L4_3 = L4_3(L5_3, L6_3)
            L5_3 = "not found button "
            L3_3 = L3_3(L4_3, L5_3)
            L3_3 = L3_3._layout
            L4_3 = L7_1.instance
            L4_3 = L4_3.advisor
            L5_3 = L4_3
            L4_3 = L4_3.show_pointer
            L6_3 = L3_3
            L4_3(L5_3, L6_3)
          end
        end
      end
    end
    L3_3 = A1_3.def
    L3_3 = L3_3.id
    L11_2[L3_3] = L2_3
    L3_3 = L13_2
    if not L3_3 then
      L3_3 = A1_3.hp
      L4_3 = A1_3.attribs
      L4_3 = L4_3.HP
      L4_3 = L4_3 * 0.3
      L3_3 = L3_3 < L4_3
      L13_2 = L3_3
    end
    return L2_3
  end
  
  L2_2.check_can_cast_manual = L14_2
  
  function L14_2(A0_3)
    local L1_3
    while true do
      L1_3 = A0_2.battle_model
      L1_3 = L1_3.tick
      if not (A0_3 > L1_3) then
        break
      end
      L1_3 = coroutine
      L1_3 = L1_3.yield
      L1_3()
    end
  end
  
  L15_2 = nil
  L16_2 = application
  L16_2 = L16_2.need_snd_button
  if L16_2 then
    L16_2 = L9_1
    L17_2 = {}
    L17_2.left = 407
    L17_2.top = 2
    L17_2.visible = false
    L17_2.width = 30
    L17_2.height = 28
    L16_2 = L16_2(L17_2)
    L15_2 = L16_2
    L17_2 = L15_2
    L16_2 = L15_2.get_widget
    L16_2 = L16_2(L17_2)
    L2_2.sound_button = L16_2
  end
  L16_2 = L2_1
  L17_2 = L16_2
  L16_2 = L16_2.present
  L18_2 = "TutorialBattleScene"
  L19_2 = L2_2
  L16_2 = L16_2(L17_2, L18_2, L19_2)
  A0_2.scene = L16_2
  
  function L16_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = false
    L1_3 = pairs
    L2_3 = L11_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      if not L0_3 then
        L0_3 = L5_3
      end
    end
    if not L0_3 then
      L1_3 = A0_2.battle_model
      L1_3 = L1_3.tick
      L2_3 = L12_2
      L1_3 = L1_3 + L2_3
      L9_2 = L1_3
    end
  end
  
  L17_2 = L6_1.battles
  L17_2 = L17_2.by_id
  L17_2 = L17_2[1]
  L18_2 = L17_2.waves
  L18_2 = #L18_2
  if 1 < L18_2 then
    while not L5_2 do
      L18_2 = A0_2.battle_model
      L18_2 = L18_2.tutorial_complete
      if L18_2 then
        break
      end
      L18_2 = L16_2
      L18_2()
      L18_2 = coroutine
      L18_2 = L18_2.yield
      L18_2()
    end
    L18_2 = application
    L18_2 = L18_2.stat
    L19_2 = L18_2
    L18_2 = L18_2.send_event
    L20_2 = "tutorial"
    L21_2 = {}
    L22_2 = "campaign"
    L21_2.k1 = "5_1"
    L23_2 = A0_2.battle_model
    L24_2 = L23_2
    L23_2 = L23_2.get_player_alive_count
    L23_2 = L23_2(L24_2)
    L21_2.count = L23_2
    L21_2[1] = L22_2
    L18_2(L19_2, L20_2, L21_2)
  end
  L18_2 = L17_2.waves
  L18_2 = #L18_2
  if 2 < L18_2 then
    while not L5_2 do
      L18_2 = A0_2.battle_model
      L18_2 = L18_2.tutorial_complete
      if L18_2 then
        break
      end
      L18_2 = L16_2
      L18_2()
      L18_2 = coroutine
      L18_2 = L18_2.yield
      L18_2()
    end
    L18_2 = application
    L18_2 = L18_2.stat
    L19_2 = L18_2
    L18_2 = L18_2.send_event
    L20_2 = "tutorial"
    L21_2 = {}
    L22_2 = "campaign"
    L21_2.k1 = "5_2"
    L23_2 = A0_2.battle_model
    L24_2 = L23_2
    L23_2 = L23_2.get_player_alive_count
    L23_2 = L23_2(L24_2)
    L21_2.count = L23_2
    L21_2[1] = L22_2
    L18_2(L19_2, L20_2, L21_2)
  end
  while true do
    L18_2 = A0_2.battle
    L18_2 = L18_2.stage_current
    L19_2 = L17_2.waves
    L19_2 = #L19_2
    if L18_2 == L19_2 then
      break
    end
    L18_2 = L16_2
    L18_2()
    L18_2 = coroutine
    L18_2 = L18_2.yield
    L18_2()
  end
  L18_2 = {}
  L19_2 = A0_2.battle_model
  L20_2 = L19_2
  L19_2 = L19_2.foreach_alive_unit
  L21_2 = L4_1.camp
  L21_2 = L21_2.left
  L19_2, L20_2, L21_2 = L19_2(L20_2, L21_2)
  for L22_2 in L19_2, L20_2, L21_2 do
    L23_2 = L22_2.def
    L23_2 = L23_2.id
    L18_2[L23_2] = L22_2
  end
  L19_2 = 19
  L20_2 = {}
  L21_2 = A0_2.battle_model
  L22_2 = L21_2
  L21_2 = L21_2.foreach_alive_unit
  L23_2 = L4_1.camp
  L23_2 = L23_2.right
  L21_2, L22_2, L23_2 = L21_2(L22_2, L23_2)
  for L24_2 in L21_2, L22_2, L23_2 do
    L25_2 = L24_2.def
    L25_2 = L25_2.id
    L20_2[L25_2] = L24_2
  end
  L21_2 = A0_2.battle
  L22_2 = L21_2
  L21_2 = L21_2.block_attack
  L21_2(L22_2)
  L21_2 = L14_2
  L22_2 = 25
  L21_2(L22_2)
  L21_2 = true
  while L21_2 do
    L22_2 = coroutine
    L22_2 = L22_2.yield
    L22_2()
    L21_2 = false
    L22_2 = pairs
    L23_2 = A0_2.battle_model
    L23_2 = L23_2.units_list
    L22_2, L23_2, L24_2 = L22_2(L23_2)
    for L25_2, L26_2 in L22_2, L23_2, L24_2 do
      L27_2 = L26_2.walk_velocity
      L27_2 = L27_2[1]
      if L27_2 ~= 0 then
        L21_2 = true
        break
      end
      L27_2 = L26_2.ai_target
      if L27_2 then
        L27_2 = L26_2.ai_target
        L27_2 = L27_2.action_name
        if L27_2 ~= "Idle" then
          L21_2 = true
          break
        end
      end
    end
  end
  L22_2 = L20_2[L19_2]
  if L22_2 then
    L22_2 = L20_2[L19_2]
    L22_2.height = 365
    L23_2 = A0_2
    L22_2 = A0_2.show_battle_dialog
    L24_2 = L20_2
    L25_2 = L19_2
    L26_2 = L18_2
    L27_2 = L3_2
    L22_2(L23_2, L24_2, L25_2, L26_2, L27_2)
    L22_2 = A0_2.battle
    L23_2 = L22_2
    L22_2 = L22_2.unblock_attack
    L22_2(L23_2)
    while true do
      L22_2 = A0_2.battle_model
      L22_2 = L22_2.tutorial_complete
      if L22_2 then
        break
      end
      L22_2 = L16_2
      L22_2()
      L22_2 = coroutine
      L22_2 = L22_2.yield
      L22_2()
    end
    L22_2 = A0_2.scene
    L23_2 = L22_2
    L22_2 = L22_2.hide_popup
    L22_2(L23_2)
  else
    L22_2 = A0_2.battle
    L23_2 = L22_2
    L22_2 = L22_2.unblock_attack
    L22_2(L23_2)
  end
  L22_2 = {}
  L23_2 = L6_2.fill_heroes
  L24_2 = A0_2.scene
  L25_2 = L22_2
  L23_2(L24_2, L25_2)
  L23_2 = {}
  L22_2.loot = L23_2
  L23_2 = ipairs
  L24_2 = A0_2.battle
  L24_2 = L24_2.model
  L24_2 = L24_2.waves_monsters_loot
  L23_2, L24_2, L25_2 = L23_2(L24_2)
  for L26_2, L27_2 in L23_2, L24_2, L25_2 do
    L28_2 = ipairs
    L29_2 = L27_2
    L28_2, L29_2, L30_2 = L28_2(L29_2)
    for L31_2, L32_2 in L28_2, L29_2, L30_2 do
      L33_2 = ipairs
      L34_2 = L32_2
      L33_2, L34_2, L35_2 = L33_2(L34_2)
      for L36_2, L37_2 in L33_2, L34_2, L35_2 do
        L37_2.notification = false
        L38_2 = table
        L38_2 = L38_2.insert
        L39_2 = L22_2.loot
        L40_2 = L37_2
        L38_2(L39_2, L40_2)
      end
    end
  end
  L23_2 = A0_2.battle
  L23_2 = L23_2.gold
  L22_2.add_gold = L23_2
  L22_2.add_hero_exp = 1
  L23_2 = require
  L24_2 = "window.battle_lose_modal"
  L23_2 = L23_2(L24_2)
  L24_2 = require
  L25_2 = "window.battle_end_modal"
  L24_2 = L24_2(L25_2)
  L22_2.log = nil
  L25_2 = L7_1.instance
  L25_2 = L25_2.advisor
  L26_2 = L25_2
  L25_2 = L25_2.hide
  L25_2(L26_2)
  if L15_2 then
    L26_2 = L15_2
    L25_2 = L15_2.close
    L25_2(L26_2)
  end
  L25_2 = A0_2.battle
  L25_2 = L25_2.model
  L26_2 = L25_2
  L25_2 = L25_2.is_win
  L25_2 = L25_2(L26_2)
  if L25_2 then
    L25_2 = L24_2
    L26_2 = "stage"
    L27_2 = L22_2
    L25_2 = L25_2(L26_2, L27_2)
    L27_2 = L25_2
    L26_2 = L25_2.show
    L26_2(L27_2)
    L26_2 = L25_2.root
    L27_2 = L26_2
    L26_2 = L26_2.findWidget
    L28_2 = "loot_list"
    L26_2 = L26_2(L27_2, L28_2)
    while not L26_2 do
      L27_2 = coroutine
      L27_2 = L27_2.yield
      L27_2()
      L27_2 = L25_2.root
      L28_2 = L27_2
      L27_2 = L27_2.findWidget
      L29_2 = "loot_list"
      L27_2 = L27_2(L28_2, L29_2)
      L26_2 = L27_2
    end
    L27_2 = L25_2.root
    L28_2 = L27_2
    L27_2 = L27_2.findWidget
    L29_2 = "next"
    L27_2 = L27_2(L28_2, L29_2)
    L27_2.enabled = false
    L27_2 = L25_2.root
    L28_2 = L27_2
    L27_2 = L27_2.setUserString
    L29_2 = "OnOutsidePressed"
    L30_2 = nil
    L27_2(L28_2, L29_2, L30_2)
    L27_2 = L7_1.instance
    L27_2 = L27_2.advisor
    L28_2 = L27_2
    L27_2 = L27_2.hide_pointer
    L27_2(L28_2)
    L27_2 = L25_2.root
    L28_2 = L27_2
    L27_2 = L27_2.findWidget
    L29_2 = "next"
    L27_2 = L27_2(L28_2, L29_2)
    L27_2 = L27_2.absoluteRect
    L28_2 = L27_2.top
    L28_2 = L28_2 - 5
    L27_2.top = L28_2
    while true do
      L28_2 = L25_2.animation_thread
      if not L28_2 then
        break
      end
      L28_2 = coroutine
      L28_2 = L28_2.yield
      L28_2()
    end
    L28_2 = L25_2.root
    L29_2 = L28_2
    L28_2 = L28_2.findWidget
    L30_2 = "next"
    L28_2 = L28_2(L29_2, L30_2)
    L28_2.enabled = true
    L28_2 = L7_1.instance
    L28_2 = L28_2.advisor
    L29_2 = L28_2
    L28_2 = L28_2.align_hole_widget
    L30_2 = L25_2.root
    L31_2 = L30_2
    L30_2 = L30_2.findWidget
    L32_2 = "next"
    L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2 = L30_2(L31_2, L32_2)
    L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2)
    L28_2 = A0_2._next
    if L28_2 then
      L28_2 = A0_2._next
      L28_2 = L28_2._class_name
      if L28_2 == "heroes_usage" then
        L28_2 = L7_1.instance
        L28_2 = L28_2.advisor
        L29_2 = L28_2
        L28_2 = L28_2.show_popup
        L30_2 = TRSTR
        L30_2 = L30_2["tutorial.open_campaign.got_items"]
        L31_2 = "top"
        L32_2 = L25_2.root
        L33_2 = L32_2
        L32_2 = L32_2.findWidget
        L34_2 = "next"
        L32_2 = L32_2(L33_2, L34_2)
        L33_2 = 0
        L34_2 = true
        L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
    end
    else
      L28_2 = L7_1.instance
      L28_2 = L28_2.advisor
      L29_2 = L28_2
      L28_2 = L28_2.show_popup
      L30_2 = TRSTR
      L30_2 = L30_2["tutorial.open_campaign.next_stage"]
      L31_2 = "top"
      L32_2 = L25_2.root
      L33_2 = L32_2
      L32_2 = L32_2.findWidget
      L34_2 = "next"
      L32_2 = L32_2(L33_2, L34_2)
      L33_2 = 0
      L34_2 = true
      L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
    end
    L28_2 = L7_1.instance
    L28_2 = L28_2.advisor
    L29_2 = L28_2
    L28_2 = L28_2.show_pointer
    L30_2 = L25_2.root
    L31_2 = L30_2
    L30_2 = L30_2.findWidget
    L32_2 = "next"
    L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2 = L30_2(L31_2, L32_2)
    L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2)
    L29_2 = L25_2
    L28_2 = L25_2.wait_close
    L28_2(L29_2)
    L28_2 = "gold"
    L30_2 = L25_2
    L29_2 = L25_2.get_drop_resources
    L29_2 = L29_2(L30_2)
    L30_2 = L29_2[1]
    L30_2.resource = L28_2
    L30_2 = L7_1.instance
    L30_2 = L30_2.resources
    L31_2 = L30_2
    L30_2 = L30_2.tutor_drop
    L32_2 = L28_2
    L33_2 = L22_2.add_gold
    L30_2 = L30_2(L31_2, L32_2, L33_2)
    L31_2 = L29_2[1]
    L33_2 = L30_2
    L32_2 = L30_2.get_locker
    L34_2 = L28_2
    L32_2 = L32_2(L33_2, L34_2)
    L31_2.locker = L32_2
    L31_2 = A0_2.scene
    L32_2 = L31_2
    L31_2 = L31_2.pop
    L33_2 = {}
    L35_2 = L25_2
    L34_2 = L25_2.get_stars
    L34_2 = L34_2(L35_2)
    L33_2.stars = L34_2
    L35_2 = L25_2
    L34_2 = L25_2.get_drop_rewards
    L34_2 = L34_2(L35_2)
    L33_2.drop_rewards = L34_2
    L33_2.drop_resources = L29_2
    L33_2.stage_id = 1
    L33_2.show_current_stage = true
    L31_2(L32_2, L33_2)
  else
    L25_2 = L23_2
    L26_2 = "stage"
    L27_2 = L22_2
    L25_2 = L25_2(L26_2, L27_2)
    L27_2 = L25_2
    L26_2 = L25_2.show
    L26_2(L27_2)
    L26_2 = L7_1.instance
    L26_2 = L26_2.advisor
    L27_2 = L26_2
    L26_2 = L26_2.show
    L28_2 = L25_2.root
    L29_2 = "next"
    L26_2(L27_2, L28_2, L29_2)
    L27_2 = L25_2
    L26_2 = L25_2.wait_close
    L26_2(L27_2)
  end
  L25_2 = application
  L25_2 = L25_2.stat
  L26_2 = L25_2
  L25_2 = L25_2.send_event
  L27_2 = "tutorial"
  L28_2 = {}
  L29_2 = "campaign"
  L28_2.k1 = "9"
  L28_2[1] = L29_2
  L25_2(L26_2, L27_2, L28_2)
  L25_2 = L7_1.instance
  L25_2 = L25_2.advisor
  L26_2 = L25_2
  L25_2 = L25_2.close
  L25_2(L26_2)
end

L10_1.do_battle_scene = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = true
  L6_2 = A1_2[A2_2]
  L6_2.height = 365
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.show_npc_caption
  L8_2 = A1_2[19]
  L9_2 = TRSTR
  L9_2 = L9_2["tutorial.open_campaign.boss_speech"]
  L10_2 = "right"
  L11_2 = L5_2
  L12_2 = L7_1.instance
  L12_2 = L12_2.advisor
  L12_2 = L12_2.fader
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2 = A0_2.scene
  L7_2 = L6_2
  L6_2 = L6_2.show_npc_caption
  L8_2 = A3_2[A4_2]
  L9_2 = TRSTR
  L9_2 = L9_2["tutorial.open_campaign.thunder_speech"]
  L10_2 = "left"
  L11_2 = not L5_2
  L12_2 = L7_1.instance
  L12_2 = L12_2.advisor
  L12_2 = L12_2.fader
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L10_1.show_battle_dialog = L13_1
return L10_1
