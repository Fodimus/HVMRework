local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_pass_modal"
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
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.rewards_info_popup"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.event_sale.relic_rnd_reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_bastion_pass_modal"
L11_1 = {}
L11_1.skin_coins = 1
L11_1.legend_soul_stone_rnd = 5
L11_1.rune_rnd = 6
L11_1.pets_chest = 7
L11_1.legend = 7
L11_1.pet_coins = 8
L11_1.skin = 9
L11_1.rune_rnd_high = 9.5
L11_1.relic = 10
L12_1 = {}
L12_1.skin = 1
L12_1.relic = 1
L12_1.relic_rnd = 1
L12_1.rune_rnd_high = 1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.reward_type
  L3_2 = L4_1.extra_reward_type
  L3_2 = L3_2.rune_rnd
  if L2_2 == L3_2 then
    L2_2 = A0_2.reward_tag
    if L2_2 then
      L2_2 = tonumber
      L3_2 = A0_2.reward_tag
      L2_2 = L2_2(L3_2)
      if 5 <= L2_2 then
        L2_2 = A1_2
        L3_2 = "_high"
        A1_2 = L2_2 .. L3_2
      end
    end
  end
  return A1_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_with_rewards.layout"
  L1_2 = {}
  L2_2 = "gems"
  L3_2 = "bastion_tickets"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.resources_for_drop = L1_2
end

L10_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.bastion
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
  A0_2.clickable_pass_rewards = true
  L5_2 = L3_1.bastion_seasons
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  A0_2.season_def = L5_2
  L5_2 = L5_1
  L6_2 = A0_2.root
  L7_2 = "bastion"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
  L5_2 = L9_1
  L6_2 = A0_2.root
  L7_2 = A0_2
  L8_2 = "none"
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  A0_2.relic_rnd_reward_popup = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.set_action_time
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L5_2(L6_2)
end

L10_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.bastion
  return L1_2
end

L10_1.get_model = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.to
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L10_1.set_action_time = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L3_1.bastion_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L3_1.bastion_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L3_1.bastion_settings
  L1_2 = L1_2.champion_pass_donate_id
  return L1_2
end

L10_1.champion_pass_donate_id = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = A0_2.season_def
  L5_2 = L5_2.pass
  L5_2 = L5_2.list
  L5_2 = L5_2.by_donate_id
  L5_2 = L5_2[A1_2]
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L4_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = {}
      L14_2 = L4_1.extra_reward_type
      L14_2 = L14_2.gems
      L13_2.type = L14_2
      L14_2 = L3_2.model
      L14_2 = L14_2.user
      L15_2 = L14_2
      L14_2 = L14_2.get_vip_bonus_gems
      L16_2 = L10_2.amount
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.amount = L14_2
      L11_2(L12_2, L13_2)
    else
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L4_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L2_2.rewards = L4_2
  return L2_2
end

L10_1.pass_rewards = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/bastion/icon_pass.nxi"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = true
  return L1_2, L2_2
end

L10_1.pass_icon = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.has_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = L2_2
      L5_2 = L2_2.has_champion_pass
      L7_2 = L1_2
      L5_2 = L5_2(L6_2, L7_2)
      L5_2 = not L5_2
      return L5_2
    end
    L5_2 = not L4_2
    return L5_2
  end
  L4_2 = false
  return L4_2
end

L10_1.is_buy_available = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_pass
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L10_1.buyed_pass_id = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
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
  if L2_2 then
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
    L5_2 = "vs_text"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "reward_other"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "pass_rewards_container"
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
    return
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.fill_data
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_subheader"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["bastion.rewards_window_text"]
  L3_2.caption = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.buyed_pass_id
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "common_pass_shadow"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "advance_pass_shadow"
  L5_2 = L5_2(L6_2, L7_2)
  if L3_2 then
    L7_2 = A0_2
    L6_2 = A0_2.advance_pass_donate_id
    L6_2 = L6_2(L7_2)
    if L3_2 == L6_2 then
      L4_2.visible = true
      L5_2.visible = false
    else
      L4_2.visible = false
      L5_2.visible = false
    end
  else
    L4_2.visible = false
    L5_2.visible = false
  end
  L7_2 = A0_2
  L6_2 = A0_2.fill_pass_rewards
  L6_2(L7_2)
end

L10_1.fill_data = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  L2_2 = {}
  L2_2.string_type = "fix_item_icon"
  L2_2.icon = "gamedata/art/actions/icon_x10_benefits.nxi"
  L2_2.name_key = "tournament.pass.reward_try"
  L3_2 = {}
  L3_2.amount = 10
  L2_2.key_params = L3_2
  L3_2 = {}
  L3_2.string_type = "fix_icon"
  L3_2.icon = "gamedata/art/bastion/icon_essense_pass.nxi"
  L3_2.name_key = "bastion.pass.essence_bonus"
  L4_2 = {}
  L5_2 = L3_1.bastion_settings
  L5_2 = L5_2.champion_pass_bonus
  L5_2 = L5_2 / 100
  L4_2.bonus = L5_2
  L3_2.key_params = L4_2
  L4_2 = {}
  L4_2.string_type = "fix_icon"
  L4_2.icon = "gamedata/art/actions/exp_bonus_60.nxi"
  L4_2.name_key = "bastion.pass.reward_bonus_exp"
  L5_2 = {}
  L6_2 = L3_1.bastion_settings
  L6_2 = L6_2.champion_pass_exp_bonus
  L5_2.amount = L6_2
  L4_2.key_params = L5_2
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
    L9_2 = MyGUI
    L9_2 = L9_2.LayoutManager
    L9_2 = L9_2.getInstancePtr
    L9_2 = L9_2()
    L10_2 = L9_2
    L9_2 = L9_2.loadLayout
    L11_2 = "ui/treasure/reward_empty.layout"
    L12_2 = ""
    L13_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L9_2 = L9_2[1]
    L10_2 = L6_1.fill_event_reward
    L11_2 = L9_2
    L12_2 = L8_2
    L13_2 = {}
    L13_2.is_mini = true
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    if L10_2 then
      L11_2 = L8_2.string_type
      if L11_2 == "fix_item_icon" then
        L12_2 = L10_2
        L11_2 = L10_2.findWidget
        L13_2 = "reward_item"
        L11_2 = L11_2(L12_2, L13_2)
        L11_2.frame_color = "#ebae0a"
      end
      L11_2 = {}
      L12_2 = 0
      L13_2 = L3_2
      L11_2[1] = L12_2
      L11_2[2] = L13_2
      L9_2.position = L11_2
      L9_2.inheritsPick = false
      L11_2 = L7_1.setup_button_click
      L12_2 = L9_2
      
      function L13_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L9_2
        L3_3 = L8_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L11_2(L12_2, L13_2)
      L11_2 = L8_1.get_reward_info
      L12_2 = L8_2
      L11_2 = L11_2(L12_2)
      L13_2 = L2_2
      L12_2 = L2_2.createWidget
      L14_2 = "TextWidget"
      L15_2 = "nx_label_h3"
      L16_2 = MyGUI
      L16_2 = L16_2.IntCoord
      L17_2 = 39
      L18_2 = L3_2 - 3
      L19_2 = 190
      L20_2 = 40
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = MyGUI
      L17_2 = L17_2.Align
      L17_2 = L17_2()
      L18_2 = ""
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L14_2 = L12_2
      L13_2 = L12_2.setProperty
      L15_2 = "TextAlign"
      L16_2 = "Left VCenter"
      L13_2(L14_2, L15_2, L16_2)
      L14_2 = L12_2
      L13_2 = L12_2.setProperty
      L15_2 = "WordWrap"
      L16_2 = "true"
      L13_2(L14_2, L15_2, L16_2)
      L13_2 = L11_2.title
      L12_2.caption = L13_2
    end
    L3_2 = L3_2 + 50
  end
end

L10_1.fill_champion_pass_rewards = L14_1

function L14_1(A0_2, A1_2)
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

L10_1.sort_items = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L4_2 = L3_2.current_season_def
      L6_2 = L1_2
      L5_2 = L1_2.destroyAllChilds
      L5_2(L6_2)
      L5_2 = {}
      L6_2 = {}
      L7_2 = {}
      L8_2 = L4_2.road
      if L8_2 then
        L8_2 = ipairs
        L9_2 = L4_2.road
        L9_2 = L9_2.list
        L9_2 = L9_2.by_id_sorted
        L8_2, L9_2, L10_2 = L8_2(L9_2)
        for L11_2, L12_2 in L8_2, L9_2, L10_2 do
          L13_2 = L12_2.is_donate
          if L13_2 then
            L13_2 = L4_1.extra_reward_type
            L13_2 = L13_2._tostring
            L14_2 = L12_2.reward_type
            L13_2 = L13_2[L14_2]
            L14_2 = L7_2[L13_2]
            if L14_2 then
              L14_2 = ipairs
              L15_2 = L5_2
              L14_2, L15_2, L16_2 = L14_2(L15_2)
              for L17_2, L18_2 in L14_2, L15_2, L16_2 do
                L19_2 = L18_2.string_type
                if L19_2 == L13_2 then
                  L19_2 = L18_2.id
                  if L19_2 then
                    L19_2 = L18_2.id
                    L20_2 = L12_2.reward_id
                    if L19_2 ~= L20_2 then
                      goto lbl_65
                    end
                  end
                  L19_2 = L18_2.amount
                  L20_2 = L12_2.reward_amount
                  L19_2 = L19_2 + L20_2
                  L18_2.amount = L19_2
                  break
                end
                ::lbl_65::
              end
            else
              L14_2 = L13_1
              L15_2 = L12_2
              L16_2 = L13_2
              L14_2 = L14_2(L15_2, L16_2)
              L15_2 = L11_1[L14_2]
              if not L15_2 then
                L15_2 = 0
              end
              L16_2 = {}
              L16_2.string_type = L13_2
              L17_2 = L12_2.reward_type
              L16_2.type = L17_2
              L17_2 = L12_2.reward_id
              L16_2.id = L17_2
              L17_2 = L12_2.reward_amount
              L16_2.amount = L17_2
              L17_2 = L12_2.reward_tag
              L16_2.tag = L17_2
              L16_2.priority = L15_2
              L17_2 = L12_2.reward_variants
              L16_2.variants = L17_2
              L17_2 = L16_2.string_type
              if L17_2 == "none" then
                L17_2 = L12_2.reward_tag
                if L17_2 then
                  L17_2 = L12_2.reward_tag
                  if L17_2 ~= "" then
                    L17_2 = L12_2.reward_tag
                    L16_2.chest_type = L17_2
                  end
                end
              end
              L17_2 = L12_1[L14_2]
              if L17_2 then
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L5_2
                L19_2 = L16_2
                L17_2(L18_2, L19_2)
              else
                L17_2 = table
                L17_2 = L17_2.insert
                L18_2 = L6_2
                L19_2 = L16_2
                L17_2(L18_2, L19_2)
              end
              L7_2[L13_2] = true
            end
          end
        end
      end
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L5_2
      L10_2 = {}
      L10_2.string_type = "fix_icon"
      L10_2.icon = "gamedata/art/bastion/icon_benefit_4.nxi"
      L10_2.name_key = "bastion.pass_wnd.shop_speedup_text"
      L10_2.priority = 13
      L8_2(L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L5_2
      L10_2 = {}
      L10_2.string_type = "fix_item_icon"
      L10_2.icon = "gamedata/art/actions/icon_x5_benefit.nxi"
      L10_2.name_key = "bastion.pass_wnd.shop_try_text"
      L10_2.priority = 12
      L8_2(L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L5_2
      L10_2 = {}
      L10_2.string_type = "fix_item_icon"
      L10_2.icon = "gamedata/art/bastion/icon_shop_pass.nxi"
      L10_2.name_key = "bastion.pass_wnd.shop_pass_text"
      L10_2.priority = 11
      L8_2(L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.sort
      L9_2 = L5_2
      L10_2 = A0_2.sort_items
      L8_2(L9_2, L10_2)
      L8_2 = 0
      L9_2 = 0
      L10_2 = 0
      L11_2 = 35
      L12_2 = 35
      L13_2 = #L5_2
      if 5 < L13_2 then
        L13_2 = 5
        if L13_2 then
          goto lbl_161
        end
      end
      L13_2 = #L5_2
      ::lbl_161::
      if L13_2 <= 5 then
        L14_2 = 190
        if L14_2 then
          goto lbl_167
        end
      end
      L14_2 = 70
      ::lbl_167::
      if L13_2 <= 5 then
        L15_2 = -2
        if L15_2 then
          goto lbl_173
        end
      end
      L15_2 = 0
      ::lbl_173::
      L16_2 = 1
      L17_2 = #L5_2
      L18_2 = 1
      for L19_2 = L16_2, L17_2, L18_2 do
        L20_2 = L5_2[L19_2]
        L21_2 = MyGUI
        L21_2 = L21_2.LayoutManager
        L21_2 = L21_2.getInstancePtr
        L21_2 = L21_2()
        L22_2 = L21_2
        L21_2 = L21_2.loadLayout
        L23_2 = "ui/treasure/reward_empty.layout"
        L24_2 = ""
        L25_2 = L1_2
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L21_2 = L21_2[1]
        L22_2 = L6_1.fill_event_reward
        L23_2 = L21_2
        L24_2 = L20_2
        L25_2 = {}
        L26_2 = L4_2.reskin
        L25_2.reskin = L26_2
        L25_2.is_mini = true
        L22_2 = L22_2(L23_2, L24_2, L25_2)
        if L22_2 then
          L23_2 = {}
          L24_2 = L8_2
          L25_2 = L9_2
          L23_2[1] = L24_2
          L23_2[2] = L25_2
          L21_2.position = L23_2
          L21_2.inheritsPick = false
          L23_2 = L7_1.setup_button_click
          L24_2 = L21_2
          
          function L25_2()
            local L0_3, L1_3, L2_3, L3_3
            L0_3 = A0_2
            L1_3 = L0_3
            L0_3 = L0_3.on_reward_click
            L2_3 = L21_2
            L3_3 = L20_2
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L23_2(L24_2, L25_2)
          L23_2 = L8_1.get_reward_info
          L24_2 = L20_2
          L23_2 = L23_2(L24_2)
          if L23_2 then
            L25_2 = L1_2
            L24_2 = L1_2.createWidget
            L26_2 = "TextWidget"
            L27_2 = "nx_label_h3"
            L28_2 = MyGUI
            L28_2 = L28_2.IntCoord
            L29_2 = L8_2 + L11_2
            L30_2 = L9_2
            L31_2 = L14_2
            L32_2 = 40
            L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2)
            L29_2 = MyGUI
            L29_2 = L29_2.Align
            L29_2 = L29_2()
            L30_2 = ""
            L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
            L26_2 = L24_2
            L25_2 = L24_2.setProperty
            L27_2 = "TextAlign"
            L28_2 = "Left VCenter"
            L25_2(L26_2, L27_2, L28_2)
            L26_2 = L24_2
            L25_2 = L24_2.setProperty
            L27_2 = "WordWrap"
            L28_2 = "true"
            L25_2(L26_2, L27_2, L28_2)
            L25_2 = L23_2.title
            L24_2.caption = L25_2
          end
        end
        L10_2 = L10_2 + 1
        L23_2 = L9_2 + L12_2
        L9_2 = L23_2 + L15_2
        if L13_2 < L10_2 then
          L10_2 = 0
          L9_2 = 0
          L8_2 = L8_2 + 110
        end
      end
      L9_2 = 0
      L16_2 = #L6_2
      if 0 < L16_2 then
        L16_2 = A0_2.root
        L17_2 = L16_2
        L16_2 = L16_2.findWidget
        L18_2 = "reward_other"
        L16_2 = L16_2(L17_2, L18_2)
        L17_2 = A0_2.root
        L18_2 = L17_2
        L17_2 = L17_2.findWidget
        L19_2 = "pass_rewards_container"
        L17_2 = L17_2(L18_2, L19_2)
        L16_2.visible = true
        L17_2.visible = true
        L18_2 = table
        L18_2 = L18_2.sort
        L19_2 = L6_2
        L20_2 = A0_2.sort_items
        L18_2(L19_2, L20_2)
        L18_2 = 40
        L19_2 = L17_2.width
        L20_2 = #L6_2
        L20_2 = L20_2 * L18_2
        L19_2 = L19_2 - L20_2
        L19_2 = L19_2 / 2
        L20_2 = ipairs
        L21_2 = L6_2
        L20_2, L21_2, L22_2 = L20_2(L21_2)
        for L23_2, L24_2 in L20_2, L21_2, L22_2 do
          L25_2 = MyGUI
          L25_2 = L25_2.LayoutManager
          L25_2 = L25_2.getInstancePtr
          L25_2 = L25_2()
          L26_2 = L25_2
          L25_2 = L25_2.loadLayout
          L27_2 = "ui/treasure/reward_empty.layout"
          L28_2 = ""
          L29_2 = L17_2
          L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
          L25_2 = L25_2[1]
          L26_2 = L6_1.fill_event_reward
          L27_2 = L25_2
          L28_2 = L24_2
          L29_2 = {}
          L30_2 = L4_2.reskin
          L29_2.reskin = L30_2
          L29_2.is_small = true
          L26_2 = L26_2(L27_2, L28_2, L29_2)
          if L26_2 then
            L27_2 = {}
            L28_2 = L19_2
            L29_2 = L9_2
            L27_2[1] = L28_2
            L27_2[2] = L29_2
            L25_2.position = L27_2
            L25_2.inheritsPick = false
            L27_2 = L7_1.setup_button_click
            L28_2 = L25_2
            
            function L29_2()
              local L0_3, L1_3, L2_3, L3_3
              L0_3 = A0_2
              L1_3 = L0_3
              L0_3 = L0_3.on_reward_click
              L2_3 = L25_2
              L3_3 = L24_2
              L0_3(L1_3, L2_3, L3_3)
            end
            
            L27_2(L28_2, L29_2)
          end
          L19_2 = L19_2 + L18_2
        end
        L9_2 = L9_2 + 40
      end
    end
  end
end

L10_1.fill_pass_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A2_2.type
      L5_2 = L4_1.extra_reward_type
      L5_2 = L5_2.relic_rnd
      if L4_2 == L5_2 then
        L4_2 = A0_2.relic_rnd_reward_popup
        L5_2 = L4_2
        L4_2 = L4_2.update_info
        L6_2 = L3_2
        L4_2(L5_2, L6_2)
        L4_2 = A0_2.relic_rnd_reward_popup
        L4_2 = L4_2.root
        L5_2 = L4_2
        L4_2 = L4_2.show_on_widget
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      else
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
end

L10_1.on_reward_click = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "title"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.advance_pass_donate_id
  L5_2 = L5_2(L6_2)
  L5_2 = A2_2 == L5_2
  L7_2 = A0_2
  L6_2 = A0_2.champion_pass_donate_id
  L6_2 = L6_2(L7_2)
  L6_2 = A2_2 == L6_2
  L7_2 = nil
  if L6_2 then
    L8_2 = TRSTR
    L8_2 = L8_2["bastion.pass.champion_name"]
    L4_2.caption = L8_2
    L8_2 = L3_1.bastion_settings
    L7_2 = L8_2.champion_pass_bonus
  elseif L5_2 then
    L8_2 = TRSTR
    L8_2 = L8_2["bastion.pass_name_advanced"]
    L4_2.caption = L8_2
    L8_2 = L3_1.bastion_settings
    L7_2 = L8_2.advanced_pass_bonus
  else
    L8_2 = TRSTR
    L8_2 = L8_2["bastion.pass_name"]
    L4_2.caption = L8_2
    L8_2 = L3_1.bastion_settings
    L7_2 = L8_2.common_pass_bonus
  end
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "rewards_text"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "rewards_text_gems"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L8_2.caption
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["bastion.pass_wnd.essense_bonus"]
  L14_2 = L7_2
  L15_2 = "%"
  L14_2 = L14_2 .. L15_2
  L12_2.amount = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L9_2.visible = true
  L9_2.caption = L11_2
  L13_2 = L9_2
  L12_2 = L9_2.setProperty
  L14_2 = "WordWrap"
  L15_2 = "false"
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L8_2.width
  L14_2 = 20
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L8_2.left
  L14_2 = 123
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.position = L12_2
  L8_2.caption = L10_2
  L13_2 = L8_2
  L12_2 = L8_2.setProperty
  L14_2 = "WordWrap"
  L15_2 = "false"
  L12_2(L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L8_2.width
  L14_2 = 20
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L8_2.left
  L14_2 = 143
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.position = L12_2
end

L10_1.fill_pass = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L3_2 = A0_2.champion_pass_donate_id
  L3_2 = L3_2(L4_2)
  if A2_2 == L3_2 then
    L3_2 = L10_1.baseclass
    L3_2 = L3_2.setup_buy_button
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L3_2(L4_2, L5_2, L6_2)
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.has_champion_pass
    L5_2 = L2_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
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
    return
  end
  L3_2 = L10_1.baseclass
  L3_2 = L3_2.setup_buy_button
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.buyed_pass_id
  L3_2 = L3_2(L4_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = not L3_2
  L4_2.enabled = L6_2
  L4_2.visible = true
  if not L3_2 then
    L4_2.enabled = true
  elseif L3_2 and L3_2 == A2_2 then
    L4_2.visible = false
    L5_2.visible = true
  else
    L7_2 = A0_2
    L6_2 = A0_2.advance_pass_donate_id
    L6_2 = L6_2(L7_2)
    if L3_2 == L6_2 then
      L4_2.enabled = false
      L6_2 = L2_1.instance
      L7_2 = L6_2
      L6_2 = L6_2.server_time
      L6_2 = L6_2(L7_2)
      L8_2 = A0_2
      L7_2 = A0_2.get_model
      L7_2 = L7_2(L8_2)
      L8_2 = L7_2
      L7_2 = L7_2.have_common_pass
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L4_2.visible = false
        L5_2.visible = true
        L7_2 = TRSTR
        L7_2 = L7_2["hammer.pass.bough"]
        L5_2.caption = L7_2
      else
        L4_2.visible = true
      end
    else
      L4_2.enabled = true
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "vip_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.visible
  L6_2.visible = L7_2
end

L10_1.setup_buy_button = L14_1
return L10_1
