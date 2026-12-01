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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.rewards_fill"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.season_battle.reward_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.iap"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_info_popup"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "choose_treasure_pass_modal"
L12_1 = {}
L12_1.treasure_attempts = 1
L12_1.legend_soul_stone_rnd = 2
L12_1.pets_chest = 3
L12_1.titan_soul_stone = 4
L12_1.multi_bonus = 5

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/choose_pass/choose_pass_window_treasure.layout"
end

L11_1._init = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.treasure
  return L1_2
end

L11_1.get_model = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_season_def
  L2_2 = L2_2(L3_2)
  A0_2.season = L2_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.on_show
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = L7_1
  L3_2 = A0_2.root
  L4_2 = "treasure"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.reward_popup = L2_2
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.fill_data
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reward_subheader"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["treasure.rewards_window_text"]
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

L11_1.fill_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.treasure
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    A0_2._action_end_time = L3_2
  end
end

L11_1.set_action_time = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L4_1.treasure_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L11_1.pass_donate_id = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L4_1.treasure_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L11_1.advance_pass_donate_id = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = {}
  L2_2.rewards = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.get_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_pass_rewards
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2.rewards
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L2_2.rewards
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
  return L2_2
end

L11_1.pass_rewards = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.season
  if L1_2 then
    L1_2 = A0_2.season
    L1_2 = L1_2.reskin_icon
    L2_2 = L6_1.get_treasure_image
    L3_2 = "icon_pass"
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = true
    return L2_2, L3_2
  end
end

L11_1.pass_icon = L13_1

function L13_1(A0_2)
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
  L3_2 = L3_2.treasure
  L4_2 = L3_2
  L3_2 = L3_2.get_info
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

L11_1.is_buy_available = L13_1

function L13_1(A0_2)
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

L11_1.buyed_pass_id = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2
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
  L3_2 = L3_2.treasure
  L4_2 = L3_2
  L3_2 = L3_2.get_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.active
  if L4_2 then
    L4_2 = L3_2.current_season
    if L4_2 then
      L4_2 = L3_2.current_season
      L6_2 = L1_2
      L5_2 = L1_2.destroyAllChilds
      L5_2(L6_2)
      L5_2 = {}
      L6_2 = L4_2.road
      if L6_2 then
        L6_2 = ipairs
        L7_2 = L4_2.road
        L7_2 = L7_2.list
        L7_2 = L7_2.by_id_sorted
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = L10_2.is_donate
          if L11_2 then
            L11_2 = false
            L12_2 = L10_2.reward_type
            L13_2 = L3_1.extra_reward_type
            L13_2 = L13_2.item
            if L12_2 == L13_2 then
              L12_2 = L4_1.items
              L12_2 = L12_2.by_id
              L13_2 = L10_2.reward_id
              L12_2 = L12_2[L13_2]
              L13_2 = L12_2.category
              L14_2 = L3_1.item_category_types
              L14_2 = L14_2.rune_spark
              if L13_2 == L14_2 then
                L11_2 = true
              end
            end
            L12_2 = L10_2.reward_type
            L13_2 = L3_1.extra_reward_type
            L13_2 = L13_2.rune_rnd
            if L12_2 ~= L13_2 and not L11_2 then
              L12_2 = L10_2.reward_type
              L13_2 = L3_1.extra_reward_type
              L13_2 = L13_2.paragon_mana2
              if L12_2 ~= L13_2 then
                L12_2 = L3_1.extra_reward_type
                L12_2 = L12_2._tostring
                L13_2 = L10_2.reward_type
                L12_2 = L12_2[L13_2]
                L13_2 = L12_2
                L14_2 = L12_1[L13_2]
                if not L14_2 then
                  L14_2 = 0
                end
                L15_2 = {}
                L15_2.string_type = L12_2
                L16_2 = L10_2.reward_type
                L15_2.type = L16_2
                L16_2 = L10_2.reward_id
                L15_2.id = L16_2
                L16_2 = L10_2.reward_amount
                L15_2.amount = L16_2
                L16_2 = L10_2.reward_tag
                L15_2.tag = L16_2
                L15_2.priority = L14_2
                L16_2 = L10_2.reward_variants
                L15_2.variants = L16_2
                L16_2 = L15_2.string_type
                if L16_2 == "none" then
                  L16_2 = L10_2.reward_tag
                  if L16_2 then
                    L16_2 = L10_2.reward_tag
                    if L16_2 ~= "" then
                      L16_2 = L10_2.reward_tag
                      L15_2.chest_type = L16_2
                    end
                  end
                end
                L16_2 = table
                L16_2 = L16_2.insert
                L17_2 = L5_2
                L18_2 = L15_2
                L16_2(L17_2, L18_2)
              end
            end
          end
        end
      end
      L6_2 = {}
      L6_2.string_type = "multi_bonus"
      L6_2.amount = 2
      L7_2 = L12_1.multi_bonus
      L6_2.priority = L7_2
      L6_2.text = "treasure.pass_reward_multi"
      L6_2.icon = "gamedata/art/valor_tree/icon_benefit_2.nxi"
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L5_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
      L7_2 = table
      L7_2 = L7_2.sort
      L8_2 = L5_2
      L9_2 = A0_2.sort_items
      L7_2(L8_2, L9_2)
      L7_2 = 0
      L8_2 = 0
      L9_2 = 0
      L10_2 = 40
      L11_2 = #L5_2
      if 5 < L11_2 then
        L11_2 = 5
        if L11_2 then
          goto lbl_133
        end
      end
      L11_2 = #L5_2
      ::lbl_133::
      L12_2 = 2
      L13_2 = 1
      L14_2 = L11_2
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L17_2 = L5_2[L16_2]
        L19_2 = L1_2
        L18_2 = L1_2.createWidget
        L20_2 = "Widget"
        L21_2 = "PanelEmpty"
        L22_2 = MyGUI
        L22_2 = L22_2.IntCoord
        L23_2 = 0
        L24_2 = L8_2
        L25_2 = 230
        L26_2 = L10_2
        L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2)
        L23_2 = MyGUI
        L23_2 = L23_2.Align
        L23_2 = L23_2()
        L24_2 = ""
        L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
        L19_2 = L5_1.fill_event_reward
        L20_2 = L18_2
        L21_2 = L17_2
        L22_2 = {}
        L23_2 = L4_2.reskin_icon
        L22_2.reskin = L23_2
        L22_2.is_small = true
        L19_2 = L19_2(L20_2, L21_2, L22_2)
        L20_2 = L17_2.icon
        if L20_2 then
          L20_2 = L5_1.create_image_widget
          L21_2 = L18_2
          L22_2 = {}
          L22_2.w = L10_2
          L22_2.h = L10_2
          L20_2 = L20_2(L21_2, L22_2)
          L21_2 = application
          L21_2 = L21_2.resources
          L22_2 = L21_2
          L21_2 = L21_2.GetDelayedImage
          L23_2 = L17_2.icon
          L21_2 = L21_2(L22_2, L23_2)
          L20_2.image = L21_2
        end
        L20_2 = L10_1.get_reward_info
        L21_2 = L17_2
        L20_2 = L20_2(L21_2)
        if L19_2 then
          L22_2 = L18_2
          L21_2 = L18_2.createWidget
          L23_2 = "TextWidget"
          L24_2 = "ng_label_autosize"
          L25_2 = MyGUI
          L25_2 = L25_2.IntCoord
          L26_2 = 44
          L27_2 = 0
          L28_2 = 170
          L29_2 = 40
          L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2)
          L26_2 = MyGUI
          L26_2 = L26_2.Align
          L26_2 = L26_2()
          L27_2 = ""
          L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2, L26_2, L27_2)
          L21_2.wordWrap = true
          L21_2.textAlign = "Left VCenter"
          L21_2.fontName = "ng_main_11"
          if L20_2 then
            L22_2 = L20_2.title
            if L22_2 then
              L22_2 = L17_2.text
              if not L22_2 then
                L22_2 = TRSTR
                L23_2 = L20_2.title
                L22_2 = L22_2[L23_2]
                L21_2.caption = L22_2
            end
          end
          else
            L22_2 = TRSTR
            L23_2 = L17_2.text
            L22_2 = L22_2[L23_2]
            L21_2.caption = L22_2
          end
        end
        L18_2.inheritsPick = false
        L21_2 = L6_1.setup_button_click
        L22_2 = L18_2
        
        function L23_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L19_2
          L3_3 = L17_2
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L21_2(L22_2, L23_2)
        L9_2 = L9_2 + 1
        L21_2 = L8_2 + L10_2
        L8_2 = L21_2 + L12_2
      end
    end
  end
end

L11_1.fill_pass_rewards = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L10_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L4_2 = A2_2.text
      if L4_2 then
        L4_2 = TRSTR
        L5_2 = A2_2.text
        L4_2 = L4_2[L5_2]
        L3_2.title = L4_2
      end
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

L11_1.on_reward_click = L13_1

function L13_1(A0_2, A1_2)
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

L11_1.sort_items = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A0_2
  L4_2 = A0_2.pass_icon
  L4_2, L5_2 = L4_2(L5_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "delayed_pass_icon"
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "pass_icon"
    L7_2 = L7_2(L8_2, L9_2)
    if L5_2 and L6_2 then
      L6_2.image = L4_2
    else
      L7_2.image = L4_2
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.get_pass_rewards
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "rewards_container"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "rewards_text"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "chip"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = A1_2
  L10_2 = A1_2.findWidget
  L12_2 = "chip_text"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = ""
  L12_2 = ""
  L13_2 = A0_2.season
  if L13_2 then
    L13_2 = A0_2.season
    L12_2 = L13_2.reskin
  end
  L13_2 = ipairs
  L14_2 = L6_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.type
    L19_2 = L3_1.extra_reward_type
    L19_2 = L19_2.legend_titan_soul_stone_rnd
    if L18_2 == L19_2 then
      L18_2 = L3_1.extra_reward_type
      L18_2 = L18_2._tostring
      L19_2 = L17_2.type
      L18_2 = L18_2[L19_2]
      L17_2.string_type = L18_2
      L18_2 = L5_1.fill_event_reward
      L19_2 = L7_2
      L20_2 = L17_2
      L21_2 = {}
      L21_2.is_mini = true
      L18_2 = L18_2(L19_2, L20_2, L21_2)
      L19_2 = {}
      L20_2 = L7_2.size
      L20_2 = L20_2.width
      L21_2 = L18_2.size
      L21_2 = L21_2.width
      L20_2 = L20_2 - L21_2
      L20_2 = L20_2 / 2
      L21_2 = 5
      L19_2[1] = L20_2
      L19_2[2] = L21_2
      L18_2.position = L19_2
      L18_2.inheritsPick = false
      L19_2 = L6_1.setup_button_click
      L20_2 = L18_2
      
      function L21_2()
        local L0_3, L1_3, L2_3, L3_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_reward_click
        L2_3 = L18_2
        L3_3 = L17_2
        L0_3(L1_3, L2_3, L3_3)
      end
      
      L19_2(L20_2, L21_2)
    else
      L18_2 = L17_2.type
      L19_2 = L3_1.extra_reward_type
      L19_2 = L19_2.treasure_attempts
      if L18_2 == L19_2 then
        L18_2 = L5_1.create_image_widget
        L19_2 = L9_2
        L20_2 = {}
        L20_2.w = 20
        L20_2.h = 20
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = {}
        L20_2 = 0
        L21_2 = 5
        L19_2[1] = L20_2
        L19_2[2] = L21_2
        L18_2.position = L19_2
        L19_2 = L6_1.get_treasure_image
        L20_2 = "attempts"
        L21_2 = A0_2.season
        L21_2 = L21_2.reskin_icon
        if not L21_2 then
          L21_2 = ""
        end
        L19_2 = L19_2(L20_2, L21_2)
        L18_2.image = L19_2
        L18_2.inheritsPick = true
        L9_2.inheritsPick = false
        L10_2.inheritsPick = false
        L10_2.needMouse = true
        L19_2 = L6_1.setup_button_click
        L20_2 = L9_2
        
        function L21_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L9_2
          L3_3 = {}
          L3_3.name_key = "treasure_attempts.name"
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L19_2(L20_2, L21_2)
        L19_2 = L6_1.setup_button_click
        L20_2 = L10_2
        
        function L21_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.on_reward_click
          L2_3 = L9_2
          L3_3 = {}
          L3_3.name_key = "treasure_attempts.name"
          L0_3(L1_3, L2_3, L3_3)
        end
        
        L19_2(L20_2, L21_2)
        L19_2 = "x"
        L20_2 = L8_1.int_to_string
        L21_2 = L17_2.amount
        L20_2 = L20_2(L21_2)
        L19_2 = L19_2 .. L20_2
        L10_2.caption = L19_2
        L20_2 = L18_2
        L19_2 = L18_2.setUserString
        L21_2 = "drop_to"
        L22_2 = "treasure"
        L19_2(L20_2, L21_2, L22_2)
        L20_2 = L18_2
        L19_2 = L18_2.setUserString
        L21_2 = "hidden_drop_action"
        L22_2 = "treasure"
        L19_2(L20_2, L21_2, L22_2)
        L20_2 = L18_2
        L19_2 = L18_2.setUserString
        L21_2 = "hidden_drop_to"
        L22_2 = "treasure"
        L19_2(L20_2, L21_2, L22_2)
      else
        L18_2 = L17_2.type
        L19_2 = L3_1.extra_reward_type
        L19_2 = L19_2.gems
        if L18_2 == L19_2 then
          L18_2 = L17_2.amount
          if 0 < L18_2 then
            L18_2 = L2_1.instance
            L18_2 = L18_2.model
            L18_2 = L18_2.user
            L19_2 = L18_2
            L18_2 = L18_2.get_vip_bonus_gems
            L20_2 = L17_2.amount
            L18_2 = L18_2(L19_2, L20_2)
            L19_2 = TRSTR
            L19_2 = L19_2.icon_gems
            L20_2 = "x"
            L21_2 = L8_1.int_to_string
            L22_2 = L18_2
            L21_2 = L21_2(L22_2)
            L11_2 = L19_2 .. L20_2 .. L21_2
            L8_2.inheritsPick = false
            L19_2 = L6_1.setup_button_click
            L20_2 = L8_2
            
            function L21_2()
              local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
              L0_3 = A0_2
              L1_3 = L0_3
              L0_3 = L0_3.on_reward_click
              L2_3 = L8_2
              L3_3 = {}
              L4_3 = L3_1.extra_reward_type
              L4_3 = L4_3._tostring
              L5_3 = L17_2.type
              L4_3 = L4_3[L5_3]
              L3_3.string_type = L4_3
              L0_3(L1_3, L2_3, L3_3)
            end
            
            L19_2(L20_2, L21_2)
          end
        end
      end
    end
  end
  L13_2 = A1_2.width
  L13_2 = L13_2 - 8
  L8_2.caption = L11_2
  L14_2 = {}
  L15_2 = L8_2.textSize
  L15_2 = L15_2.width
  L16_2 = L8_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L8_2.size = L14_2
  L14_2 = {}
  L15_2 = L10_2.textSize
  L15_2 = L15_2.width
  L16_2 = L10_2.height
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L10_2.size = L14_2
  L14_2 = L10_2.width
  L14_2 = 20 + L14_2
  L15_2 = L8_2.width
  L14_2 = L14_2 + L15_2
  L15_2 = nil
  L16_2 = L8_2.width
  if 0 < L16_2 then
    L16_2 = math
    L16_2 = L16_2.ceil
    L17_2 = L13_2 - L14_2
    L17_2 = L17_2 / 3
    L16_2 = L16_2(L17_2)
    L15_2 = L16_2
  else
    L16_2 = math
    L16_2 = L16_2.ceil
    L17_2 = L13_2 - L14_2
    L17_2 = L17_2 / 2
    L16_2 = L16_2(L17_2)
    L15_2 = L16_2
  end
  if L15_2 < 0 then
    L15_2 = 0
  end
  L16_2 = L15_2 + 4
  L17_2 = {}
  L18_2 = L16_2
  L19_2 = L9_2.top
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L9_2.position = L17_2
  L16_2 = L16_2 + 20
  L17_2 = {}
  L18_2 = L16_2
  L19_2 = L10_2.top
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L10_2.position = L17_2
  L17_2 = L10_2.width
  L17_2 = L16_2 + L17_2
  L16_2 = L17_2 + L15_2
  L17_2 = {}
  L18_2 = L16_2
  L19_2 = L8_2.top
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L8_2.position = L17_2
  L18_2 = A1_2
  L17_2 = A1_2.findWidget
  L19_2 = "title"
  L17_2 = L17_2(L18_2, L19_2)
  L19_2 = A0_2
  L18_2 = A0_2.advance_pass_donate_id
  L18_2 = L18_2(L19_2)
  L18_2 = A2_2 == L18_2
  if L18_2 then
    L19_2 = TRSTR
    L20_2 = "treasure.pass_name_advanced."
    L21_2 = L12_2
    L20_2 = L20_2 .. L21_2
    L19_2 = L19_2[L20_2]
    if L19_2 then
      goto lbl_244
    end
  end
  L19_2 = TRSTR
  L20_2 = "treasure.pass_name."
  L21_2 = L12_2
  L20_2 = L20_2 .. L21_2
  L19_2 = L19_2[L20_2]
  ::lbl_244::
  L17_2.caption = L19_2
  L20_2 = A0_2
  L19_2 = A0_2.setup_buy_button
  L21_2 = A1_2
  L22_2 = A2_2
  L19_2(L20_2, L21_2, L22_2)
end

L11_1.fill_pass = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = L4_1.donate
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L5_2 = A0_2
  L4_2 = A0_2.buyed_pass_id
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "activate"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "activate_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = not L4_2
  L5_2.enabled = L7_2
  L5_2.visible = true
  if not L4_2 then
    L5_2.enabled = true
  elseif L4_2 and L4_2 == A2_2 then
    L5_2.visible = false
    L6_2.visible = true
  else
    L8_2 = A0_2
    L7_2 = A0_2.advance_pass_donate_id
    L7_2 = L7_2(L8_2)
    if L4_2 == L7_2 then
      L5_2.enabled = false
      L7_2 = L2_1.instance
      L8_2 = L7_2
      L7_2 = L7_2.server_time
      L7_2 = L7_2(L8_2)
      L9_2 = A0_2
      L8_2 = A0_2.get_model
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L8_2 = L8_2.have_common_pass
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L5_2.visible = false
        L6_2.visible = true
        L8_2 = TRSTR
        L8_2 = L8_2["hammer.pass.bough"]
        L6_2.caption = L8_2
      else
        L5_2.visible = true
      end
    else
      L5_2.enabled = true
    end
  end
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "vip_text"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L5_2.visible
  L7_2.visible = L8_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "vip_text"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2["vip_shop.base_gems_format"]
  L12_2 = L8_1.int_to_string
  L13_2 = L3_2.vip_points
  L12_2 = L12_2(L13_2)
  L10_2.points = L12_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.caption = L9_2
  L8_2 = L9_1
  L9_2 = L8_2
  L8_2 = L8_2.get_localized_price
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L5_2.caption = L8_2
  L8_2 = L6_1.setup_button_click
  L9_2 = L5_2
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.buy_pass
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L8_2(L9_2, L10_2)
end

L11_1.setup_buy_button = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = L11_1.baseclass
  L6_2 = L6_2.drop_rewards
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L11_2 = A4_2
  L12_2 = A5_2
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "chip"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.drop_rewards
  L8_2 = L6_2
  L9_2 = A2_2
  L7_2(L8_2, L9_2)
end

L11_1.drop_rewards = L13_1
return L11_1
