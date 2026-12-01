local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "utils.animation"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "manual_modal"

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/manual/window.layout"
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.send_open_stat
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_sections_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_manual_section
  L1_2(L2_2)
end

L4_1.on_show = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show_modal
  L1_2()
  L2_2 = A0_2
  L1_2 = A0_2.redraw_advices_list
  L1_2(L2_2)
end

L4_1.on_show_modal = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = "window_show"
  L2_2.k1 = "manual"
  L2_2.type = L1_2
  L2_2[1] = L3_2
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "window"
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
end

L4_1.send_open_stat = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = require
  L2_2 = "client.manual_advices"
  L1_2 = L1_2(L2_2)
  A0_2.sections_data = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list_sections"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.sections_data
  L2_2.sections_data = L3_2
  L2_2.window = A0_2
  L2_2.list = L1_2
  L3_2 = A0_2.sections_data
  L3_2 = #L3_2
  L4_2 = 1
  L5_2 = -1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.sections_data
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.need_show_check
    if L8_2 then
      L8_2 = L7_2.need_show_check
      L8_2 = L8_2()
      if not L8_2 then
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = L2_2.sections_data
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L3_2 = L2_2.sections_data
  L3_2 = L3_2[1]
  A0_2.current_section = L3_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.sections_data
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.sections_data
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "section"
    L4_3 = L4_3(L5_3, L6_3)
    if L4_3 then
      L5_3 = A0_3.window
      L5_3 = L5_3.current_section
      if A2_3 == L5_3 then
        L4_3.stateSelected = true
        L5_3 = A0_3._current_section_btn
        if not L5_3 then
          A0_3._current_section_btn = L4_3
        end
      else
        L4_3.stateSelected = false
      end
      L5_3 = TRSTR
      L6_3 = "wiki."
      L7_3 = A2_3.type
      L8_3 = ".name"
      L6_3 = L6_3 .. L7_3 .. L8_3
      L5_3 = L5_3[L6_3]
      L4_3.caption = L5_3
      L6_3 = L4_3
      L5_3 = L4_3.eventMouseButtonClick
      
      function L7_3(A0_4)
        local L1_4, L2_4, L3_4, L4_4, L5_4
        if A0_4 then
          L1_4 = A0_3
          L2_4 = L1_4
          L1_4 = L1_4.onItemClick
          L3_4 = A2_3
          L4_4 = A3_3.index
          L5_4 = A0_4
          L1_4(L2_4, L3_4, L4_4, L5_4)
        end
      end
      
      L5_3(L6_3, L7_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3._current_section_btn
    L2_3.stateSelected = false
    L3_3 = A1_3
    L2_3 = A1_3.findWidget
    L4_3 = "section"
    L2_3 = L2_3(L3_3, L4_3)
    A0_3._current_section_btn = L2_3
    L2_3 = A0_3._current_section_btn
    L2_3.stateSelected = true
  end
  
  L2_2.on_change_section = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L4_3 = A1_3
    L3_3 = A1_3.createWidget
    L5_3 = "XButton"
    L6_3 = "nx_top_button"
    L7_3 = MyGUI
    L7_3 = L7_3.IntCoord
    L8_3 = 7
    L9_3 = 3
    L10_3 = 170
    L11_3 = 30
    L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
    L8_3 = MyGUI
    L8_3 = L8_3.Align
    L9_3 = "Center"
    L8_3 = L8_3(L9_3)
    L9_3 = "section"
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L5_3 = L3_3
    L4_3 = L3_3.setProperty
    L6_3 = "CancelScroll"
    L7_3 = false
    L4_3(L5_3, L6_3, L7_3)
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    if A3_3 then
      L4_3 = A0_3.window
      L4_3 = L4_3.current_section
      if L4_3 ~= A1_3 then
        L5_3 = A0_3
        L4_3 = A0_3.on_change_section
        L6_3 = A3_3
        L4_3(L5_3, L6_3)
        L4_3 = A0_3.window
        L5_3 = A1_3 or L5_3
        if not A1_3 then
          L6_3 = A0_3
          L5_3 = A0_3.getItemData
          L7_3 = A2_3
          L5_3 = L5_3(L6_3, L7_3)
        end
        L4_3.current_section = L5_3
        L4_3 = A0_3.window
        L5_3 = L4_3
        L4_3 = L4_3.fill_manual_section
        L4_3(L5_3)
      end
    end
  end
  
  L2_2.onItemClick = L3_2
  L1_2.delegate = L2_2
end

L4_1.fill_sections_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.current_section
  L1_2 = L1_2.advices
  L2_2 = pairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L6_2.priority = 1
    L7_2 = L6_2.action
    if L7_2 then
      L7_2 = L6_2.action
      L8_2 = L7_2
      L7_2 = L7_2.is_enabled
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L6_2.priority = 2
      end
      L8_2 = L7_2 or L8_2
      if L7_2 then
        L8_2 = L6_2.action
        L9_2 = L8_2
        L8_2 = L8_2.is_available
        L8_2 = L8_2(L9_2)
      end
      if L8_2 then
        L6_2.priority = 4
      end
    else
      L6_2.priority = 3
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L2_2(L3_2, L4_2)
end

L4_1.sort_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.sort_items
  L1_2(L2_2)
  L1_2 = A0_2.current_section
  L2_2 = L1_2.type
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "top_info"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "wiki."
  L7_2 = L2_2
  L8_2 = ".header"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "wiki."
  L7_2 = L2_2
  L8_2 = ".description"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L4_2.textSize
  L6_2 = L6_2.height
  L7_2 = 40
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.position
  L6_2 = L6_2.top
  L6_2 = L6_2 + L5_2
  L6_2 = L6_2 + 8
  L7_2 = L3_2.size
  L7_2 = L7_2.height
  L7_2 = L7_2 - L6_2
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "list_advices"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = MyGUI
  L9_2 = L9_2.IntCoord
  L10_2 = L8_2.left
  L11_2 = L6_2
  L12_2 = L8_2.size
  L12_2 = L12_2.width
  L13_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
  L8_2.coord = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L8_2.canvasSize
  L10_2 = L10_2.width
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.canvasSize = L9_2
  L9_2 = L1_2.advices
  if not L9_2 then
    L9_2 = {}
  end
  A0_2.advices_data = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.setup_icon
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.fill_advices_items
  L9_2(L10_2)
end

L4_1.fill_manual_section = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "manual_anim"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/wiki_icon.nxa"
  L4_2.scale = 0.46
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.skeleton = L3_2
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Talk"
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.AddAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = 15
  L6_2 = 25
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L3_2.transform
  L5_2.Translate = L4_2
  L6_2 = L1_2
  L5_2 = L1_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
  L2_2.object = L1_2
end

L4_1.setup_icon = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list_advices"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = A0_2.advices_data
  L2_2.advices_data = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.advices_data
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.advices_data
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L2_3 = A1_3.text
    if L2_3 then
      L2_3 = A1_3.text
      return L2_3
    end
    L2_3 = A0_3.window
    L2_3 = L2_3.current_section
    L2_3 = L2_3.type
    L3_3 = nil
    L4_3 = A1_3.action
    if L4_3 then
      L4_3 = TRSTR
      L5_3 = "wiki."
      L6_3 = L2_3
      L7_3 = ".advices."
      L8_3 = A1_3.action
      L8_3 = L8_3.name
      L5_3 = L5_3 .. L6_3 .. L7_3 .. L8_3
      L3_3 = L4_3[L5_3]
    else
      L4_3 = A1_3.actions
      if L4_3 then
        L4_3 = A1_3.actions
        L4_3 = L4_3[1]
        L5_3 = TRSTR
        L6_3 = "wiki."
        L7_3 = L2_3
        L8_3 = ".advices."
        L9_3 = L4_3.name
        L6_3 = L6_3 .. L7_3 .. L8_3 .. L9_3
        L3_3 = L5_3[L6_3]
      end
    end
    return L3_3
  end
  
  L2_2.setup_text = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = ""
    L3_3 = A1_3.lock_text
    if L3_3 then
      L2_3 = A1_3.lock_text
    else
      L3_3 = A1_3.unlock_level
      if L3_3 then
        L3_3 = L0_1.format
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3["wiki.unlock_when_format"]
        L6_3 = A1_3.unlock_level
        L4_3.level = L6_3
        L4_3[1] = L5_3
        L3_3 = L3_3(L4_3)
        L2_3 = L3_3
      end
    end
    return L2_3
  end
  
  L2_2.setup_close_text = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "advice_text"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "close_text"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "go_btn"
    L5_3 = L5_3(L6_3, L7_3)
    if A2_3 then
      L6_3 = "#ffffff"
      if L6_3 then
        goto lbl_16
      end
    end
    L6_3 = "#808080"
    ::lbl_16::
    L3_3.textColour = L6_3
    if A2_3 then
      L6_3 = "#ffffff"
      if L6_3 then
        goto lbl_23
      end
    end
    L6_3 = "#808080"
    ::lbl_23::
    L4_3.textColour = L6_3
    L5_3.stateSelected = A2_3
  end
  
  L2_2.setup_enable = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L5_3 = A1_3
    L4_3 = A1_3.findWidget
    L6_3 = "advice_text"
    L4_3 = L4_3(L5_3, L6_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "close_text"
    L5_3 = L5_3(L6_3, L7_3)
    L7_3 = A0_3
    L6_3 = A0_3.setup_text
    L8_3 = A2_3
    L6_3 = L6_3(L7_3, L8_3)
    L4_3.caption = L6_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "go_btn"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.action
    if L7_3 then
      L7_3 = A2_3.action
      L8_3 = L7_3
      L7_3 = L7_3.is_enabled
      L7_3 = L7_3(L8_3)
      L8_3 = L7_3 or L8_3
      if L7_3 then
        L8_3 = A2_3.no_bnt
        L8_3 = not L8_3
      end
      L6_3.visible = L8_3
      L8_3 = A2_3.btn_text
      if not L8_3 then
        L8_3 = TRSTR
        L8_3 = L8_3.GO_TO
      end
      L6_3.caption = L8_3
      L8_3 = not L7_3
      L5_3.visible = L8_3
      if not L7_3 then
        L9_3 = A0_3
        L8_3 = A0_3.setup_close_text
        L10_3 = A2_3.action
        L8_3 = L8_3(L9_3, L10_3)
        L5_3.caption = L8_3
      end
      L8_3 = MyGUI
      L8_3 = L8_3.IntSize
      L9_3 = A2_3.no_bnt
      if L9_3 then
        L9_3 = 290
        if L9_3 then
          goto lbl_48
        end
      end
      L9_3 = 210
      ::lbl_48::
      L10_3 = L4_3.height
      L8_3 = L8_3(L9_3, L10_3)
      L4_3.size = L8_3
      L8_3 = L7_3 or L8_3
      if L7_3 then
        L8_3 = A2_3.action
        L9_3 = L8_3
        L8_3 = L8_3.is_available
        L8_3 = L8_3(L9_3)
      end
      L10_3 = A0_3
      L9_3 = A0_3.setup_enable
      L11_3 = A1_3
      L12_3 = L8_3
      L9_3(L10_3, L11_3, L12_3)
      L10_3 = L6_3
      L9_3 = L6_3.eventMouseButtonClick
      
      function L11_3(A0_4)
        local L1_4, L2_4
        L1_4 = A0_4.stateSelected
        if L1_4 then
          L1_4 = A2_3.action
          L2_4 = L1_4
          L1_4 = L1_4.execute
          L1_4(L2_4)
        else
          L1_4 = A2_3.action
          L2_4 = L1_4
          L1_4 = L1_4.execute_no_active
          L1_4(L2_4)
        end
      end
      
      L9_3(L10_3, L11_3)
    else
      L6_3.visible = false
      L5_3.visible = false
      L7_3 = MyGUI
      L7_3 = L7_3.IntSize
      L8_3 = 274
      L9_3 = L4_3.height
      L7_3 = L7_3(L8_3, L9_3)
      L4_3.size = L7_3
      L8_3 = A0_3
      L7_3 = A0_3.setup_enable
      L9_3 = A1_3
      L10_3 = true
      L7_3(L8_3, L9_3, L10_3)
    end
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = MyGUI
    L3_3 = L3_3.LayoutManager
    L3_3 = L3_3.getInstancePtr
    L3_3 = L3_3()
    L4_3 = L3_3
    L3_3 = L3_3.loadLayout
    L5_3 = "ui/manual/advice_cell.layout"
    L6_3 = ""
    L7_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    L3_3 = L3_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  L1_2.delegate = L2_2
  L4_2 = L1_2
  L3_2 = L1_2.scrollToWidget
  L6_2 = L1_2
  L5_2 = L1_2.findWidget
  L7_2 = "cell"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L4_1.fill_advices_items = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list_advices"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.redrawAllItems
  L2_2(L3_2)
end

L4_1.redraw_advices_list = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.redraw_advices_list
  L2_2(L3_2)
end

L4_1.process_events = L5_1
return L4_1
