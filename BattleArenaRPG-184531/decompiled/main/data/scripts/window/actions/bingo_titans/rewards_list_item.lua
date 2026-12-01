local L0_196663, L9_196672 = require, "utils.common"
L0_196663 = L0_196663(L9_196672)
L9_196672 = require
local L9_196672, L2_196665 = L9_196672("model.defs"), "model.defs"
L2_196665 = require
local L2_196665, L3_196666 = L2_196665("model.constants"), "model.constants"
L3_196666 = require
local L3_196666, L4_196667 = L3_196666("ui.rewards_fill"), "ui.rewards_fill"
L4_196667 = require
local L4_196667, L5_196668 = L4_196667("client.utils"), "client.utils"
L5_196668 = require
local L5_196668, L6_196669 = L5_196668("ui.utils"), "ui.utils"
L6_196669 = require
local L6_196669, L7_196670 = L6_196669("client.context"), "client.context"
L7_196670 = require
L7_196670 = L7_196670("ui.string")
local L8_196671 = L0_196663.class()

function L8_196671._init(A0_196673, A1_196674, A2_196675, A3_196676)
  A0_196673.window = A1_196674
  A0_196673.info = A2_196675
  A0_196673.layout = "ui/guild/battle_pass/rewards_list_item.layout"
  A0_196673.priority = A3_196676
end

function L8_196671.createWidget(A0_196677, A1_196678)
  local L5_196682 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_196677.layout, "", A1_196678
  local L5_196682, L6_196683 = L5_196682(MyGUI.LayoutManager.getInstancePtr(), A0_196677.layout, "", A1_196678), MyGUI.LayoutManager.getInstancePtr()
  L5_196682 = L5_196682[1]
  A0_196677.widget = L5_196682
  L5_196682 = A0_196677.widget
  L6_196683 = L5_196682
  L5_196682 = L5_196682.findWidget
  L5_196682 = L5_196682(L6_196683, "cell_area")
  L6_196683 = L5_196668.setup_button_click
  local L4_196681 = L5_196682, function()
    local L0_196684, L1_196685 = A0_196677.window.reward_popup.show, A0_196677.window.reward_popup, A0_196677.widget
    local L3_196687 = A0_196677.widget.findWidget, A0_196677.widget, "reward_container"
    local L3_196687, L4_196688 = L3_196687(A0_196677.widget, "reward_container"), A0_196677.widget
    L4_196688 = A0_196677.info
    L0_196684(L1_196685, L3_196687, L4_196688)
  end
  L6_196683(L4_196681, function()
    local L0_196684, L1_196685 = A0_196677.window.reward_popup.show, A0_196677.window.reward_popup, A0_196677.widget
    local L3_196687 = A0_196677.widget.findWidget, A0_196677.widget, "reward_container"
    local L3_196687, L4_196688 = L3_196687(A0_196677.widget, "reward_container"), A0_196677.widget
    L4_196688 = A0_196677.info
    L0_196684(L1_196685, L3_196687, L4_196688)
  end)
  L6_196683 = A0_196677.widget
  return L6_196683
end

function L8_196671.get_pass_image(A0_196689, A1_196690)
  local L2_196691, L3_196692
  L2_196691 = A1_196690.pass_level
  if L2_196691 then
    L3_196692 = images
    L3_196692 = L3_196692.icons
    local L4_196693 = "bingo_pass_", L2_196691
    local L4_196693, L5_196694 = L4_196693 .. L2_196691, L2_196691
    L3_196692 = L3_196692[L4_196693]
    return L3_196692
  end
end

function L8_196671.get_popup_info(A0_196695)
  local L1_196696
  L1_196696 = A0_196695.info
  L1_196696.def = A0_196695.info
  L1_196696.reward_amount = L1_196696.amount
  L1_196696.def.reward_amount = L1_196696.def.amount
  if L1_196696.reward_type == L2_196665.reward_type.none and L1_196696.reward_chest then
    local L2_196697 = string.find, L1_196696.reward_chest
    local L3_196698 = L1_196696.reward_chest, "soul"
    local L2_196697, L4_196699 = L2_196697(L3_196698, "soul"), "soul"
    if not L2_196697 then
      L1_196696.amount = nil
      L2_196697 = L1_196696.def
      L2_196697.amount = nil
  end
  else
    L2_196697 = L1_196696.reward_type
    L3_196698 = L2_196665.reward_type
    L3_196698 = L3_196698.relic_rnd
    if L2_196697 == L3_196698 then
      L2_196697 = TRSTR
      L2_196697 = L2_196697.relic_rnd
      L1_196696.title = L2_196697
      L1_196696.color = "#efd955"
      L2_196697 = TRSTR
      L2_196697 = L2_196697["relic_rnd.popup.descr"]
      L1_196696.description = L2_196697
      L2_196697 = L1_196696.def
      L2_196697 = L2_196697.reward_id
      L1_196696.relics_rnd = L2_196697
    end
  end
  return L1_196696
end

function L8_196671.updateWidget(A0_196700, A1_196701)
  local L2_196702 = A1_196701.findWidget, A1_196701, "title"
  L2_196702 = L2_196702(A1_196701, "title")
  local L3_196703 = A1_196701.findWidget, A1_196701, "reward_container"
  L3_196703 = L3_196703(A1_196701, "reward_container")
  local L4_196704 = A1_196701.findWidget, A1_196701, "pass"
  L4_196704 = L4_196704(A1_196701, "pass")
  local L5_196705, L6_196706 = A0_196700.get_pass_image, A0_196700, A0_196700.info
  local L5_196705, L7_196707 = L5_196705(L6_196706, A0_196700.info), A0_196700.info
  L4_196704.image = L5_196705
  L5_196705 = A0_196700.info
  L6_196706 = A0_196700.info
  L5_196705.def = L6_196706
  L6_196706 = L5_196705.amount
  L5_196705.reward_amount = L6_196706
  L6_196706 = L5_196705.def
  L7_196707 = L5_196705.def
  L7_196707 = L7_196707.amount
  L6_196706.reward_amount = L7_196707
  L6_196706 = L5_196705.def
  L7_196707 = L5_196705.def
  L7_196707 = L7_196707.tag
  L6_196706.reward_tag = L7_196707
  L6_196706 = {
    L7_196707,
    L2_196665.reward_type.relic_coins,
    L2_196665.reward_type.elixir,
    L2_196665.reward_type.sign_chaos,
    L2_196665.reward_type.sign_order,
    L2_196665.reward_type.sign_nature,
    L2_196665.reward_type.sign_darkness,
    L2_196665.reward_type.sign_soul,
    L2_196665.reward_type.pet_coins,
    L2_196665.reward_type.pet_fragments
  }
  L7_196707 = L2_196665.reward_type
  L7_196707 = L7_196707.energy
  L7_196707 = {}
  L7_196707.complete = false
  if L5_196705.reward_type == L2_196665.extra_reward_type.legend_soul_stone_rnd then
    L2_196702.caption = TRSTR["collection.reward_legend_soul_stone"]
  elseif L5_196705.reward_type == L2_196665.reward_type.titans_coins then
    L2_196702.caption = TRSTR.titans_coins
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.elemental_stone then
    L2_196702.caption = TRSTR.elemental_stone
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.perk then
    L2_196702.caption = TRSTR["perks." .. L1_196664.guild_bp_perks.by_id[L5_196705.reward_id].name .. ".title"]
    L7_196707.modifier = L5_196705.amount
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.red_envelope then
    L2_196702.caption = TRSTR["red_envelope.name"]
    L7_196707.modifier = L5_196705.amount
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.skin_rnd then
    L2_196702.caption = TRSTR.skin_rnd
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.battle_pass_unlock then
    L2_196702.caption = TRSTR["season_battle." .. L5_196705.reward_tag]
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.relic then
    L2_196702.caption = L4_196667.get_relic_name(L5_196705.reward_id)
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.relic_rnd then
    L2_196702.caption = TRSTR.relic_rnd
  elseif L5_196705.reward_type == L2_196665.reward_type.elemental_stone_1 then
    L2_196702.caption = TRSTR.elemental_stone_1
  elseif L5_196705.reward_type == L2_196665.reward_type.elemental_stone_2 then
    L2_196702.caption = TRSTR.elemental_stone_2
  elseif L5_196705.reward_type == L2_196665.reward_type.elemental_stone_3 then
    L2_196702.caption = TRSTR.elemental_stone_3
  elseif L5_196705.reward_type == L2_196665.reward_type.elemental_stone_4 then
    L2_196702.caption = TRSTR.elemental_stone_4
  elseif L5_196705.reward_type == L2_196665.reward_type.elemental_stone_5 then
    L2_196702.caption = TRSTR.elemental_stone_5
  elseif L0_196663.is_element_in_table(L6_196706, L5_196705.reward_type) then
    L2_196702.caption = TRSTR[L2_196665.reward_type._tostring[L5_196705.reward_type]]
  elseif L5_196705.reward_type == L2_196665.reward_type.none and L5_196705.reward_chest then
    L2_196702.caption = TRSTR["chest." .. L5_196705.reward_chest .. ".name"]
    L7_196707.scale = 2.07
  elseif L5_196705.reward_type == L2_196665.reward_type.item then
    if (L5_196705.reward_id and L1_196664.items.by_id[L5_196705.reward_id]).category == L2_196665.item_category_types.titans_rune_spark then
      L2_196702.caption = TRSTR["action.titans_spark_pack.title"]
    else
      L2_196702.caption = L4_196667.get_item_name(L5_196705.reward_id)
    end
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.pair_chest then
    L2_196702.caption = TRSTR.pair_chest
    L7_196707.scale = 2.15
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.skin then
    L2_196702.caption = TRSTR["hero_skin." .. L2_196665.skin_types._tostring[L1_196664.skins.by_id[L5_196705.reward_id].type] .. "_skin"]
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.rune_rnd then
    L2_196702.caption = TRSTR["rnd_rune.name"]
  elseif L5_196705.reward_type == L2_196665.reward_type.money then
    L2_196702.caption = TRSTR.money
  elseif L5_196705.reward_type == L2_196665.reward_type.titans_arena_attack then
    L2_196702.caption = TRSTR.titans_arena_attack
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.titan_fragment_rnd then
    L2_196702.caption = TRSTR.titan_fragment_descr
  elseif L5_196705.reward_type == L2_196665.extra_reward_type.titan_soul_stone_rnd then
    L2_196702.caption = TRSTR.titan_soul_stone_rnd
  end
  L3_196703:destroyAllChilds()
  local L8_196708 = L3_196703.destroyAllChilds
  L8_196708 = L3_196666.fill_guild_bp_reward
  local L9_196709 = L3_196703, L5_196705
  L8_196708 = L8_196708(L9_196709, L5_196705, L7_196707)
  if L8_196708 then
    L9_196709 = L6_196669.instance
    L9_196709 = L9_196709.model
    L9_196709 = L9_196709.actions
    L9_196709 = L9_196709.bingo_titans
    local L10_196710, L11_196711 = L6_196669.instance:server_time(), L6_196669.instance
    L11_196711 = "#67e600"
    if L9_196709:has_advance_donate_pass(L10_196710) and L8_196708:findSkinWidget("x_value") then
      local L12_196712 = L8_196708.findSkinWidget, L8_196708, "x_value"
      L12_196712 = L12_196712(L8_196708, "x_value")
      L12_196712.caption = L11_196711 .. "x" .. L7_196670.int_to_string(L5_196705.amount)
    end
    L12_196712 = {
      (L3_196703.size.width - L8_196708.size.width) * 0.5,
      (L3_196703.size.height - L8_196708.size.height) * 0.5
    }
    L8_196708.position = MyGUI.IntPoint(L12_196712[1], L12_196712[2])
    if L5_196705.reward_type == L2_196665.extra_reward_type.none and L5_196705.chest_type and L3_196703:findSkinWidget("amount") then
      L3_196703:findSkinWidget("amount").visible = false
    end
    if L5_196705.reward_type == L2_196665.reward_type.none and string.find(L5_196705.reward_chest, "skin") then
      local L13_196713, L14_196714 = L8_196708.findSkinWidget, L8_196708, "icon_sign_coins"
      L13_196713 = L13_196713(L14_196714, "icon_sign_coins")
      L14_196714 = L13_196713.position
      L14_196714 = L14_196714.left
      L14_196714 = L14_196714 + 6
      local L15_196715 = MyGUI.IntPoint, L14_196714
      local L16_196716 = L14_196714, L13_196713.position
      local L15_196715, L17_196717 = L15_196715(L16_196716, L13_196713.position.top), L13_196713.position.top
      L13_196713.position = L15_196715
    end
  end
end

return L8_196671
