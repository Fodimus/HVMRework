local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L10_1 = require
L11_1 = "client.iap"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_shop_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rune_cell"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "choose_depths_chaos_pass_modal"
L14_1 = {}
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_limit.nxi"
L15_1.text = "depths_chaos_pass.limit_reward"
L15_1.text_description = "depths_chaos_pass.limit_reward_descr"
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.golden_pass_max_attacks
L15_1.golden_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.platinum_pass_max_attacks
L15_1.platinum_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.diamond_pass_max_attacks
L15_1.diamond_value = L16_1
L14_1.limit = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_cd.nxi"
L15_1.text = "depths_chaos_pass.add_cd_reward"
L15_1.text_description = "depths_chaos_pass.add_cd_reward_descr"
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.golden_pass_add_attacks_cd
L15_1.golden_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.platinum_pass_add_attacks_cd
L15_1.platinum_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.diamond_pass_add_attacks_cd
L15_1.diamond_value = L16_1
L14_1.add_cd = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_road.nxi"
L15_1.text = "depths_chaos_pass.road_reward"
L15_1.text_description = "depths_chaos_pass.road_reward_descr"
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_golden.name"]
L15_1.golden_value = L16_1
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_platinum.name"]
L15_1.platinum_value = L16_1
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_diamond.name"]
L15_1.diamond_value = L16_1
L14_1.road = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_modify.nxi"
L15_1.text = "depths_chaos_pass.modify_reward"
L15_1.text_description = "depths_chaos_pass.modify_reward_descr"
L16_1 = {}
L17_1 = L3_1.depths_chaos_settings
L17_1 = L17_1.golden_exp_mult
L18_1 = L3_1.depths_chaos_settings
L18_1 = L18_1.golden_coins_mult
L19_1 = L3_1.depths_chaos_settings
L19_1 = L19_1.golden_scores_mult
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L15_1.golden_value = L16_1
L16_1 = {}
L17_1 = L3_1.depths_chaos_settings
L17_1 = L17_1.platinum_exp_mult
L18_1 = L3_1.depths_chaos_settings
L18_1 = L18_1.platinum_coins_mult
L19_1 = L3_1.depths_chaos_settings
L19_1 = L19_1.platinum_scores_mult
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L15_1.platinum_value = L16_1
L16_1 = {}
L17_1 = L3_1.depths_chaos_settings
L17_1 = L17_1.diamond_exp_mult
L18_1 = L3_1.depths_chaos_settings
L18_1 = L18_1.diamond_coins_mult
L19_1 = L3_1.depths_chaos_settings
L19_1 = L19_1.diamond_scores_mult
L16_1[1] = L17_1
L16_1[2] = L18_1
L16_1[3] = L19_1
L15_1.diamond_value = L16_1
L14_1.modify = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_battle_num.nxi"
L15_1.text = "depths_chaos_pass.battle_num_reward"
L15_1.text_description = "depths_chaos_pass.battle_num_reward_descr"
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.golden_battle_mult
L15_1.golden_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.platinum_battle_mult
L15_1.platinum_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.diamond_battle_mult
L15_1.diamond_value = L16_1
L14_1.battle = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/depths_chaos/common/pass_shop.nxi"
L15_1.text = "depths_chaos_pass.shop_reward"
L15_1.text_description = "depths_chaos_pass.shop_reward_descr"
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_golden.name"]
L15_1.golden_value = L16_1
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_platinum.name"]
L15_1.platinum_value = L16_1
L16_1 = TRSTR
L16_1 = L16_1["depths_chaos.level_diamond.name"]
L15_1.diamond_value = L16_1
L14_1.shop = L15_1
L15_1 = {}
L15_1.icon = "gamedata/art/military_missions/endless_bank_reward.nxi"
L15_1.text_description = "military_missions.endless_bank_reward_descr"
L15_1.text = "military_missions.endless_bank_reward_descr"
L16_1 = TRSTR
L16_1 = L16_1["military_missions.endless_bank_multi_descr"]
L15_1.platinum_text = L16_1
L16_1 = TRSTR
L16_1 = L16_1.endless_bank_triple_multi_descr
L15_1.diamond_text = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.platinum_pass_endless_bank_multiplier
L15_1.platinum_value = L16_1
L16_1 = L3_1.depths_chaos_settings
L16_1 = L16_1.diamond_pass_endless_bank_multiplier
L15_1.diamond_value = L16_1
L14_1.endless_bank = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_with_rewards.layout"
  L2_2 = {}
  A0_2.drop_rewards_cont = L2_2
  A0_2._need_pass = A1_2
end

L13_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L13_1.baseclass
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
  L2_2 = L2_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = L1_2
  L7_2 = "depths_chaos"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L2_2 or L2_2 ~= L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.setup_pass_level
  L5_2(L6_2)
  A0_2.season_def = L3_2
  L5_2 = L5_1
  L6_2 = A0_2.root
  L7_2 = "depths_chaos"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.set_action_time
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.init_gui
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L5_2(L6_2)
end

L13_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_pass_level
  L1_2(L2_2)
end

L13_1.on_show_modal = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_pass_level
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
end

L13_1.update_window = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_pass
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = nil
  L5_2 = nil
  if not L3_2 then
    L6_2 = L3_1.depths_chaos_pass_levels
    L6_2 = L6_2.by_id
    L6_2 = L6_2[1]
    L4_2 = L6_2.level
  else
    L6_2 = ipairs
    L7_2 = L3_1.depths_chaos_pass_levels
    L7_2 = L7_2.by_id_sorted
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.level
      if L3_2 == L11_2 then
        L11_2 = L3_1.depths_chaos_pass_levels
        L11_2 = L11_2.by_id
        L12_2 = L9_2 + 1
        L11_2 = L11_2[L12_2]
        if not L11_2 then
          L11_2 = {}
        end
        L4_2 = L11_2.level
        L11_2 = L3_1.depths_chaos_pass_levels
        L11_2 = L11_2.by_id
        L11_2 = L11_2[L9_2]
        if not L11_2 then
          L11_2 = {}
        end
        L5_2 = L11_2.level
        break
      end
    end
  end
  if not L4_2 then
    L6_2 = L3_1.depths_chaos_pass_levels
    L6_2 = L6_2.by_id_sorted
    L6_2 = #L6_2
    L7_2 = L3_1.depths_chaos_pass_levels
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L4_2 = L7_2.level
    L8_2 = L3_1.depths_chaos_pass_levels
    L8_2 = L8_2.by_id
    L9_2 = L6_2 - 1
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = {}
    end
    L5_2 = L8_2.level
  end
  A0_2.pass_level = L4_2
  A0_2.my_pass_level = L3_2
  A0_2.prev_pass_level = L5_2
end

L13_1.setup_pass_level = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = {}
  A0_2._cont_widgets = L1_2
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
    L10_2 = L6_2
    L9_2 = L6_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = L9_2.left
    L12_2 = 5
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L11_2 = L6_2
    L10_2 = L6_2.createWidget
    L12_2 = "Widget"
    L13_2 = "PanelEmpty"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 0
    L16_2 = 115
    L17_2 = L6_2.width
    L18_2 = 50
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2()
    L16_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2.inheritsPick = true
    L11_2 = A0_2._cont_widgets
    L11_2[L5_2] = L10_2
  end
end

L13_1.init_gui = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos
  return L1_2
end

L13_1.get_model = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.season_def
  L1_2 = L1_2.to
  if not L1_2 then
    L1_2 = 0
  end
  A0_2._action_end_time = L1_2
end

L13_1.set_action_time = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = "common_pass"
  L5_2 = A0_2
  L4_2 = A0_2.pass_donate_id
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_pass
  L3_2 = "advance_pass"
  L5_2 = A0_2
  L4_2 = A0_2.advance_pass_donate_id
  L4_2, L5_2 = L4_2(L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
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
  L3_2 = A0_2.my_pass_level
  if L3_2 then
    L3_2 = A0_2.my_pass_level
    L4_2 = A0_2.pass_level
    L3_2 = L3_2 == L4_2
  end
  L1_2.visible = L3_2
  L2_2.visible = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_pass_rewards
  L4_2(L5_2)
end

L13_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_pass_for_level
  L4_2 = A0_2.pass_level
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L13_1.pass_donate_id = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_pass_for_level
  L4_2 = A0_2.pass_level
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  return L3_2
end

L13_1.advance_pass_donate_id = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L6_2 = L3_2
    L5_2 = L3_2.findWidget
    L7_2 = "delayed_pass_icon"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.image = L4_2
  end
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "title"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L7_2 = "depths_chaos.pass_name."
  L8_2 = A2_2
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.setup_buy_button
  L8_2 = L3_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2._cont_widgets
  L6_2 = L6_2[A1_2]
  L8_2 = L6_2
  L7_2 = L6_2.destroyAllChilds
  L7_2(L8_2)
  L7_2 = {}
  L8_2 = A0_2.drop_rewards_cont
  L8_2[L3_2] = L7_2
  L9_2 = A0_2
  L8_2 = A0_2.pass_rewards
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = math
  L9_2 = L9_2.ceil
  L10_2 = #L8_2
  L10_2 = L10_2 * 0.5
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L12_2 = L6_2
  L11_2 = L6_2.createWidget
  L13_2 = "Widget"
  L14_2 = "PanelEmpty"
  L15_2 = MyGUI
  L15_2 = L15_2.IntCoord
  L16_2 = 0
  L17_2 = 0
  L18_2 = L6_2.width
  L19_2 = 20
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
  L16_2 = MyGUI
  L16_2 = L16_2.Align
  L16_2 = L16_2()
  L17_2 = ""
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L11_2.inheritsPick = true
  L12_2 = ipairs
  L13_2 = L8_2
  L12_2, L13_2, L14_2 = L12_2(L13_2)
  for L15_2, L16_2 in L12_2, L13_2, L14_2 do
    L17_2 = nil
    L18_2 = L4_1.extra_reward_type
    L18_2 = L18_2._tostring
    L19_2 = L16_2.type
    L18_2 = L18_2[L19_2]
    L19_2 = L16_2.type
    L20_2 = L4_1.extra_reward_type
    L20_2 = L20_2.rune_rnd
    if L19_2 == L20_2 then
      L20_2 = L11_2
      L19_2 = L11_2.createWidget
      L21_2 = "Widget"
      L22_2 = "nx_rune_32"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = 0
      L25_2 = 0
      L26_2 = 30
      L27_2 = 30
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L24_2 = L24_2()
      L25_2 = ""
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L17_2 = L19_2
      L19_2 = L12_1.fill_rnd_rune
      L20_2 = L17_2
      L21_2 = {}
      L22_2 = tonumber
      L23_2 = L16_2.tag
      L22_2 = L22_2(L23_2)
      L21_2.quality = L22_2
      L22_2 = L16_2.amount
      L21_2.amount = L22_2
      L19_2(L20_2, L21_2)
    else
      L19_2 = L11_2.height
      L19_2 = L19_2 - 20
      L19_2 = L19_2 * 0.5
      L21_2 = L11_2
      L20_2 = L11_2.createWidget
      L22_2 = "TextWidget"
      L23_2 = "nx_label_h3"
      L24_2 = MyGUI
      L24_2 = L24_2.IntCoord
      L25_2 = 0
      L26_2 = L19_2
      L27_2 = 60
      L28_2 = 20
      L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
      L25_2 = MyGUI
      L25_2 = L25_2.Align
      L25_2 = L25_2()
      L26_2 = ""
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      L17_2 = L20_2
      L20_2 = TRSTR
      L21_2 = "icon_"
      L22_2 = L18_2
      L21_2 = L21_2 .. L22_2
      L20_2 = L20_2[L21_2]
      L21_2 = " x"
      L22_2 = L9_1.int_to_string
      L23_2 = L16_2.amount
      L22_2 = L22_2(L23_2)
      L20_2 = L20_2 .. L21_2 .. L22_2
      L17_2.caption = L20_2
      L21_2 = L17_2
      L20_2 = L17_2.setUserString
      L22_2 = "create_fireworks"
      L23_2 = L18_2
      L20_2(L21_2, L22_2, L23_2)
      L21_2 = L17_2
      L20_2 = L17_2.setUserString
      L22_2 = "item_amount"
      L23_2 = L16_2.amount
      L20_2(L21_2, L22_2, L23_2)
    end
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = L7_2
    L21_2 = L17_2
    L19_2(L20_2, L21_2)
    L17_2.inheritsPick = false
    L17_2.needMouse = true
    L20_2 = L17_2
    L19_2 = L17_2.setUserString
    L21_2 = "dnt_destroy"
    L22_2 = "true"
    L19_2(L20_2, L21_2, L22_2)
    L19_2 = L7_1.setup_button_click
    L20_2 = L17_2
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_reward_click
      L3_3 = A0_3
      L4_3 = {}
      L5_3 = L16_2.id
      L4_3.id = L5_3
      L5_3 = L16_2.type
      L4_3.type = L5_3
      L5_3 = L16_2.tag
      L4_3.tag = L5_3
      L5_3 = L18_2
      L4_3.string_type = L5_3
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L19_2(L20_2, L21_2)
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = L10_2
    L21_2 = L17_2
    L19_2(L20_2, L21_2)
    if L15_2 == L9_2 then
      L19_2 = L7_1.center_widgets_in_container_h
      L20_2 = L11_2
      L21_2 = L10_2
      L22_2 = nil
      L19_2(L20_2, L21_2, L22_2)
      L19_2 = {}
      L10_2 = L19_2
      L20_2 = L6_2
      L19_2 = L6_2.createWidget
      L21_2 = "Widget"
      L22_2 = "PanelEmpty"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = 0
      L25_2 = 20
      L26_2 = L6_2.width
      L27_2 = 30
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L24_2 = L24_2()
      L25_2 = ""
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L11_2 = L19_2
      L11_2.inheritsPick = true
    end
  end
  L12_2 = L10_2[1]
  if L12_2 then
    L12_2 = L7_1.center_widgets_in_container_h
    L13_2 = L11_2
    L14_2 = L10_2
    L15_2 = nil
    L12_2(L13_2, L14_2, L15_2)
  end
end

L13_1.fill_pass = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = L3_1.depths_chaos_pass
  L4_2 = L4_2.by_donate_id
  L4_2 = L4_2[A1_2]
  L5_2 = ipairs
  L6_2 = L4_2.rewards
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L4_1.extra_reward_type
    L11_2 = L11_2.gems
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = {}
      L13_2 = L4_1.extra_reward_type
      L13_2 = L13_2.gems
      L12_2.type = L13_2
      L13_2 = L3_2.model
      L13_2 = L13_2.user
      L14_2 = L13_2
      L13_2 = L13_2.get_vip_bonus_gems
      L15_2 = L9_2.amount
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.amount = L13_2
      L10_2(L11_2, L12_2)
    else
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L2_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L2_2
end

L13_1.pass_rewards = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/depths_chaos/common/icon_pass_"
  L4_2 = A0_2.pass_level
  L5_2 = ".nxi"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L3_2 = true
  return L2_2, L3_2
end

L13_1.pass_icon = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.my_pass_level
  if L1_2 then
    L1_2 = A0_2.my_pass_level
    L2_2 = A0_2.pass_level
    L1_2 = L1_2 == L2_2
  end
  L2_2 = not L1_2
  return L2_2
end

L13_1.is_buy_available = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if not A2_2 then
    L3_2 = L0_1.copy_table
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    A2_2 = L3_2
    L3_2.priority = 2
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  else
    L3_2 = A2_2.reward_amount
    L4_2 = A1_2.reward_amount
    L3_2 = L3_2 + L4_2
    A2_2.reward_amount = L3_2
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = nil
  L6_2 = nil
  L7_2 = A1_2.road
  if L7_2 then
    L7_2 = ipairs
    L8_2 = A1_2.road
    L8_2 = L8_2.list
    L8_2 = L8_2.by_id_sorted
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.pass_level
      if L12_2 then
        L12_2 = L11_2.pass_level
        L13_2 = A0_2.pass_level
        if L12_2 == L13_2 then
          L12_2 = L11_2.reward_type
          L13_2 = L4_1.extra_reward_type
          L13_2 = L13_2.relic
          if L12_2 == L13_2 then
            L12_2 = L0_1.copy_table
            L13_2 = L11_2
            L12_2 = L12_2(L13_2)
            L13_2 = L3_1.relics
            L13_2 = L13_2.by_id
            L14_2 = L12_2.reward_id
            L13_2 = L13_2[L14_2]
            L14_2 = L13_2.stars
            if 1 < L14_2 then
              L14_2 = 0
              if L14_2 then
                goto lbl_40
              end
            end
            L14_2 = 1
            ::lbl_40::
            L12_2.priority = L14_2
            L14_2 = table
            L14_2 = L14_2.insert
            L15_2 = L2_2
            L16_2 = L12_2
            L14_2(L15_2, L16_2)
          else
            L12_2 = L11_2.reward_type
            L13_2 = L4_1.extra_reward_type
            L13_2 = L13_2.rune_rnd
            if L12_2 == L13_2 then
              L12_2 = tonumber
              L13_2 = L11_2.reward_tag
              L12_2 = L12_2(L13_2)
              if 4 < L12_2 then
                L13_2 = L3_2[L12_2]
                if not L13_2 then
                  L13_2 = L0_1.copy_table
                  L14_2 = L11_2
                  L13_2 = L13_2(L14_2)
                  L13_2.priority = 2
                  L14_2 = table
                  L14_2 = L14_2.insert
                  L15_2 = L2_2
                  L16_2 = L13_2
                  L14_2(L15_2, L16_2)
                  L3_2[L12_2] = L13_2
                else
                  L13_2 = L3_2[L12_2]
                  L14_2 = L3_2[L12_2]
                  L14_2 = L14_2.reward_amount
                  L15_2 = L11_2.reward_amount
                  L14_2 = L14_2 + L15_2
                  L13_2.reward_amount = L14_2
                end
              end
            else
              L12_2 = L11_2.reward_type
              L13_2 = L4_1.extra_reward_type
              L13_2 = L13_2.skin
              if L12_2 == L13_2 then
                L12_2 = L0_1.copy_table
                L13_2 = L11_2
                L12_2 = L12_2(L13_2)
                L12_2.priority = 3
                L13_2 = table
                L13_2 = L13_2.insert
                L14_2 = L2_2
                L15_2 = L12_2
                L13_2(L14_2, L15_2)
              else
                L12_2 = L11_2.pass_level
                if L12_2 ~= "golden" then
                  L12_2 = L11_2.reward_type
                  L13_2 = L4_1.extra_reward_type
                  L13_2 = L13_2.legend_soul_stone_rnd
                  if L12_2 == L13_2 then
                    L12_2 = L15_1
                    L13_2 = L2_2
                    L14_2 = L11_2
                    L15_2 = L6_2
                    L12_2(L13_2, L14_2, L15_2)
                  else
                    L12_2 = L11_2.reward_type
                    L13_2 = L4_1.extra_reward_type
                    L13_2 = L13_2.soul_stone_rnd
                    if L12_2 == L13_2 then
                      L12_2 = L15_1
                      L13_2 = L2_2
                      L14_2 = L11_2
                      L15_2 = L5_2
                      L12_2(L13_2, L14_2, L15_2)
                    else
                      L12_2 = L6_1.get_reward_icon
                      L13_2 = L11_2.reward_type
                      L12_2 = L12_2(L13_2)
                      if L12_2 then
                        L13_2 = L4_2[L12_2]
                        if not L13_2 then
                          L13_2 = L0_1.copy_table
                          L14_2 = L11_2
                          L13_2 = L13_2(L14_2)
                          L13_2.priority = 6
                          L14_2 = table
                          L14_2 = L14_2.insert
                          L15_2 = L2_2
                          L16_2 = L13_2
                          L14_2(L15_2, L16_2)
                          L4_2[L12_2] = L13_2
                        else
                          L13_2 = L4_2[L12_2]
                          L14_2 = L4_2[L12_2]
                          L14_2 = L14_2.reward_amount
                          L15_2 = L11_2.reward_amount
                          L14_2 = L14_2 + L15_2
                          L13_2.reward_amount = L14_2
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
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L2_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.priority
    L3_3 = A1_3.priority
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  return L2_2
end

L13_1.collect_road_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "pass_rewards"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.destroyAllChilds
  L2_2(L3_2)
  L2_2 = 0
  L3_2 = 30
  L4_2 = -2
  
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L1_3 = L1_2
    L2_3 = L1_3
    L1_3 = L1_3.createWidget
    L3_3 = "Widget"
    L4_3 = "PanelEmpty"
    L5_3 = MyGUI
    L5_3 = L5_3.IntCoord
    L6_3 = 0
    L7_3 = L2_2
    L8_3 = 230
    L9_3 = L3_2
    L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3)
    L6_3 = MyGUI
    L6_3 = L6_3.Align
    L6_3 = L6_3()
    L7_3 = ""
    L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    L1_3.inheritsPick = true
    L2_3 = L6_1.create_image_widget
    L3_3 = L1_3
    L4_3 = {}
    L5_3 = L3_2
    L4_3.w = L5_3
    L5_3 = L3_2
    L4_3.h = L5_3
    L2_3 = L2_3(L3_3, L4_3)
    L2_3.inheritsPick = false
    L4_3 = L1_3
    L3_3 = L1_3.createWidget
    L5_3 = "TextWidget"
    L6_3 = "ng_label_autosize"
    L7_3 = MyGUI
    L7_3 = L7_3.IntCoord
    L8_3 = L2_3.width
    L9_3 = 0
    L10_3 = 170
    L11_3 = L3_2
    L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
    L8_3 = MyGUI
    L8_3 = L8_3.Align
    L8_3 = L8_3()
    L9_3 = ""
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L3_3.wordWrap = true
    L3_3.textAlign = "Left VCenter"
    L3_3.fontName = "ng_main_11"
    L4_3 = A0_2.pass_level
    L5_3 = "_text"
    L4_3 = L4_3 .. L5_3
    L4_3 = A0_3[L4_3]
    if not L4_3 then
      L4_3 = TRSTR
      L5_3 = A0_3.text_description
      L4_3 = L4_3[L5_3]
    end
    L3_3.caption = L4_3
    L4_3 = application
    L4_3 = L4_3.resources
    L5_3 = L4_3
    L4_3 = L4_3.GetDelayedImage
    L6_3 = A0_3.icon
    L4_3 = L4_3(L5_3, L6_3)
    L2_3.image = L4_3
    return L2_3
  end
  
  L6_2 = {}
  L7_2 = "limit"
  L8_2 = "add_cd"
  L9_2 = "modify"
  L10_2 = "battle"
  L11_2 = "shop"
  L12_2 = "endless_bank"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L14_1[L11_2]
    L13_2 = A0_2.pass_level
    L14_2 = "_value"
    L13_2 = L13_2 .. L14_2
    L13_2 = L12_2[L13_2]
    if L13_2 then
      L14_2 = type
      L15_2 = L13_2
      L14_2 = L14_2(L15_2)
      if L14_2 == "table" then
        L14_2 = L5_2
        L15_2 = L12_2
        L14_2 = L14_2(L15_2)
        L15_2 = L7_1.setup_button_click
        L16_2 = L14_2
        
        function L17_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
          L1_3 = {}
          L2_3 = ipairs
          L3_3 = L13_2
          L2_3, L3_3, L4_3 = L2_3(L3_3)
          for L5_3, L6_3 in L2_3, L3_3, L4_3 do
            L7_3 = "count"
            L8_3 = L5_3
            L7_3 = L7_3 .. L8_3
            L1_3[L7_3] = L6_3
          end
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.on_reward_click
          L4_3 = A0_3
          L5_3 = {}
          L6_3 = L12_2.text
          L5_3.name_key = L6_3
          L5_3.key_params = L1_3
          L2_3(L3_3, L4_3, L5_3)
        end
        
        L15_2(L16_2, L17_2)
        L15_2 = L2_2 + L3_2
        L2_2 = L15_2 + L4_2
      else
        L14_2 = type
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if not (L14_2 ~= "number" or 1 < L13_2) then
          goto lbl_86
        end
        L14_2 = A0_2.prev_pass_level
        if L14_2 then
          L14_2 = A0_2.prev_pass_level
          L15_2 = "_value"
          L14_2 = L14_2 .. L15_2
          L14_2 = L12_2[L14_2]
          if L14_2 then
            goto lbl_62
          end
        end
        L14_2 = nil
        ::lbl_62::
        if not L14_2 or L14_2 ~= L13_2 then
          L15_2 = L5_2
          L16_2 = L12_2
          L15_2 = L15_2(L16_2)
          L16_2 = L7_1.setup_button_click
          L17_2 = L15_2
          
          function L18_2(A0_3)
            local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
            L1_3 = A0_2
            L2_3 = L1_3
            L1_3 = L1_3.on_reward_click
            L3_3 = A0_3
            L4_3 = {}
            L5_3 = L12_2.text
            L4_3.name_key = L5_3
            L5_3 = {}
            L6_3 = L13_2
            L5_3.count = L6_3
            L4_3.key_params = L5_3
            L1_3(L2_3, L3_3, L4_3)
          end
          
          L16_2(L17_2, L18_2)
          L16_2 = L2_2 + L3_2
          L2_2 = L16_2 + L4_2
        end
      end
    else
      L14_2 = L5_2
      L15_2 = L12_2
      L14_2 = L14_2(L15_2)
      L15_2 = L7_1.setup_button_click
      L16_2 = L14_2
      
      function L17_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.on_reward_click
        L3_3 = A0_3
        L4_3 = {}
        L5_3 = L12_2.text
        L4_3.name_key = L5_3
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L15_2(L16_2, L17_2)
      L15_2 = L2_2 + L3_2
      L2_2 = L15_2 + L4_2
    end
    ::lbl_86::
  end
  L8_2 = A0_2
  L7_2 = A0_2.collect_road_rewards
  L9_2 = A0_2.season_def
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "reward_other"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "pass_rewards_container"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.destroyAllChilds
  L10_2(L11_2)
  L10_2 = L7_2[1]
  if L10_2 then
    L8_2.visible = true
    L9_2.visible = true
    L10_2 = 40
    L11_2 = L9_2.width
    L12_2 = #L7_2
    L12_2 = L12_2 * L10_2
    L11_2 = L11_2 - L12_2
    L11_2 = L11_2 / 2
    L12_2 = ipairs
    L13_2 = L7_2
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L6_1.prepear_reward_data
      L18_2 = L16_2
      L17_2 = L17_2(L18_2)
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/treasure/reward_empty.layout"
      L21_2 = ""
      L22_2 = L9_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = L6_1.fill_event_reward
      L20_2 = L18_2
      L21_2 = L17_2
      L22_2 = {}
      L22_2.is_small = true
      L19_2 = L19_2(L20_2, L21_2, L22_2)
      if L19_2 then
        L20_2 = {}
        L21_2 = L11_2
        L22_2 = 0
        L20_2[1] = L21_2
        L20_2[2] = L22_2
        L18_2.position = L20_2
        L18_2.inheritsPick = false
        L20_2 = L7_1.setup_button_click
        L21_2 = L18_2
        
        function L22_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L18_2
          L3_3 = L17_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L20_2(L21_2, L22_2)
        L21_2 = L19_2
        L20_2 = L19_2.findWidget
        L22_2 = "reward_rune"
        L20_2 = L20_2(L21_2, L22_2)
        if L20_2 then
          L21_2 = MyGUI
          L21_2 = L21_2.IntPoint
          L22_2 = 0
          L23_2 = L20_2.position
          L23_2 = L23_2.top
          L21_2 = L21_2(L22_2, L23_2)
          L20_2.position = L21_2
        end
      end
      L11_2 = L11_2 + L10_2
    end
  else
    L8_2.visible = false
    L9_2.visible = false
  end
end

L13_1.fill_pass_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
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

L13_1.on_reward_click = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L13_1.baseclass
  L3_2 = L3_2.setup_buy_button
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A0_2.my_pass_level
  if L3_2 then
    L3_2 = A0_2.my_pass_level
    L4_2 = A0_2.pass_level
    L3_2 = L3_2 == L4_2
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "activate"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate_text"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = TRSTR
  L6_2 = L6_2["hammer.pass.bough"]
  L5_2.caption = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "vip_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L3_2
  L4_2.visible = L7_2
  L7_2 = L4_2.visible
  L6_2.visible = L7_2
  L7_2 = L4_2.visible
  L7_2 = not L7_2
  L5_2.visible = L7_2
end

L13_1.setup_buy_button = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = ipairs
  L7_2 = A0_2.drop_rewards_cont
  L7_2 = L7_2[A1_2]
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L7_1.drop_rewards_widget
    L12_2 = L10_2
    L13_2 = A2_2
    L11_2(L12_2, L13_2)
  end
  L6_2 = L13_1.baseclass
  L6_2 = L6_2.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end

L13_1.drop_rewards = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.is_buy_available
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.start_thread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      A0_2._lock_close = true
      L0_3 = L3_1.donate
      L0_3 = L0_3.by_id
      L1_3 = A2_2
      L0_3 = L0_3[L1_3]
      L1_3 = L11_1.purchas_item_select
      L2_3 = L0_3
      L3_3 = A0_2
      L4_3 = A1_2
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = L2_1.instance
        L1_3 = L1_3.depths_chaos
        L2_3 = L1_3
        L1_3 = L1_3.reset_battle_cache
        L1_3(L2_3)
        A0_2.accepted = true
      end
      A0_2._lock_close = nil
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.update_window
      L1_3(L2_3)
    end
    
    L3_2(L4_2, L5_2)
  else
    L4_2 = A0_2
    L3_2 = A0_2.update_window
    L3_2(L4_2)
  end
end

L13_1.buy_pass = L16_1
return L13_1
