local L0_279487 = require, "utils.common"
local L0_279487, L1_279488 = L0_279487("utils.common"), "utils.common"
L1_279488 = require
local L1_279488, L2_279489 = L1_279488("ui.modal_base"), "ui.modal_base"
L2_279489 = require
L2_279489 = L2_279489("client.context")
local L3_279490 = L0_279487.class, L1_279488
local L3_279490, L4_279491 = L3_279490(L1_279488), L1_279488
L3_279490.name = "search_modal"

function L4_279491(A0_279492, A1_279493)
  L3_279490.baseclass._init(A0_279492)
  A0_279492.layout = "ui/arena/search_modal.layout"
  local L2_279494, L3_279495 = L2_279489.instance.get_user_profile_data, L2_279489.instance, "auto_battle"
  local L2_279494, L4_279496 = L2_279494(L3_279495, "auto_battle"), "auto_battle"
  L2_279494 = L2_279494 or false
  A0_279492.auto_battle = L2_279494
  L2_279494 = A1_279493 and A1_279493.on_cancel
  A0_279492.on_cancel = L2_279494
end

L3_279490._init = L4_279491

function L4_279491(A0_279497)
  L3_279490.baseclass.on_show(A0_279497)
  A0_279497.root:findWidget("cancel").visible = true
  A0_279497.root:findWidget("search_label").visible = true
  local L1_279498 = L2_279489.instance.model.user.check_area_unlock, L2_279489.instance.model.user, "pvp_autoplay"
  L1_279498 = L1_279498(L2_279489.instance.model.user, "pvp_autoplay")
  local L2_279499 = A0_279497.root.findWidget, A0_279497.root, "auto_panel"
  L2_279499 = L2_279499(A0_279497.root, "auto_panel")
  L2_279499.visible = L1_279498
  if L1_279498 then
    local L3_279500 = L2_279499.findSkinWidget, L2_279499, "selector"
    repeat
      L3_279500 = L3_279500(L2_279499, "selector")
      L3_279500.visible = A0_279497.auto_battle
      do break end -- pseudo-goto
      A0_279497.auto_battle = false
    until true
  end
  L3_279500 = A0_279497.root
  L3_279500 = L3_279500.height
  A0_279497.final_height = L3_279500
  L3_279500 = tonumber
  L3_279500 = L3_279500(A0_279497.root:getUserString("SearchHeight"))
  local L6_279503 = A0_279497.root, {
    A0_279497.root.width,
    L3_279500
  }, A0_279497.root.width, L3_279500
  local L7_279504 = {
    A0_279497.root.width,
    L3_279500
  }
  L6_279503.size = L7_279504
  L7_279504 = A0_279497
  L6_279503 = A0_279497.center_root
  L6_279503(L7_279504)
end

L3_279490.on_show = L4_279491

function L4_279491(A0_279505)
  log.info("pvp_search_modal:on_window_close_pressed")
  A0_279505.accepted = false
  A0_279505:close()
  local L2_279506 = A0_279505.close
  L2_279506 = A0_279505.on_cancel
  if L2_279506 then
    L2_279506 = A0_279505.on_cancel
    L2_279506()
  end
end

L3_279490.on_window_close_pressed = L4_279491

function L4_279491(A0_279507, A1_279508)
  if L2_279489.instance.model.user:check_area_unlock("pvp_autoplay") then
    local L2_279509 = A1_279508.findWidget, A1_279508, "auto_status"
    L2_279509 = L2_279509(A1_279508, "auto_status")
    A0_279507.auto_battle = not A0_279507.auto_battle
    local L3_279510, L4_279511 = L2_279509.findSkinWidget, L2_279509, "selector"
    local L3_279510, L5_279512 = L3_279510(L4_279511, "selector"), "selector"
    L4_279511 = A0_279507.auto_battle
    L3_279510.visible = L4_279511
  end
end

L3_279490.on_auto_panel_MouseButtonClick = L4_279491

function L4_279491(A0_279513, ...)
  log.info("pvp_search_modal:on_cancel_MouseButtonClick")
  A0_279513.accepted = true
  local L2_279515 = A0_279513.close, A0_279513, {mute = true}
  L2_279515(A0_279513, {mute = true})
  local L3_279516 = A0_279513
  L2_279515 = A0_279513.on_cancel
  if L2_279515 then
    L2_279515 = A0_279513.on_cancel
    L2_279515()
  end
end

L3_279490.on_cancel_MouseButtonClick = L4_279491

function L4_279491(A0_279517)
  if not A0_279517.root then
    return false
  end
  if A0_279517._is_show_started then
    return true
  end
  log.info("pvp_search_modal:on_back_pressed")
  A0_279517.accepted = false
  A0_279517:close()
  local L2_279519 = A0_279517.close
  L2_279519 = A0_279517.on_cancel
  if L2_279519 then
    L2_279519 = A0_279517.on_cancel
    L2_279519()
  end
  L2_279519 = true
  return L2_279519
end

L3_279490.on_back_pressed = L4_279491
return L3_279490
