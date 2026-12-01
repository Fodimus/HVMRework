local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L10_1 = "ui.string"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L1_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_he_pass_modal"
L11_1 = {}
L12_1 = {}
L12_1.icon = "gamedata/art/hero_event/#{reskin}/pass_limit.nxi"
L12_1.text = "he_pass.limit_reward"
L12_1.text_common = "he_pass.limit_reward_descr"
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.pass_max_attacks
L12_1.value = L13_1
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.advanced_pass_max_attacks
L12_1.value_ad = L13_1
L11_1.limit = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/hero_event/#{reskin}/pass_cd.nxi"
L12_1.text = "he_pass.add_cd_reward"
L12_1.text_common = "he_pass.add_cd_reward_descr"
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.pass_add_attacks_cd
L12_1.value = L13_1
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.advanced_pass_add_attacks_cd
L12_1.value_ad = L13_1
L12_1.step_down = true
L11_1.add_cd = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/hero_event/#{reskin}/pass_road.nxi"
L12_1.text = "he_pass.road_reward"
L12_1.text_common = "he_pass.road_reward_descr"
L12_1.value = 1
L12_1.value_ad = 2
L12_1.skip_short = true
L11_1.road = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/hero_event/#{reskin}/pass_coins.nxi"
L12_1.text = "he_pass.coins_reward"
L12_1.text_common = "he_pass.coins_reward_descr"
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.coins_mult
L12_1.value = L13_1
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.advanced_coins_mult
L12_1.value_ad = L13_1
L11_1.coins = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/hero_event/#{reskin}/pass_rerolls.nxi"
L12_1.in_pass_icon = "gamedata/art/hero_event/#{reskin}/pass_rerolls_mini.nxi"
L12_1.text = "he_pass.rerolls_reward"
L12_1.text_common = "he_pass.rerolls_reward_descr"
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.pass_rerolls
L12_1.value = L13_1
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.advanced_pass_rerolls
L12_1.value_ad = L13_1
L11_1.rerolls = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L12_1.in_pass_icon = "gamedata/art/military_missions/endless_bank_reward_mini.nxi"
L12_1.text_common = "military_missions.endless_bank_reward_descr"
L12_1.text = "military_missions.endless_bank_reward_descr"
L12_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1 = L3_1.hero_event_settings
L13_1 = L13_1.advanced_pass_endless_bank_multiplier
L12_1.value_ad = L13_1
L12_1.sign = "x"
L11_1.endless_bank = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_with_rewards.layout"
  L1_2 = {}
  L2_2 = "gems"
  L3_2 = "he_attack"
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.resources_for_drop = L1_2
  L1_2 = {}
  A0_2.drop_widgets_cont = L1_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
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
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L2_2.current_season
  A0_2.season_def = L3_2
  L3_2 = L5_1
  L4_2 = A0_2.root
  L5_2 = "none"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L3_2 = A0_2.season_def
  L3_2 = L3_2.reskin
  A0_2._reskin = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.patch_pass_reward
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_action_time
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.init_gui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = pairs
  L2_2 = L11_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2._reskin
    if L4_2 == "add_cd" or L4_2 == "limit" then
      L7_2 = A0_2.season_def
      L6_2 = L7_2.presale_reskin
    end
    L7_2 = L5_2.icon
    L8_2 = string
    L8_2 = L8_2.gsub
    L9_2 = L7_2
    L10_2 = "#{(.-)}"
    
    function L11_2(A0_3)
      local L1_3
      L1_3 = L6_2
      return L1_3
    end
    
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L5_2.icon = L8_2
    L9_2 = L5_2.in_pass_icon
    if L9_2 then
      L7_2 = L5_2.in_pass_icon
      L9_2 = string
      L9_2 = L9_2.gsub
      L10_2 = L7_2
      L11_2 = "#{(.-)}"
      
      function L12_2(A0_3)
        local L1_3
        L1_3 = L6_2
        return L1_3
      end
      
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L8_2 = L9_2
      L5_2.in_pass_icon = L8_2
    end
  end
end

L10_1.patch_pass_reward = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = ipairs
  L2_2 = {}
  L3_2 = "common_pass"
  L4_2 = "advance_pass"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "pass_back"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2.left
    L10_2 = -20
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.findWidget
    L10_2 = "delayed_pass_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = L8_2.left
    L10_2 = L10_2 + 3
    L11_2 = 30
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 64
    L11_2 = 64
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = L9_2.width
    L12_2 = 22
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
  end
end

L10_1.init_gui = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.hero_event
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
  L1_2 = L3_1.hero_event_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.hero_event_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L3_1.hero_event_pass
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

L10_1.pass_rewards = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.advance_pass_donate_id
  L3_2 = L3_2(L4_2)
  if A1_2 == L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/hero_event/"
    L6_2 = A0_2._reskin
    L7_2 = "/icon_pass_advanced.nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  else
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/hero_event/"
    L6_2 = A0_2._reskin
    L7_2 = "/icon_pass.nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L3_2 = L2_2
  L4_2 = true
  return L3_2, L4_2
end

L10_1.pass_icon = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_pass
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L6_2 = A0_2
      L5_2 = A0_2.advance_pass_donate_id
      L5_2 = L5_2(L6_2)
      if L4_2 == L5_2 then
        L5_2 = false
        return L5_2
      end
    end
    L5_2 = true
    return L5_2
  end
  L4_2 = false
  return L4_2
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
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_subheader"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["bastion.rewards_window_text"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.buyed_pass_id
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "common_pass_shadow"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advance_pass_shadow"
  L3_2 = L3_2(L4_2, L5_2)
  if L1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.advance_pass_donate_id
    L4_2 = L4_2(L5_2)
    if L1_2 == L4_2 then
      L2_2.visible = true
      L3_2.visible = false
    else
      L2_2.visible = false
      L3_2.visible = false
    end
  else
    L2_2.visible = false
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_pass_rewards
  L4_2(L5_2)
end

L10_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = A1_2.road
  if L6_2 then
    L6_2 = A1_2.hero_def
    if L6_2 then
      L6_2 = A1_2.hero_def
      L6_2 = L6_2.soul_stone_id
      if L6_2 then
        goto lbl_14
      end
    end
    L6_2 = nil
    ::lbl_14::
    L8_2 = A0_2
    L7_2 = A0_2.get_model
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L7_2 = L7_2.get_trophy_rewards
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = ipairs
    L9_2 = L7_2.by_id_sorted
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.donate
      if L13_2 then
        L13_2 = L12_2.reward_type
        L14_2 = L4_1.extra_reward_type
        L14_2 = L14_2.relic
        if L13_2 == L14_2 then
          L13_2 = L0_1.copy_table
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          L14_2 = L3_1.relics
          L14_2 = L14_2.by_id
          L15_2 = L13_2.reward_id
          L14_2 = L14_2[L15_2]
          L15_2 = L14_2.stars
          if 1 < L15_2 then
            L15_2 = 0
            if L15_2 then
              goto lbl_50
            end
          end
          L15_2 = 1
          ::lbl_50::
          L13_2.priority = L15_2
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = L2_2
          L17_2 = L13_2
          L15_2(L16_2, L17_2)
        else
          L13_2 = L12_2.reward_type
          L14_2 = L4_1.extra_reward_type
          L14_2 = L14_2.item
          if L13_2 == L14_2 then
            L13_2 = L12_2.reward_id
            if L13_2 == L6_2 then
              if not L5_2 then
                L13_2 = L0_1.copy_table
                L14_2 = L12_2
                L13_2 = L13_2(L14_2)
                L5_2 = L13_2
                L13_2.priority = 2
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = L2_2
                L16_2 = L13_2
                L14_2(L15_2, L16_2)
              else
                L13_2 = L5_2.reward_amount
                L14_2 = L12_2.reward_amount
                L13_2 = L13_2 + L14_2
                L5_2.reward_amount = L13_2
              end
          end
          else
            L13_2 = L12_2.reward_type
            L14_2 = L4_1.extra_reward_type
            L14_2 = L14_2.legend_soul_stone_rnd
            if L13_2 == L14_2 then
              if not L3_2 then
                L13_2 = L0_1.copy_table
                L14_2 = L12_2
                L13_2 = L13_2(L14_2)
                L3_2 = L13_2
                L13_2.priority = 3
                L14_2 = table
                L14_2 = L14_2.insert
                L15_2 = L2_2
                L16_2 = L13_2
                L14_2(L15_2, L16_2)
              else
                L13_2 = L3_2.reward_amount
                L14_2 = L12_2.reward_amount
                L13_2 = L13_2 + L14_2
                L3_2.reward_amount = L13_2
              end
            else
              L13_2 = L12_2.reward_type
              L14_2 = L4_1.extra_reward_type
              L14_2 = L14_2.legend_titan_soul_stone_rnd
              if L13_2 == L14_2 then
                if not L4_2 then
                  L13_2 = L0_1.copy_table
                  L14_2 = L12_2
                  L13_2 = L13_2(L14_2)
                  L4_2 = L13_2
                  L13_2.priority = 4
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = L2_2
                  L16_2 = L13_2
                  L14_2(L15_2, L16_2)
                else
                  L13_2 = L4_2.reward_amount
                  L14_2 = L12_2.reward_amount
                  L13_2 = L13_2 + L14_2
                  L4_2.reward_amount = L13_2
                end
              else
                L13_2 = L12_2.reward_type
                L14_2 = L4_1.extra_reward_type
                L14_2 = L14_2.skin
                if L13_2 == L14_2 then
                  L13_2 = L0_1.copy_table
                  L14_2 = L12_2
                  L13_2 = L13_2(L14_2)
                  L13_2.priority = 5
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = L2_2
                  L16_2 = L13_2
                  L14_2(L15_2, L16_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L2_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  return L2_2
end

L10_1.collect_road_rewards = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.season_def
  if L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.destroyAllChilds
    L2_2(L3_2)
    L2_2 = 0
    L3_2 = 40
    L4_2 = 4
    L5_2 = {}
    L6_2 = "road"
    L7_2 = "coins"
    L8_2 = "rerolls"
    L9_2 = "endless_bank"
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L5_2[4] = L9_2
    L6_2 = ipairs
    L7_2 = L5_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L11_1[L10_2]
      L13_2 = L1_2
      L12_2 = L1_2.createWidget
      L14_2 = "Widget"
      L15_2 = "PanelEmpty"
      L16_2 = MyGUI
      L16_2 = L16_2.IntCoord
      L17_2 = 0
      L18_2 = L2_2
      L19_2 = 115
      L20_2 = L3_2
      L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
      L17_2 = MyGUI
      L17_2 = L17_2.Align
      L17_2 = L17_2()
      L18_2 = ""
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L12_2.inheritsPick = true
      L13_2 = L6_1.create_image_widget
      L14_2 = L12_2
      L15_2 = {}
      L15_2.w = L3_2
      L15_2.h = L3_2
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.inheritsPick = false
      L15_2 = L12_2
      L14_2 = L12_2.createWidget
      L16_2 = "TextWidget"
      L17_2 = "ng_label_autosize"
      L18_2 = MyGUI
      L18_2 = L18_2.IntCoord
      L19_2 = 40
      L20_2 = 0
      L21_2 = 75
      L22_2 = 40
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L19_2 = MyGUI
      L19_2 = L19_2.Align
      L19_2 = L19_2()
      L20_2 = ""
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
      L14_2.wordWrap = true
      L14_2.textAlign = "Left VCenter"
      L14_2.fontName = "ng_main_11"
      L15_2 = L7_1.setup_button_click
      L16_2 = L13_2
      
      function L17_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_reward_click
        L3_3 = A0_3
        L4_3 = {}
        L5_3 = L11_2.text_common
        L4_3.name_key = L5_3
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L15_2(L16_2, L17_2)
      L15_2 = TRSTR
      L16_2 = L11_2.text_common
      L15_2 = L15_2[L16_2]
      L14_2.caption = L15_2
      L15_2 = application
      L15_2 = L15_2.resources
      L16_2 = L15_2
      L15_2 = L15_2.GetDelayedImage
      L17_2 = L11_2.icon
      L15_2 = L15_2(L16_2, L17_2)
      L13_2.image = L15_2
      L15_2 = L2_2 + L3_2
      L2_2 = L15_2 + L4_2
    end
    L2_2 = 0
    L7_2 = A0_2
    L6_2 = A0_2.collect_road_rewards
    L8_2 = A0_2.season_def
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2 or L8_2
    if not L6_2 then
      L8_2 = {}
    end
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L6_1.prepear_reward_data
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      L13_2 = MyGUI
      L13_2 = L13_2.LayoutManager
      L13_2 = L13_2.getInstancePtr
      L13_2 = L13_2()
      L14_2 = L13_2
      L13_2 = L13_2.loadLayout
      L15_2 = "ui/treasure/reward_empty.layout"
      L16_2 = ""
      L17_2 = L1_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = L13_2[1]
      L14_2 = {}
      L15_2 = 115
      L16_2 = L2_2
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L13_2.position = L14_2
      L13_2.inheritsPick = false
      L14_2 = L6_1.fill_event_reward
      L15_2 = L13_2
      L16_2 = L12_2
      L17_2 = {}
      L17_2.is_small = true
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      if L14_2 then
        L15_2 = L7_1.setup_button_click
        L16_2 = L13_2
        
        function L17_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L13_2
          L3_3 = L12_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L15_2(L16_2, L17_2)
        L16_2 = L1_2
        L15_2 = L1_2.createWidget
        L17_2 = "TextWidget"
        L18_2 = "ng_label_autosize"
        L19_2 = MyGUI
        L19_2 = L19_2.IntCoord
        L20_2 = 155
        L21_2 = L2_2
        L22_2 = 75
        L23_2 = 40
        L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
        L20_2 = MyGUI
        L20_2 = L20_2.Align
        L20_2 = L20_2()
        L21_2 = ""
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L15_2.wordWrap = true
        L15_2.textAlign = "Left VCenter"
        L15_2.fontName = "ng_main_11"
        L16_2 = L8_1.get_reward_info
        L17_2 = L12_2
        L16_2 = L16_2(L17_2)
        if L16_2 then
          L17_2 = L16_2.title
          if L17_2 then
            L17_2 = L16_2.title
            L15_2.caption = L17_2
          end
        end
      end
      L15_2 = L2_2 + L3_2
      L2_2 = L15_2 + L4_2
    end
  end
end

L10_1.fill_pass_rewards = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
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

L10_1.on_reward_click = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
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
  L4_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.advance_pass_donate_id
  L6_2 = L6_2(L7_2)
  L6_2 = A2_2 == L6_2
  if L6_2 then
    L7_2 = TRSTR
    L7_2 = L7_2["hero_event.pass_name_advanced"]
    if L7_2 then
      goto lbl_29
    end
  end
  L7_2 = TRSTR
  L7_2 = L7_2["hero_event.pass_name"]
  ::lbl_29::
  L5_2.caption = L7_2
  L7_2 = A0_2.drop_widgets_cont
  L7_2 = L7_2[A1_2]
  if L7_2 then
    L7_2 = MyGUI
    L7_2 = L7_2.Gui
    L7_2 = L7_2.getInstancePtr
    L7_2 = L7_2()
    L8_2 = L7_2
    L7_2 = L7_2.destroyWidget
    L9_2 = A0_2.drop_widgets_cont
    L9_2 = L9_2[A1_2]
    L7_2(L8_2, L9_2)
  end
  L8_2 = A1_2
  L7_2 = A1_2.createWidget
  L9_2 = "Widget"
  L10_2 = "PanelEmpty"
  L11_2 = MyGUI
  L11_2 = L11_2.IntCoord
  L12_2 = 0
  L13_2 = 96
  L14_2 = A1_2.width
  L15_2 = 80
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = MyGUI
  L12_2 = L12_2.Align
  L12_2 = L12_2()
  L13_2 = ""
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = A0_2.drop_widgets_cont
  L8_2[A1_2] = L7_2
  L7_2.inheritsPick = true
  L9_2 = A0_2
  L8_2 = A0_2.pass_rewards
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = 0
  L10_2 = 0
  L11_2 = {}
  L12_2 = ipairs
  L13_2 = L8_2.rewards
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = L4_1.reward_type
    L17_2 = L17_2._tostring
    L18_2 = L16_2.type
    L17_2 = L17_2[L18_2]
    L19_2 = L7_2
    L18_2 = L7_2.createWidget
    L20_2 = "TextWidget"
    L21_2 = "nx_label_h3"
    L22_2 = MyGUI
    L22_2 = L22_2.IntCoord
    L23_2 = L9_2
    L24_2 = L10_2
    L25_2 = 57
    L26_2 = 20
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
    L23_2 = MyGUI
    L23_2 = L23_2.Align
    L23_2 = L23_2()
    L24_2 = ""
    L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    L20_2 = L18_2
    L19_2 = L18_2.setProperty
    L21_2 = "TextAlign"
    L22_2 = "Center"
    L19_2(L20_2, L21_2, L22_2)
    L18_2.inheritsPick = false
    L18_2.needMouse = true
    L19_2 = TRSTR
    L20_2 = "icon_"
    L21_2 = L17_2
    L20_2 = L20_2 .. L21_2
    L19_2 = L19_2[L20_2]
    L20_2 = "x"
    L21_2 = L9_1.int_to_string
    L22_2 = L16_2.amount
    L21_2 = L21_2(L22_2)
    L19_2 = L19_2 .. L20_2 .. L21_2
    L18_2.caption = L19_2
    L9_2 = L9_2 + 57
    L19_2 = L7_1.setup_button_click
    L20_2 = L18_2
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L16_2.id
      L4_3.id = L5_3
      L5_3 = L16_2.type
      L4_3.type = L5_3
      L5_3 = L4_1.extra_reward_type
      L5_3 = L5_3._tostring
      L6_3 = L16_2.type
      L5_3 = L5_3[L6_3]
      L4_3.string_type = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L19_2(L20_2, L21_2)
    L11_2[L15_2] = L18_2
  end
  L12_2 = L7_1.center_widgets_in_container_h
  L13_2 = L7_2
  L14_2 = L11_2
  L15_2 = nil
  L12_2(L13_2, L14_2, L15_2)
  L10_2 = L10_2 + 24
  L12_2 = {}
  L11_2 = L12_2
  L12_2 = {}
  L13_2 = "limit"
  L14_2 = "add_cd"
  L15_2 = "coins"
  L16_2 = "rerolls"
  L17_2 = "endless_bank"
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L12_2[4] = L16_2
  L12_2[5] = L17_2
  L13_2 = ipairs
  L14_2 = L12_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L11_1[L17_2]
    if L6_2 then
      L19_2 = L18_2.value_ad
      if L19_2 then
        goto lbl_141
      end
    end
    L19_2 = L18_2.value
    ::lbl_141::
    L21_2 = L7_2
    L20_2 = L7_2.createWidget
    L22_2 = "Widget"
    L23_2 = "PanelEmpty"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = 0
    L26_2 = L10_2
    L27_2 = 40
    L28_2 = L10_2
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = ""
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L21_2 = L6_1.create_image_widget
    L22_2 = L20_2
    L23_2 = {}
    L23_2.w = 24
    L23_2.h = 24
    L21_2 = L21_2(L22_2, L23_2)
    L20_2.inheritsPick = false
    L20_2.needMouse = true
    L22_2 = L7_1.setup_button_click
    L23_2 = L20_2
    
    function L24_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L18_2.text
      L4_3.name_key = L5_3
      L5_3 = {}
      L6_3 = L19_2
      L5_3.count = L6_3
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L22_2(L23_2, L24_2)
    L22_2 = 0
    L23_2 = L18_2.skip_short
    if not L23_2 then
      L24_2 = L20_2
      L23_2 = L20_2.createWidget
      L25_2 = "TextWidget"
      L26_2 = "nx_label_h3"
      L27_2 = MyGUI
      L27_2 = L27_2.IntCoord
      L28_2 = 22
      L29_2 = 2
      L30_2 = 20
      L31_2 = 20
      L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
      L28_2 = MyGUI
      L28_2 = L28_2.Align
      L28_2 = L28_2()
      L29_2 = ""
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
      L25_2 = L23_2
      L24_2 = L23_2.setProperty
      L26_2 = "TextAlign"
      L27_2 = "Left VCenter"
      L24_2(L25_2, L26_2, L27_2)
      if L19_2 then
        L24_2 = "x"
        L25_2 = L19_2
        L24_2 = L24_2 .. L25_2
        if L24_2 then
          goto lbl_199
        end
      end
      L24_2 = nil
      ::lbl_199::
      L23_2.caption = L24_2
      L24_2 = L23_2.textSize
      L22_2 = L24_2.width
    end
    L23_2 = application
    L23_2 = L23_2.resources
    L24_2 = L23_2
    L23_2 = L23_2.GetDelayedImage
    L25_2 = L18_2.in_pass_icon
    if not L25_2 then
      L25_2 = L18_2.icon
    end
    L23_2 = L23_2(L24_2, L25_2)
    L21_2.image = L23_2
    L23_2 = MyGUI
    L23_2 = L23_2.IntSize
    L24_2 = 24 + L22_2
    L25_2 = L20_2.height
    L23_2 = L23_2(L24_2, L25_2)
    L20_2.size = L23_2
    L23_2 = table
    L23_2 = L23_2.insert
    L24_2 = L11_2
    L25_2 = L20_2
    L23_2(L24_2, L25_2)
    L23_2 = L18_2.step_down
    if L23_2 then
      L10_2 = L10_2 + 24
      L23_2 = L7_1.center_widgets_in_container_h
      L24_2 = L7_2
      L25_2 = L11_2
      L26_2 = nil
      L23_2(L24_2, L25_2, L26_2)
      L23_2 = {}
      L11_2 = L23_2
    end
  end
  L13_2 = L7_1.center_widgets_in_container_h
  L14_2 = L7_2
  L15_2 = L11_2
  L16_2 = 4
  L13_2(L14_2, L15_2, L16_2)
end

L10_1.fill_pass = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
      L4_2.visible = false
      L5_2.visible = true
      L7_2 = TRSTR
      L7_2 = L7_2["hammer.pass.bough"]
      L5_2.caption = L7_2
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

L10_1.setup_buy_button = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A0_2.drop_widgets_cont
  L6_2 = L6_2[A1_2]
  if L6_2 then
    L7_2 = L7_1.drop_rewards
    L8_2 = L6_2
    L9_2 = A2_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = L10_1.baseclass
  L7_2 = L7_2.drop_rewards
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = A5_2
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
end

L10_1.drop_rewards = L12_1
return L10_1
