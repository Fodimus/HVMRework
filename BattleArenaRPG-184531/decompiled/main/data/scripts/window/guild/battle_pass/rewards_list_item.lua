local L0_245449, L8_245457 = require, "utils.common"
L0_245449 = L0_245449(L8_245457)
L8_245457 = require
local L8_245457, L2_245451 = L8_245457("model.defs"), "model.defs"
L2_245451 = require
local L2_245451, L3_245452 = L2_245451("model.constants"), "model.constants"
L3_245452 = require
local L3_245452, L4_245453 = L3_245452("ui.rewards_fill"), "ui.rewards_fill"
L4_245453 = require
local L4_245453, L5_245454 = L4_245453("client.utils"), "client.utils"
L5_245454 = require
local L5_245454, L6_245455 = L5_245454("ui.utils"), "ui.utils"
L6_245455 = require
L6_245455 = L6_245455("ui.string")
local L7_245456 = L0_245449.class()

function L7_245456._init(A0_245458, A1_245459, A2_245460, A3_245461)
  A0_245458.window = A1_245459
  A0_245458.info = A2_245460
  A0_245458.layout = "ui/guild/battle_pass/rewards_list_item.layout"
  A0_245458.priority = A3_245461
end

function L7_245456.createWidget(A0_245462, A1_245463)
  local L5_245467 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_245462.layout, "", A1_245463
  local L5_245467, L6_245468 = L5_245467(MyGUI.LayoutManager.getInstancePtr(), A0_245462.layout, "", A1_245463), MyGUI.LayoutManager.getInstancePtr()
  L5_245467 = L5_245467[1]
  A0_245462.widget = L5_245467
  L5_245467 = A0_245462.widget
  L6_245468 = L5_245467
  L5_245467 = L5_245467.findWidget
  L5_245467 = L5_245467(L6_245468, "cell_area")
  L6_245468 = L5_245454.setup_button_click
  local L4_245466 = L5_245467, function()
    local L0_245469, L1_245470 = A0_245462.window.reward_popup.show, A0_245462.window.reward_popup, A0_245462.widget
    local L3_245472 = A0_245462.widget.findWidget, A0_245462.widget, "reward_container"
    local L3_245472, L4_245473 = L3_245472(A0_245462.widget, "reward_container"), A0_245462.widget
    L4_245473 = A0_245462.info
    L0_245469(L1_245470, L3_245472, L4_245473)
  end
  L6_245468(L4_245466, function()
    local L0_245469, L1_245470 = A0_245462.window.reward_popup.show, A0_245462.window.reward_popup, A0_245462.widget
    local L3_245472 = A0_245462.widget.findWidget, A0_245462.widget, "reward_container"
    local L3_245472, L4_245473 = L3_245472(A0_245462.widget, "reward_container"), A0_245462.widget
    L4_245473 = A0_245462.info
    L0_245469(L1_245470, L3_245472, L4_245473)
  end)
  L6_245468 = A0_245462.widget
  return L6_245468
end

function L7_245456.get_pass_image(A0_245474, A1_245475)
  local L2_245476, L3_245477
  L2_245476 = A1_245475.pass_level
  L3_245477 = images
  L3_245477 = L3_245477.guild_battle_pass
  local L4_245478 = L2_245476, "_pass"
  local L4_245478, L5_245479 = L4_245478 .. "_pass", "_pass"
  L3_245477 = L3_245477[L4_245478]
  return L3_245477
end

function L7_245456.get_popup_info(A0_245480)
  local L1_245481
  L1_245481 = A0_245480.info
  L1_245481.def = A0_245480.info
  L1_245481.reward_amount = L1_245481.amount
  L1_245481.def.reward_amount = L1_245481.def.amount
  if L1_245481.reward_type == L2_245451.reward_type.none and L1_245481.reward_chest then
    local L2_245482 = string.find, L1_245481.reward_chest
    local L3_245483 = L1_245481.reward_chest, "soul"
    local L2_245482, L4_245484 = L2_245482(L3_245483, "soul"), "soul"
    if not L2_245482 then
      L1_245481.amount = nil
      L2_245482 = L1_245481.def
      L2_245482.amount = nil
  end
  else
    L2_245482 = L1_245481.reward_type
    L3_245483 = L2_245451.reward_type
    L3_245483 = L3_245483.relic_rnd
    if L2_245482 == L3_245483 then
      L2_245482 = TRSTR
      L2_245482 = L2_245482.relic_rnd
      L1_245481.title = L2_245482
      L1_245481.color = "#efd955"
      L2_245482 = TRSTR
      L2_245482 = L2_245482["relic_rnd.popup.descr"]
      L1_245481.description = L2_245482
      L2_245482 = L1_245481.def
      L2_245482 = L2_245482.reward_id
      L1_245481.relics_rnd = L2_245482
    end
  end
  return L1_245481
end

function L7_245456.updateWidget(A0_245485, A1_245486)
  local L2_245487 = A1_245486.findWidget, A1_245486, "title"
  L2_245487 = L2_245487(A1_245486, "title")
  local L3_245488 = A1_245486.findWidget, A1_245486, "reward_container"
  L3_245488 = L3_245488(A1_245486, "reward_container")
  local L4_245489 = A1_245486.findWidget, A1_245486, "pass"
  L4_245489 = L4_245489(A1_245486, "pass")
  local L5_245490, L6_245491 = A0_245485.get_pass_image, A0_245485, A0_245485.info
  L5_245490 = L5_245490(L6_245491, A0_245485.info)
  L4_245489.image = L5_245490
  L5_245490 = A0_245485.info
  L6_245491 = A0_245485.info
  L5_245490.def = L6_245491
  L6_245491 = L5_245490.amount
  L5_245490.reward_amount = L6_245491
  L6_245491 = L5_245490.def
  L6_245491.reward_amount = L5_245490.def.amount
  L6_245491 = {}
  L6_245491.complete = false
  if L5_245490.reward_type == L2_245451.extra_reward_type.legend_soul_stone_rnd then
    L2_245487.caption = TRSTR["collection.reward_legend_soul_stone"]
  end
  if L5_245490.reward_type == L2_245451.extra_reward_type.perk then
    L2_245487.caption = TRSTR["perks." .. L1_245450.guild_bp_perks.by_id[L5_245490.reward_id].name .. ".title"]
    L6_245491.modifier = L5_245490.amount
  end
  if L5_245490.reward_type == L2_245451.extra_reward_type.red_envelope then
    L2_245487.caption = TRSTR["red_envelope.name"]
    L6_245491.modifier = L5_245490.amount
  end
  if L5_245490.reward_type == L2_245451.extra_reward_type.skin_rnd then
    L2_245487.caption = TRSTR.skin_rnd
  end
  if L5_245490.reward_type == L2_245451.extra_reward_type.battle_pass_unlock then
    L2_245487.caption = TRSTR["season_battle." .. L5_245490.reward_tag]
  end
  local L7_245492 = L5_245490.reward_type, L2_245451.extra_reward_type
  if L7_245492 == L2_245451.extra_reward_type.relic then
    L7_245492 = L4_245453.get_relic_name
    L7_245492 = L7_245492(L5_245490.reward_id)
    L2_245487.caption = L7_245492
  end
  L7_245492 = L5_245490.reward_type
  if L7_245492 == L2_245451.extra_reward_type.relic_rnd then
    L7_245492 = TRSTR
    L7_245492 = L7_245492.relic_rnd
    L2_245487.caption = L7_245492
  end
  L7_245492 = A0_245485.info
  L7_245492 = L7_245492.reward_type
  if L7_245492 == L2_245451.reward_type.relic_socket_coins then
    L7_245492 = TRSTR
    L7_245492 = L7_245492["relic_socket_coins.name"]
    L2_245487.caption = L7_245492
  end
  L7_245492 = {
    L15_245500,
    L16_245501,
    L2_245451.reward_type.elixir,
    L2_245451.reward_type.sign_chaos,
    L2_245451.reward_type.sign_order,
    L2_245451.reward_type.sign_nature,
    L2_245451.reward_type.sign_darkness,
    L2_245451.reward_type.sign_soul,
    L2_245451.reward_type.pet_coins,
    L2_245451.reward_type.pet_fragments
  }
  local L15_245500 = L2_245451.reward_type.energy, L2_245451.reward_type.relic_coins, L2_245451.reward_type.elixir, L2_245451.reward_type.sign_chaos, L2_245451.reward_type.sign_order, L2_245451.reward_type.sign_nature, L2_245451.reward_type.sign_darkness, L2_245451.reward_type.sign_soul, L2_245451.reward_type
  local L16_245501 = L2_245451.reward_type.relic_coins, L2_245451.reward_type.elixir, L2_245451.reward_type.sign_chaos, L2_245451.reward_type.sign_order, L2_245451.reward_type.sign_nature, L2_245451.reward_type.sign_darkness, L2_245451.reward_type.sign_soul, L2_245451.reward_type.pet_coins, L2_245451.reward_type
  local L17_245502 = L2_245451.reward_type.elixir
  L15_245500 = L0_245449.is_element_in_table
  L16_245501 = L7_245492
  L17_245502 = L5_245490.reward_type
  L15_245500 = L15_245500(L16_245501, L17_245502)
  if L15_245500 then
    L15_245500 = TRSTR
    L16_245501 = L2_245451.reward_type
    L16_245501 = L16_245501._tostring
    L17_245502 = L5_245490.reward_type
    L16_245501 = L16_245501[L17_245502]
    L15_245500 = L15_245500[L16_245501]
    L2_245487.caption = L15_245500
  end
  L15_245500 = L5_245490.reward_type
  L16_245501 = L2_245451.reward_type
  L16_245501 = L16_245501.none
  if L15_245500 == L16_245501 then
    L15_245500 = L5_245490.reward_chest
    if L15_245500 then
      L15_245500 = TRSTR
      L16_245501 = "chest."
      L17_245502 = L5_245490.reward_chest
      L16_245501 = L16_245501 .. L17_245502 .. ".name"
      L15_245500 = L15_245500[L16_245501]
      L2_245487.caption = L15_245500
      L6_245491.scale = 2.07
    end
  end
  L15_245500 = L5_245490.reward_type
  L16_245501 = L2_245451.reward_type
  L16_245501 = L16_245501.item
  if L15_245500 == L16_245501 then
    L15_245500 = L4_245453.get_item_name
    L16_245501 = L5_245490.reward_id
    L15_245500 = L15_245500(L16_245501)
    L2_245487.caption = L15_245500
  end
  L15_245500 = L5_245490.reward_type
  L16_245501 = L2_245451.extra_reward_type
  L16_245501 = L16_245501.pair_chest
  if L15_245500 == L16_245501 then
    L15_245500 = TRSTR
    L15_245500 = L15_245500.pair_chest
    L2_245487.caption = L15_245500
    L6_245491.scale = 2.15
  end
  L15_245500 = L5_245490.reward_type
  L16_245501 = L2_245451.extra_reward_type
  L16_245501 = L16_245501.skin
  if L15_245500 == L16_245501 then
    L15_245500 = L1_245450.skins
    L15_245500 = L15_245500.by_id
    L16_245501 = L5_245490.reward_id
    L15_245500 = L15_245500[L16_245501]
    L16_245501 = TRSTR
    L17_245502 = "hero_skin."
    L17_245502 = L17_245502 .. L2_245451.skin_types._tostring[L15_245500.type] .. "_skin"
    L16_245501 = L16_245501[L17_245502]
    L2_245487.caption = L16_245501
  end
  L15_245500 = L5_245490.reward_type
  L16_245501 = L2_245451.extra_reward_type
  L16_245501 = L16_245501.rune_rnd
  if L15_245500 == L16_245501 then
    L15_245500 = TRSTR
    L15_245500 = L15_245500["rnd_rune.name"]
    L2_245487.caption = L15_245500
  end
  L16_245501 = L3_245488
  L15_245500 = L3_245488.destroyAllChilds
  L15_245500(L16_245501)
  L15_245500 = L3_245452.fill_guild_bp_reward
  L16_245501 = L3_245488
  L17_245502 = L5_245490
  L15_245500 = L15_245500(L16_245501, L17_245502, L6_245491)
  if L15_245500 then
    L16_245501 = {
      L17_245502,
      (L3_245488.size.height - L15_245500.size.height) * 0.5
    }
    L17_245502 = L3_245488.size
    L17_245502 = L17_245502.width
    L17_245502 = L17_245502 - L15_245500.size.width
    L17_245502 = L17_245502 * 0.5
    L17_245502 = MyGUI
    L17_245502 = L17_245502.IntPoint
    L17_245502 = L17_245502(L16_245501[1], L16_245501[2])
    L15_245500.position = L17_245502
    L17_245502 = L5_245490.reward_type
    if L17_245502 == L2_245451.extra_reward_type.none then
      L17_245502 = L5_245490.chest_type
      if L17_245502 then
        L17_245502 = L3_245488.findSkinWidget
        L17_245502 = L17_245502(L3_245488, "amount")
        if L17_245502 then
          L17_245502.visible = false
        end
      end
    end
    L17_245502 = L5_245490.reward_type
    if L17_245502 == L2_245451.extra_reward_type.perk then
      L17_245502 = L1_245450.guild_bp_perks
      L17_245502 = L17_245502.by_id
      L17_245502 = L17_245502[L5_245490.reward_id]
      if L17_245502.name == "spaceport_attempts" and L3_245488:findSkinWidget("x_value") then
        L3_245488:findSkinWidget("x_value").caption = "+" .. L6_245455.int_to_string(L5_245490.amount)
      end
    end
    L17_245502 = L5_245490.reward_type
    if L17_245502 == L2_245451.reward_type.none then
      L17_245502 = string
      L17_245502 = L17_245502.find
      L17_245502 = L17_245502(L5_245490.reward_chest, "skin")
      if L17_245502 then
        L17_245502 = L15_245500.findSkinWidget
        local L11_245496 = L15_245500, "icon_sign_coins"
        L17_245502 = L17_245502(L11_245496, "icon_sign_coins")
        L11_245496 = L17_245502.position
        L11_245496 = L11_245496.left
        L11_245496 = L11_245496 + 6
        local L12_245497 = MyGUI.IntPoint, L11_245496
        local L13_245498 = L11_245496, L17_245502.position
        local L12_245497, L14_245499 = L12_245497(L13_245498, L17_245502.position.top), L17_245502.position.top
        L17_245502.position = L12_245497
      end
    end
  end
end

return L7_245456
