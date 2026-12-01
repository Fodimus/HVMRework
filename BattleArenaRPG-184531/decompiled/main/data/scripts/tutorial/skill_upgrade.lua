local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.tutorial_fader"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L6_1.baseclass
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

L6_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.def
  L2_2 = L3_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = L1_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L3_2 = 1
  L4_2 = #L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_2[L6_2]
    L8_2 = L7_2.skill_id
    L9_2 = L1_2.basic_skill
    L9_2 = L9_2.id
    if L8_2 ~= L9_2 then
      L9_2 = L7_2.init_level
      L10_2 = "skill"
      L11_2 = L6_2
      L12_2 = "_level"
      L10_2 = L10_2 .. L11_2 .. L12_2
      L10_2 = A0_2[L10_2]
      if L10_2 and L9_2 < L10_2 then
        L11_2 = true
        return L11_2
      end
    end
  end
  L3_2 = false
  return L3_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.tutorial
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  if 3 <= L3_2 then
    L3_2 = A1_2.model
    L3_2 = L3_2.stages
    L3_2 = L3_2[5]
    L4_2 = L3_2
    L3_2 = L3_2.is_unlocked
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.model
      L3_2 = L3_2.stages
      L3_2 = L3_2[5]
      L3_2 = L3_2.stars
      if 0 < L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.is_line_complete
        L5_2 = "evolve_hero"
        L3_2 = L3_2(L4_2, L5_2)
        if L3_2 then
          L4_2 = L2_2
          L3_2 = L2_2.is_line_complete
          L5_2 = "summon_hero"
          L3_2 = L3_2(L4_2, L5_2)
          if L3_2 then
            L4_2 = L2_2
            L3_2 = L2_2.is_line_complete
            L5_2 = "quests"
            L3_2 = L3_2(L4_2, L5_2)
            if L3_2 then
              L4_2 = L2_2
              L3_2 = L2_2.is_line_complete
              L5_2 = "intro"
              L3_2 = L3_2(L4_2, L5_2)
              if L3_2 then
                L3_2 = A1_2.available
                L4_2 = L3_2
                L3_2 = L3_2.has_hero_for_skill_upgrade
                L3_2 = L3_2(L4_2)
                if L3_2 then
                  L3_2 = L0_1.find
                  L4_2 = A1_2.model
                  L4_2 = L4_2.heroes
                  L5_2 = L7_1
                  L3_2 = L3_2(L4_2, L5_2)
                  if L3_2 then
                    L3_2 = L6_1.baseclass
                    L3_2 = L3_2.start
                    L4_2 = A0_2
                    L3_2(L4_2)
                    L4_2 = A0_2
                    L3_2 = A0_2.complete
                    L3_2(L4_2)
                    L3_2 = false
                    return L3_2
                  else
                    L3_2 = true
                    return L3_2
                  end
              end
            end
          end
        end
      end
    end
  end
  else
    L3_2 = false
    return L3_2
  end
end

L6_1.check_mehanics_ready = L8_1

function L8_1(A0_2)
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

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.heroes_info.heroes_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "window.hero_info.hero_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.current_scene
  L5_2 = L3_2
  L4_2 = L3_2.lock_buttons
  L6_2 = "heroes"
  L4_2(L5_2, L6_2)
  L4_2 = L3_2.map
  L4_2 = L4_2.on_mouse_down
  L5_2 = L3_2.map
  
  function L6_2()
    local L0_3, L1_3
  end
  
  L5_2.on_mouse_down = L6_2
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.unlock_buttons
    L0_3(L1_3)
    L0_3 = L3_2.map
    L1_3 = L4_2
    L0_3.on_mouse_down = L1_3
  end
  
  L6_2 = L4_1
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.show
  L9_2 = L2_1.current_scene
  L9_2 = L9_2.gui
  L10_2 = "heroes"
  L7_2(L8_2, L9_2, L10_2)
  L8_2 = L6_2
  L7_2 = L6_2.show_popup
  L9_2 = TRSTR
  L9_2 = L9_2["tutorial.skill_upgrade.open_heroes"]
  L10_2 = "top"
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = application
  L7_2 = L7_2.thread
  L8_2 = L7_2
  L7_2 = L7_2.AddThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3
    L0_3 = application
    L0_3 = L0_3.stat
    L1_3 = L0_3
    L0_3 = L0_3.send_event
    L2_3 = "tutorial"
    L3_3 = {}
    L4_3 = "improve_skill"
    L3_3.k1 = "start"
    L3_3[1] = L4_3
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = L8_1
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L1_3 = application
    L1_3 = L1_3.stat
    L2_3 = L1_3
    L1_3 = L1_3.send_event
    L3_3 = "tutorial"
    L4_3 = {}
    L5_3 = "improve_skill"
    L4_3.k1 = "1"
    L4_3[1] = L5_3
    L1_3(L2_3, L3_3, L4_3)
    L1_3 = L6_2
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
    L1_3 = L5_2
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
    L1_3 = L0_3.get_ready_for_upgrade_skill_hero_widget
    L1_3 = L1_3(L2_3)
    while not L1_3 do
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3()
      L3_3 = L0_3
      L2_3 = L0_3.get_ready_for_upgrade_skill_hero_widget
      L2_3 = L2_3(L3_3)
      L1_3 = L2_3
    end
    L2_3 = L6_2
    L3_3 = L2_3
    L2_3 = L2_3.show
    L4_3 = L1_3
    L2_3(L3_3, L4_3)
    L2_3 = L8_1
    L3_3 = L2_2
    L2_3 = L2_3(L3_3)
    
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      L1_4 = 1
      L2_4 = 6
      L3_4 = 1
      for L4_4 = L1_4, L2_4, L3_4 do
        L5_4 = L5_1.get_view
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
        L4_4 = L5_1.get_view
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
    L9_3 = "goto_skills"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = false
    L7_3 = L2_3.root
    L8_3 = L7_3
    L7_3 = L7_3.findWidget
    L9_3 = "goto_info"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.needMouse = false
    L7_3 = L3_3
    L7_3()
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = L2_3
      L1_4 = L0_4
      L0_4 = L0_4.set_change_hero_enabled
      L2_4 = true
      L0_4(L1_4, L2_4)
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWindowButtonWidget
      L2_4 = "close"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.enabled = true
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "getexp"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "get_herostone"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "evolution"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "upgrade"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L5_3
      L2_3.show_skill_popup = L0_4
      L0_4 = L6_3
      L2_3.show_error_popup = L0_4
      L0_4 = L4_3
      L0_4()
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "goto_skills"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L2_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWidget
      L2_4 = "goto_info"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.needMouse = true
      L0_4 = L2_3
      L1_4 = L0_4
      L0_4 = L0_4.set_skill_list_scroll
      L2_4 = true
      L0_4(L1_4, L2_4)
      L0_4 = L0_3
      L1_4 = L0_4
      L0_4 = L0_4.set_manual_scroll
      L2_4 = true
      L0_4(L1_4, L2_4)
      L0_4 = L0_3.root
      L1_4 = L0_4
      L0_4 = L0_4.findWindowButtonWidget
      L2_4 = "close"
      L0_4 = L0_4(L1_4, L2_4)
      L0_4.enabled = true
    end
    
    L8_3 = application
    L8_3 = L8_3.stat
    L9_3 = L8_3
    L8_3 = L8_3.send_event
    L10_3 = "tutorial"
    L11_3 = {}
    L12_3 = "improve_skill"
    L11_3.k1 = "2"
    L11_3[1] = L12_3
    L8_3(L9_3, L10_3, L11_3)
    L8_3 = L6_2
    L9_3 = L8_3
    L8_3 = L8_3.hide
    L8_3(L9_3)
    L9_3 = L2_3
    L8_3 = L2_3.get_hero_model
    L8_3 = L8_3(L9_3)
    L10_3 = L8_3
    L9_3 = L8_3.has_skill_for_upgrade
    L9_3, L10_3, L11_3 = L9_3(L10_3)
    L13_3 = L8_3
    L12_3 = L8_3.get_skill_level_by_id
    L14_3 = L11_3
    L12_3 = L12_3(L13_3, L14_3)
    if not L11_3 then
      L13_3 = L7_3
      L13_3()
      L13_3 = L6_2
      L14_3 = L13_3
      L13_3 = L13_3.close
      L13_3(L14_3)
      L13_3 = A0_2
      L14_3 = L13_3
      L13_3 = L13_3.complete
      L13_3(L14_3)
      return
    end
    L14_3 = L2_3
    L13_3 = L2_3.set_skill_list_scroll
    L15_3 = false
    L13_3(L14_3, L15_3)
    L14_3 = L2_3
    L13_3 = L2_3.get_skill_widget
    L15_3 = L11_3
    L13_3 = L13_3(L14_3, L15_3)
    L1_3 = L13_3
    while not L1_3 do
      L13_3 = coroutine
      L13_3 = L13_3.yield
      L13_3()
      L14_3 = L2_3
      L13_3 = L2_3.get_skill_widget
      L15_3 = L11_3
      L13_3 = L13_3(L14_3, L15_3)
      L1_3 = L13_3
    end
    L13_3 = L6_2
    L14_3 = L13_3
    L13_3 = L13_3.show
    L16_3 = L1_3
    L15_3 = L1_3.findWidget
    L17_3 = "add"
    L15_3, L16_3, L17_3 = L15_3(L16_3, L17_3)
    L13_3(L14_3, L15_3, L16_3, L17_3)
    L13_3 = L6_2
    L14_3 = L13_3
    L13_3 = L13_3.show_popup
    L15_3 = TRSTR
    L15_3 = L15_3["tutorial.skill_upgrade.choose_skill"]
    L16_3 = "bottom"
    L13_3(L14_3, L15_3, L16_3)
    while true do
      L14_3 = L8_3
      L13_3 = L8_3.get_skill_level_by_id
      L15_3 = L11_3
      L13_3 = L13_3(L14_3, L15_3)
      if L13_3 ~= L12_3 then
        break
      end
      L13_3 = coroutine
      L13_3 = L13_3.yield
      L13_3()
    end
    L13_3 = application
    L13_3 = L13_3.stat
    L14_3 = L13_3
    L13_3 = L13_3.send_event
    L15_3 = "tutorial"
    L16_3 = {}
    L17_3 = "improve_skill"
    L16_3.k1 = "3"
    L16_3[1] = L17_3
    L13_3(L14_3, L15_3, L16_3)
    L13_3 = L7_3
    L13_3()
    L13_3 = L6_2
    L14_3 = L13_3
    L13_3 = L13_3.hide
    L13_3(L14_3)
    L13_3 = L6_2
    L14_3 = L13_3
    L13_3 = L13_3.close
    L13_3(L14_3)
    L13_3 = A0_2
    L14_3 = L13_3
    L13_3 = L13_3.complete
    L13_3(L14_3)
  end
  
  L7_2(L8_2, L9_2)
end

L6_1.start = L9_1
return L6_1
