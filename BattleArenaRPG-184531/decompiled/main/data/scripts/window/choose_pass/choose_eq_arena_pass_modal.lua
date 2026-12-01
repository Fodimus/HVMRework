local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L10_1.name = "choose_eq_arena_pass_modal"
L11_1 = {}
L11_1.skin = 11
L11_1.pair_chest = 10
L11_1.legend_soul_stone_rnd = 9
L11_1.rune = 8
L11_1.rune_rnd = 7
L11_1.item = 6
L12_1 = {}
L12_1.skin = 1
L12_1.pair_chest = 2
L12_1.none = 2.5
L12_1.legend_soul_stone_rnd = 3
L12_1.rune = 4
L12_1.relic = 5
L13_1 = {}
L14_1 = {}
L14_1.icon = "gamedata/art/eq_arena/attacks_limit.nxi"
L14_1.text = "eq_arena.pass.limit_reward"
L14_1.text_common = "eq_arena.pass.limit_reward_descr"
L15_1 = L3_1.eq_arena_settings
L15_1 = L15_1.pass_max_attacks
L14_1.value = L15_1
L15_1 = L3_1.eq_arena_settings
L15_1 = L15_1.advanced_pass_max_attacks
L14_1.value_ad = L15_1
L13_1.limit = L14_1
L14_1 = {}
L14_1.icon = "gamedata/art/eq_arena/attacks_recover.nxi"
L14_1.text = "eq_arena.pass.add_cd_reward"
L14_1.text_common = "eq_arena.pass.add_cd_reward_descr"
L15_1 = L3_1.eq_arena_settings
L15_1 = L15_1.pass_add_attacks_cd
L14_1.value = L15_1
L15_1 = L3_1.eq_arena_settings
L15_1 = L15_1.advanced_pass_add_attacks_cd
L14_1.value_ad = L15_1
L13_1.add_cd = L14_1

function L14_1(A0_2)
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

L10_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L2_2 = L2_2.get_active_season
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_event_season
  L6_2 = L1_2
  L7_2 = "eq_arena"
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if not L2_2 or L2_2 ~= L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.close
    L5_2(L6_2)
    return
  end
  A0_2.season_def = L3_2
  L5_2 = L5_1
  L6_2 = A0_2.root
  L7_2 = "eq_arena"
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.reward_popup = L5_2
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
  L1_2 = L1_2.equality_arena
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
  L1_2 = L3_1.eq_arena_settings
  L1_2 = L1_2.pass_donate_id
  return L1_2
end

L10_1.pass_donate_id = L14_1

function L14_1(A0_2)
  local L1_2
  L1_2 = L3_1.eq_arena_settings
  L1_2 = L1_2.advanced_pass_donate_id
  return L1_2
end

L10_1.advance_pass_donate_id = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L4_2 = {}
  L5_2 = L3_1.eq_arena_pass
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
  L3_2 = "gamedata/art/eq_arena/icon_pass.nxi"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = true
  return L1_2, L2_2
end

L10_1.pass_icon = L14_1

function L14_1(A0_2)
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
  L3_2 = L3_2.equality_arena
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

L10_1.fill_data = L14_1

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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2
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
  L3_2 = L3_2.equality_arena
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
              L14_2 = L13_2
              L15_2 = L6_1.prepear_reward_data
              L16_2 = L12_2
              L15_2 = L15_2(L16_2)
              L16_2 = L11_1[L14_2]
              if not L16_2 then
                L16_2 = 0
              end
              L15_2.priority = L16_2
              L16_2 = L12_1[L14_2]
              if L16_2 then
                L16_2 = table
                L16_2 = L16_2.insert
                L17_2 = L5_2
                L18_2 = L15_2
                L16_2(L17_2, L18_2)
              else
                L16_2 = table
                L16_2 = L16_2.insert
                L17_2 = L6_2
                L18_2 = L15_2
                L16_2(L17_2, L18_2)
              end
              L7_2[L13_2] = true
            end
          end
        end
      end
      L8_2 = table
      L8_2 = L8_2.sort
      L9_2 = L5_2
      L10_2 = A0_2.sort_items
      L8_2(L9_2, L10_2)
      L8_2 = 0
      L9_2 = 0
      L10_2 = 0
      L11_2 = 40
      L12_2 = 40
      L13_2 = #L5_2
      if 5 < L13_2 then
        L13_2 = 5
        if L13_2 then
          goto lbl_111
        end
      end
      L13_2 = #L5_2
      ::lbl_111::
      if L13_2 <= 5 then
        L14_2 = 190
        if L14_2 then
          goto lbl_117
        end
      end
      L14_2 = 70
      ::lbl_117::
      if L13_2 <= 5 then
        L15_2 = -2
        if L15_2 then
          goto lbl_123
        end
      end
      L15_2 = 0
      ::lbl_123::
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
        L25_2.is_small = true
        L22_2 = L22_2(L23_2, L24_2, L25_2)
        if L22_2 then
          L23_2 = {}
          L24_2 = L8_2
          L25_2 = L9_2
          L23_2[1] = L24_2
          L23_2[2] = L25_2
          L21_2.position = L23_2
          L21_2.inheritsPick = false
          L21_2.needMouse = true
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
      L16_2 = {}
      L17_2 = "limit"
      L18_2 = "add_cd"
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L17_2 = ipairs
      L18_2 = L16_2
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L13_1[L21_2]
        L24_2 = L1_2
        L23_2 = L1_2.createWidget
        L25_2 = "Widget"
        L26_2 = "PanelEmpty"
        L27_2 = MyGUI
        L27_2 = L27_2.IntCoord
        L28_2 = 0
        L29_2 = L9_2
        L30_2 = 230
        L31_2 = L12_2
        L27_2 = L27_2(L28_2, L29_2, L30_2, L31_2)
        L28_2 = MyGUI
        L28_2 = L28_2.Align
        L28_2 = L28_2()
        L29_2 = ""
        L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2, L28_2, L29_2)
        L23_2.inheritsPick = true
        L24_2 = L6_1.create_image_widget
        L25_2 = L23_2
        L26_2 = {}
        L26_2.w = L12_2
        L26_2.h = L12_2
        L24_2 = L24_2(L25_2, L26_2)
        L24_2.inheritsPick = false
        L26_2 = L23_2
        L25_2 = L23_2.createWidget
        L27_2 = "TextWidget"
        L28_2 = "ng_label_autosize"
        L29_2 = MyGUI
        L29_2 = L29_2.IntCoord
        L30_2 = 40
        L31_2 = 0
        L32_2 = 170
        L33_2 = 40
        L29_2 = L29_2(L30_2, L31_2, L32_2, L33_2)
        L30_2 = MyGUI
        L30_2 = L30_2.Align
        L30_2 = L30_2()
        L31_2 = ""
        L25_2 = L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
        L25_2.wordWrap = true
        L25_2.textAlign = "Left VCenter"
        L25_2.fontName = "ng_main_11"
        L26_2 = L7_1.setup_button_click
        L27_2 = L24_2
        
        function L28_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.on_reward_click
          L3_3 = A0_3
          L4_3 = {}
          L5_3 = L22_2.text_common
          L4_3.name_key = L5_3
          L1_3(L2_3, L3_3, L4_3)
        end
        
        L26_2(L27_2, L28_2)
        L26_2 = TRSTR
        L27_2 = L22_2.text_common
        L26_2 = L26_2[L27_2]
        L25_2.caption = L26_2
        L26_2 = application
        L26_2 = L26_2.resources
        L27_2 = L26_2
        L26_2 = L26_2.GetDelayedImage
        L28_2 = L22_2.icon
        L26_2 = L26_2(L27_2, L28_2)
        L24_2.image = L26_2
        L26_2 = L9_2 + L12_2
        L9_2 = L26_2 + L15_2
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

L10_1.on_reward_click = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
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
    L7_2 = L7_2["eq_arena.pass_name_advanced"]
    if L7_2 then
      goto lbl_29
    end
  end
  L7_2 = TRSTR
  L7_2 = L7_2["eq_arena.pass_name"]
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
  L13_2 = 116
  L14_2 = A1_2.width
  L15_2 = 60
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
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = ipairs
  L14_2 = L12_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L13_1[L17_2]
    if L6_2 then
      L19_2 = L18_2.value_ad
      if L19_2 then
        goto lbl_138
      end
    end
    L19_2 = L18_2.value
    ::lbl_138::
    L21_2 = L7_2
    L20_2 = L7_2.createWidget
    L22_2 = "Widget"
    L23_2 = "PanelEmpty"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = 0
    L26_2 = L10_2
    L27_2 = 40
    L28_2 = 24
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
    L23_2 = L20_2
    L22_2 = L20_2.createWidget
    L24_2 = "TextWidget"
    L25_2 = "nx_label_h3"
    L26_2 = MyGUI
    L26_2 = L26_2.IntCoord
    L27_2 = 24
    L28_2 = 2
    L29_2 = 20
    L30_2 = 20
    L26_2 = L26_2(L27_2, L28_2, L29_2, L30_2)
    L27_2 = MyGUI
    L27_2 = L27_2.Align
    L27_2 = L27_2()
    L28_2 = ""
    L22_2 = L22_2(L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
    L24_2 = L22_2
    L23_2 = L22_2.setProperty
    L25_2 = "TextAlign"
    L26_2 = "Left VCenter"
    L23_2(L24_2, L25_2, L26_2)
    L20_2.inheritsPick = false
    L20_2.needMouse = true
    L23_2 = L7_1.setup_button_click
    L24_2 = L20_2
    
    function L25_2(A0_3)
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
    
    L23_2(L24_2, L25_2)
    L23_2 = "x"
    L24_2 = L19_2
    L23_2 = L23_2 .. L24_2
    L22_2.caption = L23_2
    L23_2 = application
    L23_2 = L23_2.resources
    L24_2 = L23_2
    L23_2 = L23_2.GetDelayedImage
    L25_2 = L18_2.icon
    L23_2 = L23_2(L24_2, L25_2)
    L21_2.image = L23_2
    L23_2 = L22_2.textSize
    L23_2 = L23_2.width
    L24_2 = MyGUI
    L24_2 = L24_2.IntSize
    L25_2 = 24 + L23_2
    L26_2 = L20_2.height
    L24_2 = L24_2(L25_2, L26_2)
    L20_2.size = L24_2
    L11_2[L16_2] = L20_2
  end
  L13_2 = L7_1.center_widgets_in_container_h
  L14_2 = L7_2
  L15_2 = L11_2
  L16_2 = nil
  L13_2(L14_2, L15_2, L16_2)
end

L10_1.fill_pass = L14_1

function L14_1(A0_2, A1_2, A2_2)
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

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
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

L10_1.drop_rewards = L14_1
return L10_1
