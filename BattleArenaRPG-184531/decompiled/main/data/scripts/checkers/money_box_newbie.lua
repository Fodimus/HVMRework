local L0_81528, L9_81537 = require, "checkers.base"
L0_81528 = L0_81528(L9_81537)
L9_81537 = require
local L9_81537, L2_81530 = L9_81537("utils.common"), "utils.common"
L2_81530 = require
local L2_81530, L3_81531 = L2_81530("ui.scene_manager"), "ui.scene_manager"
L3_81531 = require
local L3_81531, L4_81532 = L3_81531("client.actions.special_actions"), "client.actions.special_actions"
L4_81532 = require
local L4_81532, L5_81533 = L4_81532("model.defs"), "model.defs"
L5_81533 = require
local L5_81533, L6_81534 = L5_81533("client.iap"), "client.iap"
L6_81534 = require
L6_81534 = L6_81534("model.constants")
local L7_81535 = L9_81537.class, L0_81528
local L7_81535, L8_81536 = L7_81535(L0_81528), L0_81528
L7_81535.name = "money_box_newbie"

function L8_81536(A0_81538)
  L7_81535.baseclass._init(A0_81538)
  local L2_81539 = L7_81535.baseclass._init
  A0_81538.last_show = nil
end

L7_81535._init = L8_81536
L8_81536 = 7

function L7_81535.process(A0_81540, A1_81541, A2_81542)
  L7_81535.baseclass.process(A0_81540, A1_81541, A2_81542)
  local L3_81543 = A1_81541.instance:is_payments_available()
  if not L3_81543 then
    return
  end
  L3_81543 = A1_81541.model
  L3_81543 = L3_81543.actions
  L3_81543 = L3_81543.money_box_newbie
  local L4_81544 = A1_81541:server_time()
  local L5_81545 = L3_81543.get_info, L3_81543, L4_81544
  L5_81545 = L5_81545(L3_81543, L4_81544)
  if not L5_81545.active then
    return
  end
  if A0_81540.last_show and A0_81540.last_show == L5_81545.start_at then
    return
  end
  if A1_81541.model.user.team.level > L8_81536 then
    return
  end
  local L6_81546 = A1_81541.get_user_profile_data, A1_81541, "money_box_newbie_view"
  L6_81546 = L6_81546(A1_81541, "money_box_newbie_view")
  L6_81546 = L6_81546 or 0
  if L6_81546 < L5_81545.start_at then
    local L7_81547 = log.info, "[checkers] money_box_newbie triggered"
    L7_81547("[checkers] money_box_newbie triggered")
    local L8_81548 = "[checkers] money_box_newbie triggered"
    repeat
      L7_81547 = L5_81545.start_at
      A0_81540.last_show = L7_81547
      A0_81540.triggered = true
      do break end -- pseudo-goto
      A0_81540.triggered = false
    until true
  end
end

function L7_81535.present(A0_81549)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_81530.current_scene or L2_81530.current_scene.name ~= "MainScene" then
    return
  end
  local L4_81553 = L5_81533.is_localized_price_loaded, L5_81533, L4_81532.donate.by_type[L6_81534.donate_type.money_box_newbie]
  L4_81553 = L4_81553(L5_81533, L4_81532.donate.by_type[L6_81534.donate_type.money_box_newbie])
  if not L4_81553 then
    return
  end
  L4_81553 = L7_81535.baseclass
  L4_81553 = L4_81553.present
  L4_81553(A0_81549)
  L4_81553 = L3_81531.money_box_newbie
  L4_81553:on_click()
  local L2_81551, L3_81552 = L4_81553.on_click, L4_81553
end

return L7_81535
