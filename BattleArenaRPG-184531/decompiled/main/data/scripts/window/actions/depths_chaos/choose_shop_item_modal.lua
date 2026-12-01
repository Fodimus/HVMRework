local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.actions.depths_chaos.choose_room_reward_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.actions.depths_chaos.choose_buffs_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.actions.depths_chaos.choose_mercenary_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_drop_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "client.utils"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.notification_popup"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.name = "depths_chaos.shop_wnd"

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = L13_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  A0_2._battle_buff_type = "shop"
  A0_2.layout = "ui/actions/depths_chaos/choose_shop_item.layout"
  L5_2 = {}
  A0_2.heroes_scenes = L5_2
end

L13_1._init = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "depths_chaos_coins_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.coins_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.check_coins_label
  L1_2(L2_2)
end

L13_1.on_show = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.coins_label
  if L1_2 then
    L1_2 = A0_2.coins_label
    L1_2 = L1_2._resource
    if not L1_2 then
      L1_2 = {}
    end
    L1_2 = L1_2._lockers
    L2_2 = pairs
    L3_2 = L1_2 or L3_2
    if not L1_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = L5_2
      L7_2 = L5_2.free
      L7_2(L8_2)
    end
  end
end

L13_1.check_coins_label = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
  L1_2 = A0_2.battle_buffs_info
  if L1_2 then
    L1_2 = A0_2.battle_buffs_info
    L1_2 = L1_2[1]
    if L1_2 then
      goto lbl_13
    end
  end
  A0_2._skip_content = true
  do return end
  ::lbl_13::
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_cell_ui
  L1_2(L2_2)
end

L13_1.setup_window = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_battle_shop
  L2_2 = L1_2
  L1_2 = L1_2.get_items
  return L1_2(L2_2)
end

L13_1.fill_battle_buffs = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L13_1.on_show_modal = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2 = L1_2(L2_2)
  A0_2.battle_buffs_info = L1_2
  L1_2 = A0_2.battle_buffs_info
  if L1_2 then
    L1_2 = A0_2.battle_buffs_info
    L1_2 = L1_2[1]
    if L1_2 then
      goto lbl_13
    end
  end
  A0_2._skip_content = true
  do return end
  ::lbl_13::
  L1_2 = ipairs
  L2_2 = A0_2.battle_buffs_info
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buff_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.fill_cell
      L9_2 = L6_2
      L10_2 = L5_2
      L11_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L13_1.setup_cell_ui = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "cell"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = L6_1.depths_chaos_battle_shop
  L5_2 = L5_2.by_slot_id
  L5_2 = L5_2[A3_2]
  L6_2 = L5_2.type
  L7_2 = L3_1.instance
  L8_2 = L7_2.model
  L8_2 = L8_2.depths_chaos_battle_shop
  L9_2 = A0_2._point_data
  L9_2 = L9_2.quality
  L11_2 = L8_2
  L10_2 = L8_2.get_price
  L12_2 = A3_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L7_2.model
  L11_2 = L11_2.user
  L11_2 = L11_2.resources
  L11_2 = L11_2.depths_chaos_coins
  if L10_2 <= L11_2 then
    L12_2 = ""
    if L12_2 then
      goto lbl_31
    end
  end
  L12_2 = L11_1.colors
  L12_2 = L12_2.insufficient
  ::lbl_31::
  L14_2 = A1_2
  L13_2 = A1_2.findWidget
  L15_2 = "name"
  L13_2 = L13_2(L14_2, L15_2)
  if L6_2 == "buff" then
    L14_2 = A0_2._point
    L15_2 = L14_2
    L14_2 = L14_2.get_room_buff_quality
    L16_2 = A0_2._room_id
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L8_1.fill_buff_layout
    L16_2 = A1_2
    L17_2 = A2_2
    L18_2 = L9_2
    L19_2 = L14_2
    L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L13_2.caption
    L16_2 = TRSTR
    L16_2 = L16_2["depths_chaos.one_buff.caption"]
    L17_2 = "\n"
    L18_2 = L15_2
    L16_2 = L16_2 .. L17_2 .. L18_2
    L13_2.caption = L16_2
  elseif L6_2 == "mercenaries" then
    L14_2 = L13_1.fill_quality_glow
    L15_2 = L9_2
    L16_2 = A1_2
    L14_2(L15_2, L16_2)
    L14_2 = L9_1.load_hero
    L15_2 = A0_2
    L16_2 = A2_2
    L17_2 = A1_2
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L9_1.check_used_unit
    L15_2 = A0_2
    L16_2 = A2_2
    L17_2 = A1_2
    L14_2(L15_2, L16_2, L17_2)
    L14_2 = L11_1.get_hero_name
    L15_2 = A2_2
    L14_2 = L14_2(L15_2)
    L15_2 = TRSTR
    L15_2 = L15_2["depths_chaos.one_mercenary.caption"]
    L16_2 = "\n"
    L17_2 = L14_2
    L15_2 = L15_2 .. L16_2 .. L17_2
    L13_2.caption = L15_2
    L15_2 = L8_2[A3_2]
    L16_2 = L15_2
    L15_2 = L15_2.available
    L15_2 = L15_2(L16_2)
    if not L15_2 then
      L4_2.visible = false
    end
  elseif L6_2 == "levels" then
    L14_2 = L13_1.fill_level_layout
    L15_2 = A1_2
    L16_2 = L9_2
    L14_2(L15_2, L16_2)
  end
  L15_2 = A1_2
  L14_2 = A1_2.findWidget
  L16_2 = "choose"
  L14_2 = L14_2(L15_2, L16_2)
  L16_2 = L14_2
  L15_2 = L14_2.findWidget
  L17_2 = "choose_lb"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L12_2
  L17_2 = L10_2
  L16_2 = L16_2 .. L17_2
  L15_2.caption = L16_2
  L16_2 = L4_1.center_widgets_in_container_h
  L17_2 = L14_2
  L18_2 = {}
  L19_2 = L15_2
  L21_2 = L14_2
  L20_2 = L14_2.findWidget
  L22_2 = "coins_icon"
  L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L18_2[3] = L21_2
  L18_2[4] = L22_2
  L19_2 = 2
  L20_2 = nil
  L16_2(L17_2, L18_2, L19_2, L20_2)
  L17_2 = A1_2
  L16_2 = A1_2.findWidget
  L18_2 = "purchased_lb"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L8_2[A3_2]
  L18_2 = L17_2
  L17_2 = L17_2.get_buy_count
  L17_2 = L17_2(L18_2)
  L18_2 = L6_1.depths_chaos_battle_shop
  L18_2 = L18_2.by_slot_id
  L18_2 = L18_2[A3_2]
  L18_2 = L18_2.max_buy_time
  L19_2 = L17_2
  L20_2 = "/"
  L21_2 = L18_2
  L19_2 = L19_2 .. L20_2 .. L21_2
  L16_2.caption = L19_2
  if L17_2 >= L18_2 then
    L14_2.stateSelected = false
  end
end

L13_1.fill_cell = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L4_1.setup_button_click
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "choose"
  L5_2 = L5_2(L6_2, L7_2)
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_choose_buff
    L2_3 = A1_2
    L3_3 = A3_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
end

L13_1.fill_buff = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.fill_layout
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = {}
  L5_2.is_mercenary = true
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.setUserString
  L4_2 = "drop_to"
  L5_2 = "depths_chaos_items"
  L2_2(L3_2, L4_2, L5_2)
end

L13_1.fill_buff_layout = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "cell"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = L13_1.fill_quality_glow
  L4_2 = A1_2
  L5_2 = A0_2
  L3_2(L4_2, L5_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/depths_chaos/general/level_up.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.setUserString
  L5_2 = "drop_to"
  L6_2 = "inventory"
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "name"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "description"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L6_1.depths_chaos_battle_shop_levels
  L5_2 = L5_2.by_quality
  L5_2 = L5_2[A1_2]
  L6_2 = TRSTR
  L6_2 = L6_2["depths_chaos.add_levels.name"]
  L3_2.caption = L6_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["depths_chaos.add_levels.descr"]
  L9_2 = L5_2.plus_level
  L7_2.levels = L9_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L4_2.caption = L6_2
end

L13_1.fill_level_layout = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.depths_chaos_buy_shop_item
  L3_2 = {}
  L4_2 = A0_2._point_id
  L3_2.point_id = L4_2
  L4_2 = A0_2.room_data
  L4_2 = L4_2.room_id
  L3_2.room_id = L4_2
  L3_2.slot_id = A1_2
  return L2_2(L3_2)
end

L13_1.create_shop_cmd = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.command_in_progress
  if L3_2 then
    return
  end
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.depths_chaos_coins
  L5_2 = L3_2.model
  L5_2 = L5_2.depths_chaos_battle_shop
  L7_2 = L5_2
  L6_2 = L5_2.get_price
  L8_2 = A2_2
  L9_2 = A0_2._point_data
  L9_2 = L9_2.quality
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L5_2[A2_2]
  L8_2 = L7_2
  L7_2 = L7_2.available
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "choose"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = L7_2 or L10_2
    if not L7_2 then
      L10_2 = A1_2
    end
    L11_2 = TRSTR
    L11_2 = L11_2["depths_chaos.battle_shop.max_buy_count"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  if L4_2 < L6_2 then
    L8_2 = A1_2
    L7_2 = A1_2.findWidget
    L9_2 = "choose"
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = L7_2 or L10_2
    if not L7_2 then
      L10_2 = A1_2
    end
    L11_2 = TRSTR
    L11_2 = L11_2["depths_chaos.battle_shop.need_more_coins"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  A0_2.command_in_progress = true
  L8_2 = A0_2
  L7_2 = A0_2.create_shop_cmd
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L3_2
  L8_2 = L3_2.execute_drop
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.send_stat_mechanics
    L11_2 = L7_2
    L12_2 = A2_2
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = A0_2
    L9_2 = A0_2.drop_rewards
    L11_2 = A1_2
    L12_2 = L8_2
    L9_2(L10_2, L11_2, L12_2)
    A0_2.accepted = true
    A0_2.command_in_progress = nil
    L10_2 = A0_2
    L9_2 = A0_2.setup_cell_ui
    L9_2(L10_2)
  else
    A0_2.command_in_progress = nil
    L9_2 = L5_1.show
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2.ERROR
    L10_2.title = L11_2
    L11_2 = L3_2.guild
    L11_2 = L11_2.format_error_message
    L12_2 = nil
    L13_2 = "chat.red_envelope_failed"
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.text = L11_2
    L9_2(L10_2)
  end
end

L13_1.do_choose_buff = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.depths_chaos_map
end

L13_1.send_stat_mechanics = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L4_2 = A0_2
  L3_2 = A0_2.create_choose_cmd
  L5_2 = nil
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L13_1.on_do_win_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = require
  L3_2 = "window.actions.depths_chaos.inventory_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = "buffs"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L13_1.on_inventory_MouseButtonClick = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L12_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L13_1.show_popup = L14_1

function L14_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.coins_label
  if L1_2 then
    L1_2 = A0_2.coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L13_1.on_close = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "cell"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = true
    L4_2 = L4_1.drop_rewards_widget
    L5_2 = L3_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L13_1.baseclass
  L4_2 = L4_2.drop_rewards
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L13_1.drop_rewards = L14_1
return L13_1
