local L0_301534, L4_301538 = require, "utils.common"
L0_301534 = L0_301534(L4_301538)
L4_301538 = require
local L4_301538, L2_301536 = L4_301538("client.context"), "client.context"
L2_301536 = require
local L2_301536, L3_301537 = L2_301536("model.defs"), "model.defs"
L3_301537 = L0_301534.class
local L5_301539 = require("ui.tab_page_base")
L3_301537 = L3_301537(L5_301539, require("ui.tab_page_base"))
L3_301537.name = "tournament_tab"
L5_301539 = L0_301534.class
local L6_301540 = require("window.tournament.tournament_list")
L5_301539 = L5_301539(L6_301540, require("window.tournament.tournament_list"))
L6_301540 = L0_301534.class
local L7_301541 = require("window.tournament.tournament_requested_panel")
L6_301540 = L6_301540(L7_301541, require("window.tournament.tournament_requested_panel"))
L7_301541 = L0_301534.class
local L8_301542 = require("window.tournament.tournament_table_tab")
L7_301541 = L7_301541(L8_301542, require("window.tournament.tournament_table_tab"))

function L8_301542(A0_301543, A1_301544)
  local L3_301545 = L3_301537.baseclass._init, A0_301543, A1_301544
  local L4_301546 = A0_301543, A1_301544, "ui/tournament/tournament_tab.layout"
  L3_301545(L4_301546, A1_301544, "ui/tournament/tournament_tab.layout")
  local L5_301547 = A1_301544
end

L3_301537._init = L8_301542

function L8_301542(A0_301548, ...)
  local L3_301551 = A0_301548.window.root:findWidget("window_content")
  A0_301548.container = L3_301551
  L3_301551 = A0_301548.window
  L3_301551 = L3_301551.thread
  A0_301548.thread = L3_301551
  L3_301551 = L3_301537.baseclass
  L3_301551 = L3_301551.on_show
  L3_301551(A0_301548, ...)
  L3_301551 = A0_301548.root
  L3_301551.size = A0_301548.container.size
  L3_301551 = A0_301548.check_state
  L3_301551(A0_301548)
  local L2_301550 = A0_301548
end

L3_301537.on_show = L8_301542

function L8_301542(A0_301552)
  local L1_301553, L2_301554
  L2_301554 = A0_301552
  L1_301553 = A0_301552.change_state
  local L3_301555, L4_301556 = A0_301552.window:get_state()
  L1_301553(L2_301554, L3_301555, L4_301556)
end

L3_301537.check_state = L8_301542

function L8_301542(A0_301557, A1_301558)
  if A1_301558 == A0_301557.window.s_started or A1_301558 == A0_301557.window.s_completed then
    A0_301557:fill_started()
  elseif A1_301558 == A0_301557.window.s_requested then
    A0_301557:fill_requested()
  else
    local L3_301559 = A0_301557.fill_not_started, A0_301557, nil
    L3_301559(A0_301557, nil)
    local L4_301560 = A0_301557
  end
end

L3_301537.change_state = L8_301542

function L8_301542(A0_301561, A1_301562)
  A0_301561:change_state(A1_301562)
  local L4_301563 = A0_301561.change_state
end

L3_301537.update_state = L8_301542

function L8_301542(A0_301564, A1_301565)
  if A0_301564.active_mode and A0_301564.active_mode.update_current_state then
    local L3_301566 = A0_301564.active_mode.update_current_state, A0_301564.active_mode, A1_301565
    L3_301566(A0_301564.active_mode, A1_301565)
    local L4_301567 = A0_301564.active_mode
  end
end

L3_301537.update_current_state = L8_301542

function L8_301542(A0_301568)
  local L1_301569, L2_301570 = A0_301568.root.findWidget, A0_301568.root, "tournament_types"
  local L1_301569, L3_301571 = L1_301569(L2_301570, "tournament_types"), "tournament_types"
  L1_301569.visible = true
  L1_301569 = L1_301535.instance
  L2_301570 = L1_301569.tournament
  L3_301571 = L2_301570
  L2_301570 = L2_301570.get_current_season_id
  L2_301570, L3_301571 = L2_301570(L3_301571, L1_301569:server_time())
  A0_301568:fill_tags_info()
  local L4_301572 = A0_301568.root.findWidget, A0_301568.root, "tournament_list"
  L4_301572 = L4_301572(A0_301568.root, "tournament_list")
  if not A0_301568.list then
    A0_301568.list = L4_301538(A0_301568, L4_301572)
  end
  A0_301568.list:fill()
  if A0_301568.scene then
    A0_301568.scene.active = false
    A0_301568.root:findWidget("tournament_scene").visible = false
  end
  if A0_301568.requested_wnd then
    A0_301568.root:findWidget("tournament_requested_panel").visible = false
    local L5_301573, L6_301574 = A0_301568.requested_wnd.set_setup, A0_301568.requested_wnd, nil
    L5_301573(L6_301574, nil)
    local L7_301575
  end
  L5_301573 = A0_301568.list
  A0_301568.active_mode = L5_301573
end

L3_301537.fill_not_started = L8_301542

function L8_301542(A0_301576)
  local L1_301577, L2_301578
  L1_301577 = L1_301535.instance
  local L2_301578, L15_301591, L16_301592, L17_301593 = L1_301577.model, nil, nil, nil
  L2_301578 = L2_301578.tournament
  L2_301578 = L2_301578.get_tags_info
  L16_301592 = L1_301577
  L15_301591 = L1_301577.server_time
  L15_301591, L16_301592, L17_301593 = L15_301591(L16_301592)
  L2_301578 = L2_301578(L15_301591, L16_301592, L17_301593, L15_301591(L16_301592))
  L15_301591 = A0_301576.root
  L16_301592 = L15_301591
  L15_301591 = L15_301591.findWidget
  L17_301593 = "tags_info"
  L15_301591 = L15_301591(L16_301592, L17_301593)
  L17_301593 = L15_301591
  L16_301592 = L15_301591.findWidget
  L16_301592 = L16_301592(L17_301593, "battle_tags_descr")
  L17_301593 = L15_301591.findWidget
  L17_301593 = L17_301593(L15_301591, "tag_positive")
  local L6_301582, L7_301583 = L15_301591.findWidget, L15_301591, "tag_negative"
  local L6_301582, L8_301584 = L6_301582(L7_301583, "tag_negative"), "tag_negative"
  L7_301583 = L2_301578.positive_tag
  L8_301584 = L2_301578.negative_tag
  L17_301593.image = images.icons.tags[L7_301583]
  L6_301582.image = images.icons.tags[L8_301584]
  L17_301593:eventMouseButtonClick(function(A0_301599)
    local L2_301600 = A0_301576.show_info_tags_popup, A0_301576, A0_301599
    local L3_301601 = A0_301576, A0_301599, L7_301583
    local L4_301602 = A0_301599, L7_301583, "paragon.up_tags.descr"
    local L5_301603 = L7_301583, "paragon.up_tags.descr", L2_301578.positive_mod
    L2_301600(L3_301601, L4_301602, L5_301603, "paragon.up_tags.descr", L2_301578.positive_mod)
  end)
  L6_301582:eventMouseButtonClick(function(A0_301604)
    local L2_301605 = A0_301576.show_info_tags_popup, A0_301576, A0_301604
    local L3_301606 = A0_301576, A0_301604, L8_301584
    local L4_301607 = A0_301604, L8_301584, "paragon.down_tags.descr"
    local L5_301608 = L8_301584, "paragon.down_tags.descr", L2_301578.negative_mod
    L2_301605(L3_301606, L4_301607, L5_301608, "paragon.down_tags.descr", L2_301578.negative_mod)
  end)
  local L9_301585 = L15_301591.findWidget, L15_301591, "tag_negative_descr"
  L9_301585 = L9_301585(L15_301591, "tag_negative_descr")
  local L10_301586 = L15_301591.findWidget, L15_301591, "tag_positive_descr"
  L10_301586 = L10_301586(L15_301591, "tag_positive_descr")
  L9_301585.caption = L0_301534.format({
    TRSTR["paragon.down_tags.short_descr"],
    value = L2_301578.negative_mod
  })
  L10_301586.caption = L0_301534.format({
    TRSTR["paragon.up_tags.short_descr"],
    value = L2_301578.positive_mod
  })
  local L11_301587 = L15_301591.findWidget, L15_301591, "pos_tag"
  L11_301587 = L11_301587(L15_301591, "pos_tag")
  local L12_301588, L13_301589 = L15_301591.findWidget, L15_301591, "neg_tag"
  local L12_301588, L14_301590 = L12_301588(L13_301589, "neg_tag"), "neg_tag"
  L13_301589 = L11_301587.width
  L14_301590 = L12_301588.width
  L13_301589 = L13_301589 + L14_301590
  L14_301590 = L16_301592.textSize
  L14_301590 = L14_301590.width
  if L15_301591.width - (L13_301589 + L14_301590 + 10) < 0 then
    L14_301590 = L14_301590 + (L15_301591.width - (L13_301589 + L14_301590 + 10))
  end
  local L18_301594 = L15_301591.width, L13_301589 + L14_301590 + 10, 0, math.ceil, 0 / 2
  local L19_301595 = L13_301589 + L14_301590 + 10, 0, math.ceil(0 / 2)
  L16_301592.size = MyGUI.IntSize(L14_301590, L16_301592.height)
  L16_301592.position = MyGUI.IntPoint(math.ceil(0 / 2), L16_301592.top)
  L11_301587.position = MyGUI.IntPoint(math.ceil(0 / 2) + L16_301592.width + 5, L11_301587.top)
  local L20_301596 = 0, math.ceil(0 / 2), math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, MyGUI.IntPoint, math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5
  local L21_301597 = math.ceil(0 / 2), math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, MyGUI.IntPoint, math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, L12_301588.top
  local L22_301598 = math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, MyGUI.IntPoint(math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, L12_301588.top)
  L12_301588.position = MyGUI.IntPoint(math.ceil(0 / 2) + L16_301592.width + 5 + L11_301587.width + 5, L12_301588.top)
end

L3_301537.fill_tags_info = L8_301542

function L8_301542(A0_301609, A1_301610, A2_301611, A3_301612, A4_301613)
  local L5_301614 = L0_301534.format, {
    TRSTR[A3_301612],
    tag_name = TRSTR["hero.abilities." .. A2_301611]
  }
  local L10_301619 = {
    TRSTR[A3_301612],
    tag_name = TRSTR["hero.abilities." .. A2_301611]
  }, TRSTR[A3_301612], TRSTR, "icon_" .. A2_301611
  L10_301619.tag_icon = TRSTR["icon_" .. A2_301611]
  L10_301619.value = A4_301613
  L5_301614 = L5_301614(L10_301619)
  L10_301619 = A0_301609.window
  L10_301619 = L10_301619.show_baloon_popup
  local L7_301616 = L10_301619, A1_301610
  local L8_301617 = A1_301610, L5_301614
  L10_301619(L7_301616, L8_301617, L5_301614)
  local L9_301618 = L5_301614
end

L3_301537.show_info_tags_popup = L8_301542

function L8_301542(A0_301620)
  local L4_301624 = A0_301620.root.findWidget
  local L2_301622 = A0_301620.root, "tournament_scene"
  local L4_301624, L3_301623 = L4_301624(L2_301622, "tournament_scene"), "tournament_scene"
  L4_301624.visible = true
  L2_301622 = L1_301535.instance
  L3_301623 = L2_301622.tournament
  L3_301623 = L3_301623.get_current_season_id
  L3_301623 = L3_301623(L3_301623, L2_301622:server_time())
  local L9_301629 = L3_301623(L3_301623, L2_301622:server_time())
  local L10_301630 = L4_301624:findWidget("join_bg"), application.resources.GetDelayedImage, application.resources, "gamedata/art/tournament/", L3_301623(L3_301623, L2_301622:server_time())
  local L11_301631 = application.resources.GetDelayedImage, application.resources, "gamedata/art/tournament/" .. L3_301623(L3_301623, L2_301622:server_time()) .. "tournament_background" .. ".nxi"
  L11_301631 = L11_301631(application.resources, "gamedata/art/tournament/" .. L3_301623(L3_301623, L2_301622:server_time()) .. "tournament_background" .. ".nxi")
  L10_301630.image = L11_301631
  L10_301630 = A0_301620.scene
  if not L10_301630 then
    L10_301630 = L6_301540
    L11_301631 = A0_301620
    L10_301630 = L10_301630(L11_301631)
    A0_301620.scene = L10_301630
    L10_301630 = A0_301620.scene
    L11_301631 = L10_301630
    L10_301630 = L10_301630.load_layout
    L10_301630(L11_301631, L4_301624)
  end
  L10_301630 = A0_301620.scene
  L11_301631 = L10_301630
  L10_301630 = L10_301630.fill
  L10_301630(L11_301631)
  L10_301630 = A0_301620.list
  if L10_301630 then
    L10_301630 = A0_301620.list
    L11_301631 = L10_301630
    L10_301630 = L10_301630.on_hide
    L10_301630(L11_301631)
    L10_301630 = A0_301620.root
    L11_301631 = L10_301630
    L10_301630 = L10_301630.findWidget
    L10_301630 = L10_301630(L11_301631, "tournament_types")
    L10_301630.visible = false
  end
  L10_301630 = A0_301620.requested_wnd
  if L10_301630 then
    L10_301630 = A0_301620.root
    L11_301631 = L10_301630
    L10_301630 = L10_301630.findWidget
    L10_301630 = L10_301630(L11_301631, "tournament_requested_panel")
    L10_301630.visible = false
    L10_301630 = A0_301620.requested_wnd
    L11_301631 = L10_301630
    L10_301630 = L10_301630.set_setup
    L10_301630(L11_301631, nil)
  end
  L10_301630 = A0_301620.scene
  A0_301620.active_mode = L10_301630
end

L3_301537.fill_started = L8_301542

function L8_301542(A0_301632)
  local L1_301633 = A0_301632.root.findWidget, A0_301632.root, "tournament_requested_panel"
  L1_301633 = L1_301633(A0_301632.root, "tournament_requested_panel")
  L1_301633.visible = true
  if not A0_301632.requested_wnd then
    A0_301632.requested_wnd = L5_301539(A0_301632)
    local L5_301637 = A0_301632.requested_wnd.load_layout, A0_301632.requested_wnd, A0_301632.root.findWidget, A0_301632.root, "tournament_requested_panel"
    local L6_301638 = A0_301632.requested_wnd
    repeat
      L5_301637(L6_301638, A0_301632.root:findWidget("tournament_requested_panel"))
      do break end -- pseudo-goto
      L5_301637 = A0_301632.requested_wnd
      L6_301638 = L5_301637
      L5_301637 = L5_301637.setup_wnd
      L5_301637(L6_301638)
    until true
  end
  L5_301637 = A0_301632.list
  if L5_301637 then
    L5_301637 = A0_301632.list
    L6_301638 = L5_301637
    L5_301637 = L5_301637.on_hide
    L5_301637(L6_301638)
    L5_301637 = A0_301632.root
    L6_301638 = L5_301637
    L5_301637 = L5_301637.findWidget
    local L5_301637, L4_301636 = L5_301637(L6_301638, "tournament_types"), "tournament_types"
    L5_301637.visible = false
  end
  L5_301637 = A0_301632.requested_wnd
  A0_301632.active_mode = L5_301637
end

L3_301537.fill_requested = L8_301542

function L8_301542(A0_301639)
  L3_301537.baseclass.on_hide(A0_301639)
  A0_301639.active_mode:on_hide()
  local L2_301640 = A0_301639.active_mode.on_hide
end

L3_301537.on_hide = L8_301542

function L8_301542(A0_301641)
  A0_301641:check_state()
  if A0_301641.active_mode and A0_301641.active_mode.on_show_modal then
    A0_301641.active_mode:on_show_modal()
  end
end

L3_301537.on_show_modal = L8_301542

function L8_301542(A0_301642, A1_301643)
  local L2_301644
  L2_301644 = L1_301535.instance
  L2_301644 = L2_301644.tournament
  if L2_301644:is_changed() and not L2_301644._need_info then
    A0_301642:check_state()
    L2_301644:tournament_changed(false)
  end
  local L3_301645, L4_301646 = A0_301642.active_mode.update, A0_301642.active_mode, A1_301643
  L3_301645(L4_301646, A1_301643)
  local L5_301647 = A1_301643
end

L3_301537.update = L8_301542

function L8_301542(A0_301648)
  if A0_301648.active_mode then
    A0_301648.active_mode:on_hide()
    local L2_301649 = A0_301648.active_mode.on_hide
  end
end

L3_301537.on_close = L8_301542

function L8_301542(A0_301650)
  A0_301650.window:close()
  local L2_301651 = A0_301650.window.close
end

L3_301537.close_window = L8_301542

function L8_301542(A0_301652)
  local L1_301653 = require, "window.rules_modal"
  L1_301653 = L1_301653("window.rules_modal")
  local L2_301654 = L1_301653, TRSTR
  L2_301654 = L2_301654(TRSTR["tournament.rules_header"], TRSTR["tournament.rules_text"])
  L2_301654:show()
  local L3_301655, L4_301656 = L2_301654.show, L2_301654
end

L3_301537.on_btn_rules_MouseButtonClick = L8_301542

function L8_301542(A0_301657, A1_301658, A2_301659)
  local L4_301660 = A0_301657.window.show_pass_reward_popup, A0_301657.window, A1_301658
  local L5_301661 = A0_301657.window, A1_301658, A2_301659
  L4_301660(L5_301661, A1_301658, A2_301659)
  local L6_301662 = A1_301658
end

L3_301537.show_pass_reward_popup = L8_301542

function L8_301542(A0_301663)
  A0_301663:show_pass_window()
end

L3_301537.on_pass_bnt_MouseButtonClick = L8_301542

function L8_301542(A0_301664)
  local L6_301670 = L1_301535.instance.server_time
  L6_301670 = L6_301670(L1_301535.instance)
  local L2_301666 = L2_301536.get_tournament_season, L2_301536, L6_301670
  L2_301666 = L2_301666(L2_301536, L6_301670)
  local L3_301667 = require("window.choose_pass.choose_tournament_pass_modal"), L2_301666
  L3_301667 = L3_301667(L2_301666)
  local L4_301668, L5_301669 = A0_301664.start_thread, A0_301664, function()
    L3_301667:show()
    L3_301667:wait_close()
    if L3_301667.accepted then
      A0_301664.window:update_dots()
      if A0_301664.active_mode and A0_301664.active_mode.on_purchase then
        A0_301664.active_mode:on_purchase()
        local L0_301671, L1_301672 = A0_301664.active_mode.on_purchase, A0_301664.active_mode
      end
    end
  end
  L4_301668(L5_301669, function()
    L3_301667:show()
    L3_301667:wait_close()
    if L3_301667.accepted then
      A0_301664.window:update_dots()
      if A0_301664.active_mode and A0_301664.active_mode.on_purchase then
        A0_301664.active_mode:on_purchase()
        local L0_301671, L1_301672 = A0_301664.active_mode.on_purchase, A0_301664.active_mode
      end
    end
  end)
end

L3_301537.show_pass_window = L8_301542

function L8_301542(A0_301673)
  if A0_301673.window and A0_301673.window.update_dots then
    A0_301673.window:update_dots()
    local L2_301674 = A0_301673.window.update_dots
  end
end

L3_301537.update_dots = L8_301542

function L8_301542(A0_301675)
  local L1_301676, L2_301677 = L1_301535.instance:server_time(), L1_301535.instance
  L2_301677 = L1_301535.instance
  L2_301677 = L2_301677.model
  L2_301677 = L2_301677.tournament_road
  local L3_301678, L4_301679 = L2_301677.has_avail_trophy_reward, L2_301677, L1_301676
  do return L3_301678(L4_301679, L1_301676) end
  local L5_301680 = L1_301676
end

L3_301537.get_need_notification = L8_301542
return L3_301537
