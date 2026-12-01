local L0_72217 = require, "model.defs"
local L0_72217, L1_72218 = L0_72217("model.defs"), "model.defs"
L1_72218 = require
local L1_72218, L2_72219 = L1_72218("utils.common"), "utils.common"
L2_72219 = require
local L2_72219, L3_72220 = L2_72219("ui.modal_base"), "ui.modal_base"
L3_72220 = require
local L3_72220, L4_72221 = L3_72220("client.utils"), "client.utils"
L4_72221 = require
local L4_72221, L5_72222 = L4_72221("ui.utils"), "ui.utils"
L5_72222 = require
L5_72222 = L5_72222("model.constants")
local L6_72223 = L1_72218.class, L2_72219
local L6_72223, L7_72224 = L6_72223(L2_72219), L2_72219
L6_72223.parent_visible = true
L6_72223.name = "already_have_skin"

function L7_72224(A0_72225, A1_72226)
  local L2_72227 = L6_72223.baseclass._init, A0_72225
  L2_72227(A0_72225)
  local L3_72228 = A0_72225
  A0_72225.layout = "ui/alerts/already_have_skin.layout"
  L2_72227 = A1_72226.skin_id
  A0_72225.skin_id = L2_72227
  L2_72227 = A1_72226.currency
  A0_72225.currency = L2_72227
  L2_72227 = A1_72226.currency_count
  A0_72225.currency_count = L2_72227
  L2_72227 = A1_72226.drop
  A0_72225.drop = L2_72227
  L2_72227 = {}
  A0_72225.drop_resources = L2_72227
  L2_72227 = A1_72226.unit_type
  if L2_72227 then
    L2_72227 = A1_72226.unit_type
    L3_72228 = L5_72222.unit_type
    L3_72228 = L3_72228.titan
    L2_72227 = L2_72227 == L3_72228
  end
  A0_72225.is_titan = L2_72227
end

L6_72223._init = L7_72224

function L7_72224(A0_72229)
  L6_72223.baseclass.on_show(A0_72229)
  local L1_72230 = A0_72229.root.findWidget, A0_72229.root, "icon"
  L1_72230 = L1_72230(A0_72229.root, "icon")
  if L1_72230 and A0_72229.is_titan then
    local L2_72231 = L1_72230.changeWidgetSkin, L1_72230, "titan_cell_with_skin_ava"
    L2_72231(L1_72230, "titan_cell_with_skin_ava")
  end
  L2_72231 = A0_72229.is_titan
  if L2_72231 then
    L2_72231 = L0_72217.titans_skins
    L2_72231 = L2_72231.by_id
    L2_72231 = L2_72231[A0_72229.skin_id]
    if L2_72231 then
      goto lbl_30
    end
  end
  L2_72231 = L0_72217.skins
  L2_72231 = L2_72231.by_id
  L2_72231 = L2_72231[A0_72229.skin_id]
  ::lbl_30::
  if not A0_72229.root:findWidget("hero_icon") then
    local L3_72232, L4_72233 = A0_72229.root.findSkinWidget, A0_72229.root, "hero_icon"
    L3_72232 = L3_72232(L4_72233, "hero_icon")
  end
  L4_72233 = L3_72220.get_avatar_icon
  L4_72233 = L4_72233(L2_72231.icon)
  if L4_72233 then
    local L12_72241 = {
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    }, L4_72233.SetTextureRect, L4_72233, L4_72233.TextureX + ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[1] / 2, L4_72233.TextureY + ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[2] / 2, L4_72233.TextureW - ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[1], L4_72233.TextureH - ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[2]
    L4_72233:SetTextureRect(L4_72233.TextureX + ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[1] / 2, L4_72233.TextureY + ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[2] / 2, L4_72233.TextureW - ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[1], L4_72233.TextureH - ({
      math.abs(math.min(0, L4_72233.TextureH - L4_72233.TextureW)),
      math.max(0, L4_72233.TextureH - L4_72233.TextureW)
    })[2])
  end
  L3_72232.image = L4_72233
  L12_72241 = L3_72232.findSkinWidget
  L12_72241 = L12_72241(L3_72232, "hero_frame")
  L12_72241.colour = L3_72220.skin_type_to_color(L2_72231.type)
  L12_72241 = A0_72229.root
  L12_72241 = L12_72241.findWidget
  L12_72241 = L12_72241(L12_72241, "description")
  L12_72241.caption = L1_72218.format({
    TRSTR["hero_skin.already_has_skin_format"],
    name = L3_72220.get_skin_name(A0_72229.skin_id, A0_72229.is_titan),
    currency = TRSTR["icon_" .. A0_72229.currency],
    count = A0_72229.currency_count
  })
  L12_72241 = A0_72229.drop
  if L12_72241 then
    L12_72241 = A0_72229.drop
    L12_72241 = L12_72241.get_locker
    if L12_72241 then
      L12_72241 = A0_72229.drop
      L12_72241 = L12_72241.get_locker
      L12_72241 = L12_72241(L12_72241, A0_72229.currency)
    end
  end
  local L6_72235 = L12_72241 and L12_72241:get_diff()
  local L10_72239 = {locker = L12_72241}, L4_72221.absolute_center, A0_72229.root.findWidget, A0_72229.root, "description"
  local L11_72240 = L4_72221.absolute_center
  L11_72240 = L11_72240(A0_72229.root:findWidget("description"))
  L10_72239.start_pos = L11_72240
  L10_72239.count = L6_72235
  A0_72229.drop_resources = L10_72239
  L10_72239 = A0_72229.drop
  L11_72240 = L10_72239
  L10_72239 = L10_72239.remove_locker
  L10_72239(L11_72240, L12_72241)
  local L9_72238 = L12_72241
end

L6_72223.on_show = L7_72224

function L7_72224(A0_72242)
  A0_72242:close()
end

L6_72223.on_ok_MouseButtonClick = L7_72224

function L7_72224(A0_72243)
  A0_72243:close()
end

L6_72223.on_window_cancel_pressed = L7_72224

function L7_72224(A0_72244)
  A0_72244.drop:free()
  A0_72244.scene:drop_resource(A0_72244.drop_resources)
  local L3_72247 = A0_72244.scene.drop_resource
  L3_72247 = L6_72223.baseclass
  L3_72247 = L3_72247.on_close
  L3_72247(A0_72244)
  local L2_72246 = A0_72244
end

L6_72223.on_close = L7_72224
return L6_72223
