local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "utils.time"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.battle_pass.reward_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.battle_pass.skin_rnd_reward_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.guild.battle_pass.relic_rnd_reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.battle_pass.rewards_list_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.notification_popup"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "client.iap"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "window.vip.vip_shop_modal"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.string"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L1_1
L19_1 = L19_1(L20_1)
L19_1.name = "guild_bp_start"

function L20_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/guild/battle_pass/start_modal.layout"
  A0_2._pass_level = "golden"
  L1_2 = {}
  A0_2.items = L1_2
  A0_2.time = 1
end

L19_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L12_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skin_rnd_reward_popup = L1_2
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L4_2 = "guild_bp"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.relic_rnd_reward_popup = L1_2
  L1_2 = MyGUI
  L1_2 = L1_2.LayoutManager
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L15_1
  L4_2 = L1_2
  L3_2 = L1_2.loadLayout
  L5_2 = "ui/season_battle/titled_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L4_2 = {}
  L4_2.resizable = true
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.info_popup = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.guild_season_need_start
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_timer
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "timer_label"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.caption = "-"
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_hero
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_list
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L2_2(L3_2)
end

L19_1.on_show = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.reward_type
  L3_2 = {}
  L4_2 = L5_1.reward_type
  L4_2 = L4_2.skin_rnd
  L3_2[L4_2] = 1
  L4_2 = L5_1.extra_reward_type
  L4_2 = L4_2.legend_soul_stone_rnd
  L3_2[L4_2] = 2
  L4_2 = L5_1.reward_type
  L4_2 = L4_2.skin
  L3_2[L4_2] = 3
  L4_2 = L5_1.reward_type
  L4_2 = L4_2.relic_socket_coins
  L3_2[L4_2] = 4
  L4_2 = L5_1.extra_reward_type
  L4_2 = L4_2.rune_rnd
  L3_2[L4_2] = 6
  L4_2 = L5_1.reward_type
  L4_2 = L4_2.item
  if L2_2 == L4_2 then
    L4_2 = A1_2.reward_id
    if L4_2 then
      L4_2 = L6_1.items
      L4_2 = L4_2.by_id
      L5_2 = A1_2.reward_id
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = L4_2.category
        L6_2 = L5_1.item_category_types
        L6_2 = L6_2.rune_spark
        if L5_2 == L6_2 then
          L5_2 = 7
          return L5_2
        end
      end
    end
  end
  L4_2 = L3_2[L2_2]
  if not L4_2 then
    L4_2 = 5
  end
  return L4_2
end

L19_1.get_sort_priority = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  A0_2.items = L1_2
  A0_2.skin_reward_id = nil
  L1_2 = L14_1.get_processed_rewards_by_level
  L2_2 = A0_2._pass_level
  L1_2 = L1_2(L2_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.reward_type
    L8_2 = L5_1.extra_reward_type
    L8_2 = L8_2.battle_pass_unlock
    if L7_2 ~= L8_2 then
      L7_2 = A0_2.items
      L7_2 = #L7_2
      L7_2 = L7_2 + 1
      L6_2._sort_idx = L7_2
      L7_2 = L6_2.reward_type
      L8_2 = L5_1.extra_reward_type
      L8_2 = L8_2.skin
      if L7_2 == L8_2 then
        L7_2 = L6_2.reward_id
        A0_2.skin_reward_id = L7_2
      end
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.items
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = A0_2.items
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.get_sort_priority
    L4_3 = A0_3
    L2_3 = L2_3(L3_3, L4_3)
    L3_3 = A0_2
    L4_3 = L3_3
    L3_3 = L3_3.get_sort_priority
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    if L2_3 ~= L3_3 then
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    L4_3 = A0_3._sort_idx
    L5_3 = A1_3._sort_idx
    L4_3 = L4_3 < L5_3
    return L4_3
  end
  
  L2_2(L3_2, L4_2)
end

L19_1.fill_data = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_list"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "scroll_content"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  L3_2 = A0_2.items
  L3_2 = #L3_2
  if L3_2 == 0 then
    return
  end
  L3_2 = 0
  L4_2 = 48
  L5_2 = L1_2.height
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L5_2 - L4_2
  L7_2 = L7_2 / 2
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2 + 1
  L7_2 = ipairs
  L8_2 = A0_2.items
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L2_2
    L12_2 = L2_2.createWidget
    L14_2 = "Widget"
    L15_2 = "PanelEmpty"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = L3_2
    L18_2 = L6_2
    L19_2 = L4_2
    L20_2 = L4_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L18_2 = "Left Top"
    L17_2 = L17_2(L18_2)
    L18_2 = "item_"
    L19_2 = L10_2
    L18_2 = L18_2 .. L19_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L13_2 = L11_2.reward_type
    L14_2 = L11_2.amount
    if not L14_2 then
      L15_2 = L11_2.reward_amount
      L14_2 = L15_2 or L14_2
      if not L15_2 then
        L14_2 = 1
      end
    end
    L15_2 = {}
    L16_2 = L11_2.reward_id
    L15_2.id = L16_2
    L16_2 = L11_2.reward_id
    L15_2.reward_id = L16_2
    L15_2.amount = L14_2
    L16_2 = L11_2.reward_type
    L15_2.type = L16_2
    L16_2 = L11_2.reward_tag
    if not L16_2 then
      L16_2 = L11_2.tag
    end
    L15_2.tag = L16_2
    L16_2 = L11_2.color
    L15_2.color = L16_2
    L16_2 = L11_2.reward_chest
    L15_2.chest_type = L16_2
    L16_2 = L5_1.extra_reward_type
    L16_2 = L16_2._tostring
    L16_2 = L16_2[L13_2]
    L15_2.string_type = L16_2
    L16_2 = {}
    L16_2.is_small = true
    L17_2 = L15_2.type
    L18_2 = L5_1.extra_reward_type
    L18_2 = L18_2.pair_chest
    if L17_2 == L18_2 then
      L16_2.use_exact_amount = true
    end
    L17_2 = L10_1.fill_event_reward
    L18_2 = L12_2
    L19_2 = L15_2
    L20_2 = L16_2
    L17_2, L18_2 = L17_2(L18_2, L19_2, L20_2)
    if L17_2 then
      L19_2 = L17_2.width
      L20_2 = L17_2.height
      L21_2 = 0
      L22_2 = L15_2.type
      L23_2 = L5_1.extra_reward_type
      L23_2 = L23_2.pair_chest
      if L22_2 == L23_2 then
        L21_2 = -2
      end
      L22_2 = math
      L22_2 = L22_2.floor
      L23_2 = L4_2 - L19_2
      L23_2 = L23_2 / 2
      L22_2 = L22_2(L23_2)
      L23_2 = math
      L23_2 = L23_2.floor
      L24_2 = L4_2 - L20_2
      L24_2 = L24_2 / 2
      L23_2 = L23_2(L24_2)
      L23_2 = L23_2 + L21_2
      L24_2 = MyGUI
      L24_2 = L24_2.IntPoint
      L25_2 = L22_2
      L26_2 = L23_2
      L24_2 = L24_2(L25_2, L26_2)
      L17_2.position = L24_2
    end
    L19_2 = L15_2.type
    L20_2 = L5_1.extra_reward_type
    L20_2 = L20_2.skin
    if L19_2 == L20_2 then
      L20_2 = L12_2
      L19_2 = L12_2.createWidget
      L21_2 = "SceneObjectWidget"
      L22_2 = "ng_common_object"
      L23_2 = MyGUI
      L23_2 = L23_2.IntCoord
      L24_2 = 2
      L25_2 = 1
      L26_2 = L4_2
      L27_2 = L4_2
      L23_2 = L23_2(L24_2, L25_2, L26_2, L27_2)
      L24_2 = MyGUI
      L24_2 = L24_2.Align
      L25_2 = "Stretch"
      L24_2 = L24_2(L25_2)
      L25_2 = "item_animation"
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
      L19_2.needMouse = false
      L20_2 = L7_1.create_legend_animation
      L21_2 = L12_2
      L22_2 = A0_2.thread
      L23_2 = {}
      L23_2.scale = 0.35
      L20_2(L21_2, L22_2, L23_2)
    end
    L19_2 = L7_1.setup_button_click
    L20_2 = L12_2
    
    function L21_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3
      L1_3 = L11_2.reward_type
      L2_3 = L5_1.extra_reward_type
      L2_3 = L2_3.skin_rnd
      if L1_3 == L2_3 then
        L1_3 = A0_2.skin_rnd_reward_popup
        L2_3 = L1_3
        L1_3 = L1_3.show
        L3_3 = L12_2
        L4_3 = {}
        L5_3 = L11_2
        L4_3.def = L5_3
        L1_3(L2_3, L3_3, L4_3)
      else
        L1_3 = L11_2.reward_type
        L2_3 = L5_1.extra_reward_type
        L2_3 = L2_3.relic_rnd
        if L1_3 == L2_3 then
          L1_3 = A0_2.relic_rnd_reward_popup
          L2_3 = L1_3
          L1_3 = L1_3.update_info
          L3_3 = L11_2
          L1_3(L2_3, L3_3)
          L1_3 = A0_2.relic_rnd_reward_popup
          L1_3 = L1_3.root
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = L12_2
          L1_3(L2_3, L3_3)
        else
          L1_3 = A0_2.reward_popup
          L2_3 = L1_3
          L1_3 = L1_3.show
          L3_3 = L12_2
          L4_3 = {}
          L5_3 = L11_2
          L4_3.def = L5_3
          L1_3(L2_3, L3_3, L4_3)
        end
      end
    end
    
    L19_2(L20_2, L21_2)
    L12_2.needMouse = true
    L3_2 = L3_2 + L4_2
  end
  L7_2 = L1_2.width
  if L3_2 < L7_2 then
    L7_2 = math
    L7_2 = L7_2.floor
    L8_2 = L1_2.width
    L8_2 = L8_2 - L3_2
    L8_2 = L8_2 * 0.5
    L7_2 = L7_2(L8_2)
    L9_2 = L2_2
    L8_2 = L2_2.getChildCount
    L8_2 = L8_2(L9_2)
    L9_2 = 0
    L10_2 = L8_2 - 1
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L2_2
      L13_2 = L2_2.getChildAt
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = MyGUI
      L14_2 = L14_2.IntPoint
      L15_2 = L13_2.left
      L15_2 = L15_2 + L7_2
      L16_2 = L13_2.top
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.position = L14_2
    end
    L3_2 = L1_2.width
  end
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L2_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L1_2.canvasSize = L7_2
end

L19_1.fill_list = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "background"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/season_battle/season_battle_background.nxi"
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.image = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "platform_glow"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/season_battle/pass_purple_back.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "item_animation"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.object
    if not L5_2 then
      L5_2 = L7_1.create_legend_animation
      L6_2 = L3_2
      L7_2 = A0_2.thread
      L8_2 = {}
      L8_2.scale = 0.3
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

L19_1.setup_ui_visuals = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.get_modifier_by_donate_id
  L4_2 = A1_2.id
  L5_2 = A0_2._pass_level
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "personal_bonus"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "guild_bonus"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "personal_progress_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "guild_progress_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if L2_2 then
    L7_2 = "x"
    L8_2 = L2_2
    L7_2 = L7_2 .. L8_2
    if L7_2 then
      goto lbl_32
    end
  end
  L7_2 = ""
  ::lbl_32::
  L3_2.caption = L7_2
  L4_2.caption = L7_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L7_1.setup_button_click
    L3_3 = A0_3
    
    function L4_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4, L5_4
      L0_4 = A0_2.info_popup
      if L0_4 then
        L0_4 = A1_3
        if L0_4 then
          L0_4 = TRSTR
          L0_4 = L0_4["guild_bp.bonus_title_guild"]
          if L0_4 then
            goto lbl_13
          end
        end
        L0_4 = TRSTR
        L0_4 = L0_4["guild_bp.bonus_title_personal"]
        ::lbl_13::
        L1_4 = TRSTR
        L1_4 = L1_4["guild_bp.bonus_popup_desc"]
        L2_4 = A0_2.info_popup
        L3_4 = L2_4
        L2_4 = L2_4.findWidget
        L4_4 = "title"
        L2_4 = L2_4(L3_4, L4_4)
        L2_4.textColour = "#f2db22"
        L2_4 = A0_2.info_popup
        L3_4 = L2_4
        L2_4 = L2_4.show_on_widget
        L4_4 = A0_3
        L5_4 = {}
        L5_4.title = L0_4
        L5_4.description = L1_4
        L2_4(L3_4, L4_4, L5_4)
      end
    end
    
    L2_3(L3_3, L4_3)
  end
  
  L9_2 = L8_2
  L10_2 = L5_2
  L11_2 = false
  L9_2(L10_2, L11_2)
  L9_2 = L8_2
  L10_2 = L6_2
  L11_2 = true
  L9_2(L10_2, L11_2)
end

L19_1.setup_ui_bonus_info = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_pass_config
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.guild_battle_pass
  L3_2 = L2_2
  L2_2 = L2_2.has_battle_pass
  L4_2 = A0_2._pass_level
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_ui_visuals
  L3_2(L4_2)
  if L1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.setup_ui_bonus_info
    L5_2 = L1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "buy_btn"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "vip_text"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "text"
  L5_2 = L5_2(L6_2, L7_2)
  if L2_2 then
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    L8_2 = "nx_common_green_button"
    L6_2(L7_2, L8_2)
    L6_2 = TRSTR
    L6_2 = L6_2["season_battle_start.new_start"]
    L3_2.caption = L6_2
    L4_2.visible = false
    L5_2.visible = false
    L6_2 = L7_1.setup_button_click
    L7_2 = L3_2
    
    function L8_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
    
    L6_2(L7_2, L8_2)
  elseif L1_2 then
    L7_2 = L3_2
    L6_2 = L3_2.changeWidgetSkin
    L8_2 = "nx_common_gold_button"
    L6_2(L7_2, L8_2)
    L6_2 = L16_1
    L7_2 = L6_2
    L6_2 = L6_2.get_localized_price
    L8_2 = L1_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.caption = L6_2
    L4_2.visible = true
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["vip_shop.base_gems_format"]
    L9_2 = L18_1.int_to_string
    L10_2 = L1_2.vip_points
    L9_2 = L9_2(L10_2)
    L7_2.points = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L4_2.caption = L6_2
    L5_2.visible = true
    L6_2 = L7_1.setup_button_click
    L7_2 = L3_2
    
    function L8_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_buy_btn_click
      L2_3 = L1_2
      L0_3(L1_3, L2_3)
    end
    
    L6_2(L7_2, L8_2)
  else
    L3_2.visible = false
    L4_2.visible = false
  end
end

L19_1.setup_ui = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.guild_battle_pass
  L5_2 = L3_2
  L4_2 = L3_2.get_active_season
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L4_2.to
    if L5_2 then
      goto lbl_15
    end
  end
  do return end
  ::lbl_15::
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "timer_label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = 0
  L8_2 = L4_2.to
  L8_2 = L8_2 - L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1.timediff_tostring
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L5_2.caption = L7_2
  A0_2.time = 1
  L7_2 = true
  return L7_2
end

L19_1.update_timer = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time
  L2_2 = L2_2 - A1_2
  A0_2.time = L2_2
  L2_2 = A0_2.time
  if L2_2 < 0 then
    L3_2 = A0_2
    L2_2 = A0_2.update_timer
    L2_2(L3_2)
  end
end

L19_1.update = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.skin_reward_id
  if not L2_2 then
    L1_2.visible = false
    return
  end
  L1_2.visible = true
  L3_2 = L6_1.skins
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L8_1.skin_type_to_color
  L5_2 = L3_2.type
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "skin_type"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2
  L7_2 = L8_1.get_skin_name
  L8_2 = L3_2.id
  L7_2 = L7_2(L8_2)
  L6_2 = L6_2 .. L7_2
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1.get_hero_name
  L7_2 = L3_2.hero_id
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "hero_platform"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/season_battle/season_battle_platform.nxi"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.image = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "hero_scene"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "anim_scene_w"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_2.type
  L9_2 = L5_1.skin_types
  L9_2 = L9_2.epic
  if L8_2 == L9_2 then
    L8_2 = "purple_glow.nxa"
    if L8_2 then
      goto lbl_62
    end
  end
  L8_2 = "green_glow.nxa"
  ::lbl_62::
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "tap_hero"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L9_2
  L10_2 = L9_2.eventMouseButtonClick
  
  function L12_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2.animation
    if L0_3 then
      L0_3 = L6_1.units
      L0_3 = L0_3.by_id
      L1_3 = L3_2.hero_id
      L0_3 = L0_3[L1_3]
      if L0_3 then
        L1_3 = L0_3.tap_preview_anim
        if L1_3 == "" then
          L1_3 = "Cheer"
          if L1_3 then
            goto lbl_17
          end
        end
        L1_3 = L0_3.tap_preview_anim
        ::lbl_17::
        L2_3 = A0_2.animation
        L2_3 = L2_3.controller
        L3_3 = L2_3
        L2_3 = L2_3.StartAnimation
        L4_3 = L1_3
        L5_3 = 1
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = A0_2.animation
        L2_3 = L2_3.controller
        L3_3 = L2_3
        L2_3 = L2_3.AddAnimation
        L4_3 = "Idle"
        L5_3 = 0
        L2_3(L3_3, L4_3, L5_3)
      end
    end
  end
  
  L10_2(L11_2, L12_2)
  L10_2 = Sandbox
  L10_2 = L10_2.ContainerBlend
  L10_2 = L10_2()
  L12_2 = L10_2
  L11_2 = L10_2.GetTransformModificator
  L11_2 = L11_2(L12_2)
  L12_2 = L8_1.get_skelet_fly_tr
  L13_2 = L3_2.skelet
  L12_2 = L12_2(L13_2)
  L13_2 = L6_2.height
  L13_2 = L12_2 * L13_2
  L14_2 = Sandbox
  L14_2 = L14_2.Vector2f
  L15_2 = L6_2.width
  L15_2 = L15_2 * 0.5
  L16_2 = L6_2.height
  L16_2 = L16_2 * 0.75
  L16_2 = L16_2 + L13_2
  L14_2 = L14_2(L15_2, L16_2)
  L11_2.Translate = L14_2
  L14_2 = L9_1.load_skeleton_animation
  L15_2 = {}
  L16_2 = L3_2.skelet
  L15_2.skelet = L16_2
  L16_2 = L6_1
  L17_2 = L16_2
  L16_2 = L16_2.get_animations_info
  L18_2 = L3_2.skelet
  L16_2 = L16_2(L17_2, L18_2)
  L16_2 = L16_2.scale
  L16_2 = L16_2 * 1.1
  L15_2.scale = L16_2
  L15_2.shared = true
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = Sandbox
  L15_2 = L15_2.Container
  L15_2 = L15_2()
  L17_2 = L15_2
  L16_2 = L15_2.GetTransformModificator
  L16_2 = L16_2(L17_2)
  L17_2 = Sandbox
  L17_2 = L17_2.Vector2f
  L18_2 = L6_2.width
  L18_2 = L18_2 * 0.5
  L19_2 = L6_2.height
  L19_2 = L19_2 * 0.5
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.Translate = L17_2
  L17_2 = L9_1.load_skeleton_animation
  L18_2 = {}
  L18_2.scale = 0.2
  L19_2 = "/images/animations/"
  L20_2 = L8_2
  L19_2 = L19_2 .. L20_2
  L18_2.skelet = L19_2
  L18_2.shared = true
  L17_2 = L17_2(L18_2)
  L18_2 = A0_2.thread
  L19_2 = L18_2
  L18_2 = L18_2.AddThread
  L20_2 = L17_2.controller
  L18_2(L19_2, L20_2)
  L18_2 = L17_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.StartAnimation
  L20_2 = "Start"
  L21_2 = 0
  L18_2(L19_2, L20_2, L21_2)
  L18_2 = L14_2.controller
  L19_2 = L18_2
  L18_2 = L18_2.StartAnimation
  L20_2 = "Idle"
  L21_2 = 0
  L18_2(L19_2, L20_2, L21_2)
  A0_2.animation = L14_2
  L7_2.object = L15_2
  L19_2 = L15_2
  L18_2 = L15_2.AddObject
  L20_2 = L17_2.container
  L18_2(L19_2, L20_2)
  L6_2.object = L10_2
  L18_2 = L7_1.create_delayed_container
  L19_2 = {}
  L20_2 = {}
  L21_2 = 0
  L22_2 = -50
  L20_2[1] = L21_2
  L20_2[2] = L22_2
  L19_2.pos = L20_2
  L18_2 = L18_2(L19_2)
  L20_2 = L18_2
  L19_2 = L18_2.AddObject
  L21_2 = L14_2.container
  L19_2(L20_2, L21_2)
  L20_2 = L10_2
  L19_2 = L10_2.AddObject
  L21_2 = L18_2
  L19_2(L20_2, L21_2)
end

L19_1.fill_hero = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L19_1.on_close_MouseButtonClick = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.skin_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.skin_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.relic_rnd_reward_popup
  if L1_2 then
    L1_2 = A0_2.relic_rnd_reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.info_popup
  if L1_2 then
    L1_2 = A0_2.info_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = require
  L2_2 = "window.guild.battle_pass.guild_battle_pass_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = "quests"
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.show
  L3_2(L4_2)
end

L19_1.on_close = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_buy_available
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.start_thread
    
    function L4_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "buy_btn"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L17_1.purchas_item_select
      L2_3 = A1_2
      L3_3 = A0_2
      L4_3 = L0_3
      L5_3 = true
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3)
      if L1_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.close
        L1_3(L2_3)
      end
    end
    
    L2_2(L3_2, L4_2)
  end
end

L19_1.on_buy_btn_click = L20_1

function L20_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.guild_season_need_start
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L2_2 = L1_2
  L1_2 = L1_2.get_next_pass_level
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._pass_level
  if L1_2 ~= L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end

L19_1.is_buy_available = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.guild_battle_pass
  L3_2 = L1_2
  L2_2 = L1_2.get_battle_pass_donate_def
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_2.by_level
    if L3_2 then
      L3_2 = L2_2.by_level
      L4_2 = A0_2._pass_level
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L4_2 = L3_2.advanced_donate
        return L4_2
      end
    end
  end
end

L19_1.get_pass_config = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L4_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.need_start_season
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = L4_1.instance
    L4_2 = L3_2.guild
    L5_2 = L4_2
    L4_2 = L4_2.get_my_role
    L4_2 = L4_2(L5_2)
    L5_2 = L2_1.start_guild_battle_pass
    L6_2 = {}
    L7_2 = L5_1.guild_member_role
    L7_2 = L7_2.commander
    L7_2 = L4_2 == L7_2
    L6_2.clear_old = L7_2
    L5_2 = L5_2(L6_2)
    L7_2 = L3_2
    L6_2 = L3_2.execute
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = true
    return L6_2
  end
  L3_2 = false
  return L3_2
end

L19_1.guild_season_need_start = L20_1

function L20_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
end

L19_1.drop_rewards = L20_1
return L19_1
