local L0_199600 = require, "utils.common"
local L0_199600, L1_199601 = L0_199600("utils.common"), "utils.common"
L1_199601 = require
local L1_199601, L2_199602 = L1_199601("window.actions.depths_chaos.choose_room_reward_base_modal"), "window.actions.depths_chaos.choose_room_reward_base_modal"
L2_199602 = require
local L2_199602, L3_199603 = L2_199602("client.utils"), "client.utils"
L3_199603 = require
local L3_199603, L4_199604 = L3_199603("client.context"), "client.context"
L4_199604 = require
local L4_199604, L5_199605 = L4_199604("ui.utils"), "ui.utils"
L5_199605 = require
L5_199605 = L5_199605("model.defs")
local L6_199606 = L0_199600.class, L1_199601
local L6_199606, L7_199607 = L6_199606(L1_199601), L1_199601
L6_199606.name = "depths_chaos.choose_buffs_wnd"

function L7_199607(A0_199608, A1_199609, A2_199610, A3_199611, A4_199612)
  local L6_199613 = L6_199606.baseclass._init, A0_199608, A1_199609
  local L7_199614 = A0_199608, A1_199609, A2_199610
  local L8_199615 = A1_199609, A2_199610, A3_199611
  local L9_199616 = A2_199610, A3_199611, A4_199612
  L6_199613(L7_199614, L8_199615, L9_199616, A3_199611, A4_199612)
  local L10_199617 = A3_199611
  A0_199608._battle_buff_type = "buff"
  A0_199608.layout = "ui/actions/depths_chaos/select_buff_window.layout"
end

L6_199606._init = L7_199607

function L7_199607(A0_199618)
  local L1_199619, L2_199620 = A0_199618:fill_battle_buffs()
  if not L1_199619 or not L1_199619[1] then
    A0_199618._skip_content = true
    return
  end
  A0_199618:fill_data()
  A0_199618:setup_ui()
  local L3_199621, L4_199622 = A0_199618.setup_ui, A0_199618
end

L6_199606.setup_window = L7_199607

function L7_199607(A0_199623)
  local L1_199624
  L1_199624 = A0_199623.room_data
  L1_199624 = L1_199624.room_id
  local L2_199625, L3_199626 = A0_199623._point.get_room_buffs, A0_199623._point, L1_199624
  local L2_199625, L3_199626, L4_199627 = L2_199625(L3_199626, L1_199624)
  A0_199623.buffs_quality = L3_199626
  return L2_199625
end

L6_199606.fill_battle_buffs = L7_199607

function L7_199607(A0_199628)
  A0_199628.battle_buffs_info = A0_199628:fill_battle_buffs()
end

L6_199606.fill_data = L7_199607

function L7_199607(A0_199629, A1_199630, A2_199631)
  local L3_199632 = A1_199630.findWidget, A1_199630, "cell"
  L3_199632 = L3_199632(A1_199630, "cell")
  if not L3_199632 then
    return
  end
  L6_199606.fill_buff_layout(A1_199630, A2_199631, A0_199629._point_data.quality, A0_199629.buffs_quality)
  local L8_199637 = L6_199606.fill_buff_layout
  L8_199637 = L6_199606.baseclass
  L8_199637 = L8_199637.fill_buff
  local L5_199634 = A0_199629, A1_199630
  local L6_199635 = A1_199630, A2_199631
  L8_199637(L5_199634, L6_199635, A2_199631)
  local L7_199636 = A2_199631
end

L6_199606.fill_buff = L7_199607

function L7_199607(A0_199638, A1_199639, A2_199640, A3_199641)
  local L4_199642, L5_199643 = A0_199638.findWidget, A0_199638, "cell"
  local L4_199642, L6_199644 = L4_199642(L5_199643, "cell"), "cell"
  if not L4_199642 then
    return
  end
  L5_199643 = A3_199641 or A2_199640
  L6_199644 = L6_199606.fill_quality_glow
  L6_199644(A2_199640, A0_199638)
  L6_199644 = L5_199605.depths_chaos_battle_buffs
  L6_199644 = L6_199644.by_id
  L6_199644 = L6_199644[A1_199639]
  local L7_199645 = L4_199642.findSkinWidget, L4_199642, "icon"
  L7_199645 = L7_199645(L4_199642, "icon")
  L7_199645.image = application.resources:GetDelayedImage("gamedata/art/depths_chaos/buffs_icons/" .. L6_199644.passive_attr .. ".nxi")
  local L8_199646, L9_199647 = L7_199645.findSkinWidget, L7_199645, "hero_frame"
  L8_199646 = L8_199646(L9_199647, "hero_frame")
  L9_199647 = L6_199606.get_quality_color
  L9_199647 = L9_199647(A2_199640)
  L8_199646.colour = L9_199647
  L4_199642:setUserString("drop_to", "depths_chaos_items")
  local L10_199648 = A0_199638.findWidget, A0_199638, "name"
  L10_199648 = L10_199648(A0_199638, "name")
  local L11_199649, L12_199650 = A0_199638.findWidget, A0_199638, "description"
  L11_199649 = L11_199649(L12_199650, "description")
  L12_199650 = TRSTR
  local L13_199651 = "ATTR_", L6_199644.passive_attr
  local L13_199651, L14_199652 = L13_199651 .. L6_199644.passive_attr, L6_199644.passive_attr
  L12_199650 = L12_199650[L13_199651]
  L10_199648.caption = L12_199650
  L12_199650 = L6_199644.quality_value
  L12_199650 = L12_199650[L5_199643]
  if not L12_199650 then
    L12_199650 = L6_199644.quality_value
    L12_199650 = L12_199650[1]
  end
  L13_199651 = L6_199644.add
  if not L13_199651 then
    L13_199651 = "%"
    if L13_199651 then
      goto lbl_65
    end
  end
  L13_199651 = ""
  ::lbl_65::
  L14_199652 = L0_199600.format
  local L16_199654 = {L18_199656}, TRSTR["depths_chaos.battle_buffs_descr"], TRSTR
  L16_199654.attr = TRSTR["ATTR_" .. L6_199644.passive_attr]
  local L18_199656 = TRSTR["depths_chaos.battle_buffs_descr"], L2_199602.colors.attrib_base, L12_199650, L13_199651
  local L19_199657 = L2_199602.colors.attrib_base, L12_199650, L13_199651, "#ffffff"
  local L19_199657, L20_199658 = L19_199657 .. L12_199650 .. L13_199651 .. "#ffffff", L12_199650
  L16_199654.value = L19_199657
  L14_199652 = L14_199652(L16_199654)
  L11_199649.caption = L14_199652
end

L6_199606.fill_buff_layout = L7_199607

function L7_199607(A0_199659, A1_199660)
  local L2_199661 = require, "window.actions.depths_chaos.inventory_modal"
  L2_199661 = L2_199661("window.actions.depths_chaos.inventory_modal")
  L2_199661("buffs"):show()
  local L3_199662, L4_199663 = L2_199661("buffs").show, L2_199661("buffs")
end

L6_199606.on_inventory_MouseButtonClick = L7_199607

function L7_199607(A0_199664, A1_199665, A2_199666)
  local L3_199667 = A1_199665.findWidget, A1_199665, "cell"
  L3_199667 = L3_199667(A1_199665, "cell")
  if L3_199667 then
    L3_199667.visible = true
    L4_199604.drop_rewards_widget(L3_199667, A2_199666)
  end
  local L4_199668 = L6_199606.baseclass.drop_rewards, A0_199664
  local L5_199669 = A0_199664, A1_199665
  local L6_199670 = A1_199665, A2_199666
  L4_199668(L5_199669, L6_199670, A2_199666)
  local L7_199671 = A2_199666
end

L6_199606.drop_rewards = L7_199607

function L7_199607(A0_199672, A1_199673, A2_199674)
  local L3_199675, L4_199676
  L3_199675 = L5_199605.depths_chaos_battle_buffs
  L3_199675 = L3_199675.by_id
  L3_199675 = L3_199675[A2_199674]
  L3_199675 = L3_199675.passive_attr
  L4_199676 = {}
  L4_199676.mechanics = "depths_chaos"
  L4_199676.type = L3_199675
  L4_199676.sub_type = A2_199674
  local L5_199677, L6_199678 = application.stat.send_event, application.stat, "buff_choice"
  local L7_199679 = "buff_choice", L4_199676
  L5_199677(L6_199678, L7_199679, L4_199676)
  local L8_199680 = L4_199676
end

L6_199606.send_stat_mechanics = L7_199607
return L6_199606
