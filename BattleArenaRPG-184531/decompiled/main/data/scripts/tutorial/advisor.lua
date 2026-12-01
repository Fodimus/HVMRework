local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.tutorial_fader"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = 3
L6_1 = 0.3
L7_1 = 1
L8_1 = 1
L9_1 = 12
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  A0_2.scene_or_modal = A1_2
  A0_2.step = A2_2
  A0_2.context = A3_2
  A0_2.branch = A4_2
  L5_2 = L5_1
  A0_2.time_to_show = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.reinit
  L5_2(L6_2)
  L5_2 = application
  L5_2 = L5_2.subscribeMouseDown
  L6_2 = A0_2
  
  function L7_2()
    local L0_3, L1_3
    A0_2.mouse_down = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fade_out
    L0_3(L1_3)
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.subscribeMouseUp
  L6_2 = A0_2
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2.mouse_down
    if L0_3 then
      A0_2.mouse_down = nil
      L0_3 = A0_2.hide_in_progress
      if not L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.reinit
        L2_3 = L6_1
        L0_3(L1_3, L2_3)
      end
    end
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = application
  L5_2 = L5_2.subscribeMouseWheel
  L6_2 = A0_2
  
  function L7_2()
    local L0_3, L1_3
    L0_3 = A0_2.hide_in_progress
    if not L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fade_out
      L0_3(L1_3)
    end
  end
  
  L5_2(L6_2, L7_2)
end

L10_1._init = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.unsubscribeMouseUp
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.unsubscribeMouseDown
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.unsubscribeMouseWheel
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.reinit
  L1_2(L2_2)
end

L10_1.deinit = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.hide_in_progress
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.fader
  L1_2 = L1_2.pointer_fader
  L2_2 = L1_2
  L1_2 = L1_2.completed
  L1_2 = L1_2(L2_2)
  return L1_2
end

L10_1.check_hide_complete = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  if not L1_2 then
    return
  end
  L1_2 = A0_2.hide_in_progress
  if L1_2 then
    return
  end
  A0_2.hide_in_progress = true
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
end

L10_1.fade_out = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.fader
  if L2_2 then
    L2_2 = A0_2.fader
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
    A0_2.fader = nil
  end
  A0_2.timer = 0
  L2_2 = A1_2 or L2_2
  if not A1_2 then
    L2_2 = L5_1
  end
  A0_2.time_to_show = L2_2
end

L10_1.reinit = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.fader
  if L1_2 then
    return
  end
  A0_2.timer = nil
  L1_2 = A0_2.scene_or_modal
  L1_2 = L1_2.gui
  if not L1_2 then
    L1_2 = A0_2.scene_or_modal
    L1_2 = L1_2.root
  end
  if not L1_2 then
    return
  end
  L2_2 = A0_2.step
  L2_2 = L2_2.widget
  if L2_2 then
    L2_2 = log
    L2_2 = L2_2.debug
    L3_2 = "advise: time to show pointer on widget"
    L4_2 = A0_2.step
    L4_2 = L4_2.widget
    L2_2(L3_2, L4_2)
    L3_2 = L1_2
    L2_2 = L1_2.findWidget
    L4_2 = A0_2.step
    L4_2 = L4_2.widget
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L3_2 = L2_2.enabled
      if L3_2 then
        L3_2 = L1_1
        L3_2 = L3_2()
        A0_2.fader = L3_2
        L3_2 = A0_2.fader
        L4_2 = L3_2
        L3_2 = L3_2.hide_hole_widget
        L3_2(L4_2)
        L3_2 = A0_2.fader
        L4_2 = L3_2
        L3_2 = L3_2.show_pointer
        L5_2 = L2_2.absoluteRect
        L3_2(L4_2, L5_2)
    end
    else
      L3_2 = log
      L3_2 = L3_2.debug
      L4_2 = "advise:widget not found"
      L5_2 = A0_2.step
      L5_2 = L5_2.widget
      L3_2(L4_2, L5_2)
    end
  else
    L2_2 = A0_2.step
    L2_2 = L2_2.func
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.debug
      L3_2 = "advise: time to show pointer using callback"
      L2_2(L3_2)
      L2_2 = A0_2.step
      L2_2 = L2_2.func
      L3_2 = A0_2.scene_or_modal
      L4_2 = A0_2.context
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L3_2 = L1_1
        L3_2 = L3_2()
        A0_2.fader = L3_2
        L3_2 = A0_2.fader
        L4_2 = L3_2
        L3_2 = L3_2.hide_hole_widget
        L3_2(L4_2)
        L3_2 = A0_2.fader
        L4_2 = L3_2
        L3_2 = L3_2.show_pointer
        L5_2 = L2_2
        L3_2(L4_2, L5_2)
      else
        L3_2 = log
        L3_2 = L3_2.debug
        L4_2 = "advise:widget not found on callback"
        L3_2(L4_2)
      end
    else
      L2_2 = A0_2.step
      L2_2 = L2_2.building
      if L2_2 then
        L2_2 = log
        L2_2 = L2_2.debug
        L3_2 = "advise: time to show pointer on building"
        L4_2 = A0_2.step
        L4_2 = L4_2.building
        L2_2(L3_2, L4_2)
        L2_2 = A0_2.scene_or_modal
        L2_2 = L2_2.map
        L3_2 = L2_2
        L2_2 = L2_2.find_building
        L4_2 = A0_2.step
        L4_2 = L4_2.building
        L2_2 = L2_2(L3_2, L4_2)
        if L2_2 then
          L4_2 = L2_2
          L3_2 = L2_2.get_screen_rect
          L3_2 = L3_2(L4_2)
          L4_2 = L1_1
          L4_2 = L4_2()
          A0_2.fader = L4_2
          L4_2 = A0_2.fader
          L5_2 = L4_2
          L4_2 = L4_2.hide_hole_widget
          L4_2(L5_2)
          L4_2 = A0_2.fader
          L5_2 = L4_2
          L4_2 = L4_2.show_pointer
          L6_2 = {}
          L7_2 = L3_2.x
          L6_2.left = L7_2
          L7_2 = L3_2.y
          L6_2.top = L7_2
          L7_2 = L3_2.width
          L6_2.width = L7_2
          L7_2 = L3_2.height
          L6_2.height = L7_2
          L4_2(L5_2, L6_2)
        else
          L3_2 = log
          L3_2 = L3_2.debug
          L4_2 = "advise:building not found"
          L5_2 = A0_2.step
          L5_2 = L5_2.building
          L3_2(L4_2, L5_2)
        end
      end
    end
  end
  L2_2 = A0_2.fader
  L2_2 = L2_2 ~= nil
  A0_2.was_shown = L2_2
end

L10_1.show_pointer = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.timer
  if L2_2 ~= nil then
    L2_2 = A0_2.timer
    L2_2 = L2_2 + A1_2
    A0_2.timer = L2_2
    L2_2 = A0_2.timer
    L3_2 = A0_2.time_to_show
    if L2_2 > L3_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_pointer
      L2_2(L3_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_hide_complete
  L2_2 = L2_2(L3_2)
  if L2_2 then
    A0_2.hide_in_progress = nil
    L3_2 = A0_2
    L2_2 = A0_2.reinit
    L4_2 = L6_1
    L2_2(L3_2, L4_2)
    L2_2 = A0_2.mouse_down
    if L2_2 then
      A0_2.timer = nil
    end
  end
end

L10_1.update = L11_1
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = {}
  A0_2.steps = L2_2
  A0_2.context = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2.context
  L4_2 = L4_2.tutorial
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = ipairs
  L5_2 = A0_2.steps
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.name
    if L9_2 == A2_2 then
      L9_2 = L8_2.type
      if L9_2 == A1_2 then
        return L8_2
      end
    end
  end
  L4_2 = nil
  return L4_2
end

L11_1.lookup_step = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.lookup_step
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L6_2 = log
  L6_2 = L6_2.debug
  L7_2 = "advise: create advise"
  L8_2 = A0_2.name
  L9_2 = L5_2.type
  L10_2 = "old branch"
  L11_2 = A4_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L6_2 = L10_1
  L7_2 = A3_2
  L8_2 = L5_2
  L9_2 = A0_2.context
  L10_2 = A0_2.name
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L7_2 = A0_2.name
  if L7_2 == A4_2 then
    L7_2 = L6_1
    L6_2.time_to_show = L7_2
  end
  return L6_2
end

L11_1.create_advise = L12_1
L12_1 = L0_1.class
L13_1 = L11_1
L12_1 = L12_1(L13_1)

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.type = "scene"
  L3_2.name = "MainScene"
  L3_2.building = "citadel"
  L4_2 = {}
  L4_2.type = "scene"
  L4_2.name = "CampaignScene"
  L4_2.building = 1
  L5_2 = L12_1.get_champain_rect
  L4_2.func = L5_2
  L5_2 = {}
  L5_2.type = "modal"
  L5_2.name = "campaign_battle_start"
  L6_2 = L12_1.get_next_rect
  L5_2.func = L6_2
  L6_2 = {}
  L6_2.type = "modal"
  L6_2.name = "campaign_hero_choose"
  L7_2 = L12_1.get_choose_or_next_rect
  L6_2.func = L7_2
  L7_2 = {}
  L7_2.type = "modal"
  L7_2.name = "battle_end"
  L8_2 = L12_1.get_next_rect
  L7_2.func = L8_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  A0_2.steps = L2_2
  A0_2.name = "advise_fight"
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.select_stage_gui
  L2_2 = L2_2.closed
  if L2_2 then
    L2_2 = A0_2.map
    L3_2 = L2_2
    L2_2 = L2_2.find_building
    L4_2 = 1
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.get_screen_rect
      L3_2 = L3_2(L4_2)
      L4_2 = {}
      L5_2 = L3_2.x
      L4_2.left = L5_2
      L5_2 = L3_2.y
      L4_2.top = L5_2
      L5_2 = L3_2.width
      L4_2.width = L5_2
      L5_2 = L3_2.height
      L4_2.height = L5_2
      return L4_2
    end
  else
    L2_2 = A0_2.select_stage_gui
    L2_2 = L2_2.hardness
    L3_2 = L8_1
    if L2_2 ~= L3_2 then
      L2_2 = nil
      return L2_2
    end
    L2_2 = A0_2.select_stage_gui
    L3_2 = L2_2
    L2_2 = L2_2.get_last_available_index
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L3_2 = nil
      return L3_2
    end
    L3_2 = A0_2.select_stage_gui
    L3_2 = L3_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "scroll_w"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.getWidgetByIndex
    L6_2 = L2_2 - 1
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.findWidget
      L7_2 = "next"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L5_2.absoluteRect
      return L6_2
    end
  end
  L2_2 = nil
  return L2_2
end

L12_1.get_champain_rect = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.enabled
    if L3_2 then
      L3_2 = L2_2.absoluteRect
      return L3_2
    end
  end
  L3_2 = nil
  return L3_2
end

L12_1.get_next_rect = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.chosen_heroes
  L2_2 = #L2_2
  if L2_2 < 5 then
    L2_2 = A0_2.heroes
    L2_2 = #L2_2
    L3_2 = A0_2.chosen_heroes
    L3_2 = #L3_2
    if L2_2 > L3_2 then
      L2_2 = pairs
      L3_2 = A0_2.heroes_by_id
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L7_2 = false
        L8_2 = pairs
        L9_2 = A0_2.chosen_heroes
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L12_2.id
          if L13_2 == L5_2 then
            L7_2 = true
            break
          end
        end
        if not L7_2 then
          L9_2 = A0_2
          L8_2 = A0_2.get_hero_widget
          L10_2 = L5_2
          L8_2 = L8_2(L9_2, L10_2)
          if not L8_2 then
            L9_2 = nil
            return L9_2
          end
          L9_2 = L8_2.absoluteRect
          return L9_2
        end
      end
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "next"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.absoluteRect
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L12_1.get_choose_or_next_rect = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_chapter_unlock
  L3_2 = L7_1
  L3_2 = L3_2 + 1
  L4_2 = 1
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if L1_2 then
    L1_2 = A0_2.model
    L1_2 = L1_2.user
    L2_2 = L1_2
    L1_2 = L1_2.check_chapter_available
    L3_2 = L7_1
    L3_2 = L3_2 + 1
    L4_2 = 1
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    if L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = A0_2.model
  L1_2 = L1_2.stages
  L2_2 = L9_1
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_unlocked
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L12_1.is_advisor_available = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L12_1.is_advisor_available
  L5_2 = A0_2.context
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = nil
    return L4_2
  end
  if A2_2 == "campaign_battle_start" or A2_2 == "campaign_hero_choose" then
    L4_2 = A3_2.data
    if L4_2 then
      L4_2 = A3_2.data
      L4_2 = L4_2.stage_id
      if L4_2 then
        L5_2 = A0_2.context
        L5_2 = L5_2.model
        L5_2 = L5_2.stages
        L5_2 = L5_2[L4_2]
        L7_2 = L5_2
        L6_2 = L5_2.is_completed
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = nil
          return L6_2
        end
      end
    end
  end
  L4_2 = L12_1.baseclass
  L4_2 = L4_2.lookup_step
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  return L4_2
end

L12_1.lookup_step = L13_1
L13_1 = L0_1.class
L14_1 = L11_1
L13_1 = L13_1(L14_1)

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.type = "scene"
  L3_2.name = "CampaignScene"
  L3_2.widget = "heroes"
  L4_2 = {}
  L4_2.type = "scene"
  L4_2.name = "ArenaScene"
  L4_2.widget = "heroes"
  L5_2 = {}
  L5_2.type = "scene"
  L5_2.name = "MainScene"
  L5_2.widget = "heroes"
  L6_2 = {}
  L6_2.type = "scene"
  L6_2.name = "DungeonScene"
  L6_2.widget = "heroes"
  L7_2 = {}
  L7_2.type = "modal"
  L7_2.name = "heroes_info_modal"
  L8_2 = L13_1.get_hero_rect
  L7_2.func = L8_2
  L8_2 = {}
  L8_2.type = "modal"
  L8_2.name = "hero_modal"
  L9_2 = L13_1.get_undressed_rect
  L8_2.func = L9_2
  L9_2 = {}
  L9_2.type = "modal"
  L9_2.name = "hero_get_item"
  L9_2.widget = "equip"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  A0_2.steps = L2_2
  A0_2.name = "advise_dress"
end

L13_1._init = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_ready_for_equip_hero_widget
  L4_2 = true
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2.absoluteRect
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_ready_for_skill_upgrade_widget
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  if L2_2 then
    L3_2 = L2_2.absoluteRect
    return L3_2
  end
  L3_2 = nil
  return L3_2
end

L13_1.get_hero_rect = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_ready_to_improve
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "upgrade"
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L3_2.absoluteRect
      return L4_2
    end
  end
  L3_2 = L4_1.settings
  L3_2 = L3_2.campaign_task_available
  if L3_2 then
    L3_2 = A1_2.available
    L4_2 = L3_2
    L3_2 = L3_2.get_all_available_equip
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = #L3_2
      if 1 < L4_2 then
        L4_2 = A0_2.root
        L5_2 = L4_2
        L4_2 = L4_2.findWidget
        L6_2 = "upgrade"
        L4_2 = L4_2(L5_2, L6_2)
        if L4_2 then
          L5_2 = L4_2.absoluteRect
          return L5_2
        end
      end
    end
  end
  L3_2 = A1_2.available
  L4_2 = L3_2
  L3_2 = L3_2.get_first_available_equip
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = "equip_"
    L5_2 = L3_2
    L4_2 = L4_2 .. L5_2
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L5_2.absoluteRect
      return L6_2
    end
  end
  L4_2 = A1_2.available
  L5_2 = L4_2
  L4_2 = L4_2.has_skill_upgrade_for_hero
  L6_2 = L2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 and L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_skill_widget
    L8_2 = L5_2
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "add"
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = L8_2.enabled
        if L9_2 then
          L9_2 = L8_2.visible
          if L9_2 then
            L9_2 = L8_2.absoluteRect
            return L9_2
          end
        end
      end
    elseif L7_2 then
      L8_2 = L7_2.enabled
      if L8_2 then
        L8_2 = L7_2.visible
        if L8_2 then
          L8_2 = L7_2.absoluteRect
          return L8_2
        end
      end
    end
  end
  L6_2 = nil
  return L6_2
end

L13_1.get_undressed_rect = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.context
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.check_chapter_unlock
  L7_2 = L7_1
  L7_2 = L7_2 + 1
  L8_2 = 1
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = A0_2.context
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L6_2 = L5_2
    L5_2 = L5_2.check_chapter_available
    L7_2 = L7_1
    L7_2 = L7_2 + 1
    L8_2 = 1
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = nil
      return L5_2
    end
  end
  L5_2 = L13_1.baseclass
  L5_2 = L5_2.lookup_step
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L6_2 = nil
    return L6_2
  end
  L6_2 = {}
  L6_2.type = "modal_exit"
  L6_2.name = A2_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.root
    L2_3 = L1_3
    L1_3 = L1_3.findSkinWidget
    L3_3 = "Button"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3 = L1_3.absoluteRect
    return L1_3
  end
  
  L6_2.func = L7_2
  if A2_2 == "heroes_info_modal" then
    L7_2 = A0_2.context
    L7_2 = L7_2.available
    L8_2 = L7_2
    L7_2 = L7_2.has_any_applicable_for_heroes
    L9_2 = true
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = A0_2.name
      L7_2 = L6_2 or L7_2
      if A4_2 ~= L7_2 or not L6_2 then
        L7_2 = nil
      end
      return L7_2
    end
  elseif A2_2 == "hero_modal" then
    L7_2 = A3_2.need_advisor
    if L7_2 then
      L7_2 = A3_2.need_advisor
      L8_2 = A0_2.name
      if L7_2 ~= L8_2 then
        L7_2 = nil
        return L7_2
      end
    end
    L7_2 = A0_2.context
    L7_2 = L7_2.available
    L8_2 = L7_2
    L7_2 = L7_2.get_first_available_equip
    L10_2 = A3_2
    L9_2 = A3_2.get_hero_model
    L9_2, L10_2 = L9_2(L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if not L7_2 then
      L7_2 = A0_2.context
      L7_2 = L7_2.available
      L8_2 = L7_2
      L7_2 = L7_2.is_ready_to_improve
      L10_2 = A3_2
      L9_2 = A3_2.get_hero_model
      L9_2, L10_2 = L9_2(L10_2)
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if not L7_2 then
        L7_2 = A0_2.context
        L7_2 = L7_2.available
        L8_2 = L7_2
        L7_2 = L7_2.has_skill_upgrade_for_hero
        L10_2 = A3_2
        L9_2 = A3_2.get_hero_model
        L9_2, L10_2 = L9_2(L10_2)
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        if not L7_2 then
          L7_2 = A0_2.name
          L7_2 = L6_2 or L7_2
          if A4_2 ~= L7_2 or not L6_2 then
            L7_2 = nil
          end
          return L7_2
        end
      end
    end
  elseif A2_2 == "hero_get_item" then
    if A3_2 then
      L7_2 = A3_2.can_equip_item
      if L7_2 then
        L8_2 = A3_2
        L7_2 = A3_2.can_equip_item
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L7_2 = nil
          return L7_2
        end
      end
    end
  else
    L7_2 = A0_2.context
    L7_2 = L7_2.available
    L8_2 = L7_2
    L7_2 = L7_2.has_any_applicable_for_heroes
    L9_2 = true
    L7_2 = L7_2(L8_2, L9_2)
    if not L7_2 then
      L7_2 = nil
      return L7_2
    end
  end
  return L5_2
end

L13_1.lookup_step = L14_1
L14_1 = L0_1.class
L15_1 = L11_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.type = "scene"
  L3_2.name = "MainScene"
  L3_2.building = "arena"
  L4_2 = {}
  L4_2.type = "scene"
  L4_2.name = "ArenaScene"
  L5_2 = L14_1.get_chest_or_fight_rect
  L4_2.func = L5_2
  L5_2 = {}
  L5_2.type = "modal"
  L5_2.name = "pvp_arena_chest_info"
  L5_2.widget = "accept"
  L6_2 = {}
  L6_2.type = "modal"
  L6_2.name = "pvp_arena_hero_choose"
  L7_2 = L12_1.get_choose_or_next_rect
  L6_2.func = L7_2
  L7_2 = {}
  L7_2.type = "modal"
  L7_2.name = "pvp_battle_end"
  L7_2.widget = "next"
  L8_2 = {}
  L8_2.type = "modal"
  L8_2.name = "pvp_chest_opening"
  L8_2.widget = "next"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  A0_2.steps = L2_2
  A0_2.name = "advise_arena"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = nil
  L3_2 = true
  L4_2 = 1
  L5_2 = L3_1.pvp_arena_chest_slots
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2.model
    L8_2 = L8_2.pvp_arena_chests
    L8_2 = L8_2[L7_2]
    L10_2 = L8_2
    L9_2 = L8_2.get_state
    L11_2 = L1_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L3_1.pvp_arena_chest_state
    L10_2 = L10_2.opened
    if L9_2 == L10_2 then
      return L7_2
    end
    L10_2 = L3_1.pvp_arena_chest_state
    L10_2 = L10_2.closed
    if L9_2 ~= L10_2 then
      L10_2 = L3_1.pvp_arena_chest_state
      L10_2 = L10_2.empty
      if L9_2 ~= L10_2 then
        L3_2 = false
        L2_2 = nil
      end
    end
    L10_2 = L3_1.pvp_arena_chest_state
    L10_2 = L10_2.closed
    if L9_2 == L10_2 and L3_2 and not L2_2 then
      L2_2 = L7_2
    end
  end
  return L2_2
end

L14_1.get_ready_or_closed_chest = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L14_1.get_ready_or_closed_chest
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2.gui
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "chest_container"
    L6_2 = L2_2
    L5_2 = L5_2 .. L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2 or L4_2
    if L3_2 then
      L4_2 = L3_2.absoluteRect
    end
    return L4_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.get_fight_rect
    L3_2 = L3_2(L4_2)
    return L3_2
  end
end

L14_1.get_chest_or_fight_rect = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A0_2.context
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.check_area_unlock
  L7_2 = "pvp"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = A0_2.context
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = A0_2.context
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  if L5_2 and 0 < L5_2 then
    L6_2 = nil
    return L6_2
  end
  L6_2 = L14_1.baseclass
  L6_2 = L6_2.lookup_step
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  if not L6_2 then
    L7_2 = nil
    return L7_2
  end
  L7_2 = {}
  L7_2.type = "modal_exit"
  L7_2.name = A2_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.root
    L2_3 = L1_3
    L1_3 = L1_3.findSkinWidget
    L3_3 = "Button"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3 = L1_3.absoluteRect
    return L1_3
  end
  
  L7_2.func = L8_2
  if A2_2 == "ArenaScene" then
    L8_2 = A3_2.process_chest_action
    if not L8_2 then
      L8_2 = L14_1.get_ready_or_closed_chest
      L9_2 = A0_2.context
      L8_2 = L8_2(L9_2)
      if L8_2 then
        return L6_2
      end
    end
    L8_2 = A3_2.last_result
    if not L8_2 then
      return L6_2
    end
    L8_2 = A0_2.context
    L8_2 = L8_2.model
    L8_2 = L8_2.user
    L8_2 = L8_2.pvp_arena
    L8_2 = L8_2.training_progress
    if L8_2 < 3 then
      L8_2 = A3_2.last_result
      L9_2 = L3_1.battle_result_code
      L9_2 = L9_2.win
      if L8_2 == L9_2 then
        return L6_2
      end
    end
    L8_2 = L12_1.is_advisor_available
    L9_2 = A0_2.context
    L8_2 = L8_2(L9_2)
    if not L8_2 then
      return L6_2
    end
    L8_2 = {}
    L8_2.type = "scene_exit"
    L8_2.name = A2_2
    
    function L9_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_3.gui
      L2_3 = L1_3
      L1_3 = L1_3.findSkinWidget
      L3_3 = "close"
      L1_3 = L1_3(L2_3, L3_3)
      L1_3 = L1_3.absoluteRect
      return L1_3
    end
    
    L8_2.func = L9_2
    return L8_2
  elseif A2_2 == "pvp_arena_chest_info" then
    L8_2 = A3_2.action
    if L8_2 == "start_open_chest" then
      return L6_2
    end
    return L7_2
  elseif A2_2 == "chest_opening" and A4_2 ~= "advise_arena" then
    L8_2 = nil
    return L8_2
  end
  return L6_2
end

L14_1.lookup_step = L15_1
L15_1 = L0_1.class
L16_1 = L11_1
L15_1 = L15_1(L16_1)

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L15_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = {}
  L3_2.type = "scene"
  L3_2.name = "DungeonScene"
  L4_2 = L15_1.get_portal_rect
  L3_2.func = L4_2
  L2_2[1] = L3_2
  A0_2.steps = L2_2
  A0_2.name = "advise_dungeon"
end

L15_1._init = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.check_area_unlock
  L3_2 = "dungeon"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2.model
  L1_2 = L1_2.stages
  L2_2 = L9_1
  L2_2 = L2_2 + 1
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.is_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_unlocked
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = false
      return L2_2
    end
  end
  L2_2 = true
  return L2_2
end

L15_1.is_advisor_available = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L15_1.is_advisor_available
  L5_2 = A0_2.context
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = nil
    return L4_2
  end
  L4_2 = L15_1.baseclass
  L4_2 = L4_2.lookup_step
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  return L4_2
end

L15_1.lookup_step = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.map
  L3_2 = L2_2
  L2_2 = L2_2.find_building
  L4_2 = "portal"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_screen_rect
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.y
    L5_2 = L3_2.height
    L4_2 = L4_2 - L5_2
    L5_2 = L3_2.x
    L6_2 = L3_2.width
    L6_2 = L6_2 / 2
    L5_2 = L5_2 - L6_2
    L6_2 = {}
    L6_2.left = L5_2
    L6_2.top = L4_2
    L7_2 = L3_2.width
    L6_2.width = L7_2
    L7_2 = L3_2.height
    L6_2.height = L7_2
    return L6_2
  end
  L3_2 = nil
  return L3_2
end

L15_1.get_portal_rect = L16_1
L16_1 = L0_1.class
L16_1 = L16_1()

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = L13_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L12_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L14_1
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L15_1
  L7_2 = A1_2
  L6_2, L7_2 = L6_2(L7_2)
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  A0_2.factories = L2_2
  A0_2.current_advise = nil
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L5_2 = ipairs
  L6_2 = A0_2.factories
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.create_advise
    L12_2 = A1_2
    L13_2 = A2_2
    L14_2 = A3_2
    L15_2 = A4_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    if L10_2 then
      L11_2 = log
      L11_2 = L11_2.debug
      L12_2 = "advisor: advise is created"
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
      return L10_2
    end
  end
  L5_2 = nil
  return L5_2
end

L16_1.create_advise = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_advise
  if L2_2 then
    L2_2 = next
    L3_2 = L2_1.stack
    L2_2 = L2_2(L3_2)
    if not L2_2 then
      L2_2 = A0_2.current_advise
      L3_2 = L2_2
      L2_2 = L2_2.update
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
    else
      L2_2 = A0_2.current_advise
      L3_2 = L2_2
      L2_2 = L2_2.fade_out
      L2_2(L3_2)
    end
  end
end

L16_1.update = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.on_modals_changed
  L3_2 = A0_2.store_type
  L4_2 = A0_2.store_name
  L5_2 = A0_2.store_modal
  L1_2(L2_2, L3_2, L4_2, L5_2)
end

L16_1.reinit = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.current_advise
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_advise
  L1_2 = L1_2.branch
  L2_2 = A0_2.current_advise
  L2_2 = L2_2.fader
  L2_2 = L2_2 ~= nil
  L3_2 = A0_2.current_advise
  L4_2 = L3_2
  L3_2 = L3_2.deinit
  L3_2(L4_2)
  A0_2.current_advise = nil
  L3_2 = A0_2.store_type
  if L3_2 then
    L3_2 = A0_2.store_name
    if L3_2 then
      L3_2 = A0_2.store_modal
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.create_advise
        L5_2 = A0_2.store_type
        L6_2 = A0_2.store_name
        L7_2 = A0_2.store_modal
        L8_2 = L1_2
        L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
        A0_2.current_advise = L3_2
        if L2_2 then
          L3_2 = A0_2.current_advise
          if L3_2 then
            L3_2 = A0_2.current_advise
            L3_2.time_to_show = 0
            L3_2 = A0_2.current_advise
            L4_2 = L6_1
            L3_2.timer = L4_2
          end
        end
      end
    end
  end
end

L16_1.handle_screen_resize = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "advisor:on_modals_changed"
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = nil
  A0_2.store_type = A1_2
  A0_2.store_name = A2_2
  A0_2.store_modal = A3_2
  L5_2 = A0_2.current_advise
  if L5_2 then
    L5_2 = A0_2.current_advise
    L5_2 = L5_2.was_shown
    if L5_2 then
      L5_2 = A0_2.current_advise
      L4_2 = L5_2.branch
    end
    L5_2 = A0_2.current_advise
    L6_2 = L5_2
    L5_2 = L5_2.deinit
    L5_2(L6_2)
    A0_2.current_advise = nil
  end
  L6_2 = A0_2
  L5_2 = A0_2.create_advise
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2.current_advise = L5_2
  L5_2 = A0_2.current_advise
  if L5_2 then
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "advisor: advise is initialized"
    L7_2 = "branch"
    L8_2 = A0_2.current_advise
    L8_2 = L8_2.branch
    L9_2 = "timer"
    L10_2 = A0_2.current_advise
    L10_2 = L10_2.time_to_show
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
end

L16_1.on_modals_changed = L17_1
L17_1 = L0_1.class
L18_1 = L10_1
L17_1 = L17_1(L18_1)

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.time_to_show = 0
  A0_2.rect = A1_2
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.fader
  if L1_2 then
    return
  end
  L1_2 = A0_2.was_shown
  if L1_2 then
    return
  end
  A0_2.timer = nil
  L1_2 = L1_1
  L1_2 = L1_2()
  A0_2.fader = L1_2
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide_hole_widget
  L1_2(L2_2)
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.show_pointer
  L3_2 = A0_2.rect
  L1_2(L2_2, L3_2)
  A0_2.was_shown = true
end

L17_1.show_pointer = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.show_advise
  L4_2 = A1_2.absoluteRect
  L2_2(L3_2, L4_2)
end

L16_1.show_btn_advise = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.last_align
  if L1_2 then
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.align_hole
    L3_2 = A0_2.last_align
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.last_show
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.show
    L3_2 = A0_2.last_show
    L4_2 = A0_2.show_args
    L1_2(L2_2, L3_2, L4_2)
  end
  L1_2 = A0_2.last_element_type
  if L1_2 == "rect" then
    L2_2 = A0_2
    L1_2 = A0_2.make_rect_advice
    L3_2 = A0_2.last_rect
    L1_2(L2_2, L3_2)
  else
    L1_2 = A0_2.last_element_type
    if L1_2 == "point" then
      L2_2 = A0_2
      L1_2 = A0_2.show_pointer
      L3_2 = A0_2.last_rect
      L4_2 = A0_2.pointer_type
      L1_2(L2_2, L3_2, L4_2)
    else
      L1_2 = A0_2.last_element_type
      if L1_2 == "building" then
        L2_2 = A0_2
        L1_2 = A0_2.make_rect_advice
        L3_2 = A0_2.last_rect
        L4_2 = A0_2.last_build_num
        L5_2 = true
        L1_2(L2_2, L3_2, L4_2, L5_2)
      end
    end
  end
  L1_2 = A0_2.last_scale
  if L1_2 then
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.scale_hole
    L3_2 = A0_2.last_scale
    L1_2(L2_2, L3_2)
  end
  L1_2 = A0_2.last_task_building
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.make_rect_task
    L3_2 = A0_2.last_task_building
    L4_2 = A0_2.margins
    L4_2 = L4_2[1]
    L5_2 = A0_2.margins
    L5_2 = L5_2[2]
    L6_2 = A0_2.margins
    L6_2 = L6_2[3]
    L7_2 = A0_2.margins
    L7_2 = L7_2[4]
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
  L1_2 = A0_2.last_text
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.show_popup
    L3_2 = A0_2.last_text
    L3_2 = L3_2[1]
    L4_2 = A0_2.last_text
    L4_2 = L4_2[2]
    L5_2 = A0_2.last_text
    L5_2 = L5_2[3]
    L6_2 = A0_2.last_text
    L6_2 = L6_2[4]
    L7_2 = A0_2.last_text
    L7_2 = L7_2[5]
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L16_1.recreate_last = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  A0_2.last_rect = nil
  A0_2.last_text = nil
  A0_2.last_show = nil
  A0_2.last_align = nil
  A0_2.last_scale = nil
  A0_2.show_args = nil
  A0_2.last_task_building = nil
  A0_2.margins = nil
  A0_2.pointer_type = false
  A0_2.last_build_num = nil
  A0_2.last_element_type = ""
  L1_2 = A0_2.fader
  if L1_2 then
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.hide
    L1_2(L2_2)
  end
end

L16_1.hide = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L5_2 = A0_2
  L4_2 = A0_2.fader_check
  L4_2(L5_2)
  if A3_2 then
    L4_2 = A0_2.fader
    L5_2 = L4_2
    L4_2 = L4_2.show_rect
    L7_2 = A1_2
    L6_2 = A1_2.get_building_rect
    L8_2 = A2_2
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2)
    A0_2.last_element_type = "building"
    A0_2.last_build_num = A2_2
  else
    L4_2 = A0_2.fader
    L5_2 = L4_2
    L4_2 = L4_2.show_rect
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    A0_2.last_element_type = "rect"
  end
  A0_2.last_rect = A1_2
end

L16_1.make_rect_advice = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L7_2 = A0_2
  L6_2 = A0_2.fader_check
  L6_2(L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.get_screen_rect
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = L6_2.x
  L8_2 = L8_2 + A2_2
  L9_2 = L6_2.y
  L9_2 = L9_2 + A3_2
  L10_2 = L6_2.width
  L10_2 = L10_2 + A4_2
  L11_2 = L6_2.height
  L11_2 = L11_2 + A5_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L8_2 = A0_2.fader
  L9_2 = L8_2
  L8_2 = L8_2.show_rect
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  A0_2.last_task_building = A1_2
  L8_2 = {}
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  A0_2.margins = L8_2
end

L16_1.make_rect_task = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L7_2 = A0_2
  L6_2 = A0_2.fader_check
  L6_2(L7_2)
  A0_2.last_text = nil
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L11_2 = A5_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  A0_2.last_text = L6_2
  if A5_2 then
    L6_2 = A0_2.fader
    L7_2 = L6_2
    L6_2 = L6_2.show_popup
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2.absoluteRect
    L11_2 = A4_2
    L12_2 = A5_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L6_2 = A0_2.fader
    L7_2 = L6_2
    L6_2 = L6_2.show_popup
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L11_2 = A4_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L16_1.show_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  if L1_2 then
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.hide_pointer
    L1_2(L2_2)
  end
end

L16_1.hide_pointer = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = A0_2.fader
  if not L1_2 then
    L1_2 = L1_1
    L1_2 = L1_2()
    A0_2.fader = L1_2
  end
end

L16_1.fader_check = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.fader_check
  L3_2(L4_2)
  if A2_2 then
    L3_2 = A0_2.fader
    L4_2 = L3_2
    L3_2 = L3_2.show_pointer
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    A0_2.pointer_type = true
  else
    L3_2 = A0_2.fader
    L4_2 = L3_2
    L3_2 = L3_2.show_pointer_on_widget
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    A0_2.pointer_type = false
  end
  A0_2.last_rect = A1_2
  A0_2.last_element_type = "point"
end

L16_1.show_pointer = L18_1

function L18_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.fader_check
  L2_2(L3_2)
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.show
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = (...)
  A0_2.show_args = L2_2
  A0_2.last_show = A1_2
end

L16_1.show = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.fader_check
  L3_2(L4_2)
  L3_2 = A0_2.fader
  L4_2 = L3_2
  L3_2 = L3_2.align_hole
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.last_align = A1_2
end

L16_1.align_hole_widget = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.fader_check
  L2_2(L3_2)
  L2_2 = A0_2.fader
  L3_2 = L2_2
  L2_2 = L2_2.scale_hole
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.last_scale = A1_2
end

L16_1.scale_hole = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fader_check
  L1_2(L2_2)
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.wait_hole
  L1_2(L2_2)
end

L16_1.wait_hole = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fader_check
  L1_2(L2_2)
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.hide_hole_widget
  L1_2(L2_2)
end

L16_1.hide_hole_widget = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fader_check
  L1_2(L2_2)
  L1_2 = A0_2.fader
  L2_2 = L1_2
  L1_2 = L1_2.force_hide_pointer
  L1_2(L2_2)
end

L16_1.force_hide_pointer = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.fader
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.hide
    L1_2(L2_2)
    L1_2 = A0_2.fader
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.fader = nil
  end
end

L16_1.close = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.current_advise
  if L2_2 then
    L2_2 = A0_2.current_advise
    L3_2 = L2_2
    L2_2 = L2_2.deinit
    L2_2(L3_2)
    A0_2.current_advise = nil
  end
  L2_2 = L17_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  A0_2.current_advise = L2_2
end

L16_1.show_advise = L18_1
return L16_1
