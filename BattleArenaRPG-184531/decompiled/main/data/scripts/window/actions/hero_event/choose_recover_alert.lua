local L0_209642 = require, "utils.common"
local L0_209642, L1_209643 = L0_209642("utils.common"), "utils.common"
L1_209643 = require
local L1_209643, L2_209644 = L1_209643("window.actions.hero_event.choose_battle_buffs_base"), "window.actions.hero_event.choose_battle_buffs_base"
L2_209644 = require
local L2_209644, L3_209645 = L2_209644("model.commands"), "model.commands"
L3_209645 = require
local L3_209645, L4_209646 = L3_209645("client.context"), "client.context"
L4_209646 = require
local L4_209646, L5_209647 = L4_209646("model.defs"), "model.defs"
L5_209647 = require
local L5_209647, L6_209648 = L5_209647("window.actions.hero_event.prev_point_popup"), "window.actions.hero_event.prev_point_popup"
L6_209648 = require
local L6_209648, L7_209649 = L6_209648("ui.actions"), "ui.actions"
L7_209649 = require
L7_209649 = L7_209649("client.utils")
local L8_209650 = L0_209642.class, L1_209643
local L8_209650, L9_209651 = L8_209650(L1_209643), L1_209643
L8_209650.name = "he_choose_recover_wnd"

function L9_209651(A0_209652, A1_209653)
  local L3_209654 = L8_209650.baseclass._init, A0_209652, A1_209653
  L3_209654(A0_209652, A1_209653)
  local L4_209655 = A0_209652
  A0_209652._battle_buff_type = "recover"
  A0_209652.layout = "ui/actions/hero_event/choose_recover_window.layout"
end

L8_209650._init = L9_209651

function L9_209651(A0_209656)
  L8_209650.baseclass.on_show(A0_209656)
  local L2_209657 = L5_209647, A0_209656.root, A0_209656
  local L2_209657, L3_209658 = L2_209657(A0_209656.root, A0_209656), A0_209656.root
  A0_209656.sp_popup = L2_209657
end

L8_209650.on_show = L9_209651

function L9_209651(A0_209659)
  if A0_209659.scene.map then
    A0_209659.scene.map:reset_selected()
  end
  local L1_209660 = L8_209650.baseclass.on_close, A0_209659
  L1_209660(A0_209659)
  local L2_209661 = A0_209659
end

L8_209650.on_close = L9_209651

function L9_209651(A0_209662)
  A0_209662.battle_buffs_info = A0_209662:fill_battle_buffs()
  if not A0_209662.battle_buffs_info then
    A0_209662:close()
    local L1_209663 = A0_209662.close
    return
  end
  L1_209663 = L3_209645.instance
  local L4_209666, L5_209667 = L1_209663.model.actions.hero_event.get_modifier, L1_209663.model.actions.hero_event
  L4_209666 = L4_209666(L5_209667, L1_209663:server_time())
  L4_209666 = L4_209666 or 1
  A0_209662.modifier = L4_209666
  L5_209667 = A0_209662
  L4_209666 = A0_209662.setup_ui
  L4_209666(L5_209667)
  L5_209667 = A0_209662
  L4_209666 = A0_209662.fill_reroll_panel
  L4_209666(L5_209667)
end

L8_209650.setup_window = L9_209651

function L9_209651(A0_209668)
  local L1_209669, L2_209670
  L1_209669 = L3_209645.instance
  L2_209670 = L1_209669.model
  L2_209670 = L2_209670.hero_event_enemy_map
  A0_209668._point = L2_209670[A0_209668._point_id]
  A0_209668.point_data = A0_209668._point:dump()
  local L3_209671, L4_209672 = L1_209669.hero_event:get_user_squad(), L1_209669.hero_event
  L4_209672 = L3_209671[1]
  L4_209672 = not L4_209672
  L4_209672 = not L4_209672
  A0_209668.squad_is_ready = L4_209672
  L4_209672 = A0_209668.point_data
  L4_209672 = L4_209672.recover_buffs
  return L4_209672
end

L8_209650.fill_battle_buffs = L9_209651

function L9_209651(A0_209673, A1_209674, A2_209675)
  local L3_209676, L4_209677 = A1_209674.findWidget, A1_209674, "cell"
  L3_209676 = L3_209676(L4_209677, "cell")
  if not L3_209676 then
    return
  end
  L4_209677 = L8_209650.fill_buff_layout
  L4_209677(L3_209676, A2_209675, false, A0_209673.modifier)
  L4_209677 = L4_209646.hero_event_recover_buffs
  L4_209677 = L4_209677.by_id
  L4_209677 = L4_209677[A2_209675]
  local L5_209678, L6_209679 = A1_209674.findWidget, A1_209674, "description"
  local L5_209678, L7_209680 = L5_209678(L6_209679, "description"), "description"
  L6_209679 = ""
  L7_209680 = L4_209677.arg
  if L4_209677.type == "he_coins" and A0_209673.modifier > 1 then
    L6_209679 = L7_209649.colors.attrib_base
    L7_209680 = L7_209680 * A0_209673.modifier
  end
  L5_209678.caption = L0_209642.format({
    TRSTR["hero_event.recover_buff_" .. A2_209675 .. ".descr"],
    arg = L6_209679 .. L7_209680 .. "#ffffff"
  })
  A1_209674:findWidget("info_lb").caption = TRSTR["hero_event.recover_buff.add_descr"]
  local L8_209681 = L8_209650.baseclass.fill_buff, A0_209673
  local L9_209682 = A0_209673, A1_209674
  local L10_209683 = A1_209674, A2_209675
  L8_209681(L9_209682, L10_209683, A2_209675)
  L8_209681 = L3_209645.instance
  L9_209682 = L4_209646.hero_event_settings
  L9_209682 = L9_209682.recover_buff_price
  L10_209683 = L8_209681.model
  L10_209683 = L10_209683.user
  L10_209683 = L10_209683.get_he_attack
  L10_209683 = L10_209683(L10_209683, L8_209681:server_time())
  local L11_209684, L12_209685 = A1_209674.findWidget, A1_209674, "choose"
  L11_209684 = L11_209684(L12_209685, "choose")
  L12_209685 = A0_209673.point_data
  L12_209685 = L12_209685.is_locked
  L12_209685 = not L12_209685
  L11_209684.visible = L12_209685
  if L9_209682 > L10_209683 then
    L12_209685 = L7_209649.colors
    L12_209685 = L12_209685.insufficient
    if L12_209685 then
      goto lbl_82
    end
  end
  L12_209685 = ""
  ::lbl_82::
  local L15_209688 = L0_209642.format, {L18_209691}, TRSTR["hero_event.choose_buff.price_bnt"], L12_209685
  local L17_209690 = {L18_209691}, TRSTR["hero_event.choose_buff.price_bnt"], L12_209685, L9_209682, "#ffffff"
  local L18_209691 = TRSTR["hero_event.choose_buff.price_bnt"], L12_209685, L9_209682, "#ffffff", TRSTR
  local L19_209692 = L12_209685 .. L9_209682 .. "#ffffff" .. TRSTR.icon_he_attack
  L17_209690.price = L19_209692
  L15_209688 = L15_209688(L17_209690)
  L11_209684.caption = L15_209688
  if L9_209682 <= L10_209683 then
    L15_209688 = A0_209673.squad_is_ready
    if L15_209688 then
      L15_209688 = A0_209673.point_data
      L15_209688 = L15_209688.is_available
    end
    L11_209684.stateSelected = L15_209688
  else
    L11_209684.stateSelected = false
  end
  L15_209688 = L4_209677.type
  if L15_209688 == "protect" then
    L15_209688 = L8_209681.model
    L15_209688 = L15_209688.hero_event_enemy_map
    L17_209690 = L15_209688
    L15_209688 = L15_209688.get_protect
    L15_209688 = L15_209688(L17_209690)
    if 0 < L15_209688 then
      L11_209684.stateSelected = false
    end
  end
end

L8_209650.fill_buff = L9_209651

function L9_209651(A0_209693, A1_209694, A2_209695, A3_209696)
  local L4_209697 = A0_209693.findSkinWidget, A0_209693, "icon"
  L4_209697 = L4_209697(A0_209693, "icon")
  L4_209697.image = application.resources:GetDelayedImage("gamedata/art/hero_event/recover_buff_" .. A1_209694 .. ".nxi")
  local L5_209698, L6_209699 = A0_209693.findSkinWidget, A0_209693, "hero_frame"
  L5_209698 = L5_209698(L6_209699, "hero_frame")
  L5_209698.colour = "#91ff1c"
  L6_209699 = L4_209646.hero_event_recover_buffs
  L6_209699 = L6_209699.by_id
  L6_209699 = L6_209699[A1_209694]
  if L6_209699.type == "he_coins" then
    A0_209693:setUserString("create_fireworks", "he_coins")
    local L7_209700, L8_209701 = A0_209693.setUserString, A0_209693, "item_amount"
    local L9_209702 = "item_amount", L6_209699.arg
    L7_209700(L8_209701, L9_209702, L6_209699.arg * A3_209696)
    local L10_209703 = L6_209699.arg * A3_209696
  end
end

L8_209650.fill_buff_layout = L9_209651

function L9_209651(A0_209704, A1_209705)
  local L2_209706 = L2_209644.hero_event_choose_buff, {
    type = A0_209704._battle_buff_type,
    buff_id = A1_209705,
    point_id = A0_209704._point_id
  }
  local L4_209708 = {
    type = A0_209704._battle_buff_type,
    buff_id = A1_209705,
    point_id = A0_209704._point_id
  }
  return L2_209706(L4_209708)
end

L8_209650.create_choose_cmd = L9_209651

function L9_209651(A0_209709, A1_209710, A2_209711)
  local L3_209712, L4_209713, L5_209714 = A0_209709:check_active(), A0_209709, nil
  if not L3_209712 then
    return
  end
  L3_209712 = A0_209709.command_in_progress
  if L3_209712 then
    return
  end
  L3_209712 = L3_209645.instance
  L4_209713 = L4_209646.hero_event_settings
  L4_209713 = L4_209713.recover_buff_price
  L5_209714 = L3_209712.model
  L5_209714 = L5_209714.user
  L5_209714 = L5_209714.get_he_attack
  local L6_209715 = L5_209714
  L5_209714 = L5_209714(L6_209715, L3_209712:server_time())
  if L4_209713 > L5_209714 then
    L6_209715 = L6_209648.add_he_attack
    L6_209715()
    return
  end
  L6_209715 = L4_209646.hero_event_recover_buffs
  L6_209715 = L6_209715.by_id
  L6_209715 = L6_209715[A2_209711]
  if L6_209715.type == "protect" and L3_209712.model.hero_event_enemy_map:get_protect() > 0 then
    local L12_209721 = L3_209712.model.hero_event_enemy_map:get_protect(), A1_209710:findWidget("choose"), A0_209709:show_popup(A1_209710:findWidget("choose"), TRSTR["hero_event.max_protect"])
    return
  end
  L12_209721 = A0_209709._point
  L12_209721 = L12_209721.dump
  L12_209721 = L12_209721(L12_209721)
  A0_209709.point_data = L12_209721
  L12_209721 = A0_209709.point_data
  L12_209721 = L12_209721.is_available
  if not L12_209721 then
    L12_209721 = A1_209710.findWidget
    L12_209721 = L12_209721(A1_209710, "choose")
    A0_209709.sp_popup:show(L12_209721, TRSTR["titans_pve.lock_defend"])
    return
  end
  L12_209721 = A0_209709.squad_is_ready
  if not L12_209721 then
    L12_209721 = A1_209710.findWidget
    L12_209721 = L12_209721(A1_209710, "choose")
    A0_209709.sp_popup:show(L12_209721, TRSTR["hero_event.need_team"])
    return
  end
  A0_209709.accepted = true
  L12_209721 = L8_209650.baseclass
  L12_209721 = L12_209721.do_choose_buff
  local L8_209717 = A0_209709, A1_209710
  local L9_209718 = A1_209710, A2_209711
  L12_209721(L8_209717, L9_209718, A2_209711)
  local L10_209719 = A2_209711
end

L8_209650.do_choose_buff = L9_209651

function L9_209651(A0_209722)
  L8_209650.baseclass.update_reroll_data(A0_209722)
  A0_209722.point_data = A0_209722._point:dump()
  if not A0_209722.point_data.is_available then
    local L1_209723 = A0_209722.root.findWidget, A0_209722.root, "do_reroll"
    L1_209723 = L1_209723(A0_209722.root, "do_reroll")
    local L2_209724 = A0_209722.root.findWidget, A0_209722.root, "do_reroll_by_gems"
    L2_209724 = L2_209724(A0_209722.root, "do_reroll_by_gems")
    L1_209723.visible = false
    L2_209724.visible = false
    local L6_209728 = A0_209722.root, MyGUI.IntSize(A0_209722.root.width, 236)
    L6_209728.size = MyGUI.IntSize(A0_209722.root.width, 236)
    L6_209728 = A0_209722.root
    L6_209728 = L6_209728.findWidget
    local L4_209726 = L6_209728, "reroll_panel"
    local L6_209728, L5_209727 = L6_209728(L4_209726, "reroll_panel"), "reroll_panel"
    L6_209728.visible = false
  end
end

L8_209650.update_reroll_data = L9_209651

function L9_209651(A0_209729, A1_209730, A2_209731)
  local L3_209732
  L3_209732 = L4_209646.hero_event_recover_buffs
  L3_209732 = L3_209732.by_id
  L3_209732 = L3_209732[A1_209730]
  A2_209731.type = L3_209732.type
  A2_209731.sub_type = A1_209730
  A2_209731.k4 = nil
  A2_209731.k5 = nil
  A2_209731.amount = L3_209732.arg
  local L4_209733, L5_209734 = application.stat.send_event, application.stat, "buff_choice"
  local L6_209735 = "buff_choice", A2_209731
  L4_209733(L5_209734, L6_209735, A2_209731)
  local L7_209736 = A2_209731
end

L8_209650.send_gain_stat = L9_209651
return L8_209650
