local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_fill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.money_get"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.busy_indicator"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = require
L11_1 = "ui.tab_page_base"
L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1 = L10_1(L11_1)
L9_1 = L9_1(L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
L9_1.name = "event"
L10_1 = {}
L10_1.halloween = "ui/guild/festive_event/halloween_event_tab.layout"
L10_1.cyberd = "ui/guild/festive_event/common_event_tab.layout"
L10_1.lunar = "ui/guild/festive_event/lunar_event_tab.layout"
L10_1.easter = "ui/guild/festive_event/easter_event_tab.layout"
L11_1 = {}
L11_1.halloween = "ui/guild/festive_event/halloween_element_item.layout"
L11_1.cyberd = "ui/guild/festive_event/halloween_element_item.layout"
L12_1 = {}
L12_1.nyear = "nyear_element_bg"

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2._reskin
  A0_2._reskin = L2_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A0_2._reskin
  L5_2 = L10_1[L5_2]
  if not L5_2 then
    L5_2 = L10_1.cyberd
  end
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = {}
  A0_2._elements = L2_2
end

L9_1._init = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "back_image"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/festive_event/"
  L5_2 = A0_2._reskin
  L6_2 = "/window_bg.nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.load_animation
  L1_2(L2_2)
  L1_2 = L8_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "busy"
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L2_2(L3_2, L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  A0_2.busy = L1_2
  L1_2 = A0_2._reskin
  L1_2 = L12_1[L1_2]
  if L1_2 then
    L2_2 = 1
    L3_2 = L2_1.festive_event_settings
    L3_2 = L3_2.festive_elements
    L4_2 = 1
    for L5_2 = L2_2, L3_2, L4_2 do
      L6_2 = A0_2.root
      L7_2 = L6_2
      L6_2 = L6_2.findWidget
      L8_2 = "el_"
      L9_2 = L5_2
      L8_2 = L8_2 .. L9_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.changeWidgetSkin
        L9_2 = L1_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_bp_panel_skins
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "top_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "top_panel_skin"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L4_2
      L5_2 = L4_2.changeWidgetSkin
      L7_2 = L2_2
      L5_2(L6_2, L7_2)
    end
  end
end

L9_1.create_ui_elements = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_content"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "apply_bnt"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L3_2 = "festive_event.apply."
  L4_2 = A0_2._reskin
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L9_1.on_show = L13_1
L13_1 = {}
L13_1.patrick = 0.5
L13_1.nyear = 0.5
L14_1 = {}
L14_1.nyear = -20
L14_1.magic_tree = 35
L15_1 = {}
L16_1 = {}
L16_1.x = -56
L16_1.y = -50
L15_1.patrick = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2._main_object
  if not L1_2 then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "object_scene"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = Sandbox
    L2_2 = L2_2.Container
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.GetTransformModificator
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2._reskin
    L4_2 = L14_1[L4_2]
    if not L4_2 then
      L4_2 = 0
    end
    L5_2 = Sandbox
    L5_2 = L5_2.Vector2f
    L6_2 = L1_2.width
    L6_2 = L6_2 * 0.5
    L7_2 = L1_2.height
    L7_2 = L7_2 * 0.5
    L7_2 = L7_2 + L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.Translate = L5_2
    L5_2 = A0_2._reskin
    L5_2 = L13_1[L5_2]
    if not L5_2 then
      L5_2 = 1
    end
    L6_2 = L3_1.load_skeleton_animation
    L7_2 = {}
    L8_2 = 0.5 * L5_2
    L7_2.scale = L8_2
    L8_2 = "/gamedata/art/festive_event_"
    L9_2 = A0_2._reskin
    L10_2 = ".nxa"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.skelet = L8_2
    L7_2.shared = true
    L6_2 = L6_2(L7_2)
    L1_2.object = L2_2
    L8_2 = L2_2
    L7_2 = L2_2.AddObject
    L9_2 = L6_2.container
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    L9_2 = L6_2.controller
    L7_2(L8_2, L9_2)
    A0_2._main_object = L6_2
    L7_2 = A0_2._reskin
    L7_2 = L15_1[L7_2]
    if L7_2 then
      L7_2 = Sandbox
      L7_2 = L7_2.Container
      L7_2 = L7_2()
      L9_2 = L7_2
      L8_2 = L7_2.GetTransformModificator
      L8_2 = L8_2(L9_2)
      L9_2 = A0_2._reskin
      L9_2 = L15_1[L9_2]
      L10_2 = Sandbox
      L10_2 = L10_2.Vector2f
      L11_2 = L9_2.x
      L12_2 = L9_2.y
      L10_2 = L10_2(L11_2, L12_2)
      L8_2.Translate = L10_2
      L10_2 = L3_1.load_skeleton_animation
      L11_2 = {}
      L12_2 = 0.5 * L5_2
      L11_2.scale = L12_2
      L12_2 = "/gamedata/art/festive_event_"
      L13_2 = A0_2._reskin
      L14_2 = "_fly.nxa"
      L12_2 = L12_2 .. L13_2 .. L14_2
      L11_2.skelet = L12_2
      L11_2.shared = true
      L10_2 = L10_2(L11_2)
      A0_2._fly_anim = L10_2
      L11_2 = L2_2
      L10_2 = L2_2.AddObject
      L12_2 = L7_2
      L10_2(L11_2, L12_2)
      L11_2 = L7_2
      L10_2 = L7_2.AddObject
      L12_2 = A0_2._fly_anim
      L12_2 = L12_2.container
      L10_2(L11_2, L12_2)
      L10_2 = A0_2.thread
      L11_2 = L10_2
      L10_2 = L10_2.AddThread
      L12_2 = A0_2._fly_anim
      L12_2 = L12_2.controller
      L10_2(L11_2, L12_2)
    end
  end
end

L9_1.load_animation = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2._reskin
  L1_2 = L11_1[L1_2]
  if not L1_2 then
    L1_2 = L11_1.halloween
  end
  L2_2 = 1
  L3_2 = L2_1.festive_event_settings
  L3_2 = L3_2.festive_elements
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "el_"
    L9_2 = L5_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = MyGUI
      L7_2 = L7_2.LayoutManager
      L7_2 = L7_2.getInstancePtr
      L7_2 = L7_2()
      L8_2 = L7_2
      L7_2 = L7_2.loadLayout
      L9_2 = L1_2
      L10_2 = ""
      L11_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = L7_2[1]
      L8_2 = L5_1.setup_button_click
      L9_2 = L7_2
      
      function L10_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_element_click
        L2_3 = L7_2
        L3_3 = L5_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L8_2(L9_2, L10_2)
      L8_2 = A0_2._elements
      L8_2[L5_2] = L7_2
    end
  end
  L2_2 = A0_2._reskin
  if L2_2 == "nyear" then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "reason_lable"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = "#0fe7ff"
    L4_2 = TRSTR
    L4_2 = L4_2["festive_event.cant_join.no_guild"]
    L3_2 = L3_2 .. L4_2
    L2_2.caption = L3_2
  end
end

L9_1.fill_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.window
  L1_2 = L1_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.can_join
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L1_1.instance
  L4_2 = 1
  L5_2 = L2_1.festive_event_settings
  L5_2 = L5_2.festive_elements
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2.model
    L8_2 = L8_2.inventory
    L9_2 = L8_2
    L8_2 = L8_2.get_festive_item_count
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = A0_2._elements
    L9_2 = L9_2[L7_2]
    if L9_2 then
      if L1_2 then
        L10_2 = "element_"
        L11_2 = L7_2
        L10_2 = L10_2 .. L11_2
        if L10_2 then
          goto lbl_28
        end
      end
      L10_2 = "element_disable"
      ::lbl_28::
      if L8_2 <= 0 then
        L10_2 = "element_disable"
      end
      L11_2 = L4_1.fill_festive_element
      L12_2 = L9_2
      L13_2 = {}
      L13_2.name = L10_2
      L14_2 = A0_2._reskin
      L13_2.reskin = L14_2
      L13_2.amount = L8_2
      L14_2 = {}
      L11_2(L12_2, L13_2, L14_2)
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_btn
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_main_object
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_guild_info
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_panel_update
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "object_info"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L1_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "apply_bnt"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L1_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reason_lable"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L1_2
  L4_2.visible = L5_2
end

L9_1.update_data = L16_1

function L16_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_data
  L1_2(L2_2)
end

L9_1.on_show_modal = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.window
  L1_2 = L1_2._controller
  L1_2 = L1_2.level
  L2_2 = 1
  L3_2 = nil
  if L1_2 then
    L4_2 = L2_1.festive_event_progress
    L4_2 = L4_2.by_level
    L4_2 = L4_2[L1_2]
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = 1
    L6_2 = A0_2.window
    L6_2 = L6_2._controller
    L6_2 = L6_2._current_action
    if L6_2 then
      L6_2 = A0_2.window
      L6_2 = L6_2._controller
      L6_2 = L6_2._current_action
      L6_2 = L6_2.def
      L5_2 = L6_2.max_anim_state
    end
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = L5_2
    L8_2 = L4_2.anim_state
    if not L8_2 then
      L8_2 = 1
    end
    L6_2 = L6_2(L7_2, L8_2)
    L2_2 = L6_2
    L6_2 = A0_2._main_object_anim
    L3_2 = L6_2 ~= L2_2 and L3_2
    A0_2._main_object_anim = L2_2
  end
  if L3_2 then
    L4_2 = A0_2._main_object
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "transition_"
    L7_2 = L3_2
    L8_2 = "_to_"
    L9_2 = L2_2
    L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2
    L7_2 = 1
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2._main_object
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.AddAnimation
    L6_2 = "idle_"
    L7_2 = L2_2
    L6_2 = L6_2 .. L7_2
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = "idle_"
    L5_2 = L2_2
    L4_2 = L4_2 .. L5_2
    L5_2 = A0_2._main_anim
    if L5_2 then
      L5_2 = A0_2._main_anim
      if L5_2 == L4_2 then
        goto lbl_79
      end
    end
    L5_2 = A0_2._main_object
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = L4_2
    L8_2 = 0
    L5_2(L6_2, L7_2, L8_2)
    A0_2._main_anim = L4_2
  end
  ::lbl_79::
end

L9_1.update_main_object = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.window
  L2_2 = L2_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.can_join
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L4_2 = L1_2
    L3_2 = L1_2.collection_is_ready
    L3_2 = L3_2(L4_2)
  end
  return L3_2
end

L9_1.get_need_notification = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_festive_item_count
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  if 0 < L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L9_2 = "festive_element."
    L10_2 = A0_2._reskin
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L9_2 = "\n"
    L10_2 = TRSTR
    L10_2 = L10_2["festive_event.find_element.halloween"]
    L8_2 = L8_2 .. L9_2 .. L10_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L9_2 = "festive_event.how_find_element."
    L10_2 = A0_2._reskin
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  end
end

L9_1.on_element_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.show_popup
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_popup = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L2_2 = A0_2.update_btn
  L2_2(L3_2)
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.window
  L3_2 = L3_2._controller
  L4_2 = L3_2
  L3_2 = L3_2.can_join
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.show_popup
    L7_2 = A1_2
    L8_2 = TRSTR
    L9_2 = "festive_event.cant_join."
    L10_2 = L4_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L5_2(L6_2, L7_2, L8_2)
  else
    L6_2 = L2_2
    L5_2 = L2_2.collection_is_ready
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A0_2
      L5_2 = A0_2.collect_elements
      L5_2(L6_2)
    else
      L6_2 = A0_2
      L5_2 = A0_2.show_popup
      L7_2 = A1_2
      L8_2 = TRSTR
      L9_2 = "festive_element.collect_all_elements."
      L10_2 = A0_2._reskin
      L9_2 = L9_2 .. L10_2
      L8_2 = L8_2[L9_2]
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L9_1.on_apply_bnt_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0.5
  L4_2 = A0_2.window
  L5_2 = L4_2
  L4_2 = L4_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A2_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A2_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L7_1.number_effect
      L6_3 = A0_2.thread
      L7_3 = L4_2
      L8_3 = nil
      L9_3 = L4_3
      L10_3 = L5_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L5_3 = L0_1.pause
      L6_3 = L3_2
      L5_3(L6_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L9_1.show_fly_popups = L16_1
L16_1 = {}
L17_1 = {}
L18_1 = 50
L19_1 = 30
L17_1[1] = L18_1
L17_1[2] = L19_1
L16_1.patrick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = 0.9
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "object_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2._reskin
  L3_2 = L16_1[L3_2]
  if not L3_2 then
    L3_2 = {}
    L4_2 = L2_2.width
    L4_2 = L4_2 * 0.5
    L5_2 = L2_2.height
    L5_2 = L5_2 * 0.5
    L3_2[1] = L4_2
    L3_2[2] = L5_2
  end
  L4_2 = {}
  L5_2 = L2_2.absoluteLeft
  L6_2 = L3_2[1]
  L5_2 = L5_2 + L6_2
  L6_2 = L2_2.absoluteTop
  L7_2 = L3_2[2]
  L6_2 = L6_2 + L7_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = 1
  L6_2 = L2_1.festive_event_settings
  L6_2 = L6_2.festive_elements
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2._elements
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = MyGUI
      L10_2 = L10_2.LayoutManager
      L10_2 = L10_2.getInstancePtr
      L10_2 = L10_2()
      L11_2 = L10_2
      L10_2 = L10_2.loadLayout
      L12_2 = "ui/guild/festive_event/element_item_fly.layout"
      L13_2 = ""
      L14_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
      L10_2 = L10_2[1]
      L11_2 = L4_1.fill_festive_element
      L12_2 = L10_2
      L13_2 = {}
      L14_2 = "element_"
      L15_2 = L8_2
      L14_2 = L14_2 .. L15_2
      L13_2.name = L14_2
      L14_2 = A0_2._reskin
      L13_2.reskin = L14_2
      L14_2 = {}
      L14_2.visible = true
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = L5_1.widget_to_drop
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      L12_2 = L7_1.play
      L13_2 = {}
      L14_2 = A0_2.window
      L13_2.modal = L14_2
      L14_2 = L11_2.image
      L13_2.icon = L14_2
      L14_2 = L11_2.from
      L13_2.start_pos = L14_2
      L13_2.end_pos = L4_2
      L13_2.time = L1_2
      L13_2.hide_time = 0.2
      L14_2 = L11_2.image_scale
      L14_2 = L14_2 * 0.5
      L13_2.end_scale = L14_2
      L14_2 = {}
      L15_2 = 0
      L16_2 = -50
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.delta = L14_2
      L12_2(L13_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.update_data
  L5_2(L6_2)
  L5_2 = A0_2._fly_anim
  if L5_2 then
    L5_2 = A0_2._fly_anim
    L5_2 = L5_2.controller
    L6_2 = L5_2
    L5_2 = L5_2.StartAnimation
    L7_2 = "Idle"
    L8_2 = 1
    L5_2(L6_2, L7_2, L8_2)
  end
  L5_2 = L0_1.pause
  L6_2 = L1_2
  L5_2(L6_2)
end

L9_1.elements_fly_animate = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L2_2 = L2_2.is_lock
  if L2_2 then
    return
  end
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.lock
  L2_2(L3_2)
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L1_1.instance
    L1_3 = L6_1.festive_event_collect
    L2_3 = {}
    L1_3 = L1_3(L2_3)
    L3_3 = L0_3
    L2_3 = L0_3.execute_drop
    L4_3 = L1_3
    L2_3 = L2_3(L3_3, L4_3)
    if L2_3 then
      L3_3 = L0_3.guild
      if L3_3 then
        L3_3 = L0_3.guild
        L3_3 = L3_3.id
        if L3_3 then
          goto lbl_18
        end
      end
      L3_3 = nil
      ::lbl_18::
      L4_3 = application
      L4_3 = L4_3.stat
      L5_3 = L4_3
      L4_3 = L4_3.send_event
      L6_3 = "festive_complete"
      L7_3 = {}
      L8_3 = "festive_event"
      L7_3.n1 = L3_3
      L9_3 = A0_2.window
      L9_3 = L9_3._controller
      L9_3 = L9_3.level
      L7_3.k1 = L9_3
      L7_3.count = 1
      L7_3[1] = L8_3
      L4_3(L5_3, L6_3, L7_3)
      L4_3 = pairs
      L5_3 = L2_3._lockers
      if not L5_3 then
        L5_3 = {}
      end
      L4_3, L5_3, L6_3 = L4_3(L5_3)
      for L7_3, L8_3 in L4_3, L5_3, L6_3 do
        L9_3 = {}
        L10_3 = "festive_event"
        L9_3.n1 = L3_3
        L11_3 = A0_2.window
        L11_3 = L11_3._controller
        L11_3 = L11_3.level
        L9_3.k1 = L11_3
        L9_3.type = L7_3
        L12_3 = L8_3
        L11_3 = L8_3.get_diff
        L11_3 = L11_3(L12_3)
        L9_3.count = L11_3
        L9_3[1] = L10_3
        L10_3 = application
        L10_3 = L10_3.stat
        L11_3 = L10_3
        L10_3 = L10_3.send_event
        L12_3 = "gain"
        L13_3 = L9_3
        L10_3(L11_3, L12_3, L13_3)
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.elements_fly_animate
      L4_3(L5_3)
      L4_3 = A0_2.window
      L5_3 = L4_3
      L4_3 = L4_3.unlock
      L4_3(L5_3)
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_fly_popups
      L6_3 = {}
      L7_3 = "#eb9d0e+1"
      L6_3[1] = L7_3
      L7_3 = A0_2.root
      L8_3 = L7_3
      L7_3 = L7_3.findWidget
      L9_3 = "guild_progress"
      L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L7_3(L8_3, L9_3)
      L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      L5_3 = L2_3
      L4_3 = L2_3.get_locker
      L6_3 = "exp"
      L4_3 = L4_3(L5_3, L6_3)
      if L4_3 then
        L5_3 = A0_2.window
        L5_3 = L5_3.scene
        if L5_3 then
          L5_3 = {}
          L5_3.locker = L4_3
          L6_3 = L5_1.absolute_center
          L7_3 = A0_2.root
          L8_3 = L7_3
          L7_3 = L7_3.findWidget
          L9_3 = "exp_drop"
          L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3 = L7_3(L8_3, L9_3)
          L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
          L5_3.start_pos = L6_3
          L7_3 = L4_3
          L6_3 = L4_3.get_diff
          L6_3 = L6_3(L7_3)
          L5_3.count = L6_3
          L6_3 = A0_2.window
          L6_3 = L6_3.scene
          L7_3 = L6_3
          L6_3 = L6_3.drop_resource
          L8_3 = L5_3
          L6_3(L7_3, L8_3)
        end
      end
      L6_3 = L2_3
      L5_3 = L2_3.free
      L5_3(L6_3)
    end
    L3_3 = A0_2.window
    L4_3 = L3_3
    L3_3 = L3_3.unlock
    L3_3(L4_3)
  end
  
  L2_2(L3_2, L4_2)
end

L9_1.collect_elements = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.window
  L1_2 = L1_2._controller
  L2_2 = L1_2
  L1_2 = L1_2.can_join
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "apply_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2 or L4_2
  if L1_2 then
    L5_2 = L3_2
    L4_2 = L3_2.collection_is_ready
    L4_2 = L4_2(L5_2)
  end
  L2_2.stateSelected = L4_2
end

L9_1.update_btn = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.show_object_info
  L2_2(L3_2)
end

L9_1.on_object_info_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.guild.festive_event.progress_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._reskin
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L9_1.show_object_info = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ipairs
  L2_2 = A0_2._elements
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = MyGUI
    L6_2 = L6_2.Gui
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.destroyWidget
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2._elements = L1_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_hide = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.show_pass_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "guild_progress_title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guild_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = false
  L2_2.visible = false
  L3_2 = A0_2.window
  L3_2 = L3_2._controller
  L4_2 = L3_2
  L3_2 = L3_2.can_join
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    while true do
      L0_3 = A0_2.window
      L0_3 = L0_3._controller
      L0_3 = L0_3.level
      if L0_3 then
        L0_3 = A0_2.window
        L0_3 = L0_3._controller
        L0_3 = L0_3._load_guild_data
        if not L0_3 then
          break
        end
      end
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3()
    end
    L0_3 = A0_2.busy
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    L0_3 = A0_2.window
    L0_3 = L0_3._controller
    L0_3 = L0_3.level
    L1_2.visible = true
    L2_2.visible = true
    L1_3 = L0_1.format
    L2_3 = {}
    L3_3 = TRSTR
    L4_3 = "festive_event.progress_lv."
    L5_3 = A0_2._reskin
    L4_3 = L4_3 .. L5_3
    L3_3 = L3_3[L4_3]
    L4_3 = "#ffe21d"
    L5_3 = L0_3
    L6_3 = "#ffffff"
    L4_3 = L4_3 .. L5_3 .. L6_3
    L2_3.level = L4_3
    L2_3[1] = L3_3
    L1_3 = L1_3(L2_3)
    L1_2.caption = L1_3
    L1_3 = L2_1.festive_event_progress
    L1_3 = L1_3.by_level
    L1_3 = L1_3[L0_3]
    L2_3 = L2_1.festive_event_progress
    L2_3 = L2_3.by_level
    L3_3 = L0_3 + 1
    L2_3 = L2_3[L3_3]
    L3_3 = 0
    if not L2_3 then
      L3_3 = 100
    else
      L4_3 = A0_2.window
      L4_3 = L4_3._controller
      L4_3 = L4_3.points
      L5_3 = L1_3.progress
      L5_3 = L4_3 - L5_3
      if L5_3 < 0 then
        L5_3 = 0
      end
      L6_3 = L2_3.progress
      L7_3 = L1_3.progress
      L6_3 = L6_3 - L7_3
      L7_3 = math
      L7_3 = L7_3.ceil
      L8_3 = L5_3 / L6_3
      L8_3 = L8_3 * 100
      L7_3 = L7_3(L8_3)
      L3_3 = L7_3
    end
    L2_2.progressRange = 100
    L2_2.progressPosition = L3_3
    L4_3 = L2_2
    L5_3 = L4_3
    L4_3 = L4_3.findWidget
    L6_3 = "guild_progress_lb"
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L3_3
    L6_3 = "%"
    L5_3 = L5_3 .. L6_3
    L4_3.caption = L5_3
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.update_main_object
    L4_3(L5_3)
  end
  
  L4_2(L5_2, L6_2)
end

L9_1.update_guild_info = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.show_pass_window
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_purchase_battle_pass_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.window
  L4_2 = L3_2
  L3_2 = L3_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "top_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "pass_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = true
  L8_2 = L6_2
  L7_2 = L6_2.findWidget
  L9_2 = "purchase_battle_pass"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.has_all_passes
  L10_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.changeWidgetSkin
    L10_2 = "nx_common_green_button"
    L8_2(L9_2, L10_2)
    L8_2 = TRSTR
    L8_2 = L8_2["collection.rewards"]
    L7_2.caption = L8_2
  else
    L9_2 = L3_2
    L8_2 = L3_2.has_pass
    L10_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L9_2 = L7_2
      L8_2 = L7_2.changeWidgetSkin
      L10_2 = "nx_common_gold_button"
      L8_2(L9_2, L10_2)
      L8_2 = TRSTR
      L8_2 = L8_2["subscribe.upgrade"]
      L7_2.caption = L8_2
    else
      L9_2 = L7_2
      L8_2 = L7_2.changeWidgetSkin
      L10_2 = "nx_common_gold_button"
      L8_2(L9_2, L10_2)
      L8_2 = TRSTR
      L8_2 = L8_2.ACTIVATE
      L7_2.caption = L8_2
    end
  end
  L9_2 = A0_2
  L8_2 = A0_2.fill_pass_info
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
end

L9_1.pass_panel_update = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "top_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "benefit_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/festive_event/"
  L8_2 = A0_2._reskin
  L9_2 = "/pass_coins.nxi"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "lable"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = "#67EF54"
  L7_2 = "#0fe7ff"
  L8_2 = "#ffffff"
  if A1_2 then
    L9_2 = L2_1.festive_event_settings
    L9_2 = L9_2.legend_pass_donate_id
    if A1_2 == L9_2 then
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.full_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = "#ffe21d"
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_legend."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.legend_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
  end
  else
    if A1_2 then
      L9_2 = L2_1.festive_event_settings
      L9_2 = L9_2.advanced_pass_donate_id
      if A1_2 == L9_2 then
        L9_2 = L0_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L12_2 = "festive_event.advanced_pass_description."
        L13_2 = A0_2._reskin
        L12_2 = L12_2 .. L13_2
        L11_2 = L11_2[L12_2]
        L12_2 = "#ffe21d"
        L13_2 = TRSTR
        L14_2 = "festive.pass_name_legend."
        L15_2 = A0_2._reskin
        L14_2 = L14_2 .. L15_2
        L13_2 = L13_2[L14_2]
        L14_2 = L8_2
        L12_2 = L12_2 .. L13_2 .. L14_2
        L10_2.pass = L12_2
        L12_2 = L6_2
        L13_2 = "x"
        L14_2 = L2_1.festive_event_settings
        L14_2 = L14_2.legend_mult
        L15_2 = L8_2
        L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
        L10_2.bonus2 = L12_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L5_2.caption = L9_2
    end
    elseif A1_2 then
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.advanced_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_advanced."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass = L12_2
      L12_2 = "x"
      L13_2 = L2_1.festive_event_settings
      L13_2 = L13_2.pass_mult
      L12_2 = L12_2 .. L13_2
      L10_2.bonus1 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.advanced_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus2 = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
    else
      L9_2 = L0_1.format
      L10_2 = {}
      L11_2 = TRSTR
      L12_2 = "festive_event.no_pass_description."
      L13_2 = A0_2._reskin
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass1 = L12_2
      L12_2 = L7_2
      L13_2 = TRSTR
      L14_2 = "festive.pass_name_advanced."
      L15_2 = A0_2._reskin
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L14_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2
      L10_2.pass2 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.pass_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus1 = L12_2
      L12_2 = L6_2
      L13_2 = "x"
      L14_2 = L2_1.festive_event_settings
      L14_2 = L14_2.advanced_mult
      L15_2 = L8_2
      L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
      L10_2.bonus2 = L12_2
      L10_2[1] = L11_2
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
    end
  end
end

L9_1.fill_pass_info = L17_1
return L9_1
