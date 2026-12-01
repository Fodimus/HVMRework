local L0_85418, L4_85422 = require, "client.context"
L0_85418 = L0_85418(L4_85422)
L4_85422 = require
local L4_85422, L2_85420 = L4_85422("utils.common"), "utils.common"
L2_85420 = require
local L2_85420, L3_85421 = L2_85420("model.defs"), "model.defs"
L3_85421 = L4_85422.class
local L5_85423 = require("client.actions.action_with_btn")
L3_85421 = L3_85421(L5_85423, require("client.actions.action_with_btn"))
L3_85421.main_btn_layout = "ui/main/vip_tree_icon.layout"
L3_85421.place_area = "right_actions"
L3_85421.priority = 5
L3_85421.line = 1

function L5_85423(A0_85424)
  local L2_85425 = L3_85421.baseclass._init, A0_85424, "valor_tree"
  L2_85425(A0_85424, "valor_tree")
  local L3_85426 = A0_85424
end

L3_85421._init = L5_85423

function L5_85423(A0_85427)
  local L1_85428 = L3_85421.baseclass.get, A0_85427
  L1_85428 = L1_85428(A0_85427)
  if L1_85428.active then
    local L2_85429 = require("window.actions.valor_tree.valor_tree_modal")()
    L2_85429:show()
    local L3_85430, L4_85431 = L2_85429.show, L2_85429
  end
end

L3_85421.on_click = L5_85423

function L5_85423(A0_85432)
  local L1_85433 = L3_85421.baseclass.get, A0_85432
  local L1_85433, L2_85434 = L1_85433(A0_85432), A0_85432
  L2_85434 = L0_85418.instance
  L2_85434 = L2_85434.model
  L2_85434 = L2_85434.actions
  L2_85434 = L2_85434.valor_tree
  local L3_85435, L4_85436 = L0_85418.instance.get_user_profile_data, L0_85418.instance, "last_valor_tree_action"
  local L3_85435, L5_85437 = L3_85435(L4_85436, "last_valor_tree_action"), "last_valor_tree_action"
  L4_85436 = L1_85433.def
  if L4_85436 then
    L4_85436 = L1_85433.def
    L4_85436 = L4_85436.id
  end
  L5_85437 = not L3_85435 or L4_85436 and L3_85435 ~= L4_85436
  L1_85433.need_notification = L5_85437
  L5_85437 = L1_85433.need_notification
  if not L5_85437 then
    L5_85437 = L2_85434.has_available_rewards
    L5_85437 = L5_85437(L2_85434, L0_85418.instance:server_time())
  end
  L1_85433.need_notification = L5_85437
  L5_85437 = L1_85433.def
  if L5_85437 then
    L5_85437 = L1_85433.def
    if L5_85437 then
      goto lbl_43
    end
  end
  L5_85437 = L1_85433.last_def
  ::lbl_43::
  local L6_85438 = "valor_tree/action_icon_1_", L5_85437.skin
  local L7_85439 = L5_85437.skin or "common", ".nxi"
  L6_85438 = L6_85438 .. L7_85439 .. ".nxi"
  if L5_85437 then
    L7_85439 = TRSTR
    local L7_85439, L8_85440 = L7_85439["icon_valor_points_" .. (L5_85437.skin or "common")], "icon_valor_points_" .. (L5_85437.skin or "common")
    L8_85440 = L1_85419.format
    L8_85440 = L8_85440(TRSTR["valor_tree.points_description"], {
      point = L2_85420.valor_tree_settings.points_vip_price,
      point_icon = L7_85439
    })
    L1_85433.override_text = L8_85440
    L8_85440 = L2_85434.get_pass
    L8_85440 = L8_85440(L2_85434, L0_85418.instance:server_time())
    if L8_85440 then
      local L9_85441 = "valor_tree/action_icon_", L8_85440.unlocks_level
      local L10_85442 = L8_85440.unlocks_level, "_"
      local L11_85443 = "_", L5_85437.skin
      local L12_85444 = L5_85437.skin or "common", ".nxi"
      local L6_85438, L13_85445 = L9_85441 .. L10_85442 .. L11_85443 .. L12_85444 .. ".nxi", ".nxi"
    end
  end
  L7_85439 = TRSTR
  L7_85439 = L7_85439["action.valor_tree.title"]
  L1_85433.override_title = L7_85439
  L1_85433.icon = L6_85438
  return L1_85433
end

L3_85421.get = L5_85423

function L5_85423(A0_85446)
  local L1_85447, L2_85448 = A0_85446:get(), A0_85446
  L2_85448 = L1_85447.active
  return L2_85448
end

L3_85421.need_show_btn = L5_85423

function L5_85423(A0_85449, A1_85450)
  local L2_85451 = A0_85449:get()
  local L3_85452 = A1_85450.findWidget, A1_85450, "image"
  L3_85452 = L3_85452(A1_85450, "image")
  if L3_85452 then
    local L4_85453 = L3_85452.findSkinWidget, L3_85452, "icon"
    L4_85453 = L4_85453(L3_85452, "icon")
    local L5_85454, L6_85455 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
    local L8_85457 = "gamedata/art/" .. L2_85451.icon
    L5_85454 = L5_85454(L6_85455, L8_85457)
    L4_85453.image = L5_85454
  end
end

L3_85421.additional_gui_update = L5_85423
return L3_85421
