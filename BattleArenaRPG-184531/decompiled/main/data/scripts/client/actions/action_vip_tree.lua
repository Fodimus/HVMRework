local L0_85476, L4_85480 = require, "client.context"
L0_85476 = L0_85476(L4_85480)
L4_85480 = require
local L4_85480, L2_85478 = L4_85480("utils.common"), "utils.common"
L2_85478 = require
local L2_85478, L3_85479 = L2_85478("model.defs"), "model.defs"
L3_85479 = L4_85480.class
local L5_85481 = require("client.actions.action_with_btn")
L3_85479 = L3_85479(L5_85481, require("client.actions.action_with_btn"))
L3_85479.main_btn_layout = "ui/main/vip_tree_icon.layout"
L3_85479.place_area = "right_actions"
L3_85479.priority = 5
L3_85479.line = 1

function L5_85481(A0_85482)
  local L2_85483 = L3_85479.baseclass._init, A0_85482, "vip_tree"
  L2_85483(A0_85482, "vip_tree")
  local L3_85484 = A0_85482
end

L3_85479._init = L5_85481

function L5_85481(A0_85485)
  local L1_85486 = L3_85479.baseclass.get, A0_85485
  L1_85486 = L1_85486(A0_85485)
  if L1_85486.active then
    local L2_85487 = require("window.vip_tree.vip_tree_modal")()
    L2_85487:show()
    local L3_85488, L4_85489 = L2_85487.show, L2_85487
  end
end

L3_85479.on_click = L5_85481

function L5_85481(A0_85490)
  local L6_85496 = L3_85479.baseclass.get
  local L6_85496, L2_85492 = L6_85496(A0_85490), A0_85490
  L2_85492 = L0_85476.instance
  L2_85492 = L2_85492.model
  L2_85492 = L2_85492.actions
  L2_85492 = L2_85492.vip_tree
  local L3_85493, L4_85494 = L0_85476.instance.get_user_profile_data, L0_85476.instance, "last_vip_tree_action"
  local L3_85493, L5_85495 = L3_85493(L4_85494, "last_vip_tree_action"), "last_vip_tree_action"
  L4_85494 = L6_85496.def
  if L4_85494 then
    L4_85494 = L6_85496.def
    L4_85494 = L4_85494.id
  end
  L5_85495 = not L3_85493 or L4_85494 and L3_85493 ~= L4_85494
  L6_85496.need_notification = L5_85495
  L5_85495 = L6_85496.need_notification
  if not L5_85495 then
    L5_85495 = L2_85492.has_available_rewards
    L5_85495 = L5_85495(L2_85492, L0_85476.instance:server_time())
  end
  L6_85496.need_notification = L5_85495
  L5_85495 = L6_85496.def
  if L5_85495 then
    L5_85495 = L6_85496.def
    if L5_85495 then
      goto lbl_43
    end
  end
  L5_85495 = L6_85496.last_def
  ::lbl_43::
  if L5_85495 then
    local L7_85497 = TRSTR["icon_excellence_points_" .. (L5_85495.skin or "")]
    local L9_85499 = L1_85477.format, {
      TRSTR["vip_tree.points_description"],
      point = L2_85478.vip_tree_settings.points_vip_price
    }, TRSTR["vip_tree.points_description"], L2_85478.vip_tree_settings
    local L10_85500 = {
      TRSTR["vip_tree.points_description"],
      point = L2_85478.vip_tree_settings.points_vip_price
    }
    L10_85500.point_icon = L7_85497
    L9_85499 = L9_85499(L10_85500)
    L6_85496.override_text = L9_85499
  end
  L7_85497 = TRSTR
  L7_85497 = L7_85497["action.vip_tree.title"]
  L6_85496.override_title = L7_85497
  return L6_85496
end

L3_85479.get = L5_85481

function L5_85481(A0_85501)
  local L1_85502, L2_85503 = A0_85501:get(), A0_85501
  L2_85503 = L1_85502.active
  return L2_85503
end

L3_85479.need_show_btn = L5_85481
return L3_85479
