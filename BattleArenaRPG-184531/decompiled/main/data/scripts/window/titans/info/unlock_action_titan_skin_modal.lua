local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.utils"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.attribs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.scene_manager"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.titans.info.new_skin_modal"
L8_1 = L8_1(L9_1)
L9_1 = {}
L10_1 = {}
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "unlock_action_titan_skin"

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L11_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/titans/unlock_skin.layout"
  A0_2.hero = A1_2
  A0_2.skin_id = A2_2
  L4_2 = type
  L5_2 = A3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L4_2 = A3_2.name
    A0_2._action = L4_2
    L4_2 = A3_2.special_text
    A0_2._special_text = L4_2
    L4_2 = A3_2.wnd_type
    A0_2._wnd_type = L4_2
    L4_2 = A3_2.do_action
    A0_2._do_action = L4_2
    L4_2 = A3_2.wnd_action
    A0_2._wnd_action = L4_2
  else
    A0_2._action = A3_2
  end
  A0_2._time = 0
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.window_animation_completed = nil
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "close"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.animation_started
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_buttons
  L1_2(L2_2)
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_hero
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = 0.5
    L0_3(L1_3)
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "close"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.visible = true
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.animation_completed
    L0_3(L1_3)
    A0_2.window_animation_completed = true
  end
  
  L1_2(L2_2, L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = L8_1.fill_text_info
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.setup_hero_back
  L3_2 = L1_2.bg_name
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "background_obj"
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L2_2 = 0
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_desc_attribs"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = L6_1.attrib_names
  L5_2 = L1_2.skin_template_def
  L5_2 = L5_2.levels
  L5_2 = #L5_2
  L6_2 = L1_2.skin_template_def
  L6_2 = L6_2.levels
  L6_2 = L6_2[L5_2]
  L7_2 = ipairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2
    L13_2 = "_INC"
    L12_2 = L12_2 .. L13_2
    L12_2 = L6_2[L12_2]
    if not L12_2 then
      L12_2 = 0
    end
    if 0 < L12_2 then
      L14_2 = L3_2
      L13_2 = L3_2.createWidget
      L15_2 = "TextBox"
      L16_2 = "nx_label_h3_ol"
      L17_2 = MyGUI
      L17_2 = L17_2.IntCoord
      L18_2 = 0
      L19_2 = L2_2
      L20_2 = 240
      L21_2 = 15
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = MyGUI
      L18_2 = L18_2.Align
      L18_2 = L18_2.parse
      L19_2 = "Left Top"
      L18_2 = L18_2(L19_2)
      L19_2 = ""
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      L14_2 = MyGUI
      L14_2 = L14_2.Align
      L14_2 = L14_2.parse
      L15_2 = "Center VCenter"
      L14_2 = L14_2(L15_2)
      L13_2.textAlign = L14_2
      L15_2 = L13_2
      L14_2 = L13_2.setProperty
      L16_2 = "TextOutlineColour"
      L17_2 = "#000000"
      L14_2(L15_2, L16_2, L17_2)
      L14_2 = L0_1.format
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["hero_skin.attrib_up_to"]
      L17_2 = TRSTR
      L18_2 = "ATTR_"
      L19_2 = L11_2
      L18_2 = L18_2 .. L19_2
      L17_2 = L17_2[L18_2]
      L15_2.attrib_name = L17_2
      L15_2.color = "#ffea70"
      L15_2.value = L12_2
      L15_2.max_value = ""
      L15_2[1] = L16_2
      L14_2 = L14_2(L15_2)
      L13_2.caption = L14_2
      L2_2 = L2_2 + 15
    end
  end
  L7_2 = L3_2.size
  L7_2.height = L2_2
  L3_2.size = L7_2
end

L11_1.setup_ui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "upgrade"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.change_button_skin
  L3_2 = L1_2
  L4_2 = "nx_common_green_button"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.GET
  L1_2.caption = L2_2
  L2_2 = L2_1.setup_button_click
  L3_2 = L1_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.go_to_action
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._action
  L3_2 = L10_1[L3_2]
  if not L3_2 then
    L4_2 = A0_2._action
    L5_2 = A0_2._special_text
    if L5_2 then
      L4_2 = A0_2._special_text
    end
    L5_2 = TRSTR
    L6_2 = "action."
    L7_2 = L4_2
    L8_2 = ".title"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L3_2 = L5_2[L6_2]
    L5_2 = A0_2._action
    L5_2 = L9_1[L5_2]
    if L5_2 then
      L6_2 = L5_2.get_unlock_skin_name
      if L6_2 then
        L6_2 = L5_2.get_unlock_skin_name
        L6_2 = L6_2()
        L3_2 = L6_2
      end
    end
  end
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["skin.available_in_action"]
  L7_2 = "#ffea70"
  L8_2 = L3_2
  L9_2 = "#ffffff"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2.action_name = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L2_2.caption = L4_2
  L2_2.visible = true
end

L11_1.setup_buttons = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.titans_skins
  L1_2 = L1_2.by_id
  L2_2 = A0_2.skin_id
  L1_2 = L1_2[L2_2]
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.get_animations_info
  L4_2 = L1_2.skelet
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.scale
  A0_2.scale_hero = L2_2
  L2_2 = L8_1.show_hero
  L3_2 = A0_2
  L4_2 = {}
  L5_2 = L1_2.hero_id
  L4_2.hero_id = L5_2
  L5_2 = L1_2.type
  L4_2.type = L5_2
  L5_2 = L1_2.skelet
  L4_2.skelet = L5_2
  L5_2 = L1_2.bg_name
  L4_2.bg_name = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.animation
  A0_2.skeleton = L2_2
end

L11_1.show_hero = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.animation_started = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.animation_completed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = nil
  L2_2 = A0_2._action
  if L2_2 == "titans_pve" then
    L3_2 = A0_2
    L2_2 = A0_2.show_titans_pve_event
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.close
    L2_2(L3_2)
    return
  end
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.show
    L2_2(L3_2)
    L2_2 = A0_2._do_action
    if L2_2 then
      L2_2 = load
      L3_2 = A0_2._do_action
      L2_2 = L2_2(L3_2)
      L2_2()
    end
    L2_2 = A0_2._wnd_action
    if L2_2 then
      L2_2 = A0_2._wnd_action
      L2_2 = L1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2._wnd_action
        L2_2 = L1_2[L2_2]
        L3_2 = L1_2
        L2_2(L3_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.go_to_action = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_skin_donate_timer
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.update = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L2_2 = L3_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L3_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.actions
    L4_2 = L3_2
    L3_2 = L3_2.get
    L5_2 = A0_2._action
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L3_2.active
    if not L4_2 then
      L4_2 = A0_2.locked
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.close
        L4_2(L5_2)
      end
    end
  end
end

L11_1.update_skin_donate_timer = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window_animation_completed
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.close
    L1_2(L2_2)
  end
end

L11_1.on_window_close_pressed = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L11_1.on_close_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L7_1.current_scene
  if L1_2 then
    L2_2 = A0_2._wnd_action
    if L2_2 then
      L2_2 = L1_2.name
      if L2_2 == "TitansPveScene" then
        L2_2 = A0_2._wnd_action
        L2_2 = L1_2[L2_2]
        if L2_2 then
          L2_2 = A0_2._wnd_action
          L2_2 = L1_2[L2_2]
          L3_2 = L1_2
          L2_2(L3_2)
        end
      else
        L2_2 = L1_2.name
        if L2_2 == "TitansHomeScene" then
          L2_2 = A0_2._wnd_action
          L2_2 = L1_2[L2_2]
          if L2_2 then
            L2_2 = A0_2._wnd_action
            L2_2 = L1_2[L2_2]
            L3_2 = L1_2
            L2_2(L3_2)
        end
        else
          L2_2 = L3_1.instance
          L2_2 = L2_2.model
          L2_2 = L2_2.titans_pve
          L3_2 = L3_1.instance
          L4_2 = L3_2
          L3_2 = L3_2.server_time
          L3_2 = L3_2(L4_2)
          L5_2 = L2_2
          L4_2 = L2_2.is_active
          L6_2 = L3_2
          L4_2 = L4_2(L5_2, L6_2)
          if L4_2 then
            L5_2 = L1_2
            L4_2 = L1_2.drop_modals
            L4_2(L5_2)
            L4_2 = L7_1
            L5_2 = L4_2
            L4_2 = L4_2.present
            L6_2 = "TitansPveScene"
            L7_2 = {}
            L8_2 = A0_2._wnd_action
            L7_2.do_show_wnd_action = L8_2
            L4_2(L5_2, L6_2, L7_2)
          end
        end
      end
    end
  end
end

L11_1.show_titans_pve_event = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.skeleton
  if L1_2 then
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.StartAnimation
    L3_2 = "ult"
    L4_2 = 1
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.skeleton
    L1_2 = L1_2.controller
    L2_2 = L1_2
    L1_2 = L1_2.AddAnimation
    L3_2 = "Idle"
    L4_2 = 0
    L1_2(L2_2, L3_2, L4_2)
  end
end

L11_1.on_hero_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_screen_resize
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1.resize_hero_back
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "background_obj"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L11_1.on_screen_resize = L12_1
return L11_1
