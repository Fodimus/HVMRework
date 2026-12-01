local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.spaceport.chest_info_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.chest.coins_chests_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.notification_popup"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L2_1
L12_1 = L12_1(L13_1)
L12_1.name = "spaceport_level"
L13_1 = {}
L14_1 = "spaceport_gold"
L15_1 = "spaceport_coins"
L13_1[1] = L14_1
L13_1[2] = L15_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/spaceport/hardness_level.layout"
  A0_2.accepted = nil
end

L12_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L4_1.spaceport_complexity
  L2_2 = A0_2.hardness
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "tabs_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L4_1.spaceport_complexity
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2 == L1_2
    L10_2 = L2_2
    L9_2 = L2_2.findWidget
    L11_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.stateSelected = L8_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_spaceport_levels
  L3_2 = L3_2(L4_2)
  A0_2.level_list = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "level_list"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._list_delegate
  if L4_2 then
    L4_2 = A0_2._list_delegate
    L5_2 = A0_2.level_list
    L4_2.level_list = L5_2
  else
    L5_2 = A0_2
    L4_2 = A0_2.fill_levels
    L6_2 = A0_2.level_list
    L7_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    A0_2._list_delegate = L4_2
  end
  L4_2 = A0_2._list_delegate
  L4_2.list = L3_2
  L4_2 = A0_2._list_delegate
  L3_2.delegate = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.count_level
  L6_2 = A0_2._list_delegate
  L6_2 = L6_2.max_level
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 - 1
  L5_2 = tonumber
  L6_2 = L3_2.itemSize
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = math
  L6_2 = L6_2.max
  L7_2 = L5_2 * L4_2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.scroll = L6_2
end

L12_1.update_tabs = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L13_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L1_2.model
    L8_2 = L8_2.actions
    L9_2 = L8_2
    L8_2 = L8_2.get
    L10_2 = L7_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L8_2.active
    if L9_2 then
      L10_2 = L9_2
      L11_2 = L8_2
      return L10_2, L11_2
    end
  end
  L3_2 = false
  L4_2 = nil
  return L3_2, L4_2
end

L12_1.check_action_in_gui = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L11_1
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
  L2_2 = A0_2
  L1_2 = A0_2.get_unlock_comlexity
  L1_2 = L1_2(L2_2)
  A0_2.hardness = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.check_available
  L3_2 = A0_2.hardness
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = math
    L1_2 = L1_2.max
    L2_2 = A0_2.hardness
    L2_2 = L2_2 - 1
    L3_2 = 1
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.hardness = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_tabs
  L1_2(L2_2)
end

L12_1.on_show = L14_1

function L14_1(A0_2, A1_2)
  local L2_2
  if not A1_2 then
    A1_2 = A0_2.hardness
  end
  L2_2 = L3_1.spaceport_levels
  L2_2 = L2_2.by_spaceport_complexity
  L2_2 = L2_2[A1_2]
  return L2_2
end

L12_1.get_spaceport_levels = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.spaceport
  L2_2 = L1_2
  L1_2 = L1_2.get_max_exist_level
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.spaceport_levels
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L2_2 = L2_2.spaceport_complexity
  return L2_2
end

L12_1.get_unlock_comlexity = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.get_spaceport_levels
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = #L2_2
  return L2_2
end

L12_1.get_amount_levels = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.hardness
  L3_2 = 2
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A0_2
    L6_2 = A0_2.get_amount_levels
    L8_2 = L5_2 - 1
    L6_2 = L6_2(L7_2, L8_2)
    A1_2 = A1_2 - L6_2
  end
  return A1_2
end

L12_1.count_level = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L3_1.pvp_arena_leagues
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  if L3_2 then
    L4_2 = L3_2.chest_level
    return L4_2
  end
end

L12_1.get_chest_level = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.chest_type
    L10_2 = L10_2.view_coin
    A2_2.resource_name = L10_2
    L10_2 = A2_2.resource_name
    if L10_2 == "gold" then
      L10_2 = L9_2.count
      L11_2 = L10_1.get_guaranteed_sum
      L12_2 = A2_2
      L13_2 = L9_2.chest_type
      L11_2 = L11_2(L12_2, L13_2)
      L10_2 = L10_2 * L11_2
      L3_2 = L3_2 + L10_2
    else
      L10_2 = A2_2.resource_name
      if L10_2 == "spaceport_coins" then
        L10_2 = L9_2.count
        L11_2 = L10_1.get_guaranteed_sum
        L12_2 = A2_2
        L13_2 = L9_2.chest_type
        L11_2 = L11_2(L12_2, L13_2)
        L10_2 = L10_2 * L11_2
        L4_2 = L4_2 + L10_2
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L12_1.count_guaranteed_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.get_chests
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_chest_level
  L5_2 = L5_2(L6_2)
  L3_2.chest_level = L5_2
  L5_2 = A0_2._list_delegate
  L6_2 = L5_2
  L5_2 = L5_2.create_chests
  L7_2 = A1_2
  L9_2 = A0_2
  L8_2 = A0_2.count_level
  L10_2 = A2_2.id
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L8_2(L9_2, L10_2)
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = "chest_"
    L11_2 = L9_2.chest_type
    L11_2 = L11_2.drop_line
    L12_2 = "_"
    L13_2 = L9_2.chest_type
    L13_2 = L13_2.view_coin
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L11_2 = images
    L11_2 = L11_2.icons
    L11_2 = L11_2[L10_2]
    if L11_2 then
      L13_2 = A1_2
      L12_2 = A1_2.findWidget
      L14_2 = "chest_icon"
      L15_2 = L8_2
      L14_2 = L14_2 .. L15_2
      L12_2 = L12_2(L13_2, L14_2)
      L12_2.image = L11_2
    end
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "chest"
    L15_2 = L8_2
    L16_2 = "_label"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = "x"
    L14_2 = L9_2.count
    L13_2 = L13_2 .. L14_2
    L12_2.caption = L13_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.count_guaranteed_rewards
  L7_2 = L4_2
  L8_2 = L3_2
  return L5_2(L6_2, L7_2, L8_2)
end

L12_1.fill_opponents_rewards = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L8_1
  L3_2 = L3_2()
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "chest_bonus"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = 0.25
  L6_2 = A2_2.spaceport_complexity
  if L6_2 == 2 then
    L5_2 = 0.25
  else
    L6_2 = A2_2.spaceport_complexity
    if L6_2 == 3 then
      L5_2 = 0.29
    else
      L5_2 = 0.25
    end
  end
  L6_2 = {}
  L7_2 = A2_2.final_chest_type_name
  L6_2.type = L7_2
  L6_2.widget = L4_2
  L7_2 = {}
  L8_2 = L4_2.width
  L8_2 = L8_2 / 2
  L9_2 = L4_2.height
  L9_2 = L9_2 - 5
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.pos = L7_2
  L6_2.scale = L5_2
  L8_2 = L3_2
  L7_2 = L3_2.load
  L9_2 = L6_2
  L7_2(L8_2, L9_2)
  L8_2 = L3_2
  L7_2 = L3_2.play
  L9_2 = "static"
  L10_2 = true
  L7_2(L8_2, L9_2, L10_2)
end

L12_1.fill_bonus_chest = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A0_2
  L4_2 = A0_2.get_spaceport_levels
  L4_2 = L4_2(L5_2)
  A0_2.level_list = L4_2
  L4_2 = A2_2.id
  L5_2 = A3_2 >= L4_2
  A1_2.enabled = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.count_level
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "level"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["spaceport.level_format"]
  L8_2.level = L5_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_opponents_rewards
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.fill_bonus_chest
  L10_2 = A1_2
  L11_2 = A2_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = TRSTR
  L8_2 = L8_2.icon_gold
  L9_2 = L1_1.int_to_string
  L10_2 = L6_2
  L9_2 = L9_2(L10_2)
  L10_2 = "  "
  L11_2 = TRSTR
  L11_2 = L11_2.icon_spaceport_coins
  L12_2 = L1_1.int_to_string
  L13_2 = L7_2
  L12_2 = L12_2(L13_2)
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "bonus"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.caption = L8_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "bonus_gold"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = TRSTR
  L10_2 = L10_2.icon_gold
  L11_2 = L1_1.int_to_string
  L12_2 = A2_2.bonus_gold
  L11_2 = L11_2(L12_2)
  L10_2 = L10_2 .. L11_2
  L9_2.caption = L10_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "opponents_count"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "#FFFFFF"
  L11_2 = TRSTR
  L11_2 = L11_2["spaceport.opponents_count"]
  L12_2 = " #0fe7ff"
  L13_2 = A2_2.opponents
  L13_2 = #L13_2
  L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
  L9_2.caption = L10_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "choose"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A3_2 >= L4_2
  L9_2.visible = L10_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "choose"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L5_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.check_server_update
  L10_2 = L10_2(L11_2)
  L10_2 = not L10_2
  L9_2.stateSelected = L10_2
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "unavailable_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L4_2 - A3_2
  L10_2 = L10_2 == 1
  L9_2.visible = L10_2
  L10_2 = A0_2
  L9_2 = A0_2.check_action_in_gui
  L9_2, L10_2 = L9_2(L10_2)
  if L10_2 then
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "action_notification_text"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L6_1.get_action_notification_text
    L13_2 = L10_2
    L12_2 = L12_2(L13_2)
    L11_2.caption = L12_2
    L12_2 = A1_2
    L11_2 = A1_2.findWidget
    L13_2 = "action_notification_icon"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L9_2 or L12_2
    L12_2 = L9_2 and A3_2 >= L4_2
    L11_2.visible = L12_2
  end
end

L12_1.fill_cell = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L5_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.spaceport
  L5_2 = {}
  L5_2.level_list = A1_2
  L7_2 = L4_2
  L6_2 = L4_2.get_max_level
  L6_2 = L6_2(L7_2)
  L5_2.max_level = L6_2
  L5_2.window = A0_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.level_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L5_2.getItemsCount = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L5_2.getItemData = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L2_3 = A1_3.id
    L3_3 = A0_3.max_level
    if L2_3 <= L3_3 then
      L3_3 = A0_3.window
      L3_3.accepted = true
      L3_3 = A0_3.window
      L3_3.level = L2_3
      L3_3 = A0_3.window
      L4_3 = L3_3
      L3_3 = L3_3.close
      L3_3(L4_3)
    else
      L3_3 = L7_1.show
      L4_3 = {}
      L5_3 = L0_1.format
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3["spaceport.alert.higher_level.title_format"]
      L6_3.level = L2_3
      L6_3[1] = L7_3
      L5_3 = L5_3(L6_3)
      L4_3.caption = L5_3
      L5_3 = TRSTR
      L5_3 = L5_3["spaceport.alert.higher_level.text"]
      L4_3.text = L5_3
      L4_3.with_close = true
      L4_3.fade_top = true
      L3_3(L4_3)
    end
  end
  
  L5_2.choose_item = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "chest_panel"
    L3_3 = L3_3(L4_3, L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.destroyAllChilds
    L4_3(L5_3)
    L4_3 = A0_3.window
    L5_3 = L4_3
    L4_3 = L4_3.get_chests
    L6_3 = A0_3.level_list
    L6_3 = L6_3[A2_3]
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = 1
    L6_3 = #L4_3
    L7_3 = 1
    for L8_3 = L5_3, L6_3, L7_3 do
      L10_3 = L3_3
      L9_3 = L3_3.createWidget
      L11_3 = "ImageWidget"
      L12_3 = "ng_common_image_keep_aspect"
      L13_3 = MyGUI
      L13_3 = L13_3.IntCoord
      L14_3 = L3_3.width
      L15_3 = #L4_3
      L15_3 = 32 * L15_3
      L14_3 = L14_3 - L15_3
      L14_3 = L14_3 / 2
      L15_3 = L8_3 - 1
      L15_3 = 32 * L15_3
      L14_3 = L14_3 + L15_3
      L15_3 = 7
      L16_3 = 29
      L17_3 = 29
      L13_3 = L13_3(L14_3, L15_3, L16_3, L17_3)
      L14_3 = MyGUI
      L14_3 = L14_3.Align
      L14_3 = L14_3()
      L15_3 = "chest_icon"
      L16_3 = L8_3
      L15_3 = L15_3 .. L16_3
      L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
      L11_3 = L9_3
      L10_3 = L9_3.eventMouseButtonClick
      
      function L12_3()
        local L0_4, L1_4, L2_4, L3_4
        L0_4 = L5_2
        L1_4 = L0_4
        L0_4 = L0_4.on_chest_clicked
        L2_4 = A1_3
        L3_4 = L8_3
        L0_4(L1_4, L2_4, L3_4)
      end
      
      L10_3(L11_3, L12_3)
      L11_3 = L3_3
      L10_3 = L3_3.createWidget
      L12_3 = "TextWidget"
      L13_3 = "nx_label_h3_olb"
      L14_3 = MyGUI
      L14_3 = L14_3.IntCoord
      L15_3 = L3_3.width
      L16_3 = #L4_3
      L16_3 = 32 * L16_3
      L15_3 = L15_3 - L16_3
      L15_3 = L15_3 / 2
      L16_3 = L8_3 - 1
      L16_3 = 32 * L16_3
      L15_3 = L15_3 + L16_3
      L16_3 = 25
      L17_3 = 29
      L18_3 = 10
      L14_3 = L14_3(L15_3, L16_3, L17_3, L18_3)
      L15_3 = MyGUI
      L15_3 = L15_3.Align
      L15_3 = L15_3()
      L16_3 = "chest"
      L17_3 = L8_3
      L18_3 = "_label"
      L16_3 = L16_3 .. L17_3 .. L18_3
      L10_3 = L10_3(L11_3, L12_3, L13_3, L14_3, L15_3, L16_3)
      L11_3 = MyGUI
      L11_3 = L11_3.Align
      L11_3 = L11_3.parse
      L12_3 = "Right VCenter"
      L11_3 = L11_3(L12_3)
      L10_3.textAlign = L11_3
    end
  end
  
  L5_2.create_chests = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = MyGUI
    L3_3 = L3_3.LayoutManager
    L3_3 = L3_3.getInstancePtr
    L3_3 = L3_3()
    L4_3 = L3_3
    L3_3 = L3_3.loadLayout
    L5_3 = "ui/spaceport/level_cell.layout"
    L6_3 = ""
    L7_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    if not L3_3 then
      L4_3 = nil
      return L4_3
    end
    L4_3 = L3_3[1]
    L5_3 = L5_2
    L6_3 = L5_3
    L5_3 = L5_3.create_chests
    L7_3 = A1_3
    L8_3 = A2_3 + 1
    L5_3(L6_3, L7_3, L8_3)
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "chest_bonus"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = L5_2
      L1_4 = L0_4
      L0_4 = L0_4.on_chest_clicked
      L2_4 = A1_3
      L3_4 = 0
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "choose"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4
      L0_4 = L5_2
      L1_4 = L0_4
      L0_4 = L0_4.on_choose_clicked
      L2_4 = A1_3
      L0_4(L1_4, L2_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L5_2.createWidget = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A2_2
    L4_3 = L3_3
    L3_3 = L3_3.getIndexByWidget
    L5_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = A0_3.level_list
    L5_3 = L3_3 + 1
    L4_3 = L4_3[L5_3]
    if L4_3 then
      L5_3 = A0_3.window
      L6_3 = L5_3
      L5_3 = L5_3.on_chest_clicked
      L7_3 = L4_3
      L8_3 = A2_3
      L5_3(L6_3, L7_3, L8_3)
    end
  end
  
  L5_2.on_chest_clicked = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = L5_1.instance
    L3_3 = L2_3
    L2_3 = L2_3.check_server_update
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      L2_3 = A2_2
      L3_3 = L2_3
      L2_3 = L2_3.getIndexByWidget
      L4_3 = A1_3
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A0_3.level_list
      L4_3 = L2_3 + 1
      L3_3 = L3_3[L4_3]
      if L3_3 then
        L5_3 = A0_3
        L4_3 = A0_3.choose_item
        L6_3 = L3_3
        L4_3(L5_3, L6_3)
      end
    else
      L3_3 = A1_3
      L2_3 = A1_3.findWidget
      L4_3 = "choose"
      L2_3 = L2_3(L3_3, L4_3)
      if L2_3 then
        L3_3 = A0_3.window
        L3_3 = L3_3.notification_popup
        L4_3 = L3_3
        L3_3 = L3_3.show_on_widget
        L5_3 = L2_3
        L6_3 = TRSTR
        L6_3 = L6_3["server_is_update.popup"]
        L3_3(L4_3, L5_3, L6_3)
      end
    end
  end
  
  L5_2.on_choose_clicked = L6_2
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.fill_cell
      L6_3 = A1_3
      L7_3 = A2_3
      L8_3 = A0_3.max_level
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    L5_3 = A1_3
    L4_3 = A1_3.updateChilds
    L4_3(L5_3)
  end
  
  L5_2.updateWidget = L6_2
  
  function L6_2(A0_3, A1_3, A2_3)
  end
  
  L5_2.onItemClick = L6_2
  return L5_2
end

L12_1.fill_levels = L14_1
L14_1 = {}
L14_1.money_bronze = 1
L14_1.money_silver = 2
L14_1.money_gold = 3
L14_1.spaceport_bronze = 4
L14_1.spaceport_silver = 5
L14_1.spaceport_gold = 6

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2.opponents
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.chest_type_name
    if L8_2 then
      L8_2 = L7_2.chest_type_name
      L8_2 = L2_2[L8_2]
      if not L8_2 then
        L9_2 = {}
        L8_2 = L9_2
        L9_2 = L7_2.chest_type_name
        L8_2.type_id = L9_2
        L8_2.count = 0
        L9_2 = L7_2.chest_type
        L8_2.chest_type = L9_2
      end
      L9_2 = L8_2.count
      L9_2 = L9_2 + 1
      L8_2.count = L9_2
      L9_2 = L7_2.chest_type_name
      L2_2[L9_2] = L8_2
    end
  end
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.type_id
    L2_3 = L14_1[L2_3]
    if not L2_3 then
      L2_3 = 0
    end
    L3_3 = A1_3.type_id
    L3_3 = L14_1[L3_3]
    if not L3_3 then
      L3_3 = 0
    end
    if L2_3 ~= L3_3 then
      L4_3 = L2_3 < L3_3
      return L4_3
    end
    L4_3 = A0_3.count
    L5_3 = A1_3.count
    L4_3 = L4_3 > L5_3
    return L4_3
  end
  
  L4_2(L5_2, L6_2)
  return L3_2
end

L12_1.get_chests = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = nil
  if A2_2 == 0 then
    L3_2 = A1_2.final_chest_type_name
  else
    L5_2 = A0_2
    L4_2 = A0_2.get_chests
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2[A2_2]
    L3_2 = L5_2.type_id
  end
  L4_2 = L9_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L12_1.on_chest_clicked = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L4_1.spaceport_complexity
  L2_2 = L2_2._tostring
  L2_2 = L2_2[A1_2]
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "spaceport_"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L6_2, L7_2, L8_2
end

L12_1.is_hardness_unlock = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.spaceport_complexity
  L2_2 = L2_2.normal
  if A1_2 == L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_hardness_unlock
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L12_1.check_available = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.spaceport_complexity
  L3_2 = A1_2.name
  L2_2 = L2_2[L3_2]
  L4_2 = A0_2
  L3_2 = A0_2.check_available
  L5_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    A0_2.hardness = L2_2
    L7_2 = A0_2
    L6_2 = A0_2.update_tabs
    L6_2(L7_2)
  else
    L6_2 = A0_2.notification_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["stageselect.available_on_level"]
    L10_2.level = L5_2
    L10_2[1] = L11_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  end
end

L12_1.on_tab_click = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_tab_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_normal_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_tab_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_hard_MouseButtonClick = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.on_tab_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L12_1.on_expert_MouseButtonClick = L15_1
return L12_1
