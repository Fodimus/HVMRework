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
L10_1.name = "choose_military_pass_modal"
L11_1 = {}
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/pass_road.nxi"
L12_1.text = "titans_pass.road_reward_descr"
L12_1.text_common = "titans_pass.road_reward_descr"
L12_1.skip_short = true
L11_1.road = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/pass_glory.nxi"
L12_1.text = "military_missions.glory_reward"
L12_1.text_common = "military_missions.glory_reward_descr"
L13_1 = L3_1.military_settings
L13_1 = L13_1.pass_coins_mult
L12_1.value = L13_1
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_coins_mult
L12_1.value_ad = L13_1
L12_1.sign = "x"
L11_1.glory = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/pass_attack.nxi"
L12_1.text = "military_missions.attacks_reward"
L12_1.text_common = "military_missions.attacks_reward_descr"
L13_1 = L3_1.military_settings
L13_1 = L13_1.pass_add_attacks
L12_1.value = L13_1
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_pass_add_attacks
L12_1.value_ad = L13_1
L12_1.sign = "+"
L11_1.attack = L12_1
L12_1 = {}
L12_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L12_1.text_common = "military_missions.endless_bank_reward_descr"
L12_1.text = "military_missions.endless_bank_reward_descr"
L12_1.text_ad = "military_missions.endless_bank_multi_descr"
L13_1 = L3_1.military_settings
L13_1 = L13_1.advanced_pass_endless_bank_multiplier
L12_1.value_ad = L13_1
L12_1.sign = "x"
L11_1.endless_bank = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_with_rewards.layout"
  L1_2 = {}
  L2_2 = "gems"
  L1_2[1] = L2_2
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
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "military_missions"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  A0_2.season_def = L2_2
  L3_2 = L5_1
  L4_2 = A0_2.root
  L5_2 = "military_missions"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.reward_popup = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.get_next_donate_id
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._pass_level = L3_2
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
    L11_2 = 33
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.position = L9_2
    L6_2.visible = false
    L9_2 = MyGUI
    L9_2 = L9_2.IntPoint
    L10_2 = 296
    L11_2 = L6_2.top
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.position = L9_2
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntSize
    L11_2 = 107
    L12_2 = L9_2.height
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.size = L10_2
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 4
    L12_2 = L9_2.top
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
  end
  L1_2 = A0_2._pass_level
  if L1_2 then
    L1_2 = A0_2._pass_level
    L3_2 = A0_2
    L2_2 = A0_2.pass_donate_id
    L2_2 = L2_2(L3_2)
    if L1_2 == L2_2 then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "common_pass"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "advance_pass"
      L1_2 = L1_2(L2_2, L3_2)
      L1_2.visible = true
    end
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "vs_text"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L10_1.init_gui = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.military_missions
  return L1_2
end

L10_1.get_model = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.end_at
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L10_1.set_action_time = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.military_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = L3_1.military_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L3_1.donate
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = L4_1.extra_reward_type
  L9_2 = L9_2.gems
  L8_2.type = L9_2
  L9_2 = L3_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_vip_bonus_gems
  L11_2 = L5_2.gems
  if not L11_2 then
    L11_2 = 0
  end
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.amount = L9_2
  L6_2(L7_2, L8_2)
  L2_2.rewards = L4_2
  return L2_2
end

L10_1.pass_rewards = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L4_2 = A0_2
  L3_2 = A0_2.advance_pass_donate_id
  L3_2 = L3_2(L4_2)
  if A1_2 == L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/military_missions/icon_pass_advanced.nxi"
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  else
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/military_missions/icon_pass.nxi"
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
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L3_2 = L3_2.military_missions
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_next_donate_id
    L6_2 = L1_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2._pass_level
    if not L5_2 or not L4_2 then
      L5_2 = false
      return L5_2
    end
    L5_2 = A0_2._pass_level
    if L4_2 ~= L5_2 then
      L5_2 = false
      return L5_2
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
  local L1_2, L2_2, L3_2, L4_2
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
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_pass_shadow"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advance_pass_shadow"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.visible = false
  L2_2.visible = false
  L4_2 = A0_2
  L3_2 = A0_2.fill_pass_rewards
  L3_2(L4_2)
end

L10_1.fill_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = {}
  L3_2 = nil
  L4_2 = nil
  L5_2 = A1_2.road
  if L5_2 then
    L5_2 = ipairs
    L6_2 = A1_2.road
    L6_2 = L6_2.list
    L6_2 = L6_2.by_id_sorted
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L9_2.donate
      if L10_2 then
        L10_2 = L9_2.donate
        L10_2 = L10_2.id
        L11_2 = A0_2._pass_level
        if L10_2 == L11_2 then
          L10_2 = L9_2.reward_type
          L11_2 = L4_1.extra_reward_type
          L11_2 = L11_2.relic
          if L10_2 == L11_2 then
            L10_2 = L0_1.copy_table
            L11_2 = L9_2
            L10_2 = L10_2(L11_2)
            L11_2 = L3_1.relics
            L11_2 = L11_2.by_id
            L12_2 = L10_2.reward_id
            L11_2 = L11_2[L12_2]
            L12_2 = L11_2.stars
            if 1 < L12_2 then
              L12_2 = 0
              if L12_2 then
                goto lbl_39
              end
            end
            L12_2 = 1
            ::lbl_39::
            L10_2.priority = L12_2
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = L2_2
            L14_2 = L10_2
            L12_2(L13_2, L14_2)
          else
            L10_2 = L9_2.reward_type
            L11_2 = L4_1.extra_reward_type
            L11_2 = L11_2.legend_titan_soul_stone_rnd
            if L10_2 == L11_2 then
              if not L4_2 then
                L10_2 = L0_1.copy_table
                L11_2 = L9_2
                L10_2 = L10_2(L11_2)
                L4_2 = L10_2
                L10_2.priority = 2
                L11_2 = table
                L11_2 = L11_2.insert
                L12_2 = L2_2
                L13_2 = L10_2
                L11_2(L12_2, L13_2)
              else
                L10_2 = L4_2.reward_amount
                L11_2 = L9_2.reward_amount
                L10_2 = L10_2 + L11_2
                L4_2.reward_amount = L10_2
              end
            else
              L10_2 = L9_2.reward_type
              L11_2 = L4_1.extra_reward_type
              L11_2 = L11_2.titan_soul_stone_rnd
              if L10_2 == L11_2 then
                if not L3_2 then
                  L10_2 = L0_1.copy_table
                  L11_2 = L9_2
                  L10_2 = L10_2(L11_2)
                  L3_2 = L10_2
                  L10_2.priority = 4
                  L11_2 = table
                  L11_2 = L11_2.insert
                  L12_2 = L2_2
                  L13_2 = L10_2
                  L11_2(L12_2, L13_2)
                else
                  L10_2 = L3_2.reward_amount
                  L11_2 = L9_2.reward_amount
                  L10_2 = L10_2 + L11_2
                  L3_2.reward_amount = L10_2
                end
              else
                L10_2 = L9_2.reward_type
                L11_2 = L4_1.extra_reward_type
                L11_2 = L11_2.none
                if L10_2 == L11_2 then
                  L10_2 = L9_2.reward_tag
                  if L10_2 == "legend" then
                    L10_2 = L0_1.copy_table
                    L11_2 = L9_2
                    L10_2 = L10_2(L11_2)
                    L10_2.priority = 3
                    L11_2 = table
                    L11_2 = L11_2.insert
                    L12_2 = L2_2
                    L13_2 = L10_2
                    L11_2(L12_2, L13_2)
                end
                else
                  L10_2 = L9_2.reward_type
                  L11_2 = L4_1.extra_reward_type
                  L11_2 = L11_2.rune_rnd
                  if L10_2 == L11_2 then
                    L10_2 = L0_1.copy_table
                    L11_2 = L9_2
                    L10_2 = L10_2(L11_2)
                    L10_2.priority = 5
                    L11_2 = table
                    L11_2 = L11_2.insert
                    L12_2 = L2_2
                    L13_2 = L10_2
                    L11_2(L12_2, L13_2)
                  else
                    L10_2 = L9_2.reward_type
                    L11_2 = L4_1.extra_reward_type
                    L11_2 = L11_2.pair_chest
                    if L10_2 == L11_2 then
                      L10_2 = L0_1.copy_table
                      L11_2 = L9_2
                      L10_2 = L10_2(L11_2)
                      L10_2.priority = 6
                      L11_2 = table
                      L11_2 = L11_2.insert
                      L12_2 = L2_2
                      L13_2 = L10_2
                      L11_2(L12_2, L13_2)
                    end
                  end
                end
              end
            end
          end
        end
      end
    end
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L2_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  return L2_2
end

L10_1.collect_road_rewards = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.actions
  L4_2 = L4_2.military_missions
  L5_2 = L4_2
  L4_2 = L4_2.get_info
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.actions
  L5_2 = L5_2.military_missions
  L7_2 = L5_2
  L6_2 = L5_2.has_donate_pass
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.active
  if L7_2 then
    L8_2 = L1_2
    L7_2 = L1_2.destroyAllChilds
    L7_2(L8_2)
    L7_2 = 0
    L8_2 = 40
    L9_2 = 2
    L10_2 = {}
    L11_2 = "road"
    L12_2 = "endless_bank"
    L13_2 = "glory"
    L14_2 = "attack"
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L10_2[3] = L13_2
    L10_2[4] = L14_2
    L11_2 = ipairs
    L12_2 = L10_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L11_1[L15_2]
      L18_2 = L1_2
      L17_2 = L1_2.createWidget
      L19_2 = "Widget"
      L20_2 = "PanelEmpty"
      L21_2 = MyGUI
      L21_2 = L21_2.IntCoord
      L22_2 = 0
      L23_2 = L7_2
      L24_2 = 230
      L25_2 = L8_2
      L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
      L22_2 = MyGUI
      L22_2 = L22_2.Align
      L22_2 = L22_2()
      L23_2 = ""
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
      L17_2.inheritsPick = true
      L18_2 = L6_1.create_image_widget
      L19_2 = L17_2
      L20_2 = {}
      L20_2.w = L8_2
      L20_2.h = L8_2
      L18_2 = L18_2(L19_2, L20_2)
      L18_2.inheritsPick = false
      L20_2 = L17_2
      L19_2 = L17_2.createWidget
      L21_2 = "TextWidget"
      L22_2 = "ng_label_autosize"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = 44
      L25_2 = 0
      L26_2 = 170
      L27_2 = 40
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L24_2 = L24_2()
      L25_2 = ""
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L19_2.wordWrap = true
      L19_2.textAlign = "Left VCenter"
      L19_2.fontName = "ng_main_11"
      if L6_2 then
        L20_2 = L16_2.text_ad
        if L20_2 then
          goto lbl_87
        end
      end
      L20_2 = L16_2.text_common
      ::lbl_87::
      L21_2 = L7_1.setup_button_click
      L22_2 = L18_2
      
      function L23_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_reward_click
        L3_3 = A0_3
        L4_3 = {}
        L5_3 = L20_2
        L4_3.name_key = L5_3
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L21_2(L22_2, L23_2)
      if L15_2 == "endless_bank" then
        L21_2 = MyGUI
        L21_2 = L21_2.IntSize
        L22_2 = L18_2.size
        L22_2 = L22_2.width
        L22_2 = L22_2 * 0.8
        L23_2 = L18_2.size
        L23_2 = L23_2.height
        L23_2 = L23_2 * 0.8
        L21_2 = L21_2(L22_2, L23_2)
        L18_2.size = L21_2
        L21_2 = MyGUI
        L21_2 = L21_2.IntPoint
        L22_2 = 5
        L23_2 = 4
        L21_2 = L21_2(L22_2, L23_2)
        L18_2.position = L21_2
      end
      L21_2 = TRSTR
      L21_2 = L21_2[L20_2]
      L19_2.caption = L21_2
      L21_2 = application
      L21_2 = L21_2.resources
      L22_2 = L21_2
      L21_2 = L21_2.GetDelayedImage
      L23_2 = L16_2.icon
      L21_2 = L21_2(L22_2, L23_2)
      L18_2.image = L21_2
      L21_2 = L7_2 + L8_2
      L7_2 = L21_2 + L9_2
    end
    L12_2 = A0_2
    L11_2 = A0_2.collect_road_rewards
    L13_2 = L4_2.def
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "reward_other"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "pass_rewards_container"
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.visible = true
    L13_2.visible = true
    L14_2 = 40
    L15_2 = L13_2.width
    L16_2 = #L11_2
    L16_2 = L16_2 * L14_2
    L15_2 = L15_2 - L16_2
    L15_2 = L15_2 / 2
    L16_2 = ipairs
    L17_2 = L11_2
    L16_2, L17_2, L18_2 = L16_2(L17_2)
    for L19_2, L20_2 in L16_2, L17_2, L18_2 do
      L21_2 = L6_1.prepear_reward_data
      L22_2 = L20_2
      L21_2 = L21_2(L22_2)
      L22_2 = MyGUI
      L22_2 = L22_2.LayoutManager
      L22_2 = L22_2.getInstancePtr
      L22_2 = L22_2()
      L23_2 = L22_2
      L22_2 = L22_2.loadLayout
      L24_2 = "ui/treasure/reward_empty.layout"
      L25_2 = ""
      L26_2 = L13_2
      L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
      L22_2 = L22_2[1]
      L23_2 = L6_1.fill_event_reward
      L24_2 = L22_2
      L25_2 = L21_2
      L26_2 = {}
      L26_2.is_small = true
      L23_2 = L23_2(L24_2, L25_2, L26_2)
      if L23_2 then
        L24_2 = {}
        L25_2 = L15_2
        L26_2 = 0
        L24_2[1] = L25_2
        L24_2[2] = L26_2
        L22_2.position = L24_2
        L22_2.inheritsPick = false
        L24_2 = L7_1.setup_button_click
        L25_2 = L22_2
        
        function L26_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L22_2
          L3_3 = L21_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L24_2(L25_2, L26_2)
      end
      L15_2 = L15_2 + L14_2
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
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2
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
    L7_2 = L7_2["military_missions.pass_name_advanced"]
    if L7_2 then
      goto lbl_29
    end
  end
  L7_2 = TRSTR
  L7_2 = L7_2["military_missions.pass_name"]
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
  L10_2 = 10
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
  L13_2 = "glory"
  L14_2 = "attack"
  L15_2 = "endless_bank"
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L13_2 = ipairs
  L14_2 = L12_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L11_1[L17_2]
    if L6_2 then
      L19_2 = L18_2.value_ad
      if L19_2 then
        goto lbl_139
      end
    end
    L19_2 = L18_2.value
    ::lbl_139::
    if L6_2 then
      L20_2 = L18_2.text_ad
      if L20_2 then
        goto lbl_145
      end
    end
    L20_2 = L18_2.text
    ::lbl_145::
    L22_2 = L7_2
    L21_2 = L7_2.createWidget
    L23_2 = "Widget"
    L24_2 = "PanelEmpty"
    L25_2 = MyGUI
    L25_2 = L25_2.IntCoord
    L26_2 = 0
    L27_2 = L10_2
    L28_2 = 40
    L29_2 = L10_2
    L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
    L26_2 = MyGUI
    L26_2 = L26_2.Align
    L26_2 = L26_2()
    L27_2 = ""
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
    L22_2 = L6_1.create_image_widget
    L23_2 = L21_2
    L24_2 = {}
    L24_2.w = 24
    L24_2.h = 24
    L22_2 = L22_2(L23_2, L24_2)
    L21_2.inheritsPick = false
    L21_2.needMouse = true
    L23_2 = nil
    if L19_2 then
      L24_2 = {}
      L24_2.count = L19_2
      L23_2 = L24_2
    end
    L24_2 = L7_1.setup_button_click
    L25_2 = L21_2
    
    function L26_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L20_2
      L4_3.name_key = L5_3
      L5_3 = L23_2
      L4_3.key_params = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L24_2(L25_2, L26_2)
    L24_2 = 0
    L25_2 = nil
    L26_2 = L18_2.skip_short
    if not L26_2 then
      L27_2 = L21_2
      L26_2 = L21_2.createWidget
      L28_2 = "TextWidget"
      L29_2 = "nx_label_h3"
      L30_2 = MyGUI
      L30_2 = L30_2.IntCoord
      L31_2 = 24
      L32_2 = 2
      L33_2 = 20
      L34_2 = 20
      L30_2 = L30_2(L31_2, L32_2, L33_2, L34_2)
      L31_2 = MyGUI
      L31_2 = L31_2.Align
      L31_2 = L31_2()
      L32_2 = ""
      L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2, L31_2, L32_2)
      L25_2 = L26_2
      L27_2 = L25_2
      L26_2 = L25_2.setProperty
      L28_2 = "TextAlign"
      L29_2 = "Left VCenter"
      L26_2(L27_2, L28_2, L29_2)
      if L19_2 then
        L26_2 = L18_2.sign
        L27_2 = L19_2
        L26_2 = L26_2 .. L27_2
        L25_2.caption = L26_2
      end
      L26_2 = L25_2.textSize
      L24_2 = L26_2.width
    end
    L26_2 = application
    L26_2 = L26_2.resources
    L27_2 = L26_2
    L26_2 = L26_2.GetDelayedImage
    L28_2 = L18_2.icon
    L26_2 = L26_2(L27_2, L28_2)
    L22_2.image = L26_2
    L26_2 = MyGUI
    L26_2 = L26_2.IntSize
    L27_2 = 24 + L24_2
    L28_2 = L21_2.height
    L26_2 = L26_2(L27_2, L28_2)
    L21_2.size = L26_2
    if L17_2 == "endless_bank" then
      L26_2 = MyGUI
      L26_2 = L26_2.IntSize
      L27_2 = L22_2.size
      L27_2 = L27_2.width
      L27_2 = L27_2 * 0.8
      L28_2 = L22_2.size
      L28_2 = L28_2.height
      L28_2 = L28_2 * 0.8
      L26_2 = L26_2(L27_2, L28_2)
      L22_2.size = L26_2
      L26_2 = MyGUI
      L26_2 = L26_2.IntPoint
      L27_2 = 0
      L28_2 = 3
      L26_2 = L26_2(L27_2, L28_2)
      L22_2.position = L26_2
      if L25_2 then
        L26_2 = MyGUI
        L26_2 = L26_2.IntPoint
        L27_2 = 20
        L28_2 = 2
        L26_2 = L26_2(L27_2, L28_2)
        L25_2.position = L26_2
      end
    end
    L26_2 = table
    L26_2 = L26_2.insert
    L27_2 = L11_2
    L28_2 = L21_2
    L26_2(L27_2, L28_2)
    L26_2 = L18_2.step_down
    if L26_2 then
      L10_2 = L10_2 + 24
      L26_2 = L7_1.center_widgets_in_container_h
      L27_2 = L7_2
      L28_2 = L11_2
      L29_2 = nil
      L26_2(L27_2, L28_2, L29_2)
      L26_2 = {}
      L11_2 = L26_2
    end
  end
  L13_2 = L7_1.center_widgets_in_container_h
  L14_2 = L7_2
  L15_2 = L11_2
  L16_2 = nil
  L13_2(L14_2, L15_2, L16_2)
end

L10_1.fill_pass = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
      L7_2 = L7_2.has_donate_pass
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
