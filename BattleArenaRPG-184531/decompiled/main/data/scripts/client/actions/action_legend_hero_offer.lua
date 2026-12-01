local L0_84046, L5_84051 = require, "client.context"
L0_84046 = L0_84046(L5_84051)
L5_84051 = require
local L5_84051, L2_84048 = L5_84051("utils.common"), "utils.common"
L2_84048 = require
local L2_84048, L3_84049 = L2_84048("model.defs"), "model.defs"
L3_84049 = require
local L3_84049, L4_84050 = L3_84049("utils.animation"), "utils.animation"
L4_84050 = L5_84051.class
local L6_84052 = require("client.actions.action_with_btn")
L4_84050 = L4_84050(L6_84052, require("client.actions.action_with_btn"))
L4_84050.main_btn_layout = "ui/main/action_icon_lable.layout"
L4_84050.priority = 0.4

function L6_84052(A0_84053)
  local L2_84054 = L4_84050.baseclass._init, A0_84053, "legend_hero_offer"
  L2_84054(A0_84053, "legend_hero_offer")
  local L3_84055 = A0_84053
end

L4_84050._init = L6_84052

function L6_84052(A0_84056)
  local L1_84057 = require, "window.legend_hero_offer.legend_hero_modal"
  L1_84057 = L1_84057("window.legend_hero_offer.legend_hero_modal")
  local L2_84058 = L1_84057()
  L2_84058:show()
  local L3_84059, L4_84060 = L2_84058.show, L2_84058
end

L4_84050.on_click = L6_84052

function L6_84052(A0_84061)
  local L1_84062 = L4_84050.baseclass.get, A0_84061
  local L1_84062, L2_84063 = L1_84062(A0_84061), A0_84061
  L2_84063 = L1_84062.active
  if L2_84063 then
    L2_84063 = L0_84046.instance
    local L3_84064 = L2_84063:server_time()
    local L4_84065, L5_84066 = L2_84063.model.actions.legend_hero_offer.get_offer_info, L2_84063.model.actions.legend_hero_offer, L3_84064
    L4_84065 = L4_84065(L5_84066, L3_84064)
    L5_84066 = L4_84065.hero_id
    L1_84062.active = L4_84065.active
    if L5_84066 then
      local L6_84067 = L2_84048.get_unit_icon, L2_84048, L5_84066
      L6_84067 = L6_84067(L2_84048, L5_84066, L3_84064)
      local L7_84068 = "actions/", L6_84067
      L7_84068 = L7_84068 .. L6_84067 .. "_action_icon.nxi"
      L1_84062.icon = L7_84068
      L7_84068 = TRSTR
      L7_84068 = L7_84068["legend_hero_offer.name_" .. L6_84067]
      L1_84062.override_title = L7_84068
      L7_84068 = TRSTR
      local L8_84069 = "action.legend_hero_offer_", L6_84067
      local L9_84070 = L6_84067, ".text"
      local L8_84069, L10_84071 = L8_84069 .. L9_84070 .. ".text", ".text"
      L7_84068 = L7_84068[L8_84069]
      L1_84062.override_text = L7_84068
    end
  end
  return L1_84062
end

L4_84050.get = L6_84052

function L6_84052(A0_84072, A1_84073, A2_84074)
  local L3_84075 = A1_84073.findWidget, A1_84073, "image"
  L3_84075 = L3_84075(A1_84073, "image")
  local L4_84076, L5_84077 = L3_84075.findSkinWidget, L3_84075, "icon"
  L4_84076 = L4_84076(L5_84077, "icon")
  L5_84077 = A2_84074.icon
  local L6_84078, L7_84079 = application.resources.GetImage, application.resources, "gamedata/art/"
  local L9_84081 = "gamedata/art/" .. L5_84077
  L6_84078 = L6_84078(L7_84079, L9_84081)
  L4_84076.image = L6_84078
end

L4_84050.additional_gui_update = L6_84052

function L6_84052(A0_84082)
  local L1_84083
  L1_84083 = L0_84046.instance
  local L2_84084 = L1_84083:server_time()
  local L3_84085, L4_84086 = L1_84083.model.actions.legend_hero_offer.is_active, L1_84083.model.actions.legend_hero_offer, L2_84084
  do return L3_84085(L4_84086, L2_84084) end
  local L5_84087 = L2_84084
end

L4_84050.need_show_btn = L6_84052

function L6_84052(A0_84088)
  return false
end

L4_84050.need_notification = L6_84052

function L6_84052(A0_84089, A1_84090)
  local L2_84091, L3_84092, L5_84094 = A1_84090.findWidget, A1_84090, "scene"
  L2_84091 = L2_84091(L3_84092, L5_84094)
  L3_84092 = L2_84091.width
  L5_84094 = L2_84091.height
  local L6_84095 = L3_84049.load_skeleton_animation({
    skelet = "/images/animations/action_anim_lb.nxa",
    scale = 0.54
  }), Sandbox.ContainerBlend()
  local L7_84096 = Sandbox.ContainerBlend(), Sandbox.ContainerBlend():GetTransformModificator()
  Sandbox.ContainerBlend():GetTransformModificator().Translate = Sandbox.Vector2f(L3_84092 * 0.5, L5_84094 * 0.5)
  L2_84091.object = L7_84096
  local L8_84097 = Sandbox.ContainerBlend():GetTransformModificator(), A1_84090.findWidget, A1_84090, "image"
  local L12_84101 = A1_84090:findWidget("image"), L6_84095.controller:StartAnimation("Loop", 0)
  local L10_84099 = A1_84090.findWidget, A1_84090, "action_name"
  local L10_84099, L11_84100 = L10_84099(A1_84090, "action_name"), A1_84090
  L11_84100 = TRSTR
  L11_84100 = L11_84100["action.legend_hero_offer.action_label"]
  L10_84099.caption = L11_84100
end

L4_84050.additional_gui_setup = L6_84052
return L4_84050
