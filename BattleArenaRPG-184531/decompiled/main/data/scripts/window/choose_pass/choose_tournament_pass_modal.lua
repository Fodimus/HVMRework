local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_sale_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.event_sale.relic_rnd_reward_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.string"
L12_1 = L12_1(L13_1)
L13_1 = {}
L13_1.pets_chest = 1
L13_1.rune_rnd = 2
L13_1.legend_soul_stone_rnd = 3
L13_1.relic_rnd = 4
L14_1 = L0_1.class
L15_1 = L1_1
L14_1 = L14_1(L15_1)
L14_1.name = "choose_tournament_pass_modal"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.get_current_season_id
  L5_2 = L1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L5_2 = L3_1.tournament_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  A0_2.season_def = L5_2
  A0_2.clickable_pass_rewards = true
  L5_2 = L14_1.baseclass
  L5_2 = L5_2.on_show
  L6_2 = A0_2
  L5_2(L6_2)
  L5_2 = L7_1
  L6_2 = A0_2.root
  L7_2 = "tournament_sale"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
  L5_2 = L8_1
  L6_2 = A0_2.root
  L7_2 = A0_2
  L8_2 = "none"
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2.relic_rnd_reward_popup = L5_2
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.to
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L14_1.set_action_time = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L3_1.tournament_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L14_1.pass_donate_id = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L3_1.tournament_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L14_1.advance_pass_donate_id = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L3_1.tournament_settings
  L1_2 = L1_2.champion_pass_donate_id
  return L1_2
end

L14_1.champion_pass_donate_id = L15_1

function L15_1(A0_2, A1_2)
  local L2_2
  L2_2 = L3_1.tournament_pass_rewards
  L2_2 = L2_2.by_donate_id
  L2_2 = L2_2[A1_2]
  return L2_2
end

L14_1.pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/actions/tournament_pass_icon.nxi"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = true
  return L1_2, L2_2
end

L14_1.pass_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.tournament
  L3_2 = L2_1.instance
  L3_2 = L3_2.tournament
  L5_2 = L3_2
  L4_2 = L3_2.get_current_season_id
  L6_2 = L1_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_1.tournament_seasons
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L4_2]
    L7_2 = L6_2.to
    if L1_2 < L7_2 then
      L8_2 = L2_2
      L7_2 = L2_2.has_pass
      L9_2 = L1_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L9_2 = L2_2
        L8_2 = L2_2.has_champion_pass
        L10_2 = L1_2
        L8_2 = L8_2(L9_2, L10_2)
        L8_2 = not L8_2
        return L8_2
      end
      L8_2 = not L7_2
      return L8_2
    end
  end
  L6_2 = false
  return L6_2
end

L14_1.is_buy_available = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.sale_available
  L5_2 = L1_2
  return L3_2(L4_2, L5_2)
end

L14_1.is_sale_available = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.buyed_pass_id
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L14_1.buyed_pass_id = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L3_1.tournament_settings
  L1_2 = L1_2.sale_pass_benefit
  return L1_2
end

L14_1.sale_benefit = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = TRSTR
  L1_2 = L1_2["fortune.pass.rewards_text_1"]
  L2_2 = " "
  L3_2 = TRSTR
  L3_2 = L3_2["fortune.pass.rewards_text_2"]
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L14_1.reward_header_text = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.tournament
  L3_2 = L2_2
  L2_2 = L2_2.has_pass
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "champion_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  if not L2_2 then
    L3_2 = L14_1.baseclass
    L3_2 = L3_2.fill_data
    L4_2 = A0_2
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "sale_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "sale_ribbon"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vs_text"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "reward_header"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "reward_subheader"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = TRSTR
  L7_2 = L7_2["tournament.event_pass"]
  L3_2.caption = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2["tournament.pass.more_advantages"]
  L4_2.caption = L7_2
  L7_2 = L3_2.fontName
  L4_2.fontName = L7_2
  L7_2 = TRSTR
  L7_2 = L7_2["tournament.pass.champion_subheader"]
  L5_2.caption = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L5_2.left
  L9_2 = 65
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.position = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L5_2.width
  L9_2 = 35
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntPoint
  L8_2 = L6_2.left
  L9_2 = 83
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.position = L7_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "champion_pass"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "title"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2["tournament.pass.champion_name"]
  L8_2.caption = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.fill_pass
  L10_2 = L7_2
  L12_2 = A0_2
  L11_2 = A0_2.champion_pass_donate_id
  L11_2 = L11_2(L12_2)
  L12_2 = "#ffea70"
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2
  L8_2 = A0_2.fill_champion_pass_rewards
  L8_2(L9_2)
end

L14_1.fill_data = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L5_2 = A0_2
  L4_2 = A0_2.champion_pass_donate_id
  L4_2 = L4_2(L5_2)
  if A2_2 ~= L4_2 then
    L4_2 = L14_1.baseclass
    L4_2 = L4_2.fill_pass
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L4_2(L5_2, L6_2, L7_2, L8_2)
    return
  end
  A0_2.clickable_pass_rewards = false
  L4_2 = L14_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_text_top"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "rewards_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = nil
  L8_2 = nil
  L9_2 = ipairs
  L11_2 = A0_2
  L10_2 = A0_2.get_pass_rewards
  L12_2 = A2_2
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L10_2(L11_2, L12_2)
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = {}
    L15_2 = L13_2.id
    L14_2.id = L15_2
    L15_2 = L13_2.type
    L14_2.type = L15_2
    L15_2 = L13_2.type
    L14_2.reward_type = L15_2
    L15_2 = L4_1.extra_reward_type
    L15_2 = L15_2._tostring
    L16_2 = L13_2.type
    L15_2 = L15_2[L16_2]
    L14_2.string_type = L15_2
    L15_2 = L13_2.amount
    L14_2.amount = L15_2
    L15_2 = L13_2.tag
    if not L15_2 then
      L15_2 = ""
    end
    L14_2.tag = L15_2
    L15_2 = L13_2.type
    L16_2 = L4_1.reward_type
    L16_2 = L16_2.relic_socket_coins
    if L15_2 == L16_2 then
      L7_2 = L14_2
      L15_2 = A3_2
      L16_2 = "  +"
      L17_2 = L12_1.int_to_string
      L18_2 = L13_2.amount
      L17_2 = L17_2(L18_2)
      L18_2 = "#ffffff"
      L20_2 = A0_2
      L19_2 = A0_2.get_reward_icon
      L21_2 = L13_2.type
      L19_2 = L19_2(L20_2, L21_2)
      L8_2 = L15_2 .. L16_2 .. L17_2 .. L18_2 .. L19_2
    else
      L15_2 = table
      L15_2 = L15_2.insert
      L16_2 = L6_2
      L17_2 = L14_2
      L15_2(L16_2, L17_2)
    end
  end
  L9_2 = L7_2 ~= nil
  L4_2.visible = L9_2
  if L7_2 then
    L9_2 = string
    L9_2 = L9_2.find
    L10_2 = L5_2.caption
    L11_2 = L8_2
    L12_2 = 1
    L13_2 = true
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L11_2 = string
    L11_2 = L11_2.sub
    L12_2 = L5_2.caption
    L13_2 = 1
    L14_2 = L9_2 - 1
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = string
    L12_2 = L12_2.sub
    L13_2 = L5_2.caption
    L14_2 = L10_2 + 1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2 = L11_2 .. L12_2
    L5_2.caption = L11_2
    L4_2.caption = L8_2
    L12_2 = A0_2
    L11_2 = A0_2.setup_rewards_text_click
    L13_2 = L4_2
    L14_2 = {}
    L15_2 = L7_2
    L14_2[1] = L15_2
    L11_2(L12_2, L13_2, L14_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.setup_rewards_text_click
  L11_2 = L5_2
  L12_2 = L6_2
  L9_2(L10_2, L11_2, L12_2)
end

L14_1.fill_pass = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.champion_pass_donate_id
  L3_2 = L3_2(L4_2)
  if A2_2 ~= L3_2 then
    L3_2 = L14_1.baseclass
    L3_2 = L3_2.setup_buy_button
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    return
  end
  L3_2 = L1_1.baseclass
  L3_2 = L3_2.setup_buy_button
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.tournament
  L4_2 = L3_2
  L3_2 = L3_2.has_champion_pass
  L5_2 = L2_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L4_2.visible = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate_text"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "vip_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not L3_2
  L4_2.visible = L5_2
end

L14_1.setup_buy_button = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = nil
  L4_2 = A2_2.id
  if L4_2 then
    L4_2 = A2_2.type
    if L4_2 == "skin" then
      L4_2 = L10_1.create_skin_item
      L5_2 = A1_2
      L6_2 = A2_2.id
      L7_2 = "ui/player_cell/skin_small_reward.layout"
      L8_2 = false
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
      L3_2 = L4_2
      L4_2 = MyGUI
      L4_2 = L4_2.IntSize
      L5_2 = 32
      L6_2 = 32
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.size = L4_2
    else
      L4_2 = A2_2.type
      if L4_2 == "hero" then
        L5_2 = A1_2
        L4_2 = A1_2.createWidget
        L6_2 = "ItemWidget"
        L7_2 = "nx_item_38x33"
        L8_2 = MyGUI
        L8_2 = L8_2.IntCoord
        L9_2 = 0
        L10_2 = 1
        L11_2 = 36
        L12_2 = 32
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = MyGUI
        L9_2 = L9_2.Align
        L9_2 = L9_2()
        L10_2 = ""
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
        L3_2 = L4_2
        L4_2 = L9_1.fill_layout
        L5_2 = L3_2
        L6_2 = A2_2.id
        L7_2 = false
        L4_2(L5_2, L6_2, L7_2)
      end
    end
  else
    L4_2 = A2_2.type
    if L4_2 == "bonus_exp" then
      L4_2 = L10_1.create_image_widget
      L5_2 = A1_2
      L6_2 = {}
      L6_2.w = 32
      L6_2.h = 32
      L4_2 = L4_2(L5_2, L6_2)
      L3_2 = L4_2
      L4_2 = MyGUI
      L4_2 = L4_2.IntPoint
      L5_2 = 1
      L6_2 = 0
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.position = L4_2
      L4_2 = A2_2.icon
      L3_2.image = L4_2
    else
      L4_2 = A2_2.icon
      if L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.createWidget
        L6_2 = "ItemWidget"
        L7_2 = "nx_item_38x33"
        L8_2 = MyGUI
        L8_2 = L8_2.IntCoord
        L9_2 = 1
        L10_2 = 2
        L11_2 = 32
        L12_2 = 28
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = MyGUI
        L9_2 = L9_2.Align
        L9_2 = L9_2()
        L10_2 = ""
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
        L3_2 = L4_2
        L3_2.is_stone = false
        L3_2.frame_color = "#ebae0a"
        L4_2 = A2_2.icon
        L3_2.image = L4_2
      end
    end
  end
  if L3_2 then
    L3_2.inheritsPick = false
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = A1_2
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L4_2(L5_2, L6_2)
  end
end

L14_1.fill_reward_item = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.tournament_sale
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L6_2 = L3_2
  L5_2 = L3_2.get_sale_items
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L4_1.extra_reward_type
    L12_2 = L12_2.item
    if L11_2 == L12_2 then
      L11_2 = L3_1.items
      L11_2 = L11_2.by_id
      L12_2 = L10_2.id
      L11_2 = L11_2[L12_2]
      L12_2 = L11_2.category
      L13_2 = L4_1.item_category_types
      L13_2 = L13_2.soul_stone
      if L12_2 == L13_2 then
        L12_2 = L3_1
        L13_2 = L12_2
        L12_2 = L12_2.get_hero_with_stone
        L14_2 = L10_2.id
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L13_2 = L5_1.is_premium
          L14_2 = L12_2.id
          L13_2 = L13_2(L14_2)
          if L13_2 then
            L13_2 = {}
            L13_2.def = L10_2
            L13_2.type = "hero"
            L14_2 = L10_2.amount
            L15_2 = L10_2.max
            L14_2 = L14_2 * L15_2
            L13_2.amount = L14_2
            L14_2 = L10_2.id
            L13_2.id = L14_2
            L14_2 = L6_1.get_hero_name
            L15_2 = L12_2.id
            L14_2 = L14_2(L15_2)
            L13_2.name = L14_2
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = L1_2
            L16_2 = L13_2
            L14_2(L15_2, L16_2)
          end
        end
      end
    else
      L11_2 = L10_2.type
      L12_2 = L4_1.extra_reward_type
      L12_2 = L12_2.skin
      if L11_2 == L12_2 then
        L11_2 = {}
        L11_2.def = L10_2
        L11_2.type = "skin"
        L12_2 = L10_2.amount
        L13_2 = L10_2.max
        L12_2 = L12_2 * L13_2
        L11_2.amount = L12_2
        L12_2 = L10_2.id
        L11_2.id = L12_2
        L12_2 = table
        L12_2 = L12_2.insert
        L13_2 = L2_2
        L14_2 = L11_2
        L12_2(L13_2, L14_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L1_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L1_2
  L8_2 = {}
  L8_2.type = "try"
  L9_2 = L3_1.tournament_settings
  L9_2 = L9_2.pass_bonus
  L8_2.amount = L9_2
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/actions/icon_x5_benefit.nxi"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.icon = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L1_2
  L8_2 = {}
  L8_2.type = "tickets"
  L9_2 = L3_1.tournament_settings
  L9_2 = L9_2.pass_tickets_bonus
  L8_2.amount = L9_2
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.GetDelayedImage
  L11_2 = "gamedata/art/coins_heaps/tournament_tickets.jpg"
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.icon = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "pass_rewards"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = 2
  L8_2 = ipairs
  L9_2 = L1_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L6_2
    L13_2 = L6_2.createWidget
    L15_2 = "Widget"
    L16_2 = "nx_tournament_pass_reward"
    L17_2 = MyGUI
    L17_2 = L17_2.IntCoord
    L18_2 = 0
    L19_2 = L7_2
    L20_2 = 230
    L21_2 = 34
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L18_2 = MyGUI
    L18_2 = L18_2.Align
    L18_2 = L18_2()
    L19_2 = ""
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    L15_2 = L13_2
    L14_2 = L13_2.findSkinWidget
    L16_2 = "text"
    L14_2 = L14_2(L15_2, L16_2)
    L16_2 = L13_2
    L15_2 = L13_2.findSkinWidget
    L17_2 = "container"
    L15_2 = L15_2(L16_2, L17_2)
    L17_2 = A0_2
    L16_2 = A0_2.fill_reward_item
    L18_2 = L15_2
    L19_2 = L12_2
    L16_2(L17_2, L18_2, L19_2)
    L16_2 = L0_1.format
    L17_2 = {}
    L18_2 = TRSTR
    L19_2 = "tournament.pass.reward_"
    L20_2 = L12_2.type
    L19_2 = L19_2 .. L20_2
    L18_2 = L18_2[L19_2]
    L19_2 = L12_2.amount
    L17_2.amount = L19_2
    L19_2 = L12_2.name
    L17_2.hero_name = L19_2
    L17_2[1] = L18_2
    L16_2 = L16_2(L17_2)
    L14_2.caption = L16_2
    L7_2 = L7_2 + 35
  end
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.tournament_road
  L10_2 = L8_2
  L9_2 = L8_2.get_trophy_rewards
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L11_2 = L6_2
    L10_2 = L6_2.createWidget
    L12_2 = "TextWidget"
    L13_2 = "nx_label_h3"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 0
    L16_2 = L7_2 + 3
    L17_2 = 230
    L18_2 = 12
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L15_2()
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L12_2 = L10_2
    L11_2 = L10_2.setProperty
    L13_2 = "TextAlign"
    L14_2 = "Center VCenter"
    L11_2(L12_2, L13_2, L14_2)
    L11_2 = TRSTR
    L11_2 = L11_2["season_battle.pass.reward_other"]
    L10_2.caption = L11_2
    L11_2 = {}
    L12_2 = pairs
    L13_2 = L9_2.by_id_sorted
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L16_2.is_donate
      if L17_2 then
        L17_2 = L4_1.extra_reward_type
        L17_2 = L17_2._tostring
        L18_2 = L16_2.reward_type
        L17_2 = L17_2[L18_2]
        L18_2 = L17_2
        L19_2 = L16_2.reward_tag
        if L19_2 then
          L19_2 = L16_2.reward_type
          L20_2 = L4_1.extra_reward_type
          L20_2 = L20_2.none
          if L19_2 == L20_2 then
            L18_2 = L16_2.reward_tag
          end
        end
        L19_2 = L13_1[L18_2]
        if not L19_2 then
          L19_2 = 0
        end
        L20_2 = {}
        L21_2 = L16_2.id
        L20_2.item_id = L21_2
        L21_2 = L4_1.extra_reward_type
        L21_2 = L21_2._tostring
        L22_2 = L16_2.reward_type
        L21_2 = L21_2[L22_2]
        L20_2.type = L21_2
        L21_2 = L16_2.reward_type
        L20_2.reward_type = L21_2
        L21_2 = L16_2.reward_id
        L20_2.id = L21_2
        L21_2 = L16_2.reward_amount
        L20_2.amount = L21_2
        L21_2 = L16_2.reward_variants
        L20_2.variants = L21_2
        L21_2 = L16_2.reward_tag
        L20_2.tag = L21_2
        L21_2 = L16_2.is_donate
        L20_2.is_donate = L21_2
        L21_2 = L16_2.progress_target
        L20_2.progress = L21_2
        L21_2 = L19_2 or L21_2
        if not L19_2 then
          L21_2 = 0
        end
        L20_2.priority = L21_2
        L21_2 = table
        L21_2 = L21_2.insert
        L22_2 = L11_2
        L23_2 = L20_2
        L21_2(L22_2, L23_2)
      end
    end
    L12_2 = table
    L12_2 = L12_2.sort
    L13_2 = L11_2
    L14_2 = A0_2.sort_items
    L12_2(L13_2, L14_2)
    L7_2 = L7_2 + 14
    L12_2 = L6_2.width
    L13_2 = #L11_2
    L13_2 = L13_2 * 40
    L13_2 = L13_2 - 2
    L12_2 = L12_2 - L13_2
    L12_2 = L12_2 / 2
    L13_2 = ipairs
    L14_2 = L11_2
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L10_1.fill_tournament_reward
      L19_2 = L6_2
      L20_2 = L17_2
      L18_2 = L18_2(L19_2, L20_2)
      if L18_2 then
        L19_2 = {}
        L20_2 = L12_2
        L21_2 = L7_2
        L19_2[1] = L20_2
        L19_2[2] = L21_2
        L18_2.position = L19_2
        L19_2 = L11_1.setup_button_click
        L21_2 = L18_2
        L20_2 = L18_2.findWidget
        L22_2 = "reward"
        L20_2 = L20_2(L21_2, L22_2)
        
        function L21_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = L18_2
          L1_3 = L0_3
          L0_3 = L0_3.findWidget
          L2_3 = "reward"
          L0_3 = L0_3(L1_3, L2_3)
          L1_3 = L10_1.get_collection_reward_info
          L2_3 = L17_2
          L1_3 = L1_3(L2_3)
          L2_3 = L17_2.reward_type
          L3_3 = L4_1.extra_reward_type
          L3_3 = L3_3.relic_rnd
          if L2_3 == L3_3 then
            L2_3 = A0_2.relic_rnd_reward_popup
            L3_3 = L2_3
            L2_3 = L2_3.update_info
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = A0_2.relic_rnd_reward_popup
            L2_3 = L2_3.root
            L3_3 = L2_3
            L2_3 = L2_3.show_on_widget
            L4_3 = L0_3
            L2_3(L3_3, L4_3)
          else
            L2_3 = A0_2.reward_popup
            L3_3 = L2_3
            L2_3 = L2_3.update_info
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = A0_2.reward_popup
            L2_3 = L2_3.root
            L3_3 = L2_3
            L2_3 = L2_3.show_on_widget
            L4_3 = L0_3
            L2_3(L3_3, L4_3)
          end
        end
        
        L19_2(L20_2, L21_2)
        L12_2 = L12_2 + 37
      end
    end
  end
end

L14_1.fill_pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = {}
  L2_2.type = "try"
  L3_2 = L3_1.tournament_settings
  L3_2 = L3_2.champion_pass_bonus
  L2_2.amount = L3_2
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/icon_x10_benefits.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.icon = L3_2
  L3_2 = {}
  L3_2.type = "tickets"
  L4_2 = L3_1.tournament_settings
  L4_2 = L4_2.champion_pass_tickets_bonus
  L3_2.amount = L4_2
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/coins_heaps/tournament_tickets.jpg"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.icon = L4_2
  L4_2 = {}
  L4_2.type = "bonus_exp"
  L5_2 = L3_1.tournament_settings
  L5_2 = L5_2.champion_pass_exp_bonus
  L4_2.amount = L5_2
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/actions/exp_bonus_60.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.icon = L5_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L1_2[3] = L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "pass_rewards"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = 25
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L2_2
    L9_2 = L2_2.createWidget
    L11_2 = "Widget"
    L12_2 = "nx_tournament_pass_reward"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = L3_2
    L16_2 = 230
    L17_2 = 34
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L11_2 = L9_2
    L10_2 = L9_2.findSkinWidget
    L12_2 = "text"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L9_2
    L11_2 = L9_2.findSkinWidget
    L13_2 = "container"
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = A0_2
    L12_2 = A0_2.fill_reward_item
    L14_2 = L11_2
    L15_2 = L8_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = L8_2.text
    if not L14_2 then
      L14_2 = TRSTR
      L15_2 = "tournament.pass.reward_"
      L16_2 = L8_2.type
      L15_2 = L15_2 .. L16_2
      L14_2 = L14_2[L15_2]
    end
    L15_2 = L8_2.amount
    L13_2.amount = L15_2
    L13_2[1] = L14_2
    L12_2 = L12_2(L13_2)
    L10_2.caption = L12_2
    L3_2 = L3_2 + 45
  end
end

L14_1.fill_champion_pass_rewards = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L2_2.color = "#ffffff"
  L3_2 = A1_2.type
  if L3_2 == "skin" then
    L3_2 = L3_1.skins
    L3_2 = L3_2.by_id
    L4_2 = A1_2.id
    L3_2 = L3_2[L4_2]
    L4_2 = L6_1.get_hero_with_skin_name
    L5_2 = L3_2.id
    L4_2 = L4_2(L5_2)
    L2_2.title = L4_2
    L4_2 = L6_1.get_skin_descr
    L5_2 = A1_2.id
    L4_2 = L4_2(L5_2)
    L2_2.description = L4_2
    L4_2 = A1_2.id
    L2_2.skin_id = L4_2
  else
    L3_2 = A1_2.type
    if L3_2 == "hero" then
      L3_2 = TRSTR
      L3_2 = L3_2["collection.reward_legend_soul_stone"]
      L2_2.title = L3_2
      L3_2 = L6_1.get_legend_hero_color
      L3_2 = L3_2()
      L2_2.color = L3_2
    else
      L3_2 = A1_2.type
      if L3_2 == "try" then
        L3_2 = TRSTR
        L3_2 = L3_2["tournament.rewards.try.title"]
        L2_2.title = L3_2
        L2_2.color = "#efd955"
      else
        L3_2 = A1_2.type
        if L3_2 == "vip" then
          L3_2 = TRSTR
          L3_2 = L3_2["vip_points.title"]
          L2_2.title = L3_2
        else
          L3_2 = A1_2.type
          if L3_2 == "tickets" then
            L3_2 = TRSTR
            L3_2 = L3_2.tournament_tickets
            L2_2.title = L3_2
          else
            L3_2 = A1_2.type
            if L3_2 == "bonus_exp" then
              L3_2 = TRSTR
              L3_2 = L3_2.bonus_exp
              L2_2.title = L3_2
            end
          end
        end
      end
    end
  end
  return L2_2
end

L14_1.get_popup_reward_info = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_popup_reward_info
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.reward_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.reward_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L14_1.show_popup = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.priority
  L3_2 = A1_2.priority
  if L2_2 == L3_2 then
    L2_2 = A0_2.amount
    L3_2 = A1_2.amount
    L2_2 = L2_2 > L3_2
    return L2_2
  end
  L2_2 = A0_2.priority
  L3_2 = A1_2.priority
  L2_2 = L2_2 > L3_2
  return L2_2
end

L14_1.sort_items = L15_1
return L14_1
