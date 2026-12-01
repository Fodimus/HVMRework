local L0_225257, L6_225263 = require, "utils.common"
L0_225257 = L0_225257(L6_225263)
L6_225263 = require
local L6_225263, L2_225259 = L6_225263("model.defs"), "model.defs"
L2_225259 = require
local L2_225259, L3_225260 = L2_225259("model.constants"), "model.constants"
L3_225260 = require
local L3_225260, L4_225261 = L3_225260("ui.rewards_fill"), "ui.rewards_fill"
L4_225261 = require
L4_225261 = L4_225261("client.utils")
local L5_225262 = L0_225257.class()

function L5_225262._init(A0_225264, A1_225265, A2_225266)
  A0_225264.window = A1_225265
  A0_225264.info = A2_225266
  A0_225264.layout = "ui/actions/vip_cache/rewards_list_item.layout"
end

function L5_225262.createWidget(A0_225267, A1_225268)
  local L2_225269, L3_225270 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_225267.layout
  local L4_225271 = A0_225267.layout, ""
  local L5_225272 = "", A1_225268
  local L2_225269, L6_225273 = L2_225269(L3_225270, L4_225271, L5_225272, A1_225268), A1_225268
  L2_225269 = L2_225269[1]
  A0_225267.widget = L2_225269
  L2_225269 = A0_225267.widget
  return L2_225269
end

function L5_225262.updateWidget(A0_225274, A1_225275)
  local L2_225276, L6_225280 = A1_225275.findWidget, A1_225275, "title"
  L2_225276 = L2_225276(L6_225280, "title")
  L6_225280 = A1_225275.findWidget
  local L4_225278 = A1_225275, "reward_container"
  local L6_225280, L5_225279 = L6_225280(L4_225278, "reward_container"), "reward_container"
  L4_225278 = A0_225274.info
  L4_225278 = L4_225278.def
  L5_225279 = {}
  L5_225279.reward_id = L4_225278.id
  L5_225279.reward_amount = L4_225278.amount
  L5_225279.reward_type = L4_225278.type
  L5_225279.reward_tag = L4_225278.tag
  if A0_225274.info.item_id then
    L5_225279.reward_type = L2_225259.reward_type.item
    L5_225279.reward_id = A0_225274.info.item_id
  end
  if L5_225279.reward_type == L2_225259.extra_reward_type.rune then
    L2_225276.caption = TRSTR["rune." .. L1_225258.runes.by_id[L5_225279.reward_id].group_id .. ".name"]
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.rune_rnd then
    L2_225276.caption = TRSTR["rnd_rune.name"]
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.item then
    if L1_225258.items.by_id[L5_225279.reward_id].category == L2_225259.item_category_types.pet_soul_stone then
      L2_225276.caption = L4_225261.get_pet_name(L1_225258:get_pet_with_stone(L5_225279.reward_id).id)
    elseif L1_225258.items.by_id[L5_225279.reward_id].category == L2_225259.item_category_types.soul_stone then
      L2_225276.caption = L4_225261.get_hero_name(L1_225258:get_hero_with_stone(L5_225279.reward_id).id)
    else
      L2_225276.caption = L4_225261.get_item_name(L5_225279.reward_id)
    end
  elseif L0_225257.is_element_in_table({
    L2_225259.reward_type.energy,
    L2_225259.reward_type.gems,
    L2_225259.reward_type.pet_fragments,
    L2_225259.reward_type.paragon_mana
  }, L5_225279.reward_type) then
    L2_225276.caption = TRSTR[L2_225259.reward_type._tostring[L5_225279.reward_type]]
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.skin_coins then
    L2_225276.caption = TRSTR["chest_info.label_skin_coins"]
  elseif L5_225279.reward_type == L2_225259.reward_type.essence then
    L2_225276.caption = TRSTR.essence
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone then
    L2_225276.caption = TRSTR.elemental_stone
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone_1 then
    L2_225276.caption = TRSTR.elemental_stone_1
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone_2 then
    L2_225276.caption = TRSTR.elemental_stone_2
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone_3 then
    L2_225276.caption = TRSTR.elemental_stone_3
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone_4 then
    L2_225276.caption = TRSTR.elemental_stone_4
  elseif L5_225279.reward_type == L2_225259.extra_reward_type.elemental_stone_5 then
    L2_225276.caption = TRSTR.elemental_stone_5
  end
  local L7_225281 = {
    L2_225259.reward_type.energy,
    L2_225259.reward_type.gems,
    L2_225259.reward_type.pet_fragments,
    L2_225259.reward_type.paragon_mana
  }, L6_225280:destroyAllChilds()
  local L8_225282 = L3_225260.fill_guild_bp_reward, L6_225280, L5_225279
  L8_225282 = L8_225282(L6_225280, L5_225279, {})
  if L8_225282 then
    local L9_225283 = {
      (L6_225280.size.width - L8_225282.size.width) * 0.5,
      (L6_225280.size.height - L8_225282.size.height) * 0.5
    }, MyGUI.IntPoint, ({
      (L6_225280.size.width - L8_225282.size.width) * 0.5,
      (L6_225280.size.height - L8_225282.size.height) * 0.5
    })[1]
    local L10_225284 = MyGUI.IntPoint, ({
      (L6_225280.size.width - L8_225282.size.width) * 0.5,
      (L6_225280.size.height - L8_225282.size.height) * 0.5
    })[1], L9_225283[2]
    local L10_225284, L11_225285 = L10_225284(({
      (L6_225280.size.width - L8_225282.size.width) * 0.5,
      (L6_225280.size.height - L8_225282.size.height) * 0.5
    })[1], L9_225283[2]), ({
      (L6_225280.size.width - L8_225282.size.width) * 0.5,
      (L6_225280.size.height - L8_225282.size.height) * 0.5
    })[1]
    L8_225282.position = L10_225284
  end
end

return L5_225262
