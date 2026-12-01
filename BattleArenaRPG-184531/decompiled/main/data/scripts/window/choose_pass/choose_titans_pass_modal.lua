local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.choose_pass.choose_three_pass_modal"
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
L10_1 = "client.iap"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_titans_pass_modal"
L11_1 = {}
L12_1 = {}
L12_1.icon = "gamedata/art/titans/pass_limit.nxi"
L12_1.text = "titans_pass.limit_reward"
L12_1.text_common = "titans_pass.limit_reward_descr"
L13_1 = L3_1.titans_settings
L13_1 = L13_1.pass_max_attacks
L12_1.value = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.advanced_pass_max_attacks
L12_1.value_ad = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.legend_pass_max_attacks
L12_1.value_leg = L13_1
L11_1.limit = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/titans/pass_cd.nxi"
L12_1.text = "titans_pass.add_cd_reward"
L12_1.text_common = "titans_pass.add_cd_reward_descr"
L13_1 = L3_1.titans_settings
L13_1 = L13_1.pass_add_attacks_cd
L12_1.value = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.advanced_pass_add_attacks_cd
L12_1.value_ad = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.legend_pass_add_attacks_cd
L12_1.value_leg = L13_1
L12_1.step_down = true
L11_1.add_cd = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/titans/pass_coins.nxi"
L12_1.text = "titans_pass.coins_reward"
L12_1.text_common = "titans_pass.coins_reward_descr"
L13_1 = L3_1.titans_settings
L13_1 = L13_1.coins_mult
L12_1.value = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.advanced_coins_mult
L12_1.value_ad = L13_1
L13_1 = L3_1.titans_settings
L13_1 = L13_1.legend_coins_mult
L12_1.value_leg = L13_1
L11_1.coins = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L12_1.text_common = "military_missions.endless_bank_reward_descr"
L12_1.text = "military_missions.endless_bank_reward_descr"
L12_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1 = L3_1.titans_settings
L13_1 = L13_1.advanced_pass_endless_bank_multiplier
L12_1.value_ad = L13_1
L12_1.text_leg = "endless_bank_triple_multi_descr"
L13_1 = L3_1.titans_settings
L13_1 = L13_1.legend_pass_endless_bank_multiplier
L12_1.value_leg = L13_1
L12_1.sign = "x"
L11_1.endless_bank = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_titans_arena.layout"
  L1_2 = {}
  L2_2 = "gems"
  L1_2[1] = L2_2
  A0_2.resources_for_drop = L1_2
  L1_2 = {}
  A0_2.drop_widgets_cont = L1_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = L1_2
  L7_2 = "titans"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L2_2 or L2_2 ~= L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  A0_2.season_def = L3_2
  L5_2 = L10_1.baseclass
  L5_2 = L5_2.on_show
  L6_2 = A0_2
  L5_2(L6_2)
  L5_2 = L5_1
  L6_2 = A0_2.root
  L7_2 = "titans"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_pve
  return L1_2
end

L10_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.to
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L10_1.set_action_time = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.legend_pass_donate_id
  return L1_2
end

L10_1.legend_pass_donate_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.all_pass_donate_id_full
  return L1_2
end

L10_1.all_pass_donate_id_full = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.all_pass_donate_id_mid
  return L1_2
end

L10_1.all_pass_donate_id_mid = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.titans_settings
  L1_2 = L1_2.all_pass_donate_id_cheap
  return L1_2
end

L10_1.all_pass_donate_id_cheap = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.titans_pve
  L6_2 = L5_2
  L5_2 = L5_2.get_info
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L6_2 = L5_2.current_season
  if L6_2 then
    L6_2 = L5_2.current_season
    L6_2 = L6_2.pass
    if L6_2 then
      L6_2 = L5_2.current_season
      L6_2 = L6_2.pass
      L6_2 = L6_2.list
      L6_2 = L6_2.by_donate_id
      L6_2 = L6_2[A1_2]
      L7_2 = ipairs
      L8_2 = L6_2.rewards
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = L11_2.type
        L13_2 = L4_1.extra_reward_type
        L13_2 = L13_2.gems
        if L12_2 == L13_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = {}
          L15_2 = L4_1.extra_reward_type
          L15_2 = L15_2.gems
          L14_2.type = L15_2
          L15_2 = L3_2.model
          L15_2 = L15_2.user
          L16_2 = L15_2
          L15_2 = L15_2.get_vip_bonus_gems
          L17_2 = L11_2.amount
          L15_2 = L15_2(L16_2, L17_2)
          L14_2.amount = L15_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = L4_2
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
      L2_2.rewards = L4_2
    end
  end
  return L2_2
end

L10_1.pass_rewards = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.legend_pass_donate_id
  L3_2 = L3_2(L4_2)
  if A1_2 == L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/titans/icon_pass_legend.nxi"
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.advance_pass_donate_id
    L3_2 = L3_2(L4_2)
    if A1_2 == L3_2 then
      L3_2 = application
      L3_2 = L3_2.resources
      L4_2 = L3_2
      L3_2 = L3_2.GetDelayedImage
      L5_2 = "gamedata/art/titans/icon_pass_advanced.nxi"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    else
      L3_2 = application
      L3_2 = L3_2.resources
      L4_2 = L3_2
      L3_2 = L3_2.GetDelayedImage
      L5_2 = "gamedata/art/titans/icon_pass.nxi"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    end
  end
  L3_2 = L2_2
  L4_2 = true
  return L3_2, L4_2
end

L10_1.pass_icon = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2.active
  if L5_2 then
    L6_2 = L3_2
    L5_2 = L3_2.is_single_pass_available
    L7_2 = A1_2
    L8_2 = L4_2.start_at
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end

L10_1.is_buy_available = L12_1

function L12_1(A0_2)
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

L10_1.buyed_pass_id = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/actions/reward_path_blue_back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "advance_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/actions/reward_path_purple_back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "legend_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/actions/triple_pass_yellow_back.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_full_reward_price_id
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "buy_all"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 and L3_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["triple_pass.buy_all"]
    L8_2 = L9_1
    L9_2 = L8_2
    L8_2 = L8_2.get_localized_price
    L10_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.price = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.caption = L5_2
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "special_reward_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["triple_pass.epic_titan_skin"]
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "text_counter"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L6_2 = L6_2.has_all_passes
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["triple_pass.bought"]
    L7_2.amount = "(3/3)"
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "bought_text"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.visible = true
  else
    L7_2 = A0_2
    L6_2 = A0_2.all_pass_donate_id_full
    L6_2 = L6_2(L7_2)
    if L2_2 == L6_2 then
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["triple_pass.bought"]
      L7_2.amount = "(0/3)"
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    else
      L7_2 = A0_2
      L6_2 = A0_2.all_pass_donate_id_mid
      L6_2 = L6_2(L7_2)
      if L2_2 ~= L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.all_pass_donate_id_cheap
        L6_2 = L6_2(L7_2)
        if L2_2 ~= L6_2 then
          goto lbl_128
        end
      end
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["triple_pass.bought"]
      L7_2.amount = "(1/3)"
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
      goto lbl_136
      ::lbl_128::
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["triple_pass.bought"]
      L7_2.amount = "(2/3)"
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    end
  end
  ::lbl_136::
end

L10_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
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

L10_1.sort_items = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.fill_pass_rewards = L12_1

function L12_1(A0_2)
  local L1_2
end

L10_1.collect_road_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = nil
  if A1_2 then
    L5_2 = L8_1.get_reward_info
    L6_2 = A3_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  else
    L5_2 = {}
    L6_2 = A3_2.type
    L5_2.reward_type = L6_2
    L6_2 = A3_2.type
    L7_2 = L4_1.extra_reward_type
    L7_2 = L7_2.none
    L6_2 = L6_2 ~= L7_2 and L6_2
    L5_2.amount = L6_2
    L6_2 = A3_2.tag
    L5_2.chest_type = L6_2
    L6_2 = A3_2.tag
    L5_2.chest = L6_2
    L6_2 = A3_2.tag
    L5_2.reward_tag = L6_2
    L6_2 = A3_2.id
    L5_2.reward_id = L6_2
    L6_2 = L5_1.get_reward_info
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L4_2 = L6_2
  end
  if L4_2 then
    L5_2 = L4_2.title
    if L5_2 then
      L5_2 = A0_2.reward_popup
      L6_2 = L5_2
      L5_2 = L5_2.update_info
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      L5_2 = A0_2.reward_popup
      L5_2 = L5_2.root
      L6_2 = L5_2
      L5_2 = L5_2.show_on_widget
      L7_2 = A2_2
      L5_2(L6_2, L7_2)
    end
  end
end

L10_1.on_reward_click = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.fill_pass
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rewards_text"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "pass_back"
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 and L6_2 then
    L8_2 = A0_2
    L7_2 = A0_2.legend_pass_donate_id
    L7_2 = L7_2(L8_2)
    if A2_2 == L7_2 then
      L7_2 = TRSTR
      L7_2 = L7_2["titans.pass_name_legend"]
      L5_2.caption = L7_2
      L7_2 = application
      L7_2 = L7_2.resources
      L8_2 = L7_2
      L7_2 = L7_2.GetDelayedImage
      L9_2 = "gamedata/art/actions/triple_pass_glow_yellow.nxi"
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.image = L7_2
    else
      L8_2 = A0_2
      L7_2 = A0_2.advance_pass_donate_id
      L7_2 = L7_2(L8_2)
      if A2_2 == L7_2 then
        L7_2 = TRSTR
        L7_2 = L7_2["titans.pass_name_advanced"]
        L5_2.caption = L7_2
        L7_2 = application
        L7_2 = L7_2.resources
        L8_2 = L7_2
        L7_2 = L7_2.GetDelayedImage
        L9_2 = "gamedata/art/actions/triple_pass_glow_purple.nxi"
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.image = L7_2
      else
        L7_2 = TRSTR
        L7_2 = L7_2["titans.pass_name"]
        L5_2.caption = L7_2
        L7_2 = application
        L7_2 = L7_2.resources
        L8_2 = L7_2
        L7_2 = L7_2.GetDelayedImage
        L9_2 = "gamedata/art/actions/triple_pass_glow_blue.nxi"
        L7_2 = L7_2(L8_2, L9_2)
        L6_2.image = L7_2
      end
    end
  end
  L7_2 = A0_2.drop_widgets_cont
  L7_2 = L7_2[A2_2]
  if L7_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.Gui
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.destroyWidget
    L9_2 = A0_2.drop_widgets_cont
    L9_2 = L9_2[A2_2]
    L7_2(L8_2, L9_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "rewards_panel"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.createWidget
  L10_2 = "Widget"
  L11_2 = "PanelEmpty"
  L12_2 = MyGUI
  L12_2 = L12_2.IntCoord
  L13_2 = 2
  L14_2 = 5
  L15_2 = L7_2.width
  L16_2 = L7_2.height
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L13_2 = MyGUI
  L13_2 = L13_2.Align
  L13_2 = L13_2()
  L14_2 = ""
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L8_2
  L9_2 = L8_2.setUserString
  L11_2 = "dnt_destroy"
  L12_2 = "true"
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.drop_widgets_cont
  L9_2[A2_2] = L8_2
  L8_2.inheritsPick = true
  L10_2 = A0_2
  L9_2 = A0_2.pass_rewards
  L11_2 = A2_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 0
  L11_2 = 0
  L12_2 = {}
  L13_2 = {}
  L14_2 = "limit"
  L15_2 = "add_cd"
  L16_2 = "endless_bank"
  L17_2 = "coins"
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L14_2 = ipairs
  L15_2 = L13_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L11_1[L18_2]
    L20_2 = L19_2.value
    L21_2 = L19_2.text
    L23_2 = A0_2
    L22_2 = A0_2.legend_pass_donate_id
    L22_2 = L22_2(L23_2)
    if A2_2 == L22_2 then
      L22_2 = L19_2.value_leg
      if L22_2 then
        L20_2 = L19_2.value_leg
        L22_2 = L19_2.text_leg
        L21_2 = L22_2 or L21_2
        if not L22_2 then
          L21_2 = L19_2.text
        end
    end
    else
      L23_2 = A0_2
      L22_2 = A0_2.advance_pass_donate_id
      L22_2 = L22_2(L23_2)
      if A2_2 == L22_2 then
        L20_2 = L19_2.value_ad
        L22_2 = L19_2.text_ad
        L21_2 = L22_2 or L21_2
        if not L22_2 then
          L21_2 = L19_2.text
        end
      end
    end
    L22_2 = L17_2 == 4
    if L22_2 then
      L23_2 = 33
      if L23_2 then
        goto lbl_149
      end
    end
    L23_2 = 24
    ::lbl_149::
    if L22_2 then
      L24_2 = 17
      if L24_2 then
        goto lbl_155
      end
    end
    L24_2 = 2
    ::lbl_155::
    L26_2 = L8_2
    L25_2 = L8_2.createWidget
    L27_2 = "Widget"
    L28_2 = "PanelEmpty"
    L29_2 = MyGUI
    L29_2 = L29_2.IntCoord
    L30_2 = 0
    L31_2 = L11_2
    L32_2 = 40
    L33_2 = L23_2
    L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
    L30_2 = MyGUI
    L30_2 = L30_2.Align
    L30_2 = L30_2()
    L31_2 = ""
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    L27_2 = L25_2
    L26_2 = L25_2.setUserString
    L28_2 = "dnt_destroy"
    L29_2 = "true"
    L26_2(L27_2, L28_2, L29_2)
    L26_2 = L6_1.create_image_widget
    L27_2 = L25_2
    L28_2 = {}
    L28_2.w = L23_2
    L28_2.h = L23_2
    L26_2 = L26_2(L27_2, L28_2)
    L27_2 = nil
    if L22_2 then
      L29_2 = L25_2
      L28_2 = L25_2.createWidget
      L30_2 = "TextWidget"
      L31_2 = "TextBoxAutoWidthSkin"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = L23_2 - 6
      L34_2 = L24_2
      L35_2 = 20
      L36_2 = 20
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = ""
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L27_2 = L28_2
      L29_2 = L27_2
      L28_2 = L27_2.setProperty
      L30_2 = "FontName"
      L31_2 = "ng_main_12_ol"
      L28_2(L29_2, L30_2, L31_2)
      L29_2 = L27_2
      L28_2 = L27_2.setProperty
      L30_2 = "TextOutlineColour"
      L31_2 = "#000000"
      L28_2(L29_2, L30_2, L31_2)
    else
      L29_2 = L25_2
      L28_2 = L25_2.createWidget
      L30_2 = "TextWidget"
      L31_2 = "nx_label_h3"
      L32_2 = MyGUI
      L32_2 = L32_2.IntCoord
      L33_2 = L23_2
      L34_2 = L24_2
      L35_2 = 20
      L36_2 = 20
      L32_2 = L32_2(L33_2, L34_2, L35_2, L36_2)
      L33_2 = MyGUI
      L33_2 = L33_2.Align
      L33_2 = L33_2()
      L34_2 = ""
      L28_2 = L28_2(L29_2, L30_2, L31_2, L32_2, L33_2, L34_2)
      L27_2 = L28_2
    end
    L29_2 = L27_2
    L28_2 = L27_2.setProperty
    L30_2 = "TextAlign"
    L31_2 = "Left VCenter"
    L28_2(L29_2, L30_2, L31_2)
    L25_2.inheritsPick = false
    L25_2.needMouse = true
    L28_2 = L7_1.setup_button_click
    L29_2 = L25_2
    
    function L30_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = true
      L4_3 = A0_3
      L5_3 = {}
      L6_3 = L21_2
      L5_3.name_key = L6_3
      L6_3 = {}
      L7_3 = L20_2
      L6_3.count = L7_3
      L5_3.key_params = L6_3
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
    
    L28_2(L29_2, L30_2)
    if L20_2 then
      L28_2 = "x"
      L29_2 = L20_2
      L28_2 = L28_2 .. L29_2
      L27_2.caption = L28_2
    end
    L28_2 = application
    L28_2 = L28_2.resources
    L29_2 = L28_2
    L28_2 = L28_2.GetDelayedImage
    L30_2 = L19_2.icon
    L28_2 = L28_2(L29_2, L30_2)
    L26_2.image = L28_2
    L28_2 = L27_2.textSize
    L28_2 = L28_2.width
    if L22_2 then
      L29_2 = MyGUI
      L29_2 = L29_2.IntSize
      L30_2 = L23_2
      L31_2 = L25_2.height
      L29_2 = L29_2(L30_2, L31_2)
      L25_2.size = L29_2
    else
      L29_2 = MyGUI
      L29_2 = L29_2.IntSize
      L30_2 = L23_2 + L28_2
      L31_2 = L25_2.height
      L29_2 = L29_2(L30_2, L31_2)
      L25_2.size = L29_2
    end
    if L18_2 == "endless_bank" then
      L29_2 = MyGUI
      L29_2 = L29_2.IntSize
      L30_2 = L26_2.size
      L30_2 = L30_2.width
      L30_2 = L30_2 * 0.8
      L31_2 = L26_2.size
      L31_2 = L31_2.height
      L31_2 = L31_2 * 0.8
      L29_2 = L29_2(L30_2, L31_2)
      L26_2.size = L29_2
      L29_2 = MyGUI
      L29_2 = L29_2.IntPoint
      L30_2 = 0
      L31_2 = 3
      L29_2 = L29_2(L30_2, L31_2)
      L26_2.position = L29_2
      L29_2 = MyGUI
      L29_2 = L29_2.IntPoint
      L30_2 = L26_2.size
      L30_2 = L30_2.width
      L31_2 = L27_2.position
      L31_2 = L31_2.top
      L29_2 = L29_2(L30_2, L31_2)
      L27_2.position = L29_2
    end
    if L22_2 then
      L29_2 = L7_1.center_widgets_in_container_h
      L30_2 = L8_2
      L31_2 = L12_2
      L32_2 = nil
      L29_2(L30_2, L31_2, L32_2)
      L11_2 = L11_2 + 24
      L10_2 = 5
      L29_2 = MyGUI
      L29_2 = L29_2.IntPoint
      L30_2 = L10_2
      L31_2 = L11_2
      L29_2 = L29_2(L30_2, L31_2)
      L25_2.position = L29_2
      L29_2 = L25_2.size
      L29_2 = L29_2.width
      L10_2 = L29_2 + 10
    else
      L12_2[L17_2] = L25_2
    end
  end
  L14_2 = {}
  L12_2 = L14_2
  L14_2 = true
  if L9_2 then
    L15_2 = L9_2.rewards
    if L15_2 then
      L15_2 = ipairs
      L16_2 = L9_2.rewards
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = MyGUI
        L20_2 = L20_2.LayoutManager
        L20_2 = L20_2.getInstancePtr
        L20_2 = L20_2()
        L21_2 = L20_2
        L20_2 = L20_2.loadLayout
        L22_2 = "ui/treasure/reward_empty.layout"
        L23_2 = ""
        L24_2 = L8_2
        L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
        L20_2 = L20_2[1]
        L21_2 = MyGUI
        L21_2 = L21_2.IntPoint
        L22_2 = L10_2
        L23_2 = L11_2
        L21_2 = L21_2(L22_2, L23_2)
        L20_2.position = L21_2
        L22_2 = L20_2
        L21_2 = L20_2.setUserString
        L23_2 = "dnt_destroy"
        L24_2 = "true"
        L21_2(L22_2, L23_2, L24_2)
        L20_2.inheritsPick = false
        L20_2.needMouse = true
        L21_2 = L6_1.prepear_reward_data
        L22_2 = L19_2
        L21_2 = L21_2(L22_2)
        L22_2 = L6_1.fill_event_reward
        L23_2 = L20_2
        L24_2 = L21_2
        L25_2 = {}
        L25_2.TextAlign = "HCenter Bottom"
        L25_2.hide_tick = true
        L25_2.is_mini = true
        L22_2(L23_2, L24_2, L25_2)
        L10_2 = L10_2 + 35
        if 1 < L18_2 and L14_2 then
          L14_2 = false
          L10_2 = 22
          L11_2 = L11_2 + 33
        end
        L22_2 = L7_1.setup_button_click
        L23_2 = L20_2
        
        function L24_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = false
          L3_3 = L20_2
          L4_3 = L19_2
          L0_3(L1_3, L2_3, L3_3, L4_3)
        end
        
        L22_2(L23_2, L24_2)
        L23_2 = L20_2
        L22_2 = L20_2.findWidget
        L24_2 = "reward_rune_titan"
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = MyGUI
        L23_2 = L23_2.IntPoint
        L24_2 = 2
        L25_2 = 0
        L23_2 = L23_2(L24_2, L25_2)
        L22_2.position = L23_2
        L23_2 = L20_2
        L22_2 = L20_2.findWidget
        L24_2 = "x_value"
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = MyGUI
        L23_2 = L23_2.IntPoint
        L24_2 = 12
        L25_2 = 21
        L23_2 = L23_2(L24_2, L25_2)
        L22_2.position = L23_2
      end
      L15_2 = L7_1.center_widgets_in_container_h
      L16_2 = L8_2
      L17_2 = L12_2
      L18_2 = nil
      L15_2(L16_2, L17_2, L18_2)
    end
  end
end

L10_1.fill_pass = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "frame"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2
    L4_2 = L4_2.changeWidgetSkin
    L6_2 = "frame_yellow_glow"
    L4_2(L5_2, L6_2)
  end
  L4_2 = L10_1.baseclass
  L4_2 = L4_2.setup_buy_button
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.setup_buy_button = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L6_2 = A5_2.args
  L6_2 = L6_2.product_id
  L8_2 = A0_2
  L7_2 = A0_2.get_model
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.actions
  L8_2 = L8_2.titans_pve
  L9_2 = L8_2
  L8_2 = L8_2.get_info
  L10_2 = L2_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
  L9_2 = L8_2.start_at
  L11_2 = A0_2
  L10_2 = A0_2.all_pass_donate_id_mid
  L10_2 = L10_2(L11_2)
  if L6_2 ~= L10_2 then
    L11_2 = A0_2
    L10_2 = A0_2.all_pass_donate_id_cheap
    L10_2 = L10_2(L11_2)
    if L6_2 ~= L10_2 then
      L11_2 = A0_2
      L10_2 = A0_2.all_pass_donate_id_full
      L10_2 = L10_2(L11_2)
      if L6_2 ~= L10_2 then
        goto lbl_110
      end
    end
  end
  if L9_2 then
    L11_2 = L7_2
    L10_2 = L7_2.has_certain_donate_pass
    L13_2 = A0_2
    L12_2 = A0_2.pass_donate_id
    L12_2 = L12_2(L13_2)
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = L7_2
    L11_2 = L7_2.has_certain_donate_pass
    L14_2 = A0_2
    L13_2 = A0_2.advance_pass_donate_id
    L13_2 = L13_2(L14_2)
    L14_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L13_2 = L7_2
    L12_2 = L7_2.has_certain_donate_pass
    L15_2 = A0_2
    L14_2 = A0_2.legend_pass_donate_id
    L14_2 = L14_2(L15_2)
    L15_2 = L9_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    if not L10_2 then
      L13_2 = L7_1.drop_rewards
      L14_2 = A0_2.drop_widgets_cont
      L16_2 = A0_2
      L15_2 = A0_2.pass_donate_id
      L15_2 = L15_2(L16_2)
      L14_2 = L14_2[L15_2]
      L15_2 = A2_2
      L13_2(L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.drop_for_one_pass
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "common_pass"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = A2_2
      L17_2 = A3_2
      L18_2 = A4_2
      L19_2 = A5_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
    if not L11_2 then
      L13_2 = L7_1.drop_rewards
      L14_2 = A0_2.drop_widgets_cont
      L16_2 = A0_2
      L15_2 = A0_2.advance_pass_donate_id
      L15_2 = L15_2(L16_2)
      L14_2 = L14_2[L15_2]
      L15_2 = A2_2
      L13_2(L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.drop_for_one_pass
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "advance_pass"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = A2_2
      L17_2 = A3_2
      L18_2 = A4_2
      L19_2 = A5_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
    if not L12_2 then
      L13_2 = L7_1.drop_rewards
      L14_2 = A0_2.drop_widgets_cont
      L16_2 = A0_2
      L15_2 = A0_2.legend_pass_donate_id
      L15_2 = L15_2(L16_2)
      L14_2 = L14_2[L15_2]
      L15_2 = A2_2
      L13_2(L14_2, L15_2)
      L14_2 = A0_2
      L13_2 = A0_2.drop_for_one_pass
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "legend_pass"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = A2_2
      L17_2 = A3_2
      L18_2 = A4_2
      L19_2 = A5_2
      L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
  end
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "bottom_reward"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_1.drop_rewards
  L12_2 = L10_2
  L13_2 = A2_2
  L11_2(L12_2, L13_2)
  goto lbl_136
  ::lbl_110::
  L10_2 = L7_1.drop_rewards
  L11_2 = A0_2.drop_widgets_cont
  L11_2 = L11_2[L6_2]
  L12_2 = A2_2
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.drop_for_one_pass
  L12_2 = A1_2
  L13_2 = A2_2
  L14_2 = A3_2
  L15_2 = A4_2
  L16_2 = A5_2
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L11_2 = L7_2
  L10_2 = L7_2.is_last_pass_purchase
  L12_2 = L6_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  if L10_2 then
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "bottom_reward"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L7_1.drop_rewards
    L12_2 = L10_2
    L13_2 = A2_2
    L11_2(L12_2, L13_2)
  end
  ::lbl_136::
  L10_2 = L10_1.baseclass
  L11_2 = L10_2
  L10_2 = L10_2.drop_rewards
  L12_2 = A5_2
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2.scene
  if L10_2 then
    L10_2 = A0_2.scene
    L10_2 = L10_2.check_trophy_road_reward
    if L10_2 then
      L10_2 = A0_2.scene
      L11_2 = L10_2
      L10_2 = L10_2.check_trophy_road_reward
      L10_2(L11_2)
    end
  end
end

L10_1.drop_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = require
  L5_2 = "window.offers_shop.multy_chest_opening_modal"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = A3_2
  L7_2 = A1_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.wait_close
  L6_2(L7_2)
end

L10_1.multi_animate_open = L12_1
return L10_1
