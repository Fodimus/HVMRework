local L0_84102, L5_84107 = require, "client.context"
L0_84102 = L0_84102(L5_84107)
L5_84107 = require
local L5_84107, L2_84104 = L5_84107("utils.common"), "utils.common"
L2_84104 = require
local L2_84104, L3_84105 = L2_84104("model.defs"), "model.defs"
L3_84105 = require
local L3_84105, L4_84106 = L3_84105("utils.animation"), "utils.animation"
L4_84106 = L5_84107.class
local L6_84108 = require("client.actions.action_with_btn")
L4_84106 = L4_84106(L6_84108, require("client.actions.action_with_btn"))
L4_84106.main_btn_layout = "ui/main/action_icon_lable.layout"
L4_84106.priority = 0.65

function L6_84108(A0_84109)
  local L2_84110 = L4_84106.baseclass._init, A0_84109, "legend_packs"
  L2_84110(A0_84109, "legend_packs")
  local L3_84111 = A0_84109
end

L4_84106._init = L6_84108

function L6_84108(A0_84112)
  local L1_84113 = A0_84112:get()
  local L2_84114 = L1_84113.active
  if L1_84113.active then
    L2_84114 = require
    L2_84114 = L2_84114("window.actions.legend_packs")
    local L3_84115 = L2_84114()
    L3_84115:show()
    local L4_84116, L5_84117 = L3_84115.show, L3_84115
  end
end

L4_84106.on_click = L6_84108

function L6_84108(A0_84118)
  local L1_84119 = L4_84106.baseclass.get, A0_84118
  L1_84119 = L1_84119(A0_84118)
  if not L1_84119.active then
    return L1_84119
  end
  local L2_84120 = L2_84104.get_action_extra_data, L2_84104, L1_84119.def
  L2_84120 = L2_84120(L2_84104, L1_84119.def or {})
  if L2_84120 then
    local L3_84121 = "#ffe21d", TRSTR
    local L3_84121, L4_84122 = L3_84121 .. TRSTR["actions.special_one_time_offer.title"], TRSTR["actions.special_one_time_offer.title"]
    L1_84119.override_title = L3_84121
  end
  return L1_84119
end

L4_84106.get = L6_84108

function L6_84108(A0_84123)
  local L1_84124, L2_84125, L3_84126 = A0_84123:get(), A0_84123, nil
  L2_84125 = A0_84123._action_id
  if L2_84125 then
    L2_84125 = A0_84123._action_id
    L3_84126 = L1_84124.def
    L3_84126 = L3_84126.id
    if L2_84125 ~= L3_84126 then
      A0_84123._action_id = nil
      L2_84125 = false
      return L2_84125
    end
  end
  L2_84125 = L1_84124.active
  return L2_84125
end

L4_84106.need_show_btn = L6_84108

function L6_84108(A0_84127, A1_84128)
  local L2_84129 = A0_84127:get()
  A0_84127._action_id = L2_84129.def.id
  local L3_84130 = L4_84106.baseclass.create_gui_btn, A0_84127
  local L4_84131 = A0_84127, A1_84128
  do return L3_84130(L4_84131, A1_84128) end
  local L5_84132 = A1_84128
end

L4_84106.create_gui_btn = L6_84108

function L6_84108(A0_84133, A1_84134)
  local L2_84135, L6_84139 = A0_84133:get(), A0_84133
  L6_84139 = L2_84135.def
  if L6_84139 then
    L6_84139 = L2_84135.def
    L6_84139 = L6_84139.is_new
    if L6_84139 then
      L6_84139 = A1_84134.findWidget
      local L4_84137 = A1_84134, "scene"
      local L6_84139, L5_84138 = L6_84139(L4_84137, "scene"), "scene"
      L4_84137 = L6_84139.width
      L5_84138 = L6_84139.height
      local L7_84140 = L3_84105.load_skeleton_animation({
        skelet = "/images/animations/action_anim_lb.nxa",
        scale = 0.54
      }), Sandbox.ContainerBlend()
      local L8_84141 = Sandbox.ContainerBlend(), Sandbox.ContainerBlend():GetTransformModificator()
      Sandbox.ContainerBlend():GetTransformModificator().Translate = Sandbox.Vector2f(L4_84137 * 0.5, L5_84138 * 0.5)
      L6_84139.object = L8_84141
      local L9_84142 = Sandbox.ContainerBlend():GetTransformModificator(), A1_84134.findWidget, A1_84134, "image"
      local L13_84146 = A1_84134:findWidget("image"), L7_84140.controller:StartAnimation("Loop", 0)
      local L11_84144 = A1_84134.findWidget, A1_84134, "action_name"
      local L11_84144, L12_84145 = L11_84144(A1_84134, "action_name"), A1_84134
      L12_84145 = TRSTR
      L12_84145 = L12_84145["action.new_label.text"]
      L11_84144.caption = L12_84145
    end
  end
end

L4_84106.additional_gui_setup = L6_84108
return L4_84106
