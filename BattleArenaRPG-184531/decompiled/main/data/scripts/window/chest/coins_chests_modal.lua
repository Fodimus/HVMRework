local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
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
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.time"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.chest.shop_chest_opening_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.chest"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.chest.chests_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "window.chest.coins_chest_info_modal"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L15_1
L17_1 = L17_1(L18_1)
L17_1.name = "coins_chests"
L17_1.show_sound = "tap_arsenal"
L17_1.chest_info_modal = L16_1
L18_1 = {}
L18_1.gold = "money"
L18_1.arena_coins = "arena_coins"
L18_1.spaceport_coins = "spaceport_coins"
L18_1.tournament_coins = "tournament_coins"
L18_1.dungeon_coins = "dungeon_coins"
L18_1.skin_coins = "skin_coins_rnd3"

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L17_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.resource_name = A1_2
  A0_2.close_after_action = A2_2
end

L17_1._init = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = TRSTR
  L3_2 = "coins_chests."
  L4_2 = A0_2.resource_name
  L3_2 = L3_2 .. L4_2
  L2_2 = L2_2[L3_2]
  L1_2.caption = L2_2
end

L17_1.on_show = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.shop_chests
  L4_2 = A1_2.def
  L4_2 = L4_2.chest_type
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_max
  L4_2 = L4_2(L5_2)
  A1_2.max_today = L4_2
  L4_2 = A1_2.max_today
  L6_2 = L3_2
  L5_2 = L3_2.taken_today
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2 - L5_2
  A1_2.available_today = L4_2
end

L17_1.update_chest_info = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.chest_shops
  L1_2 = L1_2.by_type
  L2_2 = A0_2.resource_name
  L1_2 = L1_2[L2_2]
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = now
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.league = L2_2
  L2_2 = L3_1.pvp_arena_leagues
  L2_2 = L2_2.by_id
  L3_2 = A0_2.league
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = L2_2.chest_level
    A0_2.chest_level = L3_2
  end
  L3_2 = {}
  A0_2.chests = L3_2
  L3_2 = 105
  L4_2 = 1
  L5_2 = ipairs
  L6_2 = L1_2.chests
  L6_2 = L6_2.by_num_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.num
    L10_2.chest_num = L11_2
    L10_2.idx = L4_2
    L10_2.def = L9_2
    L11_2 = L9_2.chest_type_name
    L10_2.type = L11_2
    L11_2 = L9_2.level_price
    L12_2 = A0_2.chest_level
    L11_2 = L11_2[L12_2]
    L10_2.price = L11_2
    L11_2 = L4_1.currency
    L11_2 = L11_2.gems
    L10_2.currency = L11_2
    L10_2.window = A0_2
    L12_2 = A0_2
    L11_2 = A0_2.get_guaranteed_sum
    L13_2 = L9_2.chest_type
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.guaranteed = L11_2
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_3.window
      L2_3 = L1_3
      L1_3 = L1_3.update_chest_info
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    
    L10_2.update_info = L11_2
    L12_2 = L10_2
    L11_2 = L10_2.update_info
    L11_2(L12_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.chests
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L3_2 = L3_2 + 130
    L4_2 = L4_2 + 1
  end
end

L17_1.fill_data = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L3_1.get_level_rewards
  L3_2 = A1_2.rewards
  L4_2 = A0_2.chest_level
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L4_1.reward_type
    L11_2 = A0_2.resource_name
    L11_2 = L18_1[L11_2]
    L10_2 = L10_2[L11_2]
    if L9_2 == L10_2 then
      L3_2 = L8_2.amount
      break
    end
  end
  return L3_2
end

L17_1.get_guaranteed_sum = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0
  while true do
    L3_2 = L3_1.vip_levels
    L3_2 = L3_2.by_level
    L3_2 = L3_2[L2_2]
    if not L3_2 then
      break
    end
    L4_2 = L3_2.shop_chest_max_buy
    L4_2 = L4_2.by_chest_type
    L5_2 = A1_2.type
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.max_buy
      if L5_2 then
        goto lbl_17
      end
    end
    L5_2 = -1
    ::lbl_17::
    if L5_2 ~= -1 then
      L6_2 = A1_2.max_today
      if not (L5_2 > L6_2) then
        goto lbl_23
      end
    end
    do return L2_2 end
    ::lbl_23::
    L2_2 = L2_2 + 1
  end
end

L17_1.get_vip_level = L19_1

function L19_1(A0_2)
  local L1_2
  L1_2 = "ui/chests/coins_chest_cell.layout"
  return L1_2
end

L17_1.get_cell_layout = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L10_1.int_to_string
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = TRSTR
  L4_2 = "icon_"
  L5_2 = A0_2.resource_name
  L4_2 = L4_2 .. L5_2
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2 .. L3_2
  return L2_2
end

L17_1.get_garanted_text = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.update_chest_visual
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.chest_w
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "free_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = ""
  L2_2 = A1_2.chest_w
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "guaranteed"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_garanted_text
  L5_2 = A1_2.guaranteed
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.caption = L3_2
  L2_2 = nil
  L3_2 = A1_2.max_today
  if L3_2 == -1 then
    L2_2 = ""
  else
    L3_2 = A1_2.max_today
    if L3_2 == 0 then
      L3_2 = L0_1.format
      L4_2 = {}
      L5_2 = TRSTR
      L5_2 = L5_2["chest_info.need_vip"]
      L6_2 = L12_1.format_vip
      L8_2 = A0_2
      L7_2 = A0_2.get_vip_level
      L9_2 = A1_2
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L4_2.vip_level = L6_2
      L4_2[1] = L5_2
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    else
      L3_2 = L5_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.user
      L4_2 = L3_2
      L3_2 = L3_2.get_vip_level_settings
      L3_2 = L3_2(L4_2)
      L4_2 = L0_1.format
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["chest_info.available_today_format"]
      L7_2 = L12_1.format_vip
      L8_2 = L3_2.level
      L7_2 = L7_2(L8_2)
      L5_2.vip_level = L7_2
      L7_2 = A1_2.available_today
      L5_2.available = L7_2
      L5_2[1] = L6_2
      L4_2 = L4_2(L5_2)
      L2_2 = L4_2
    end
  end
  L3_2 = A1_2.chest_w
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "available_today"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
end

L17_1.update_chest_visual = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.available_today
  if L3_2 == 0 then
    L4_2 = A0_2
    L3_2 = A0_2.get_vip_level
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L11_1.need_vip_level
      L5_2 = {}
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["chest_info.NOT_ENOUGH_VIP_format"]
      L7_2.level = L3_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.text = L6_2
      
      function L6_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_content
        L0_3(L1_3)
      end
      
      L5_2.wait_callback = L6_2
      L4_2(L5_2)
    else
      L4_2 = L7_1.show
      L5_2 = {}
      L6_2 = TRSTR
      L6_2 = L6_2["vip.no_more_attempts"]
      L5_2.text = L6_2
      L4_2(L5_2)
    end
    return
  end
  L3_2 = L17_1.baseclass
  L3_2 = L3_2.get_chest
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.get_chest = L19_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.open_shop_chest
  L3_2 = {}
  L4_2 = A1_2.chest_num
  L3_2.chest_num = L4_2
  L4_2 = A0_2.resource_name
  L3_2.type = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.checkers_queue
  L4_2 = L3_2
  L3_2 = L3_2.lock
  L3_2(L4_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = L13_1.send_stat
    L5_2 = L2_2
    L6_2 = "shop_chest"
    L4_2(L5_2, L6_2)
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.AddThread
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.animate_open
      L2_3 = A1_2
      L3_3 = L2_2.rewards
      L4_3 = L3_2
      L0_3(L1_3, L2_3, L3_3, L4_3)
      L0_3 = L5_1.instance
      L0_3 = L0_3.checkers_queue
      L1_3 = L0_3
      L0_3 = L0_3.unlock
      L0_3(L1_3)
      L0_3 = A0_2.close_after_action
      if L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      else
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.update_content
        L0_3(L1_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  else
    L4_2 = L5_1.instance
    L4_2 = L4_2.checkers_queue
    L5_2 = L4_2
    L4_2 = L4_2.unlock
    L4_2(L5_2)
  end
end

L17_1.open_chest = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = {}
  L5_2 = A1_2.object
  L6_2 = L5_2
  L5_2 = L5_2.get_absolute_position
  L5_2 = L5_2(L6_2)
  L4_2.chest_pos = L5_2
  L5_2 = A1_2.object
  L6_2 = L5_2
  L5_2 = L5_2.get_scale
  L5_2 = L5_2(L6_2)
  L4_2.scale = L5_2
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L5_2 = L5_2.pvp_arena
  L6_2 = L5_2
  L5_2 = L5_2.get_current_league
  L7_2 = L5_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2.league = L5_2
  L5_2 = A1_2.price
  L4_2.price = L5_2
  L5_2 = A1_2.currency
  L4_2.currency = L5_2
  L5_2 = A1_2.chest_num
  L4_2.chest_num = L5_2
  L5_2 = A1_2.type
  L4_2.type = L5_2
  L5_2 = A0_2.resource_name
  L4_2.resource_name = L5_2
  L5_2 = A1_2.object
  L6_2 = L5_2
  L5_2 = L5_2.hide
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.show_opening_window
  L7_2 = L4_2
  L8_2 = {}
  L9_2 = A2_2
  L8_2[1] = L9_2
  L9_2 = A3_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A1_2.object
  L6_2 = L5_2
  L5_2 = L5_2.show
  L5_2(L6_2)
end

L17_1.animate_open = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L13_1
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.wait_close
  L5_2(L6_2)
end

L17_1.show_opening_window = L19_1
return L17_1
