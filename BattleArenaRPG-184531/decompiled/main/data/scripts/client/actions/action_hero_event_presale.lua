local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "loader.localization"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.animation"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = require
L6_1 = "client.actions.action_with_btn"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.main_btn_layout = "ui/main/action_icon_lable.layout"
L4_1.priority = 0.31

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "hero_event_presale"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.hero_event.presale_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L0_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.hero_event
  L5_2 = L3_2
  L4_2 = L3_2.get_presale_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.def
  L5_2 = L5_2.presale_reskin
  if not L5_2 then
    L5_2 = "common"
  end
  L6_2 = "hero_event/"
  L7_2 = L5_2
  L8_2 = "/presale_action_icon.nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.icon = L6_2
  L6_2 = L1_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["action.hero_event_presale.title"]
  L9_2 = TRSTR
  L9_2 = L9_2["action.hero_event_common.title"]
  L7_2.event_name = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L4_2.override_title = L6_2
  L6_2 = L1_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["action.hero_event_presale.text"]
  L9_2 = TRSTR
  L9_2 = L9_2.he_attack
  L7_2.he_attack = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L4_2.override_text = L6_2
  return L4_2
end

L4_1.get = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L4_1.need_show_btn = L5_1

function L5_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L4_1.need_notification = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.width
  L4_2 = L2_2.height
  L5_2 = L3_1.load_skeleton_animation
  L6_2 = {}
  L6_2.skelet = "/images/animations/action_anim_lb.nxa"
  L6_2.scale = 0.54
  L5_2 = L5_2(L6_2)
  L6_2 = Sandbox
  L6_2 = L6_2.ContainerBlend
  L6_2 = L6_2()
  L8_2 = L6_2
  L7_2 = L6_2.AddObject
  L9_2 = L5_2.container
  L7_2(L8_2, L9_2)
  L8_2 = L6_2
  L7_2 = L6_2.GetTransformModificator
  L7_2 = L7_2(L8_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L3_2 * 0.5
  L10_2 = L4_2 * 0.5
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.Translate = L8_2
  L2_2.object = L6_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "image"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L8_2.Thread
  L10_2 = L9_2
  L9_2 = L9_2.AddThread
  L11_2 = L5_2.controller
  L9_2(L10_2, L11_2)
  L9_2 = L5_2.controller
  L10_2 = L9_2
  L9_2 = L9_2.StartAnimation
  L11_2 = "Loop"
  L12_2 = 0
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "action_name"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = TRSTR
  L10_2 = L10_2["action.hero_event_presale.wnd_title"]
  L9_2.caption = L10_2
end

L4_1.additional_gui_setup = L5_1
return L4_1
