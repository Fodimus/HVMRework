local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "ui.rewards_info_popup"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.choose_pass.choose_pass_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.season_battle.reward_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.iap"
L10_1 = L10_1(L11_1)
L11_1 = L1_1.class
L12_1 = L2_1
L11_1 = L11_1(L12_1)
L11_1.name = "bingo_titans_pass_modal"
L12_1 = {}
L13_1 = {}
L13_1.icon = "gamedata/art/bingo_titans/skip_max.nxi"
L13_1.text = "bingo_titans.skip.limit_reward"
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.skip_points_pass_max
L13_1.value = L14_1
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.skip_points_extra_pass_max
L13_1.value_ad = L14_1
L13_1.priority = 11
L12_1.limit = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/bingo_titans/skip_speed.nxi"
L13_1.text = "bingo_titans.skip.add_cd_reward"
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.pass_add_skip_cd
L13_1.value = L14_1
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.advanced_pass_add_skip_cd
L13_1.value_ad = L14_1
L13_1.priority = 10
L12_1.add_cd = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/bingo_titans/pass_coins.nxi"
L13_1.text = "bingo_titans.coins_reward"
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.normal_pass_reward_coef
L13_1.value = L14_1
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.advanced_pass_reward_coef
L13_1.value_ad = L14_1
L12_1.coins = L13_1
L13_1 = {}
L13_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L13_1.text_common = "military_missions.endless_bank_reward_descr"
L13_1.text = "military_missions.endless_bank_reward_descr"
L13_1.text_ad = "military_missions.endless_bank_multi_descr"
L14_1 = L4_1.bingo_titans_settings
L14_1 = L14_1.advanced_pass_endless_bank_multiplier
L13_1.value_ad = L14_1
L13_1.sign = "x"
L13_1.priority = 12
L12_1.endless_bank = L13_1
L13_1 = {}
L13_1.titans_rune_rnd_high = 15
L13_1.relic = 11
L13_1.titan_soul_stone_rnd = 10
L13_1.titans_rune_rnd = 9
L13_1.item = 8
L13_1.titan_fragment_rnd = 7
L13_1.none = 6
L13_1.soul_stone_rnd = 3
L13_1.legend_soul_stone_rnd = 4
L13_1.titan_attack = 2
L13_1.synergy = 1
L13_1.endless_bank = 0

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.reward_type
  L3_2 = L5_1.extra_reward_type
  L3_2 = L3_2.titans_rune_rnd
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

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/bingo_titans_pass_window.layout"
end

L11_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bingo_titans
  L5_2 = L3_2
  L4_2 = L3_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2._action_info = L4_2
  L4_2 = L11_1.baseclass
  L4_2 = L4_2.on_show
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = L9_1
  L5_2 = A0_2.root
  L6_2 = "bingo_titans"
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.sb_popup = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.has_donate_pass
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "advanced_pass_back"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "common_pass"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "nx_pass_advance_back"
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "pass_back"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
  end
end

L11_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.end_at
  if not L3_2 then
    L3_2 = 0
  end
  A0_2._action_end_time = L3_2
end

L11_1.set_action_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.has_advance_donate_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = nil
    return L5_2
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_pass_donate_id
  L5_2 = L5_2(L6_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_advanced_pass_donate_id
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.has_donate_pass
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L6_2 or L8_2
  if not L7_2 or not L6_2 then
    L8_2 = L5_2
  end
  return L8_2
end

L11_1.pass_donate_id = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = L3_1.instance
  L5_2 = L4_1.bingo_titans_pass
  L5_2 = L5_2.by_donate_id
  L5_2 = L5_2[A1_2]
  L6_2 = ipairs
  L7_2 = L5_2.rewards
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.type
    L12_2 = L5_1.extra_reward_type
    L12_2 = L12_2.gems
    if L11_2 == L12_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = {}
      L14_2 = L5_1.extra_reward_type
      L14_2 = L14_2.gems
      L13_2.type = L14_2
      L14_2 = L4_2.model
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
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L2_2.rewards = L3_2
  return L2_2
end

L11_1.pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L3_2.reskin
  L6_2 = A0_2
  L5_2 = A0_2.pass_donate_id
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = L2_2
    L6_2 = L2_2.get_advanced_pass_donate_id
    L6_2 = L6_2(L7_2)
    if L5_2 == L6_2 then
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/bingo_titans/"
      L9_2 = L4_2
      L10_2 = "/icon_pass_advanced.nxi"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = true
      return L6_2, L7_2
  end
  else
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/bingo_titans/"
    L9_2 = L4_2
    L10_2 = "/icon_pass_gold.nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = true
    return L6_2, L7_2
  end
end

L11_1.pass_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.bingo_titans
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.bingo_titans
  L4_2 = L2_2.active
  if L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.has_advance_donate_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = true
      return L4_2
    end
  end
  L4_2 = false
  return L4_2
end

L11_1.is_buy_available = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "common_pass"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2 = L4_2(L5_2)
  L5_2 = "#ffffff"
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "header"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "reward_header"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L3_2 = {}
  L4_2 = 285
  L5_2 = L1_2.position
  L5_2 = L5_2.top
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L1_2.position = L3_2
  L3_2 = {}
  L4_2 = 255
  L5_2 = L2_2.size
  L5_2 = L5_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.size = L3_2
  L3_2 = {}
  L4_2 = 220
  L5_2 = 20
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
end

L11_1.fill_data = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A2_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.image = L4_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "title"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.bingo_titans
  L9_2 = L7_2
  L8_2 = L7_2.get_advanced_pass_donate_id
  L8_2 = L8_2(L9_2)
  L8_2 = A2_2 == L8_2
  if L8_2 then
    L9_2 = TRSTR
    L9_2 = L9_2["bingo_titans.advanced_pass_name"]
    if L9_2 then
      goto lbl_33
    end
  end
  L9_2 = TRSTR
  L9_2 = L9_2["bingo_titans.common_pass_name"]
  ::lbl_33::
  L6_2.caption = L9_2
  L9_2 = {}
  L10_2 = L6_2.position
  L10_2 = L10_2.left
  L11_2 = 2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L6_2.position = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.fill_donate_rewards
  L12_2 = A1_2
  L11_2 = A1_2.findWidget
  L13_2 = "rewards_text"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A2_2
  L13_2 = A1_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L9_2 = A0_2.fill_pass_rewards
  L11_2 = A2_2
  L12_2 = L8_2
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_buy_button
  L11_2 = A1_2
  L12_2 = A2_2
  L9_2(L10_2, L11_2, L12_2)
end

L11_1.fill_pass = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L6_2 = A0_2
  L5_2 = A0_2.get_pass_rewards
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "rewards_descr"
    L14_2 = L9_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = nil
    L13_2 = L10_2.type
    if L13_2 == "none" then
      L13_2 = L10_2.tag
      if L13_2 then
        L13_2 = L10_2.tag
        if L13_2 == "titan_pick" then
          L13_2 = TRSTR
          L12_2 = L13_2.icon_titan_pick
      end
    end
    else
      L14_2 = A0_2
      L13_2 = A0_2.get_reward_icon
      L15_2 = L10_2.type
      L13_2 = L13_2(L14_2, L15_2)
      L12_2 = L13_2
    end
    L13_2 = L12_2
    L14_2 = "x"
    L15_2 = L8_1.int_to_string
    L16_2 = L10_2.amount
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L11_2.caption = L13_2
    L13_2 = L5_1.reward_type
    L13_2 = L13_2._tostring
    L14_2 = L10_2.type
    L13_2 = L13_2[L14_2]
    L14_2 = L6_1.setup_button_click
    L15_2 = L11_2
    
    function L16_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L11_2
      L3_3 = {}
      L4_3 = L13_2
      L3_3.string_type = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L14_2(L15_2, L16_2)
  end
  L7_2 = A3_2
  L6_2 = A3_2.createWidget
  L8_2 = "Widget"
  L9_2 = "PanelEmpty"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = 2
  L12_2 = 116
  L13_2 = A3_2.width
  L14_2 = 80
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L6_2.inheritsPick = true
  L8_2 = L4_2
  L7_2 = L4_2.get_advanced_pass_donate_id
  L7_2 = L7_2(L8_2)
  L7_2 = A2_2 == L7_2
  L8_2 = 18
  L9_2 = 0
  L10_2 = {}
  L11_2 = "limit"
  L12_2 = "add_cd"
  L13_2 = "coins"
  L14_2 = "endless_bank"
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L10_2[3] = L13_2
  L10_2[4] = L14_2
  L11_2 = ipairs
  L12_2 = L10_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L12_1[L15_2]
    if L7_2 then
      L17_2 = L16_2.value_ad
      if L17_2 then
        goto lbl_93
      end
    end
    L17_2 = L16_2.value
    ::lbl_93::
    L19_2 = L6_2
    L18_2 = L6_2.createWidget
    L20_2 = "Widget"
    L21_2 = "PanelEmpty"
    L22_2 = MyGUI
    L22_2 = L22_2.IntCoord
    L23_2 = L8_2
    L24_2 = L9_2
    L25_2 = 40
    L26_2 = 24
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
    L23_2 = MyGUI
    L23_2 = L23_2.Align
    L23_2 = L23_2()
    L24_2 = ""
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L19_2 = L7_1.create_image_widget
    L20_2 = L18_2
    L21_2 = {}
    L21_2.w = 24
    L21_2.h = 24
    L19_2 = L19_2(L20_2, L21_2)
    L21_2 = L18_2
    L20_2 = L18_2.createWidget
    L22_2 = "TextWidget"
    L23_2 = "nx_label_h3"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = 24
    L26_2 = 2
    L27_2 = 16
    L28_2 = 20
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L22_2 = L20_2
    L21_2 = L20_2.setProperty
    L23_2 = "TextAlign"
    L24_2 = "Left VCenter"
    L21_2(L22_2, L23_2, L24_2)
    L18_2.inheritsPick = false
    L18_2.needMouse = true
    L21_2 = L6_1.setup_button_click
    L22_2 = L18_2
    
    function L23_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L7_2
      if L5_3 then
        L5_3 = L16_2.text_ad
        if L5_3 then
          goto lbl_12
        end
      end
      L5_3 = L16_2.text
      ::lbl_12::
      L4_3.name_key = L5_3
      L5_3 = {}
      L6_3 = L17_2
      L5_3.count = L6_3
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L21_2(L22_2, L23_2)
    if L17_2 then
      L21_2 = "x"
      L22_2 = L17_2
      L21_2 = L21_2 .. L22_2
      L20_2.caption = L21_2
    end
    L21_2 = application
    L21_2 = L21_2.resources
    L22_2 = L21_2
    L21_2 = L21_2.GetDelayedImage
    L23_2 = L16_2.icon
    L21_2 = L21_2(L22_2, L23_2)
    L19_2.image = L21_2
    L21_2 = L20_2.textSize
    L21_2 = L21_2.width
    L22_2 = MyGUI
    L22_2 = L22_2.IntSize
    L23_2 = 24 + L21_2
    L24_2 = L18_2.height
    L22_2 = L22_2(L23_2, L24_2)
    L18_2.size = L22_2
    if L14_2 == 2 then
      L9_2 = L9_2 + 25
      L8_2 = 22
    else
      L22_2 = L18_2.width
      L22_2 = L8_2 + L22_2
      L8_2 = L22_2 + 12
    end
    if L15_2 == "endless_bank" then
      L22_2 = MyGUI
      L22_2 = L22_2.IntSize
      L23_2 = L19_2.size
      L23_2 = L23_2.width
      L23_2 = L23_2 * 0.8
      L24_2 = L19_2.size
      L24_2 = L24_2.height
      L24_2 = L24_2 * 0.8
      L22_2 = L22_2(L23_2, L24_2)
      L19_2.size = L22_2
      L22_2 = MyGUI
      L22_2 = L22_2.IntPoint
      L23_2 = 0
      L24_2 = 3
      L22_2 = L22_2(L23_2, L24_2)
      L19_2.position = L22_2
      L22_2 = MyGUI
      L22_2 = L22_2.IntPoint
      L23_2 = L19_2.size
      L23_2 = L23_2.width
      L24_2 = L20_2.position
      L24_2 = L24_2.top
      L22_2 = L22_2(L23_2, L24_2)
      L20_2.position = L22_2
    end
  end
end

L11_1.fill_donate_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.sb_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.sb_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L11_1.on_reward_click = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.bingo_titans
  L6_2 = L4_2
  L5_2 = L4_2.get_trophy_rewards
  L5_2 = L5_2(L6_2)
  if A2_2 then
    L13_1.titans_rune_rnd_high = 9
  end
  L6_2 = {}
  L7_2 = {}
  L8_2 = ipairs
  L9_2 = L5_2 or L9_2
  if not L5_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.donate_id
    if L13_2 then
      L13_2 = L12_2.donate_id
      if L13_2 == A1_2 then
        L14_2 = A0_2
        L13_2 = A0_2.add_reward
        L15_2 = L7_2
        L16_2 = L6_2
        L17_2 = L12_2
        L13_2(L14_2, L15_2, L16_2, L17_2)
      end
    end
  end
  if A2_2 then
    L8_2 = L4_1.bingo_titans_settings
    L8_2 = L8_2.advanced_chest_coef
    L9_2 = L1_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["bingo_titans.pass_benefit.chest_coef"]
    L10_2.count = L8_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L6_2
    L12_2 = {}
    L12_2.string_type = "fix_icon"
    L13_2 = "gamedata/art/valor_tree/icon_benefit_"
    L14_2 = L8_2
    L15_2 = ".nxi"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.icon = L13_2
    L12_2.name_key = L9_2
    L12_2.priority = 20
    L10_2(L11_2, L12_2)
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L6_2
    L12_2 = {}
    L12_2.string_type = "endless_bank"
    L12_2.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
    L13_2 = L1_1.format
    L14_2 = {}
    L15_2 = TRSTR
    L15_2 = L15_2["military_missions.endless_bank_multi_descr"]
    L16_2 = L4_1.bingo_titans_settings
    L16_2 = L16_2.advanced_pass_endless_bank_multiplier
    L14_2.count = L16_2
    L14_2[1] = L15_2
    L13_2 = L13_2(L14_2)
    L12_2.name_key = L13_2
    L12_2.priority = 12
    L10_2(L11_2, L12_2)
  else
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2
    L10_2 = {}
    L10_2.string_type = "fix_icon"
    L10_2.icon = "gamedata/art/bingo_titans/bingo_chest_normal.nxi"
    L11_2 = TRSTR
    L11_2 = L11_2["bingo_titans.chest_access"]
    L10_2.name_key = L11_2
    L10_2.priority = 20
    L8_2(L9_2, L10_2)
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L6_2
    L10_2 = {}
    L10_2.string_type = "endless_bank"
    L10_2.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
    L11_2 = TRSTR
    L11_2 = L11_2["military_missions.endless_bank_reward_descr"]
    L10_2.name_key = L11_2
    L10_2.priority = 12
    L8_2(L9_2, L10_2)
  end
  L8_2 = table
  L8_2 = L8_2.insert
  L9_2 = L6_2
  L10_2 = {}
  L10_2.string_type = "fix_icon"
  L10_2.icon = "gamedata/art/bingo_titans/pass_coins.nxi"
  L11_2 = TRSTR
  L11_2 = L11_2["bingo_titans.coins_reward_descr"]
  L10_2.name_key = L11_2
  L10_2.priority = 13
  L8_2(L9_2, L10_2)
  L8_2 = table
  L8_2 = L8_2.sort
  L9_2 = L6_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    if L2_3 ~= L3_3 then
      L2_3 = A0_3.priority
      L3_3 = A1_3.priority
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    L2_3 = A0_3.string_type
    if L2_3 == "titans_rune_rnd" then
      L2_3 = A1_3.string_type
      if L2_3 == "titans_rune_rnd" then
        L2_3 = tonumber
        L3_3 = A0_3.tag
        L2_3 = L2_3(L3_3)
        if not L2_3 then
          L2_3 = 0
        end
        L3_3 = tonumber
        L4_3 = A1_3.tag
        L3_3 = L3_3(L4_3)
        if not L3_3 then
          L3_3 = 0
        end
        if L2_3 ~= L3_3 then
          L4_3 = L2_3 > L3_3
          return L4_3
        end
    end
    else
      L2_3 = A0_3.string_type
      if L2_3 == "item" then
        L2_3 = A1_3.string_type
        if L2_3 == "item" then
          L2_3 = A0_3.id
          if not L2_3 then
            L2_3 = 0
          end
          L3_3 = A1_3.id
          if not L3_3 then
            L3_3 = 0
          end
          if L2_3 ~= L3_3 then
            L4_3 = L2_3 > L3_3
            return L4_3
          end
        end
      end
    end
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = {}
  L10_2 = 6
  L11_2 = 4
  L12_2 = ipairs
  L13_2 = L6_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    if L15_2 <= L11_2 then
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L8_2
      L19_2 = L16_2
      L17_2(L18_2, L19_2)
    else
      L17_2 = L10_2 + L11_2
      if L15_2 <= L17_2 then
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L9_2
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "pass_rewards"
  L12_2 = L12_2(L13_2, L14_2)
  L14_2 = L12_2
  L13_2 = L12_2.destroyAllChilds
  L13_2(L14_2)
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "reward_other"
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "pass_rewards_container"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L14_2
  L15_2 = L14_2.destroyAllChilds
  L15_2(L16_2)
  L15_2 = #L8_2
  if 0 < L15_2 then
    L15_2 = 0
    L16_2 = 0
    L17_2 = 0
    L18_2 = 40
    L19_2 = 40
    L20_2 = #L8_2
    L20_2 = L11_2 or L20_2
    if not (L11_2 < L20_2) or not L11_2 then
      L20_2 = #L8_2
    end
    L21_2 = 190
    L22_2 = ipairs
    L23_2 = L8_2
    L22_2, L23_2, L24_2 = L22_2(L23_2)
    for L25_2, L26_2 in L22_2, L23_2, L24_2 do
      L27_2 = MyGUI
      L27_2 = L27_2.LayoutManager
      L27_2 = L27_2.getInstancePtr
      L27_2 = L27_2()
      L28_2 = L27_2
      L27_2 = L27_2.loadLayout
      L29_2 = "ui/treasure/reward_empty.layout"
      L30_2 = ""
      L31_2 = L12_2
      L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
      L27_2 = L27_2[1]
      L28_2 = {}
      L29_2 = L18_2
      L30_2 = L18_2
      L28_2[1] = L29_2
      L28_2[2] = L30_2
      L27_2.size = L28_2
      L26_2.no_anim = true
      L28_2 = L7_1.fill_event_reward
      L29_2 = L27_2
      L30_2 = L26_2
      L31_2 = {}
      L31_2.is_small = true
      L28_2 = L28_2(L29_2, L30_2, L31_2)
      if L28_2 then
        L29_2 = {}
        L30_2 = L15_2
        L31_2 = L16_2
        L29_2[1] = L30_2
        L29_2[2] = L31_2
        L27_2.position = L29_2
        L27_2.inheritsPick = false
        L27_2.needMouse = true
        L29_2 = L6_1.setup_button_click
        L30_2 = L27_2
        
        function L31_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.show_popup
          L2_3 = L27_2
          L3_3 = L26_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L29_2(L30_2, L31_2)
        L29_2 = L0_1.get_reward_info
        L30_2 = L26_2
        L29_2 = L29_2(L30_2)
        L31_2 = L12_2
        L30_2 = L12_2.createWidget
        L32_2 = "TextWidget"
        L33_2 = "nx_label_h3"
        L34_2 = MyGUI
        L34_2 = L34_2.IntCoord
        L35_2 = L15_2 + L18_2
        L35_2 = L35_2 + 4
        L36_2 = L16_2
        L37_2 = L21_2
        L38_2 = L19_2
        L34_2 = L34_2(L35_2, L36_2, L37_2, L38_2)
        L35_2 = MyGUI
        L35_2 = L35_2.Align
        L35_2 = L35_2()
        L36_2 = ""
        L30_2 = L30_2(L31_2, L32_2, L33_2, L34_2, L35_2, L36_2)
        L32_2 = L30_2
        L31_2 = L30_2.setProperty
        L33_2 = "TextAlign"
        L34_2 = "Left VCenter"
        L31_2(L32_2, L33_2, L34_2)
        L32_2 = L30_2
        L31_2 = L30_2.setProperty
        L33_2 = "WordWrap"
        L34_2 = "true"
        L31_2(L32_2, L33_2, L34_2)
        L31_2 = L26_2.string_type
        if L31_2 ~= "titan_soul_stone" then
          L31_2 = L26_2.string_type
          if L31_2 ~= "titan_soul_stone_rnd" then
            goto lbl_242
          end
        end
        L29_2.color = "#ffffff"
        ::lbl_242::
        L31_2 = L29_2.color
        L32_2 = L29_2.title
        L31_2 = L31_2 .. L32_2
        L32_2 = L26_2.string_type
        if L32_2 == "skin" then
          L31_2 = L29_2.title
        end
        L30_2.caption = L31_2
      end
      L17_2 = L17_2 + 1
      L16_2 = L16_2 + L19_2
      if L20_2 <= L17_2 then
        L17_2 = 0
        L16_2 = 0
        L15_2 = L15_2 + 110
      end
    end
  end
  L15_2 = #L9_2
  if 0 < L15_2 then
    L13_2.visible = true
    L14_2.visible = true
    L15_2 = 40
    L16_2 = L14_2.width
    L17_2 = #L9_2
    L17_2 = L17_2 * L15_2
    L16_2 = L16_2 - L17_2
    L16_2 = L16_2 / 2
    L17_2 = L16_2
    L18_2 = 0
    L19_2 = ipairs
    L20_2 = L9_2
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L24_2 = MyGUI
      L24_2 = L24_2.LayoutManager
      L24_2 = L24_2.getInstancePtr
      L24_2 = L24_2()
      L25_2 = L24_2
      L24_2 = L24_2.loadLayout
      L26_2 = "ui/treasure/reward_empty.layout"
      L27_2 = ""
      L28_2 = L14_2
      L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
      L24_2 = L24_2[1]
      L25_2 = {}
      L26_2 = L15_2
      L27_2 = L15_2
      L25_2[1] = L26_2
      L25_2[2] = L27_2
      L24_2.size = L25_2
      L23_2.no_anim = true
      L25_2 = L7_1.fill_event_reward
      L26_2 = L24_2
      L27_2 = L23_2
      L28_2 = {}
      L28_2.is_small = true
      L25_2 = L25_2(L26_2, L27_2, L28_2)
      if L25_2 then
        L26_2 = {}
        L27_2 = L17_2
        L28_2 = L18_2
        L26_2[1] = L27_2
        L26_2[2] = L28_2
        L24_2.position = L26_2
        L24_2.inheritsPick = false
        L24_2.needMouse = true
        L26_2 = L6_1.setup_button_click
        L27_2 = L24_2
        
        function L28_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.show_popup
          L2_3 = L24_2
          L3_3 = L23_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L26_2(L27_2, L28_2)
      end
      L17_2 = L17_2 + L15_2
    end
  else
    L13_2.visible = false
    L14_2.visible = false
  end
end

L11_1.fill_pass_rewards = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L5_1.extra_reward_type
  L4_2 = L4_2._tostring
  L5_2 = A3_2.reward_type
  L4_2 = L4_2[L5_2]
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = ipairs
    L2_3 = A2_2
    L1_3, L2_3, L3_3 = L1_3(L2_3)
    for L4_3, L5_3 in L1_3, L2_3, L3_3 do
      L6_3 = L5_3.string_type
      L7_3 = L4_2
      if L6_3 == L7_3 then
        L6_3 = A0_3.reward_id
        if L6_3 then
          L6_3 = L5_3.id
          L7_3 = A0_3.reward_id
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        L6_3 = L5_3.tag
        if L6_3 then
          L6_3 = L5_3.tag
          L7_3 = A0_3.reward_tag
          if L6_3 ~= L7_3 then
            goto lbl_24
          end
        end
        return L5_3
      end
      ::lbl_24::
    end
    L1_3 = false
    return L1_3
  end
  
  L6_2 = L5_2
  L7_2 = A3_2
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2[L4_2]
  if L7_2 and L6_2 then
    L7_2 = L6_2.amount
    L8_2 = A3_2.reward_amount
    L7_2 = L7_2 + L8_2
    L6_2.amount = L7_2
  else
    L7_2 = L7_1.prepear_reward_data
    L8_2 = A3_2
    L7_2 = L7_2(L8_2)
    A1_2[L4_2] = 1
    L8_2 = L7_2.tag
    if L8_2 then
      L8_2 = L7_2.tag
      if L8_2 == "titan_pick" then
        L7_2.priority = 16
    end
    else
      L8_2 = L14_1
      L9_2 = A3_2
      L10_2 = L4_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L13_1[L8_2]
      if not L9_2 then
        L9_2 = 0
      end
      L7_2.priority = L9_2
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A2_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = #A2_2
    L7_2.original_index = L8_2
  end
end

L11_1.add_reward = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L0_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A0_2.sb_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.sb_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
  end
  else
    L4_2 = A2_2.name_key
    if L4_2 then
      L4_2 = A0_2.sb_popup
      L5_2 = L4_2
      L4_2 = L4_2.update_info
      L6_2 = {}
      L7_2 = TRSTR
      L8_2 = A2_2.name_key
      L7_2 = L7_2[L8_2]
      L6_2.title = L7_2
      L4_2(L5_2, L6_2)
      L4_2 = A0_2.sb_popup
      L4_2 = L4_2.root
      L5_2 = L4_2
      L4_2 = L4_2.show_on_widget
      L6_2 = A1_2
      L4_2(L5_2, L6_2)
    end
  end
end

L11_1.show_popup = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "vip_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L1_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["vip_shop.base_gems_format"]
  L9_2 = L8_1.int_to_string
  L10_2 = L3_2.vip_points
  L9_2 = L9_2(L10_2)
  L7_2.points = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = L10_1
  L6_2 = L5_2
  L5_2 = L5_2.get_localized_price
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.caption = L5_2
  L5_2 = L6_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L5_2(L6_2, L7_2)
end

L11_1.setup_buy_button = L15_1
return L11_1
