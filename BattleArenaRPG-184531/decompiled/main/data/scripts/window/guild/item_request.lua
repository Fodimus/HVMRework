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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.item_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.hero_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.utils"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "item_request"

function L12_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/guild/item_request_window.layout"
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.guild
  L3_2 = L6_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute
  L5_2 = L5_1.ask_item
  L6_2 = {}
  L7_2 = A1_2.id
  L6_2.item_id = L7_2
  L7_2 = L2_2.id
  L6_2.guild_id = L7_2
  L6_2.send_notification = true
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  if L3_2 then
    L3_2 = L6_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.force_commit
    L3_2(L4_2)
  end
  L3_2 = application
  L3_2 = L3_2.stat
  L4_2 = L3_2
  L3_2 = L3_2.send_event
  L5_2 = "alliance"
  L6_2 = {}
  L6_2.k1 = "ask_hero_quantum"
  L7_2 = L3_1.guild_member_role
  L7_2 = L7_2._tostring
  L8_2 = L2_2.info
  L8_2 = L8_2.role
  L7_2 = L7_2[L8_2]
  L6_2.k3 = L7_2
  L7_2 = L2_2.self_guild_info
  L7_2 = L7_2.name
  L6_2.type = L7_2
  L7_2 = tostring
  L8_2 = A1_2.id
  L7_2 = L7_2(L8_2)
  L6_2.item = L7_2
  L7_2 = L2_2.self_guild_info
  L7_2 = L7_2.min_fame
  L6_2.value = L7_2
  L7_2 = L2_2.self_guild_info
  L7_2 = L7_2.members_count
  L6_2.count = L7_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
end

L11_1.do_request = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.configure_items_list
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.configure_help_line
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.pvp_arena
  L2_2 = L1_2
  L1_2 = L1_2.get_current_league
  L3_2 = now
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = nil
  L3_2 = L2_1.item_requests
  L3_2 = L3_2.by_league
  L3_2 = L3_2[L1_2]
  if L3_2 then
    L4_2 = L3_2.categories
    L4_2 = L4_2.by_category
    L5_2 = L3_1.item_category_types
    L5_2 = L5_2.soul_stone
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L5_2 = L4_2.qualities
      L2_2 = L5_2[1]
      L5_2 = A0_2.root
      L6_2 = L5_2
      L5_2 = L5_2.findWidget
      L7_2 = "info_label"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = L0_1.format
      L7_2 = {}
      L8_2 = TRSTR
      L8_2 = L8_2["item_request.info_format"]
      L7_2.arena_level = L1_2
      L9_2 = L2_2.request
      L7_2.request_amount = L9_2
      L7_2[1] = L8_2
      L6_2 = L6_2(L7_2)
      L5_2.caption = L6_2
    end
  end
end

L11_1.configure_help_line = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L6_1.instance
  L2_2 = L1_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_requestable_items
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.item_requests
  L4_2 = L1_2.model
  L4_2 = L4_2.inventory
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = pairs
  L7_2 = L1_2.model
  L7_2 = L7_2.heroes
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_unlocked
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = L2_1.evolve_levels
      L11_2 = L11_2.by_id
      L12_2 = L10_2.stars
      L12_2 = L12_2 + 1
      L11_2 = L11_2[L12_2]
      if L11_2 then
        L13_2 = L10_2
        L12_2 = L10_2.get_stone_item_def
        L12_2 = L12_2(L13_2)
        L12_2 = L12_2.id
        L14_2 = L3_2
        L13_2 = L3_2.get_request_count
        L15_2 = L12_2
        L16_2 = L5_2
        L13_2 = L13_2(L14_2, L15_2, L16_2)
        if 0 < L13_2 then
          L14_2 = {}
          L14_2.id = L12_2
          L16_2 = L10_2
          L15_2 = L10_2.get_stones_for_evolve
          L15_2 = L15_2(L16_2)
          L14_2.need_stones = L15_2
          L16_2 = L4_2
          L15_2 = L4_2.get_items_count
          L17_2 = L12_2
          L15_2 = L15_2(L16_2, L17_2)
          L14_2.amount = L15_2
          L14_2.model = L10_2
          L15_2 = L6_1.instance
          L15_2 = L15_2.available
          L16_2 = L15_2
          L15_2 = L15_2.get_hero_gs
          L17_2 = L10_2.id
          L15_2 = L15_2(L16_2, L17_2)
          L14_2.gs = L15_2
          L15_2 = table
          L15_2 = L15_2.insert
          L16_2 = A0_2.items
          L17_2 = L14_2
          L15_2(L16_2, L17_2)
        end
      end
    end
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = A0_2.items
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.model
    L2_3 = L2_3.level
    L3_3 = A1_3.model
    L3_3 = L3_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
end

L11_1.update_items = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "items_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/guild/ask_item_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    L4_3 = A1_3
    L3_3 = A1_3.findWidget
    L5_3 = "cell"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L3_3
    L3_3 = L3_3.eventMouseButtonClick
    
    function L5_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4
      L0_4 = L1_2
      L1_4 = L0_4
      L0_4 = L0_4.getIndexByWidget
      L2_4 = A1_3
      L0_4 = L0_4(L1_4, L2_4)
      L1_4 = MyGUI
      L1_4 = L1_4.ITEM_NONE
      if L0_4 ~= L1_4 then
        L1_4 = A0_3
        L2_4 = L1_4
        L1_4 = L1_4.getItemData
        L3_4 = L0_4
        L1_4 = L1_4(L2_4, L3_4)
        L2_4 = A0_3.window
        L3_4 = L2_4
        L2_4 = L2_4.do_request
        L4_4 = L1_4
        L2_4(L3_4, L4_4)
      end
    end
    
    L3_3(L4_3, L5_3)
    return L2_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.model
    L4_3 = L4_3.id
    L5_3 = L9_1.fill_layout
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_container"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.model
    L5_3(L6_3, L7_3)
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_name"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L7_1.get_hero_name
    L7_3 = L4_3
    L6_3 = L6_3(L7_3)
    L5_3.caption = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "progress_bar"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.need_stones
    L5_3.progressRange = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "progress_bar"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = math
    L6_3 = L6_3.min
    L7_3 = A2_3.amount
    L8_3 = A2_3.need_stones
    L6_3 = L6_3(L7_3, L8_3)
    L5_3.progressPosition = L6_3
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "progress_bar_label"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L4_1.int_to_string
    L7_3 = A2_3.amount
    L6_3 = L6_3(L7_3)
    L7_3 = "/"
    L8_3 = L4_1.int_to_string
    L9_3 = A2_3.need_stones
    L8_3 = L8_3(L9_3)
    L6_3 = L6_3 .. L7_3 .. L8_3
    L5_3.caption = L6_3
  end
  
  L2_2.updateWidget = L3_2
  L1_2.delegate = L2_2
end

L11_1.configure_items_list = L12_1
return L11_1
