local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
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
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2.check_start
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L5_1.check_start = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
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
  L5_2 = "client.context"
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.current_scene
  L6_2 = L2_1.current_scene
  L6_2 = L6_2.name
  if L6_2 ~= "CampaignScene" then
    L6_2 = L2_1
    L7_2 = L6_2
    L6_2 = L6_2.present
    L8_2 = "CampaignScene"
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  L6_2 = L5_2.open_heroes_window
  L8_2 = L5_2
  L7_2 = L5_2.lock_buttons
  L9_2 = "heroes"
  L7_2(L8_2, L9_2)
  L7_2 = L2_1.current_scene
  L7_2 = L7_2.map
  L7_2 = L7_2.on_mouse_down
  L8_2 = L5_2.map
  
  function L9_2()
    local L0_3, L1_3
  end
  
  L8_2.on_mouse_down = L9_2
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L6_2
    L5_2.open_heroes_window = L0_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L5_2.map
    L1_3 = L7_2
    L0_3.on_mouse_down = L1_3
  end
  
  L9_2 = nil
  L10_2 = nil
  L11_2 = nil
  L12_2 = L3_1.initial_world_heroes
  L12_2 = L12_2.by_no
  L12_2 = L12_2[1]
  L12_2 = L12_2.id
  L13_2 = require
  L14_2 = "client.tutorial"
  L13_2 = L13_2(L14_2)
  L13_2 = L13_2.create_fake_hero_model
  L14_2 = L12_2
  L15_2 = L4_2.instance
  L15_2 = L15_2.model
  L15_2 = L15_2.heroes
  L15_2 = L15_2[L12_2]
  L13_2 = L13_2(L14_2, L15_2)
  
  function L14_2(A0_3, A1_3)
    local L2_3
    L2_3 = 0
    return L2_3
  end
  
  L13_2.get_equip_id = L14_2
  
  function L14_2(A0_3)
    local L1_3, L2_3
    L1_3 = L3_1.hero_equipment_slots
    L1_3 = L1_3.by_id
    L2_3 = L12_2
    L1_3 = L1_3[L2_3]
    L1_3 = L1_3.ranks
    L1_3 = L1_3[1]
    return L1_3
  end
  
  L13_2.get_equip_info = L14_2
  L14_2 = {}
  L15_2 = nil
  L16_2 = 1
  L17_2 = 1
  L18_2 = 6
  L19_2 = 1
  for L20_2 = L17_2, L18_2, L19_2 do
    L21_2 = "equip"
    L22_2 = L20_2
    L23_2 = "_id"
    L21_2 = L21_2 .. L22_2 .. L23_2
    L21_2 = L13_2[L21_2]
    if L21_2 and L21_2 ~= 0 then
      L14_2[L21_2] = 1
      L22_2 = "equip"
      L23_2 = L20_2
      L24_2 = "_id"
      L22_2 = L22_2 .. L23_2 .. L24_2
      L13_2[L22_2] = 0
      if not L15_2 then
        L16_2 = L20_2
        L15_2 = L21_2
      end
    end
  end
  
  function L17_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L2_2.get_equip_info
    L3_3 = A0_2
    L4_3 = A1_3
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    if not L2_3 then
      L5_3 = L14_2[A1_3]
      if not L5_3 then
        L5_3 = 0
      end
      L2_3 = 0 < L5_3
    end
    L5_3 = L2_3
    L6_3 = L3_3
    L7_3 = L4_3
    return L5_3, L6_3, L7_3
  end
  
  function L18_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = L12_2
    if A1_3 == L2_3 then
      L2_3 = L13_2
      if L2_3 then
        goto lbl_11
      end
    end
    L2_3 = L4_2.instance
    L2_3 = L2_3.model
    L2_3 = L2_3.heroes
    L2_3 = L2_3[A1_3]
    ::lbl_11::
    L3_3 = L4_2.instance
    L3_3 = L3_3.available
    L4_3 = L3_3
    L3_3 = L3_3.get_hero_gs
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = {}
    L4_3.id = A1_3
    L4_3.gs = L3_3
    L4_3.model = L2_3
    L5_3 = table
    L5_3 = L5_3.insert
    L6_3 = A0_3.opened_heroes
    L7_3 = L4_3
    L5_3(L6_3, L7_3)
  end
  
  function L19_2(A0_3, ...)
    local L1_3
    L1_3 = L1_2
    L1_3 = L1_3()
    L9_2 = L1_3
    L1_3 = L17_2
    L9_2.get_equip_info = L1_3
    L1_3 = L18_2
    L9_2.add_opened_hero = L1_3
    
    function L1_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4
      L2_4 = L4_2.instance
      L2_4 = L2_4.tutorial
      L3_4 = L2_4
      L2_4 = L2_4.is_active
      L2_4 = L2_4(L3_4)
      if L2_4 then
        L2_4 = L12_2
        L2_4 = L2_4 == A1_4
        return L2_4
      else
        L2_4 = L1_2.get_equip_available_for_hero
        L3_4 = A0_4
        L4_4 = A1_4
        return L2_4(L3_4, L4_4)
      end
    end
    
    L9_2.get_equip_available_for_hero = L1_3
    
    function L1_3(A0_4, A1_4)
      local L2_4, L3_4, L4_4
      L2_4 = L4_2.instance
      L2_4 = L2_4.tutorial
      L3_4 = L2_4
      L2_4 = L2_4.is_active
      L2_4 = L2_4(L3_4)
      if L2_4 then
        L2_4 = L12_2
        if A1_4 == L2_4 then
          L2_4 = L2_2
          L3_4 = {}
          L4_4 = L12_2
          L3_4[1] = L4_4
          L4_4 = L12_2
          L2_4 = L2_4(L3_4, L4_4)
          L10_2 = L2_4
          L2_4 = L17_2
          L10_2.get_equip_info = L2_4
          
          function L2_4(A0_5)
            local L1_5, L2_5
            L1_5 = L4_2.instance
            L1_5 = L1_5.tutorial
            L2_5 = L1_5
            L1_5 = L1_5.is_active
            L1_5 = L1_5(L2_5)
            if L1_5 then
              L1_5 = L13_2
              return L1_5
            else
              L1_5 = L2_2.get_hero_model
              L2_5 = A0_5
              return L1_5(L2_5)
            end
          end
          
          L10_2.get_hero_model = L2_4
          L2_4 = {}
          L3_4 = L16_2
          L2_4[L3_4] = true
          
          function L3_4(A0_5)
            local L1_5, L2_5
            L1_5 = A0_5.id
            L1_5 = L14_2[L1_5]
            if not L1_5 then
              L1_5 = 0
            end
            if 0 < L1_5 then
              L1_5 = A0_5.idx
              L1_5 = L2_4[L1_5]
              if L1_5 then
                goto lbl_18
              end
            end
            L1_5 = L4_2.instance
            L1_5 = L1_5.tutorial
            L2_5 = L1_5
            L1_5 = L1_5.is_active
            L1_5 = L1_5(L2_5)
            ::lbl_18::
            if not L1_5 then
              L1_5 = L3_2
              L2_5 = A0_5
              L1_5 = L1_5(L2_5)
              L11_2 = L1_5
              
              function L1_5(A0_6, A1_6)
                local L2_6
                L2_6 = L14_2[A1_6]
                if L2_6 then
                  L2_6 = L14_2[A1_6]
                  L2_6 = 0 < L2_6
                end
                return L2_6
              end
              
              L11_2.get_equip_available = L1_5
              
              function L1_5(A0_6, A1_6)
                local L2_6
                L2_6 = L14_2[A1_6]
                if not L2_6 then
                  L2_6 = 0
                end
                return L2_6
              end
              
              L11_2.get_equip_count = L1_5
              
              function L1_5(A0_6)
                local L1_6
              end
              
              L11_2.check_equiped = L1_5
              
              function L1_5(A0_6, ...)
                local L1_6, L2_6
                L1_6 = A0_6.item_equiped
                if not L1_6 then
                  A0_6.item_equiped = true
                  L1_6 = A0_6.root_data
                  L1_6 = L1_6.id
                  L2_6 = A0_6.root_data
                  L2_6 = L2_6.id
                  L2_6 = L14_2[L2_6]
                  L2_6 = L2_6 - 1
                  L14_2[L1_6] = L2_6
                end
              end
              
              L11_2.equip_item = L1_5
            end
          end
          
          function L4_4(A0_5, A1_5)
            local L2_5, L3_5, L4_5
            L2_5 = L4_2.instance
            L2_5 = L2_5.tutorial
            L3_5 = L2_5
            L2_5 = L2_5.is_active
            L2_5 = L2_5(L3_5)
            if L2_5 then
              L2_5 = L3_4
              L3_5 = A1_5
              L2_5(L3_5)
            else
              L2_5 = L2_2.click_equip_item
              L3_5 = A0_5
              L4_5 = A1_5
              L2_5(L3_5, L4_5)
            end
          end
          
          L10_2.click_equip_item = L4_4
          
          function L4_4(A0_5, ...)
            local L1_5, L2_5, L3_5
            L1_5 = L4_2.instance
            L1_5 = L1_5.tutorial
            L2_5 = L1_5
            L1_5 = L1_5.is_active
            L1_5 = L1_5(L2_5)
            if not L1_5 then
              L1_5 = L10_2.baseclass
              L1_5 = L1_5.show_skill_popup
              L2_5 = A0_5
              L3_5 = ...
              L1_5(L2_5, L3_5)
            end
          end
          
          L10_2.show_skill_popup = L4_4
          
          function L4_4(A0_5, ...)
            local L1_5
          end
          
          L10_2.show_error_popup = L4_4
          
          function L4_4(A0_5, A1_5, A2_5, A3_5)
            local L4_5, L5_5, L6_5, L7_5, L8_5
            L4_5 = L2_2.skill_list_update_widget
            L5_5 = A0_5
            L6_5 = A1_5
            L7_5 = A2_5
            L8_5 = A3_5
            L4_5(L5_5, L6_5, L7_5, L8_5)
            L4_5 = L4_2.instance
            L4_5 = L4_5.tutorial
            L5_5 = L4_5
            L4_5 = L4_5.is_active
            L4_5 = L4_5(L5_5)
            if L4_5 then
              L5_5 = A1_5
              L4_5 = A1_5.findWidget
              L6_5 = "add"
              L4_5 = L4_5(L5_5, L6_5)
              L4_5.needMouse = false
            else
              L5_5 = A1_5
              L4_5 = A1_5.findWidget
              L6_5 = "add"
              L4_5 = L4_5(L5_5, L6_5)
              L4_5.needMouse = true
            end
          end
          
          L10_2.skill_list_update_widget = L4_4
        end
      else
        L2_4 = L1_2.show_opened_hero_info_window
        L3_4 = A0_4
        L4_4 = A1_4
        L2_4(L3_4, L4_4)
      end
    end
    
    L9_2.show_opened_hero_info_window = L1_3
  end
  
  L5_2.open_heroes_window = L19_2
  
  function L19_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = 1
    L2_3 = 6
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L4_1.get_view
      L6_3 = L10_2.root
      L7_3 = "equip_"
      L8_3 = L4_3
      L7_3 = L7_3 .. L8_3
      L5_3 = L5_3(L6_3, L7_3)
      L6_3 = A0_3 or L6_3
      L6_3 = A0_3 and L4_3 == A0_3
      L5_3.needMouse = L6_3
    end
  end
  
  function L20_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = 1
    L1_3 = 6
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L4_1.get_view
      L5_3 = L10_2.root
      L6_3 = "equip_"
      L7_3 = L3_3
      L6_3 = L6_3 .. L7_3
      L4_3 = L4_3(L5_3, L6_3)
      L4_3.needMouse = true
    end
  end
  
  function L21_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L19_2
    L3_3 = A0_3
    L2_3(L3_3)
    L2_3 = L0_1.pause
    L3_3 = 0.35
    L2_3(L3_3)
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.show
    L4_3 = L10_2.root
    L5_3 = "equip_"
    L6_3 = A0_3
    L5_3 = L5_3 .. L6_3
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.scale_hole
    L4_3 = 1.5
    L2_3(L3_3, L4_3)
    while true do
      L2_3 = L11_2
      if L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = "equip"
    L3_3 = A0_3
    L4_3 = "_id"
    L2_3 = L2_3 .. L3_3 .. L4_3
    L13_2[L2_3] = A1_3
    L2_3 = L11_2
    L3_3 = L2_3
    L2_3 = L2_3.show
    L2_3(L3_3)
    L2_3 = L11_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "recipe"
    L2_3 = L2_3(L3_3, L4_3)
    L2_3.enabled = false
    L2_3 = L11_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWindowButtonWidget
    L4_3 = "close"
    L2_3 = L2_3(L3_3, L4_3)
    L2_3.enabled = false
    L2_3 = L0_1.pause
    L3_3 = 0.35
    L2_3(L3_3)
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.show
    L4_3 = L11_2.root
    L5_3 = "equip"
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.show_popup
    L4_3 = TRSTR
    L4_3 = L4_3["tutorial.heroes_usage.let_equip"]
    L5_3 = "top"
    L2_3(L3_3, L4_3, L5_3)
    while true do
      L2_3 = L11_2.item_equiped
      if L2_3 then
        break
      end
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
    end
    L2_3 = L4_2.instance
    L2_3 = L2_3.advisor
    L3_3 = L2_3
    L2_3 = L2_3.hide
    L2_3(L3_3)
    L2_3 = L11_2
    L3_3 = L2_3
    L2_3 = L2_3.close
    L2_3(L3_3)
    L2_3 = L10_2
    L3_3 = L2_3
    L2_3 = L2_3.fill_data
    L2_3(L3_3)
  end
  
  function L22_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "getexp"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "get_herostone"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "evolution"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "upgrade"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "goto_skills"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "goto_info"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = A0_3
  end
  
  L23_2 = application
  L23_2 = L23_2.thread
  L24_2 = L23_2
  L23_2 = L23_2.AddThread
  
  function L25_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L4_1.get_view
    L1_3 = L2_1.current_scene
    L1_3 = L1_3.gui
    L2_3 = "heroes"
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.findWidget
    L3_3 = "notification"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.visible = true
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = L0_3
    L1_3(L2_3, L3_3)
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = "improve_hero"
    L4_3.k1 = "start"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = TRSTR
    L3_3 = L3_3["tutorial.heroes_usage.open_heroes"]
    L4_3 = "top"
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.scale_hole
    L3_3 = 1.5
    L1_3(L2_3, L3_3)
    while true do
      L1_3 = L9_2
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
    L5_3 = "improve_hero"
    L4_3.k1 = "1"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
    L1_3 = L9_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWindowButtonWidget
    L3_3 = "close"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.enabled = false
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.set_manual_scroll
    L3_3 = false
    L1_3(L2_3, L3_3)
    L1_3 = L8_2
    L1_3()
    L1_3 = L0_1.pause
    L2_3 = 0.35
    L1_3(L2_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = L9_2
    L4_3 = L3_3
    L3_3 = L3_3.get_opened_hero_widget
    L5_3 = L12_2
    L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show_popup
    L3_3 = TRSTR
    L3_3 = L3_3["tutorial.heroes_usage.choose_hero"]
    L4_3 = "bottom"
    L1_3(L2_3, L3_3, L4_3)
    while true do
      L1_3 = L10_2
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
    L5_3 = "improve_hero"
    L4_3.k1 = "2"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L10_2
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
    L1_3 = L10_2
    L2_3 = L1_3
    L1_3 = L1_3.set_change_hero_enabled
    L3_3 = false
    L1_3(L2_3, L3_3)
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWindowButtonWidget
    L3_3 = "close"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.enabled = false
    L1_3 = L22_2
    L2_3 = false
    L1_3(L2_3)
    L1_3 = L21_2
    L2_3 = L16_2
    L3_3 = L15_2
    L1_3(L2_3, L3_3)
    L1_3 = L19_2
    L1_3()
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = "improve_hero"
    L4_3.k1 = "3"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L11_2
    L2_3 = L1_3
    L1_3 = L1_3.wait_close
    L1_3(L2_3)
    L1_3 = L10_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWindowButtonWidget
    L3_3 = "close"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.enabled = true
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = L10_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWindowButtonWidget
    L5_3 = "close"
    L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.scale_hole
    L3_3 = 1.5
    L1_3(L2_3, L3_3)
    L1_3 = L10_2
    L2_3 = L1_3
    L1_3 = L1_3.wait_close
    L1_3(L2_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.update_layouts
    L1_3(L2_3)
    L1_3 = L9_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWindowButtonWidget
    L3_3 = "close"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.enabled = true
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.show
    L3_3 = L9_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWindowButtonWidget
    L5_3 = "close"
    L3_3, L4_3, L5_3 = L3_3(L4_3, L5_3)
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.scale_hole
    L3_3 = 1.5
    L1_3(L2_3, L3_3)
    L1_3 = L9_2
    L2_3 = L1_3
    L1_3 = L1_3.wait_close
    L1_3(L2_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = "improve_hero"
    L4_3.k1 = "4"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L4_2.instance
    L1_3 = L1_3.advisor
    L2_3 = L1_3
    L1_3 = L1_3.close
    L1_3(L2_3)
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.complete
    L1_3(L2_3)
  end
  
  L23_2(L24_2, L25_2)
end

L5_1.start = L6_1
return L5_1
