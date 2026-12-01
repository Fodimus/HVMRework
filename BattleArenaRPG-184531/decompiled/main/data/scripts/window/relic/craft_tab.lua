local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.relic_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.context"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.constants"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.resource_drop_label"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.animation"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.enchantment.modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.enchantment.item_fly_animation"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.relic.list_helper"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "alerts.relic_coins_find_modal"
L17_1 = L17_1(L18_1)
L18_1 = L0_1.class
L19_1 = require
L20_1 = "ui.tab_page_base"
L19_1, L20_1, L21_1 = L19_1(L20_1)
L18_1 = L18_1(L19_1, L20_1, L21_1)
L19_1 = "relic_craft"
L20_1 = L14_1.show_msg_popup
L18_1.show_msg_popup = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = L8_1.quality_to_color
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L10_2 = L8_1.quality_to_name
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L11_2 = "#ffffff"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L7_2(L8_2, L9_2)
  end
  L3_2 = table
  L3_2 = L3_2.concat
  L4_2 = L2_2
  L5_2 = ", "
  return L3_2(L4_2, L5_2)
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = "ui/relic/craft_tab.layout"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L15_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.item_fly_data = L2_2
  L2_2 = L16_1.equipment_class
  A0_2.items_progress = L2_2
  A0_2._time = 0
end

L18_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L7_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.relic_cube
  L3_2 = L2_2
  L2_2 = L2_2.get_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L4_2(L5_2)
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  A0_2.next_at = L4_2
  L5_2 = L10_1.relic_cube_levels
  L5_2 = L5_2.by_level
  L5_2 = L5_2[L2_2]
  L6_2 = A0_2.state
  if L3_2 == L6_2 then
    L6_2 = A0_2.def
    if L6_2 == L5_2 then
      L6_2 = A0_2._changed
      if not L6_2 then
        goto lbl_269
      end
    end
  end
  A0_2.def = L5_2
  A0_2._changed = nil
  L6_2 = A0_2.items_progress
  L7_2 = L6_2
  L6_2 = L6_2.setup_progress
  L8_2 = L5_2.exp
  L9_2 = 0
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "middle_block_take"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "take_craft_btn"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "change_craft_btn"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "middle_block_start"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_1.relic_cube_state
  L10_2 = L10_2.none
  L10_2 = L3_2 == L10_2
  L9_2.visible = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "items_block"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_1.relic_cube_state
  L10_2 = L10_2.none
  L10_2 = L3_2 == L10_2
  L9_2.enabled = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "start_craft_btn"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_1.relic_cube_state
  L10_2 = L10_2.none
  L10_2 = L3_2 == L10_2
  L9_2.visible = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "force_craft_btn"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_1.relic_cube_state
  L10_2 = L10_2.craft
  L10_2 = L3_2 == L10_2
  L9_2.visible = L10_2
  L8_2.visible = false
  L9_2 = L9_1.relic_cube_state
  L9_2 = L9_2.complete
  L9_2 = L3_2 == L9_2
  L7_2.visible = L9_2
  L9_2 = L9_1.relic_cube_state
  L9_2 = L9_2.complete
  L9_2 = L3_2 == L9_2
  L6_2.visible = L9_2
  L9_2 = L9_1.relic_cube_state
  L9_2 = L9_2.none
  if L3_2 == L9_2 then
    L9_2 = L4_1.fill_slot_layout
    L10_2 = A0_2.root
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "craft_relic"
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2)
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "craft_action_descr"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = TRSTR
    L10_2 = L10_2["relic.add_craft_items_text"]
    L9_2.caption = L10_2
    L9_2 = A0_2.skeleton
    L9_2 = L9_2.controller
    L10_2 = L9_2
    L9_2 = L9_2.StartAnimation
    L11_2 = "Idle"
    L12_2 = 0
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = A0_2
    L9_2 = A0_2.update_buy_button
    L9_2(L10_2)
  else
    L9_2 = L9_1.relic_cube_state
    L9_2 = L9_2.craft
    if L3_2 == L9_2 then
      L9_2 = L4_1.fill_slot_layout
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = "craft_relic"
      L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2)
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "craft_action_descr"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = TRSTR
      L10_2 = L10_2["relic.craft_active"]
      L9_2.caption = L10_2
      L9_2 = A0_2.skeleton
      L9_2 = L9_2.controller
      L10_2 = L9_2
      L9_2 = L9_2.StartAnimation
      L11_2 = "Process"
      L12_2 = 0
      L9_2(L10_2, L11_2, L12_2)
    else
      L9_2 = L9_1.relic_cube_state
      L9_2 = L9_2.complete
      if L3_2 == L9_2 then
        L9_2 = L1_2.model
        L9_2 = L9_2.relic_cube
        L10_2 = L9_2
        L9_2 = L9_2.dump
        L11_2 = L5_2.level
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = log
        L10_2 = L10_2.info
        L11_2 = "[reli\209\129]"
        L12_2 = L0_1.tostringf
        L13_2 = L9_2
        L12_2, L13_2, L14_2, L15_2 = L12_2(L13_2)
        L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L10_2 = L4_1.fill_layout
        L11_2 = A0_2.root
        L12_2 = L11_2
        L11_2 = L11_2.findWidget
        L13_2 = "craft_relic"
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
        L10_2 = A0_2.root
        L11_2 = L10_2
        L10_2 = L10_2.findWidget
        L12_2 = "relic_name"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L8_1.get_relic_name
        L12_2 = L9_2.id
        L11_2 = L11_2(L12_2)
        L10_2.caption = L11_2
        L10_2 = A0_2.root
        L11_2 = L10_2
        L10_2 = L10_2.findWidget
        L12_2 = "relic_usage"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L8_1.get_relic_usage
        L12_2 = L9_2.tag
        L11_2 = L11_2(L12_2)
        L10_2.caption = L11_2
        L10_2 = A0_2.root
        L11_2 = L10_2
        L10_2 = L10_2.findWidget
        L12_2 = "relic_descr"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L8_1.get_relic_descr
        L12_2 = L9_2.id
        L11_2 = L11_2(L12_2)
        L10_2.caption = L11_2
        L10_2 = A0_2.skeleton
        L10_2 = L10_2.controller
        L11_2 = L10_2
        L10_2 = L10_2.StartAnimation
        L12_2 = "Idle"
        L13_2 = 0
        L10_2(L11_2, L12_2, L13_2)
        L11_2 = A0_2
        L10_2 = A0_2.resize_middle_panel
        L12_2 = L6_2
        L13_2 = 287
        L10_2(L11_2, L12_2, L13_2)
        L10_2 = {}
        L11_2 = 100
        L12_2 = L7_2.size
        L12_2 = L12_2.height
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L7_2.size = L10_2
        L10_2 = {}
        L11_2 = 348
        L12_2 = L7_2.position
        L12_2 = L12_2.top
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L7_2.position = L10_2
        L10_2 = L1_2.video_ad
        L11_2 = L10_2
        L10_2 = L10_2.is_available
        L12_2 = L19_1
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L1_2.model
        L11_2 = L11_2.relic_cube
        L12_2 = L11_2
        L11_2 = L11_2.change_avail
        L13_2 = L5_2.level
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 and L10_2 then
          L13_2 = A0_2
          L12_2 = A0_2.resize_middle_panel
          L14_2 = L6_2
          L15_2 = 218
          L12_2(L13_2, L14_2, L15_2)
          L12_2 = {}
          L13_2 = 70
          L14_2 = L7_2.size
          L14_2 = L14_2.height
          L12_2[1] = L13_2
          L12_2[2] = L14_2
          L7_2.size = L12_2
          L12_2 = {}
          L13_2 = 378
          L14_2 = L7_2.position
          L14_2 = L14_2.top
          L12_2[1] = L13_2
          L12_2[2] = L14_2
          L7_2.position = L12_2
          L8_2.visible = true
          L12_2 = TRSTR
          L12_2 = L12_2.icon_camera
          L13_2 = TRSTR
          L13_2 = L13_2["relic.replace"]
          L12_2 = L12_2 .. L13_2
          L8_2.caption = L12_2
        end
      end
    end
  end
  A0_2.state = L3_2
  L10_2 = A0_2
  L9_2 = A0_2.update_progress
  L9_2(L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.setup_level
  L9_2(L10_2)
  L9_2 = A0_2.window
  if L9_2 then
    L9_2 = A0_2.window
    L10_2 = L9_2
    L9_2 = L9_2.update_dots
    L9_2(L10_2)
  end
  ::lbl_269::
end

L18_1.update_state = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L4_2 = A2_2
  L5_2 = A1_2.size
  L5_2 = L5_2.height
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  A1_2.size = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.getChildCount
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L5_2 = L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.getChildAt
    L10_2 = L7_2 - 1
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = {}
    L10_2 = A2_2 - 4
    L11_2 = L8_2.size
    L11_2 = L11_2.height
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.size = L9_2
  end
end

L18_1.resize_middle_panel = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.def
  L1_2 = L1_2.cost
  L2_2 = TRSTR
  L2_2 = L2_2["relic.do_craft"]
  L3_2 = "  "
  L2_2 = L2_2 .. L3_2
  L3_2 = L8_1.configure_purchase_button
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "start_craft_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_2
  L6_2 = L9_1.currency
  L6_2 = L6_2.relic_coins
  L7_2 = L2_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
end

L18_1.update_buy_button = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.def
  L2_2 = L1_2.level
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "cube_level_caption"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["relic.cube_level"]
  L5_2.level = L2_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "level_params_descr"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L0_1.format
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["relic.craft_params_descr"]
  L7_2 = L1_1.timediff_tostring
  L8_2 = L1_2.time
  L7_2 = L7_2(L8_2)
  L5_2.time = L7_2
  L7_2 = L20_1
  L8_2 = L1_2.min_quality
  L9_2 = L1_2.max_quality
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.quality = L7_2
  L5_2[1] = L6_2
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = ipairs
  L4_2 = L10_1.relic_cube_levels
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.levels_list
    L9_2 = L7_2.level
    L8_2 = L8_2[L9_2]
    L9_2 = L7_2.level
    if L2_2 >= L9_2 then
      L9_2 = L8_1.quality_to_color
      L10_2 = L7_2.max_quality
      L9_2 = L9_2(L10_2)
      L8_2.frame_color = L9_2
      L8_2.item_color = "#ffffff"
      L10_2 = L8_2
      L9_2 = L8_2.findWidget
      L11_2 = "text"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.caption = ""
    else
      L10_2 = L8_2
      L9_2 = L8_2.findWidget
      L11_2 = "text"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["relic.cube_level_at"]
      L13_2 = L7_2.arena_level
      L11_2.level = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L9_2.caption = L10_2
      L10_2 = L8_2
      L9_2 = L8_2.eventMouseButtonClick
      
      function L11_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = A0_2.item_popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = L8_2
        L3_3 = L0_1.format
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3["relic.craft_arena_level"]
        L6_3 = L7_2.arena_level
        L4_3.level = L6_3
        L4_3[1] = L5_3
        L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
      end
      
      L9_2(L10_2, L11_2)
    end
  end
end

L18_1.setup_level = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  A0_2.state = nil
  L1_2 = A0_2._tap_helper
  if L1_2 then
    L1_2 = A0_2._tap_helper
    L2_2 = L1_2
    L1_2 = L1_2.reset
    L1_2(L2_2)
  end
end

L18_1.reset = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "page"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.container = L1_2
  L1_2 = A0_2.window
  L1_2 = L1_2.thread
  A0_2.thread = L1_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2, L4_2 = ...
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.resource_label
  if not L1_2 then
    L1_2 = L12_1
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "resource_panel"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.resource_label = L1_2
  end
  L1_2 = A0_2.items
  if L1_2 then
    L1_2 = next
    L2_2 = A0_2.items
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_36
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  ::lbl_36::
  L2_2 = A0_2
  L1_2 = A0_2.setup_cube
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L18_1.on_show = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "cube_anim"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L13_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/relic_craft_cube.nxa"
  L4_2.shared = true
  L4_2.scale = 0.35
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.skeleton = L3_2
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = 27
  L6_2 = 30
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L3_2.transform
  L5_2.Translate = L4_2
  L2_2.object = L1_2
  L6_2 = L1_2
  L5_2 = L1_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
end

L18_1.setup_cube = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L18_1.baseclass
  L1_2 = L1_2.on_hide
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.reset
  L1_2(L2_2)
  L1_2 = {}
  A0_2.items = L1_2
end

L18_1.on_hide = L21_1

function L21_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.reset
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_state
  L1_2(L2_2)
end

L18_1.on_show_modal = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L2_1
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
  A0_2.error_msg_popup = L1_2
  L1_2 = A0_2.root
  if L1_2 then
    L1_2 = A0_2.item_popup
    if not L1_2 then
      L1_2 = L2_1
      L2_2 = MyGUI
      L2_2 = L2_2.LayoutManager
      L2_2 = L2_2.getInstancePtr
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.loadLayout
      L4_2 = "ui/common/baloon_title.layout"
      L5_2 = ""
      L6_2 = A0_2.root
      L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
      L2_2 = L2_2[1]
      L1_2 = L1_2(L2_2)
      A0_2.item_popup = L1_2
    end
  end
  L1_2 = {}
  A0_2.levels_list = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "levels_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L10_1.relic_cube_levels
  L4_2 = L4_2.by_level_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = MyGUI
    L8_2 = L8_2.LayoutManager
    L8_2 = L8_2.getInstancePtr
    L8_2 = L8_2()
    L9_2 = L8_2
    L8_2 = L8_2.loadLayout
    L10_2 = "ui/relic/cube_level_cell.layout"
    L11_2 = ""
    L12_2 = L1_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = L8_2[1]
    L9_2 = L8_1.quality_to_color
    L10_2 = L7_2.max_quality
    L9_2 = L9_2(L10_2)
    L8_2.frame_color = L9_2
    L9_2 = L8_1.get_relic_icon
    L10_2 = "unknown_item"
    L9_2 = L9_2(L10_2)
    L8_2.image = L9_2
    L9_2 = {}
    L10_2 = L2_2
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L9_2 = L8_2.width
    L2_2 = L2_2 + L9_2
    L9_2 = A0_2.levels_list
    L10_2 = L7_2.level
    L9_2[L10_2] = L8_2
  end
end

L18_1.create_ui_elements = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.relic_cube
  L3_2 = L2_2
  L2_2 = L2_2.has_complete
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end

L18_1.get_need_notification = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.fill_items
  L2_2 = A0_2
  L1_2(L2_2)
end

L18_1.fill_items = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L16_1
  L3_2 = A1_2
  L4_2 = A0_2.items
  L5_2 = A0_2
  return L2_2(L3_2, L4_2, L5_2)
end

L18_1.create_tap_helper = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._tap_helper
  if L1_2 then
    L1_2 = A0_2._tap_helper
    L2_2 = L1_2
    L1_2 = L1_2.get_current_exp
    return L1_2(L2_2)
  end
  L1_2 = 0
  return L1_2
end

L18_1.get_current_exp = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.state
  if not L1_2 then
    return
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_current_exp
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.items_progress
  L3_2 = L2_2
  L2_2 = L2_2.get_max
  L2_2 = L2_2(L3_2)
  L3_2 = math
  L3_2 = L3_2.min
  L4_2 = L1_2
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.state
  L5_2 = L9_1.relic_cube_state
  L5_2 = L5_2.none
  if L4_2 == L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.edit_progress
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = A0_2.state
    L5_2 = L9_1.relic_cube_state
    L5_2 = L5_2.craft
    if L4_2 == L5_2 then
      L5_2 = A0_2
      L4_2 = A0_2.update_craft_progress
      L4_2(L5_2)
    end
  end
  if L2_2 <= L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "items_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["relic.cube_full"]
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "items_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["relic.cube_fill_items"]
    L4_2.caption = L5_2
  end
end

L18_1.update_progress = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "new_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.progressRange = A1_2
  L3_2.progressPosition = A2_2
  if A1_2 <= A2_2 then
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "progress_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["inventory.MAXIMUM"]
    L4_2.caption = L5_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "start_craft_btn"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.stateSelected = true
  else
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "progress_label"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L3_1.int_to_string
    L6_2 = A2_2
    L5_2 = L5_2(L6_2)
    L6_2 = "/"
    L7_2 = L3_1.int_to_string
    L8_2 = A1_2
    L7_2 = L7_2(L8_2)
    L5_2 = L5_2 .. L6_2 .. L7_2
    L4_2.caption = L5_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "start_craft_btn"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.stateSelected = false
  end
end

L18_1.edit_progress = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L7_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "new_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.next_at
  if L4_2 then
    L4_2 = A0_2.next_at
    L4_2 = L4_2 - L2_2
    if L4_2 < 0 then
      L4_2 = 0
    end
    L5_2 = A0_2.def
    L5_2 = L5_2.time
    L5_2 = L5_2 - L4_2
    if L5_2 < 0 then
      L5_2 = 0
    end
    L6_2 = A0_2.def
    L6_2 = L6_2.time
    L3_2.progressRange = L6_2
    L3_2.progressPosition = L4_2
    L7_2 = L3_2
    L6_2 = L3_2.findWidget
    L8_2 = "progress_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["relic.cube_time"]
    L10_2 = L1_1.timediff_tostring
    L11_2 = L4_2
    L10_2 = L10_2(L11_2)
    L8_2.time = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L6_2.caption = L7_2
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "force_craft_btn"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = 10 < L4_2
    L6_2.stateSelected = L7_2
    L6_2 = L1_2.model
    L6_2 = L6_2.relic_cube
    L7_2 = L6_2
    L6_2 = L6_2.get_force_price
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["relic.craft_speedup"]
    L8_2 = "  "
    L7_2 = L7_2 .. L8_2
    L8_2 = L8_1.configure_purchase_button
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "force_craft_btn"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L6_2
    L11_2 = L9_1.currency
    L11_2 = L11_2.gems
    L12_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L18_1.update_craft_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_to_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.start_fly_to_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.start_fly_item_from_progress
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.start_fly_item_from_progress = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.item_fly_data
  L3_2 = L2_2
  L2_2 = L2_2.show_added_points
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L18_1.show_added_points = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L18_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = nil
  L3_2 = A0_2.upgrade_data
  if L3_2 then
    L3_2 = A0_2.upgrade_data
    L4_2 = L3_2
    L3_2 = L3_2.update
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
    L3_2 = A0_2.upgrade_data
    L4_2 = L3_2
    L3_2 = L3_2.is_complete
    L3_2 = L3_2(L4_2)
    if L3_2 then
      A0_2.upgrade_data = nil
    end
  end
  L3_2 = A0_2._tap_helper
  L4_2 = L3_2
  L3_2 = L3_2.update
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2 = L3_2 or L2_2
  if not L3_2 then
  end
  L3_2 = A0_2.state
  if L3_2 then
    L3_2 = A0_2.state
    L4_2 = L9_1.relic_cube_state
    L4_2 = L4_2.craft
    if L3_2 == L4_2 then
      L3_2 = A0_2._time
      L3_2 = L3_2 + A1_2
      A0_2._time = L3_2
      L3_2 = A0_2._time
      if 1 < L3_2 then
        L3_2 = A0_2._time
        L3_2 = L3_2 - 1
        A0_2._time = L3_2
        L2_2 = true
      end
    end
  end
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.update_progress
    L3_2(L4_2)
  end
  L3_2 = A0_2.next_at
  if L3_2 then
    L3_2 = L7_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = A0_2.next_at
    if L3_2 > L4_2 then
      L4_2 = A0_2
      L3_2 = A0_2.update_state
      L3_2(L4_2)
    end
  end
end

L18_1.update = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    return
  end
  L2_2 = A0_2.state
  if not L2_2 then
    return
  end
  L2_2 = L7_1.instance
  L3_2 = A0_2.next_at
  if not L3_2 then
    return
  end
  L3_2 = A0_2.next_at
  L5_2 = L2_2
  L4_2 = L2_2.server_time
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  if L3_2 < 0 then
    return
  end
  L4_2 = L2_2.model
  L4_2 = L4_2.relic_cube
  L5_2 = L4_2
  L4_2 = L4_2.get_force_price
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_resource
  L7_2 = L9_1.currency
  L7_2 = L7_2.gems
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 > L5_2 then
    L6_2 = L5_1.need_more_gems
    L7_2 = {}
    L7_2.cost = L4_2
    L6_2(L7_2)
    return
  end
  L6_2 = L11_1.reset_cooldown
  L7_2 = {}
  L7_2.type = "force"
  L7_2.category = "relic_cube"
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = {}
    L8_2 = "craft_relic"
    L9_2 = "force"
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.spent
    L10_2 = {}
    L11_2 = L9_1.currency
    L11_2 = L11_2._tostring
    L12_2 = L6_2.currency
    L11_2 = L11_2[L12_2]
    L10_2.currency = L11_2
    L11_2 = L6_2.spent_currency
    L10_2.amount = L11_2
    L10_2.mechanics = L7_2
    L11_2 = L7_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.resources
    L12_2 = L9_1.currency
    L12_2 = L12_2._tostring
    L13_2 = L6_2.currency
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2[L12_2]
    L10_2.value = L11_2
    L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_state
    L8_2(L9_2)
  end
end

L18_1.on_force_craft_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.stateSelected
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_msg_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["relic.craft.need_materials"]
    L2_2(L3_2, L4_2, L5_2)
    return
  end
  L2_2 = A0_2.state
  if not L2_2 then
    return
  end
  L2_2 = L7_1.instance
  L3_2 = A0_2.def
  L3_2 = L3_2.cost
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_resource
  L6_2 = L9_1.currency
  L6_2 = L6_2.relic_coins
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 > L4_2 then
    L5_2 = L5_1.need_more_relic_coins
    L6_2 = {}
    L6_2.cost = L3_2
    L5_2(L6_2)
    return
  end
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A0_2.items
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.chosen_count
    if 0 < L11_2 then
      L11_2 = {}
      L12_2 = L10_2.id
      L11_2.id = L12_2
      L12_2 = L10_2.chosen_count
      L11_2.c = L12_2
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L6_2 = L11_1.start_relic_craft
  L7_2 = {}
  L7_2.items = L5_2
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.execute
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L7_2 = {}
    L8_2 = "craft_relic"
    L7_2[1] = L8_2
    L8_2 = L8_1.spent_items_stat
    L9_2 = L6_2.spent_items
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = application
    L8_2 = L8_2.stat
    L9_2 = L8_2
    L8_2 = L8_2.spent
    L10_2 = {}
    L11_2 = L9_1.currency
    L11_2 = L11_2._tostring
    L12_2 = L6_2.currency
    L11_2 = L11_2[L12_2]
    L10_2.currency = L11_2
    L11_2 = L6_2.spent_currency
    L10_2.amount = L11_2
    L10_2.mechanics = L7_2
    L11_2 = L7_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.user
    L11_2 = L11_2.resources
    L12_2 = L9_1.currency
    L12_2 = L12_2._tostring
    L13_2 = L6_2.currency
    L12_2 = L12_2[L13_2]
    L11_2 = L11_2[L12_2]
    L10_2.value = L11_2
    L8_2(L9_2, L10_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_state
    L8_2(L9_2)
  end
end

L18_1.on_start_craft_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.state
  if L2_2 then
    L2_2 = A0_2.def
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = L7_1.instance
  L3_2 = L11_1.get_relic_craft
  L4_2 = {}
  L5_2 = A0_2.def
  L5_2 = L5_2.level
  L4_2.level = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = {}
    L5_2 = "craft_relic"
    L4_2[1] = L5_2
    L5_2 = L8_1.stat_rewards
    L6_2 = L3_2.rewards
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "craft_relic"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2.parent
    L7_2 = L5_2.coord
    L8_2 = L6_1.drop_widget
    L9_2 = L5_2
    L10_2 = A0_2.window
    L8_2(L9_2, L10_2)
    L9_2 = L6_2
    L8_2 = L6_2.createWidgetS
    L10_2 = MyGUI
    L10_2 = L10_2.WidgetStyle
    L10_2 = L10_2.Overlapped
    L11_2 = "ItemWidget"
    L12_2 = "nx_relic_51"
    L13_2 = L7_2
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L16_2 = "craft_relic"
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L8_2 = A0_2.window
    L9_2 = L8_2
    L8_2 = L8_2.up_effect_scene
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.reset
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.fill_items
    L8_2(L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.update_state
    L8_2(L9_2)
  end
end

L18_1.on_take_craft_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.state
  if L2_2 then
    L2_2 = A0_2.def
    if L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = L7_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.relic_cube
  L4_2 = L3_2
  L3_2 = L3_2.change_avail
  L5_2 = A0_2.def
  L5_2 = L5_2.level
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = application
    L3_2 = L3_2.stat
    L4_2 = L3_2
    L3_2 = L3_2.send_event
    L5_2 = "option_click"
    L6_2 = {}
    L6_2.mechanics = "video_adv"
    L7_2 = L19_1
    L6_2.k1 = L7_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = L2_2.video_ad
    L4_2 = L3_2
    L3_2 = L3_2.show_ad
    L5_2 = L19_1
    L6_2 = {}
    L3_2(L4_2, L5_2, L6_2)
  end
end

L18_1.on_change_craft_btn_MouseButtonClick = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.video_ad_relic_craft_reward
  if not L2_2 then
    L2_2 = A1_2.world_change
    if not L2_2 then
      L2_2 = A1_2.video_ad_event
      if not L2_2 then
        goto lbl_16
      end
      L2_2 = A1_2.video_ad_event
      if L2_2 ~= "video_did_close" then
        goto lbl_16
      end
    end
  end
  A0_2._changed = true
  L3_2 = A0_2
  L2_2 = A0_2.update_state
  L2_2(L3_2)
  ::lbl_16::
end

L18_1.process_events = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L18_1.on_add_currency_MouseButtonClick = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.resource_label
  if L1_2 then
    L1_2 = A0_2.resource_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.resource_label = nil
  end
end

L18_1.on_close = L21_1
return L18_1
