local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "alerts.how_get_hero"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.notification_popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.actions.special_actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "loader.localization"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "how_get_legend_hero"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/alerts/how_get_legend_hero_window.layout"
  A0_2.advice_h = 6
  A0_2.actions = 0
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "get_info"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["alert.how_get.available_legend_format"]
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_eq_arena_advice
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_guild_advice
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_arsenal_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = A0_2.advice_h
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = A0_2.advice_h
  L3_2 = L1_2.height
  L2_2 = L2_2 + L3_2
  L2_2 = L2_2 + 6
  A0_2.advice_h = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "advice_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.height
  L4_2 = A0_2.advice_h
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.advice_h
    L4_2 = L2_2.height
    L3_2 = L3_2 - L4_2
    L5_2 = A0_2
    L4_2 = A0_2.resize_window
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L8_1.setup_advices = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.hero
  L1_2 = L1_2.soul_stone_id
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.season_rewards
  L3_2 = L2_2
  L2_2 = L2_2.have_item
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button_battle_pass_block"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  if L2_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntPoint
    L5_2 = L3_2.left
    L6_2 = A0_2.advice_h
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.position = L4_2
    L4_2 = A0_2.advice_h
    L5_2 = L3_2.height
    L4_2 = L4_2 + L5_2
    A0_2.advice_h = L4_2
  end
end

L8_1.setup_battle_pass_advice = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_season_heroes
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.hero
  L5_2 = L5_2.id
  L6_2 = L3_2.active
  if L6_2 then
    L6_2 = L0_1.is_element_in_table
    L7_2 = L4_2
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "button_eq_arena_block"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.visible = L6_2
  if L6_2 then
    L8_2 = MyGUI
    L8_2 = L8_2.IntPoint
    L9_2 = L7_2.left
    L10_2 = A0_2.advice_h
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.position = L8_2
    L8_2 = A0_2.advice_h
    L9_2 = L7_2.height
    L8_2 = L8_2 + L9_2
    A0_2.advice_h = L8_2
  end
end

L8_1.setup_eq_arena_advice = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.setup_guild_advice
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_guild_block"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.visible
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.IntPoint
    L3_2 = L1_2.left
    L4_2 = A0_2.advice_h
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.position = L2_2
    L2_2 = A0_2.advice_h
    L3_2 = L1_2.height
    L2_2 = L2_2 + L3_2
    A0_2.advice_h = L2_2
  end
end

L8_1.setup_guild_advice = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.notification_popup = L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L4_1.fill_layout
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  else
    L2_2 = L4_1.fill_reward
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_progress
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_stone
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.check_wnd_state
  L2_2(L3_2)
  L2_2 = A0_2._wnd_state
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_actions
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_battle_pass_advice
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_common_soul_stone_exchange
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_advices
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.setup_soulstone_sale
  L2_2(L3_2)
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_actions
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_battle_pass_advice
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_common_soul_stone_exchange
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_no_drop_advice
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "advice_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_window
  L4_2 = math
  L4_2 = L4_2.max
  L5_2 = 38
  L6_2 = A0_2.advice_h
  L6_2 = L6_2 + 6
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2.height
  L4_2 = L4_2 - L5_2
  L2_2(L3_2, L4_2)
end

L8_1.fill_drop_locked_events = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_arsenal_block"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L1_2.visible = false
  end
  L2_2 = A0_2.actions
  if not (0 < L2_2) then
    L2_2 = A0_2.advice_h
    if not (6 < L2_2) then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L2_2 = A0_2.exchange_item_id
  if L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = "button_battle_pass_block"
  L4_2 = "advice_action"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L8_2.visible
    if L9_2 then
      return
    end
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "no_drop_block"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
end

L8_1.setup_no_drop_advice = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_stones
  L4_2 = A0_2.hero
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.stones_available
  if L2_2 ~= L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.setup_soulstone_sale_scroll
    L5_2 = false
    L3_2(L4_2, L5_2)
    L3_2 = L1_2.model
    L3_2 = L3_2.heroes
    L4_2 = A0_2.hero
    L4_2 = L4_2.id
    L3_2 = L3_2[L4_2]
    L5_2 = A0_2
    L4_2 = A0_2.setup_stone
    L4_2(L5_2)
    L5_2 = A0_2
    L4_2 = A0_2.fill_progress
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._wnd_state
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.fill_drop_locked_events
      L4_2(L5_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.fill_actions
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.setup_battle_pass_advice
      L4_2(L5_2)
      L5_2 = A0_2
      L4_2 = A0_2.setup_common_soul_stone_exchange
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
      L5_2 = A0_2
      L4_2 = A0_2.setup_advices
      L4_2(L5_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.setup_soulstone_sale_scroll
    L6_2 = A0_2.soulstone_sale_panel
    if L6_2 then
      L6_2 = A0_2.soulstone_sale_panel
      L6_2 = L6_2.root
      L6_2 = L6_2.visible
    end
    L4_2(L5_2, L6_2)
  end
end

L8_1.on_show_modal = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.show_locked_popup
  L3_2 = "guild"
  L1_2(L2_2, L3_2)
end

L8_1.on_button_guild_block_MouseButtonClick = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L5_1.season_battle
  L3_2 = L1_2
  L2_2 = L1_2.on_click
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L8_1.on_button_battle_pass_MouseButtonClick = L9_1
L9_1 = {}
L10_1 = TRSTR
L10_1 = L10_1["legend_hero_offer.name_collection"]
L9_1.collection = L10_1
L10_1 = TRSTR
L10_1 = L10_1["legend_hero_offer.name_cyber"]
L9_1.cyber = L10_1
L10_1 = TRSTR
L10_1 = L10_1["legend_hero_offer.name_tournament"]
L9_1.tournament = L10_1
L10_1 = TRSTR
L10_1 = L10_1["legend_hero_offer.name_bastion"]
L9_1.bastion = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = L2_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_hero_in_premium_action
  L5_2 = L2_2
  L6_2 = A0_2.hero
  L6_2 = L6_2.id
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0
  L6_2 = 0
  L7_2 = A0_2.advice_h
  L8_2 = ipairs
  L9_2 = L3_2 or L9_2
  if not L3_2 then
    L9_2 = {}
  end
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.end_at
    if L2_2 < L13_2 then
      L5_2 = L5_2 + 1
      L13_2 = MyGUI
      L13_2 = L13_2.LayoutManager
      L13_2 = L13_2.getInstancePtr
      L13_2 = L13_2()
      L14_2 = L13_2
      L13_2 = L13_2.loadLayout
      L15_2 = "ui/alerts/how_get_advisor.layout"
      L16_2 = ""
      L17_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = L13_2[1]
      L14_2 = L13_2.height
      L6_2 = L14_2 + 2
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = 7
      L16_2 = L5_2 - 1
      L16_2 = L16_2 * L6_2
      L16_2 = L7_2 + L16_2
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.position = L14_2
      L15_2 = L13_2
      L14_2 = L13_2.findWidget
      L16_2 = "advice_lable"
      L14_2 = L14_2(L15_2, L16_2)
      L16_2 = L13_2
      L15_2 = L13_2.findWidget
      L17_2 = "advice_button"
      L15_2 = L15_2(L16_2, L17_2)
      L17_2 = L15_2
      L16_2 = L15_2.eventMouseButtonClick
      
      function L18_2()
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_action_advice_button_click
        L2_3 = L12_2
        L0_3(L1_3, L2_3)
      end
      
      L16_2(L17_2, L18_2)
      L16_2 = L12_2.data
      L16_2 = L9_1[L16_2]
      if not L16_2 then
        L17_2 = L12_2.data
        if L17_2 == "legend_hero_offer" then
          L17_2 = L6_1
          L18_2 = L17_2
          L17_2 = L17_2.find_default_skin
          L19_2 = A0_2.hero
          L19_2 = L19_2.id
          L17_2 = L17_2(L18_2, L19_2)
          if L17_2 then
            L18_2 = L17_2.skelet
            if L18_2 then
              goto lbl_75
            end
          end
          L18_2 = A0_2.hero
          L18_2 = L18_2.skelet
          ::lbl_75::
          if L18_2 then
            L19_2 = "legend_hero_offer.name_"
            L20_2 = L18_2
            L19_2 = L19_2 .. L20_2
            L20_2 = L7_1
            L21_2 = L20_2
            L20_2 = L20_2.has_key
            L22_2 = L19_2
            L20_2 = L20_2(L21_2, L22_2)
            if L20_2 then
              L20_2 = TRSTR
              L21_2 = "legend_hero_offer.name_"
              L22_2 = L18_2
              L21_2 = L21_2 .. L22_2
              L16_2 = L20_2[L21_2]
            end
          end
        end
      end
      if L16_2 then
        L17_2 = "#ffea70"
        L18_2 = L0_1.format
        L19_2 = {}
        L20_2 = TRSTR
        L20_2 = L20_2["how_to_get_quantum.in_sp_pack"]
        L19_2.pack_name = L16_2
        L19_2[1] = L20_2
        L18_2 = L18_2(L19_2)
        L17_2 = L17_2 .. L18_2
        L14_2.caption = L17_2
      else
        L17_2 = "#ffea70"
        L18_2 = TRSTR
        L18_2 = L18_2["how_to_get_quantum.legend_hero_offer"]
        L17_2 = L17_2 .. L18_2
        L14_2.caption = L17_2
      end
    end
  end
  A0_2.actions = L5_2
  if 1 < L5_2 then
    L9_2 = A0_2
    L8_2 = A0_2.resize_window
    L10_2 = L5_2 - 1
    L10_2 = L6_2 * L10_2
    L8_2(L9_2, L10_2)
  end
  L8_2 = A0_2.advice_h
  L9_2 = L6_2 * L5_2
  L8_2 = L8_2 + L9_2
  A0_2.advice_h = L8_2
end

L8_1.fill_actions = L10_1

function L10_1(A0_2)
  local L1_2
end

L8_1.set_action = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "client_bg_right"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_widget
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "advice_bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.center_root
  L2_2(L3_2)
end

L8_1.resize_window = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.data
  L3_2 = nil
  if L2_2 == "legend_packs" then
    L4_2 = require
    L5_2 = "window.actions.legend_packs"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2()
    L3_2 = L4_2
  elseif L2_2 == "legend_hero_offer" then
    L4_2 = require
    L5_2 = "window.legend_hero_offer.legend_hero_modal"
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2()
    L3_2 = L4_2
  elseif L2_2 == "collection" then
    L4_2 = require
    L5_2 = "window.collection.collection_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = "legend_offer"
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  elseif L2_2 == "cyber" then
    L4_2 = require
    L5_2 = "window.cyber.general_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = "legend_offer"
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  elseif L2_2 == "tournament" then
    L4_2 = require
    L5_2 = "window.tournament.tournament_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = "legend_offer"
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  elseif L2_2 == "bastion" then
    L4_2 = require
    L5_2 = "window.bastion.bastion_modal"
    L4_2 = L4_2(L5_2)
    L5_2 = "legend_offer"
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L8_1.on_action_advice_button_click = L10_1
return L8_1
