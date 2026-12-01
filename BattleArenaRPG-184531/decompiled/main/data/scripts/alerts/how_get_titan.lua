local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.titan_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.actions.special_actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.unit_utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.constants"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "how_get_titan"
L11_1.parent_visible = true

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/how_get_titan.layout"
  L2_2 = assert
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L2_2 = L2_2(L3_2)
  A0_2.unit_def = L2_2
  A0_2.advice_top = 4
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans
  L2_2 = A0_2.unit_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L11_1.get_unit_model = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_unit_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L7_1.fill_layout
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L5_2 = L1_2
    L4_2 = L1_2.dump
    L4_2, L5_2 = L4_2(L5_2)
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = L7_1.fill_reward
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "hero_cell"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.unit_def
    L4_2 = L4_2.id
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_progress
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_advices
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_stone
  L2_2(L3_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.stones_available
  if L1_2 ~= L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.setup_stone
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.fill_progress
    L2_2(L3_2)
    L3_2 = A0_2
    L2_2 = A0_2.setup_advices
    L2_2(L3_2)
  end
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_unit_model
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "evo_progress"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress_label"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L4_2
  L4_2 = L4_2.get_hero_stones
  L6_2 = A0_2.unit_def
  L6_2 = L6_2.id
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_required_soul_stones
  L5_2 = L5_2(L6_2)
  L2_2.progressRange = L5_2
  L2_2.progressPosition = L4_2
  L6_2 = L6_1.int_to_string
  L7_2 = L4_2
  L6_2 = L6_2(L7_2)
  L7_2 = "/"
  L8_2 = L6_1.int_to_string
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L3_2.caption = L6_2
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "sphere_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L9_1.is_premium
  L8_2 = A0_2.unit_def
  L8_2 = L8_2.id
  L7_2, L8_2 = L7_2(L8_2)
  if L7_2 then
    L9_2 = images
    L9_2 = L9_2.icons
    L9_2 = L9_2.loot
    L10_2 = "icon_"
    L11_2 = L8_2
    L12_2 = "_titan_spher"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    if L9_2 then
      goto lbl_55
    end
  end
  L9_2 = images
  L9_2 = L9_2.icons
  L9_2 = L9_2.loot
  L9_2 = L9_2.icon_titan_sphere
  ::lbl_55::
  L6_2.image = L9_2
end

L11_1.fill_progress = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = nil
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "get_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L9_1.is_premium
  L4_2 = A0_2.unit_def
  L4_2 = L4_2.id
  L3_2, L4_2 = L3_2(L4_2)
  if L3_2 then
    L1_2 = true
    L5_2 = TRSTR
    L6_2 = "how_get."
    L7_2 = L4_2
    L8_2 = "_titan"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L2_2.caption = L5_2
  else
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["how_get.titan_in_chest_format"]
    L8_2 = A0_2.unit_def
    L8_2 = L8_2.get_level
    L6_2.level = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L2_2.caption = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.reset_window
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_actions
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_titans_arena
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_pve_event
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_shop
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.fill_chests
  L7_2 = L1_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.resize_window
  L5_2(L6_2)
end

L11_1.setup_advices = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2.advice_top = 4
  L2_2 = {}
  L3_2 = A0_2.root
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "client_bg_right"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "advice_panel"
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L5_2(L6_2, L7_2)
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L2_2[8] = L10_2
  L2_2[9] = L11_2
  L2_2[10] = L12_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.getUserString
    L10_2 = "OriginHeight"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = L7_2.width
    L11_2 = tonumber
    L12_2 = L8_2
    L11_2, L12_2 = L11_2(L12_2)
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L7_2.size = L9_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "advice_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "button_action_block"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "button_pve_block"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L3_2
  L7_2 = L3_2.findWidget
  L9_2 = "button_shop_block"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "button_chests_block"
  L8_2, L9_2, L10_2, L11_2, L12_2 = L8_2(L9_2, L10_2)
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L4_2[3] = L7_2
  L4_2[4] = L8_2
  L4_2[5] = L9_2
  L4_2[6] = L10_2
  L4_2[7] = L11_2
  L4_2[8] = L12_2
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = L9_2.left
    L12_2 = 0
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
  end
end

L11_1.reset_window = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L3_2 = MyGUI
  L3_2 = L3_2.IntPoint
  L4_2 = L2_2.left
  L5_2 = A0_2.advice_top
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.position = L3_2
  L3_2 = A0_2.advice_top
  L4_2 = L2_2.height
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 + 4
  A0_2.advice_top = L3_2
end

L11_1.set_advice_position = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1[A0_2]
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get
    return L3_2(L4_2)
  end
  L3_2 = L3_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end

L11_1.get_action_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_action_block"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  A0_2.action = nil
  L2_2 = L3_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.get_unit_model
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L11_1.get_action_info
  L6_2 = "titan_packs"
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_stone_item_id
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.active
  if L7_2 then
    L7_2 = nil
    L8_2 = ipairs
    L9_2 = L5_2.sale_def
    if not L9_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.item_id
      if L13_2 == L6_2 then
        A0_2.action = "titan_packs"
        L14_2 = A0_2
        L13_2 = A0_2.set_action
        L13_2(L14_2)
        return
      end
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.set_action_disabled_action
  L7_2(L8_2)
end

L11_1.fill_actions = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_advice_position
  L3_2 = "button_action_block"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_action_block"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = true
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "action_lock"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
end

L11_1.set_action = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.set_advice_position
  L3_2 = "button_action_block"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "button_action_block"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "content"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.enabled = false
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "action_lock"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
end

L11_1.set_action_disabled_action = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    return
  end
  L2_2 = L3_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.set_advice_position
    L5_2 = "button_pve_block"
    L3_2(L4_2, L5_2)
  end
end

L11_1.fill_pve_event = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_unit_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_stone_item_id
  L3_2 = L3_2(L4_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.titans_arena
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.get_season_units
    L5_2 = L5_2(L6_2)
    L6_2 = L0_1.is_element_in_table
    L7_2 = L5_2
    L8_2 = A0_2.unit_def
    L8_2 = L8_2.id
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A0_2
      L6_2 = A0_2.set_advice_position
      L8_2 = "titans_arena_block"
      L6_2(L7_2, L8_2)
    end
  end
end

L11_1.fill_titans_arena = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_unit_model
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.get_stone_item_id
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = L1_2.model
  L5_2 = L5_2.shop_titans
  L7_2 = L5_2
  L6_2 = L5_2.get_items
  L9_2 = L1_2
  L8_2 = L1_2.server_time
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L8_2(L9_2)
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  if L6_2 then
    L8_2 = ipairs
    L9_2 = L7_2 or L9_2
    if not L7_2 then
      L9_2 = {}
    end
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.type
      L14_2 = L10_1.reward_type
      L14_2 = L14_2.item
      if L13_2 == L14_2 then
        L14_2 = L12_2
        L13_2 = L12_2.get_id
        L13_2 = L13_2(L14_2)
        if L13_2 == L3_2 then
          L4_2 = true
          break
        end
      end
    end
    if L4_2 then
      A0_2.category = "titans"
      L9_2 = A0_2
      L8_2 = A0_2.set_advice_position
      L10_2 = "button_shop_block"
      L8_2(L9_2, L10_2)
    end
  end
end

L11_1.fill_shop = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_advice_position
  L4_2 = "button_chests_block"
  L2_2(L3_2, L4_2)
end

L11_1.fill_chests = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.inventory
  L2_2 = L1_2
  L1_2 = L1_2.get_hero_stones
  L3_2 = A0_2.unit_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.stones_available = L1_2
end

L11_1.setup_stone = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.size
  L4_2 = L3_2.height
  L4_2 = L4_2 + A2_2
  L3_2.height = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = A1_2.width
  L6_2 = A1_2.height
  L6_2 = L6_2 + A2_2
  L4_2 = L4_2(L5_2, L6_2)
  A1_2.size = L4_2
end

L11_1.resize_widget = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "advice_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.advice_top
  L3_2 = L1_2.height
  L2_2 = L2_2 - L3_2
  L4_2 = A0_2
  L3_2 = A0_2.resize_widget
  L5_2 = A0_2.root
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.resize_widget
  L5_2 = L1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.resize_widget
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "client_bg_right"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.center_root
  L3_2(L4_2)
end

L11_1.resize_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.shop.shop_base_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.get_market_modal
  L2_2 = A0_2.category
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.on_button_shop_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.action
  L2_2 = L8_1[L2_2]
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.on_click
    return L3_2(L4_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L11_1.on_button_action_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["how_get.legend_titan_in_action"]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_action_lock_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = L2_2
  L2_2 = L2_2.is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = A0_2.scene
    if L2_2 then
      L2_2 = A0_2.scene
      L3_2 = L2_2
      L2_2 = L2_2.drop_modals
      L2_2(L3_2)
    end
    L2_2 = L4_1
    L3_2 = L2_2
    L2_2 = L2_2.present
    L4_2 = "TitansPveScene"
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.on_button_pve_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.titans.chests_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.on_button_chests_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.titans_arena
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if L3_2 then
    L4_2 = L2_2
    L3_2 = L2_2.get_season_units
    L3_2 = L3_2(L4_2)
    L4_2 = L0_1.is_element_in_table
    L5_2 = L3_2
    L6_2 = A0_2.unit_def
    L6_2 = L6_2.id
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L4_1.current_scene
      if L4_2 then
        L4_2 = L4_1.current_scene
        L4_2 = L4_2.name
        if L4_2 ~= "TitansArenaScene" then
          L4_2 = A0_2.scene
          if L4_2 then
            L4_2 = A0_2.scene
            L5_2 = L4_2
            L4_2 = L4_2.drop_modals
            L4_2(L5_2)
          end
          L4_2 = L4_1
          L5_2 = L4_2
          L4_2 = L4_2.present
          L6_2 = "TitansArenaScene"
          L7_2 = {}
          L8_2 = A0_2.unit_def
          L8_2 = L8_2.id
          L7_2.show_season_titan = L8_2
          L4_2(L5_2, L6_2, L7_2)
      end
      else
        L4_2 = L4_1.current_scene
        if L4_2 then
          L4_2 = L4_1.current_scene
          L4_2 = L4_2.name
          if L4_2 == "TitansArenaScene" then
            L4_2 = A0_2.scene
            if L4_2 then
              L4_2 = A0_2.scene
              L4_2 = L4_2.show_pack_window
              if L4_2 then
                L4_2 = A0_2.scene
                L5_2 = L4_2
                L4_2 = L4_2.show_pack_window
                L6_2 = nil
                L7_2 = A0_2.unit_def
                L7_2 = L7_2.id
                L4_2(L5_2, L6_2, L7_2)
              end
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L11_1.on_button_titans_arena_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1
return L11_1
