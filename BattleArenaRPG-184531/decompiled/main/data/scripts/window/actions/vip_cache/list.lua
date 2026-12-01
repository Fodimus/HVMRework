local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.parent_visible = true
L8_1 = {}
L9_1 = "runes"
L10_1 = "ressources"
L11_1 = "heroes"
L12_1 = "pets"
L13_1 = "common_soul_stone"
L14_1 = "legend_titans"
L15_1 = "titans"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1
L8_1[4] = L12_1
L8_1[5] = L13_1
L8_1[6] = L14_1
L8_1[7] = L15_1
L9_1 = {}

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._rewards = A1_2
  A0_2.layout = "ui/actions/vip_cache/list.layout"
  A0_2._time = 0
  A0_2.action_name = "vip_cache"
end

L7_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L2_2 = A0_2.action_name
  L1_2 = L1_2[L2_2]
  return L1_2
end

L7_1.get_model = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_ui
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_content
  L2_2(L3_2)
end

L7_1.on_show = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2, L4_2, L5_2 = ...
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = L2_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = A0_2.action_name
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.action = L2_2
end

L7_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.actions.vip_cache.rewards_list_item"
  return L1_2(L2_2)
end

L7_1.get_rewards_list_class = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = ipairs
  L2_2 = L8_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.items
    L7_2 = {}
    L6_2[L5_2] = L7_2
  end
  L1_2 = A0_2._rewards
  L2_2 = {}
  L3_2 = L3_1.reward_type
  L3_2 = L3_2.rune
  L4_2 = L3_1.extra_reward_type
  L4_2 = L4_2.rune_rnd
  L5_2 = L3_1.reward_type
  L5_2 = L5_2.item
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = L9_1.merge_items
  L4_2 = L9_1
  L5_2 = L1_2
  L6_2 = L2_2
  
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.type
    L2_3 = L3_1.reward_type
    L2_3 = L2_3.item
    if L1_3 == L2_3 then
      L1_3 = L6_1.items
      L1_3 = L1_3.by_id
      L2_3 = A0_3.id
      L1_3 = L1_3[L2_3]
      L2_3 = not L1_3
      return L2_3
    end
  end
  
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_rewards_list_class
  L4_2 = L4_2(L5_2)
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.items
    L11_2 = L11_2.runes
    L12_2 = L4_2
    L13_2 = A0_2
    L14_2 = L9_2
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L12_2(L13_2, L14_2)
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L5_2 = {}
  L6_2 = L3_1.reward_type
  L6_2 = L6_2.gems
  L7_2 = L3_1.reward_type
  L7_2 = L7_2.energy
  L8_2 = L3_1.reward_type
  L8_2 = L8_2.skin_coins
  L9_2 = L3_1.reward_type
  L9_2 = L9_2.pet_fragments
  L10_2 = L3_1.reward_type
  L10_2 = L10_2.paragon_mana
  L11_2 = L3_1.reward_type
  L11_2 = L11_2.item
  L12_2 = L3_1.reward_type
  L12_2 = L12_2.essence
  L13_2 = L3_1.reward_type
  L13_2 = L13_2.elemental_stone_1
  L14_2 = L3_1.reward_type
  L14_2 = L14_2.elemental_stone_2
  L15_2 = L3_1.reward_type
  L15_2 = L15_2.elemental_stone_3
  L16_2 = L3_1.reward_type
  L16_2 = L16_2.elemental_stone_4
  L17_2 = L3_1.reward_type
  L17_2 = L17_2.elemental_stone_5
  L18_2 = L3_1.extra_reward_type
  L18_2 = L18_2.elemental_stone
  L19_2 = L3_1.extra_reward_type
  L19_2 = L19_2.titan_item
  L20_2 = L3_1.reward_type
  L20_2 = L20_2.titan_spark
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L5_2[7] = L12_2
  L5_2[8] = L13_2
  L5_2[9] = L14_2
  L5_2[10] = L15_2
  L5_2[11] = L16_2
  L5_2[12] = L17_2
  L5_2[13] = L18_2
  L5_2[14] = L19_2
  L5_2[15] = L20_2
  L6_2 = L9_1.merge_items
  L7_2 = L9_1
  L8_2 = L1_2
  L9_2 = L5_2
  
  function L10_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_3.type
    L2_3 = L3_1.reward_type
    L2_3 = L2_3.item
    if L1_3 == L2_3 then
      L1_3 = L6_1.items
      L1_3 = L1_3.by_id
      L2_3 = A0_3.id
      L1_3 = L1_3[L2_3]
      L2_3 = not L1_3
      return L2_3
    end
  end
  
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.ressources
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L6_2 = L9_1.fill_heroes
  L7_2 = L9_1
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.heroes
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L6_2 = L9_1.fill_pets
  L7_2 = L9_1
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.pets
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L6_2 = L9_1.fill_common_soul_stone
  L7_2 = L9_1
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.common_soul_stone
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L6_2 = L9_1.fill_legend_titans
  L7_2 = L9_1
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.legend_titans
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
  L6_2 = L9_1.fill_normal_titans
  L7_2 = L9_1
  L8_2 = L1_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2 = L6_2
  L6_2 = pairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = A0_2.items
    L12_2 = L12_2.titans
    L13_2 = L4_2
    L14_2 = A0_2
    L15_2 = L10_2
    L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  end
end

L7_1.fill_data = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "area"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.area = L1_2
  L1_2 = L0_1.class
  L2_2 = L5_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3._init
    L4_3 = A0_3
    L5_3 = A2_3
    L3_3(L4_3, L5_3)
    A0_3.key = A1_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L2_3 = A0_3.key
    L1_3 = L1_3[L2_3]
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
    L3_3 = A0_3.key
    L2_3 = L2_3[L3_3]
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L1_2.getItemData = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = L1_2.baseclass
    L3_3 = L3_3.onItemClick
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
    if A1_3 then
      L3_3 = A1_3.window
      if L3_3 then
        L3_3 = A1_3.info
        if L3_3 then
          L3_3 = A1_3.window
          L4_3 = L3_3
          L3_3 = L3_3.on_reward_click
          L5_3 = A1_3.info
          L3_3(L4_3, L5_3)
        end
      end
    end
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = A0_3.window
    L3_3 = L3_3.items
    L4_3 = A0_3.key
    L3_3 = L3_3[L4_3]
    if L3_3 then
      L3_3 = A0_3.window
      L3_3 = L3_3.items
      L4_3 = A0_3.key
      L3_3 = L3_3[L4_3]
      L4_3 = A2_3 + 1
      L3_3 = L3_3[L4_3]
    end
    L5_3 = L3_3
    L4_3 = L3_3.createWidget
    L6_3 = A1_3
    L7_3 = A2_3
    L8_3 = A0_3.key
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3)
    if not L4_3 then
      L5_3 = nil
      return L5_3
    end
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "cell_area"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L5_3
    L5_3 = L5_3.eventMouseButtonClick
    
    function L7_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = L3_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L5_3(L6_3, L7_3)
    return L4_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3
    L5_3 = A2_3
    L4_3 = A2_3.updateWidget
    L6_3 = A1_3
    L4_3(L5_3, L6_3)
  end
  
  L1_2.updateWidget = L2_2
  L2_2 = {}
  A0_2.containers = L2_2
  L2_2 = ipairs
  L3_2 = L8_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L10_2 = "_container"
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.findWidget
    L10_2 = "list"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_1.setup_scroll_list_as_static_container
    L10_2 = L8_2
    L9_2(L10_2)
    L9_2 = L1_2
    L10_2 = L6_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.delegate = L9_2
    L8_2.inheritsPick = true
    L9_2 = A0_2.containers
    L9_2[L6_2] = L7_2
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "title"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_2.width
    L11_2 = L9_2.textSize
    L11_2 = L11_2.width
    L12_2 = math
    L12_2 = L12_2.ceil
    L13_2 = L10_2 - L11_2
    L13_2 = L13_2 / 2
    L12_2 = L12_2(L13_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = L12_2
    L15_2 = L9_2.top
    L13_2 = L13_2(L14_2, L15_2)
    L9_2.position = L13_2
  end
end

L7_1.setup_ui = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = 2
  L2_2 = 6
  L3_2 = 86
  L4_2 = 20
  L5_2 = ipairs
  L6_2 = L8_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2.containers
    L10_2 = L10_2[L9_2]
    L11_2 = A0_2.items
    L11_2 = L11_2[L9_2]
    L11_2 = #L11_2
    if 0 < L11_2 then
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "list"
      L11_2 = L11_2(L12_2, L13_2)
      L10_2.visible = true
      L12_2 = math
      L12_2 = L12_2.floor
      L13_2 = A0_2.items
      L13_2 = L13_2[L9_2]
      L13_2 = #L13_2
      L13_2 = L13_2 + 4
      L13_2 = L13_2 / 5
      L12_2 = L12_2(L13_2)
      L12_2 = L12_2 * L3_2
      L12_2 = L12_2 + L2_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = L10_2.left
      L15_2 = L1_2
      L13_2 = L13_2(L14_2, L15_2)
      L10_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = A0_2.area
      L14_2 = L14_2.width
      L14_2 = L14_2 - 18
      L15_2 = L4_2 + L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L10_2.size = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 4
      L15_2 = L4_2
      L13_2 = L13_2(L14_2, L15_2)
      L11_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = L10_2.width
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L11_2.size = L13_2
      L13_2 = L11_2.size
      L11_2.canvasSize = L13_2
      L13_2 = L10_2.height
      L13_2 = L1_2 + L13_2
      L1_2 = L13_2 + L2_2
      L14_2 = L11_2
      L13_2 = L11_2.redrawAllItems
      L13_2(L14_2)
    else
      L10_2.visible = false
    end
  end
  L5_2 = A0_2.area
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = A0_2.area
  L7_2 = L7_2.canvasSize
  L7_2 = L7_2.width
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = 20
  L10_2 = L1_2 - L2_2
  L10_2 = L10_2 + 2
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L8_2(L9_2, L10_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2.canvasSize = L6_2
end

L7_1.update_content = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.def
  L3_2 = {}
  L4_2 = L2_2.id
  L3_2.reward_id = L4_2
  L4_2 = L2_2.amount
  L3_2.reward_amount = L4_2
  L4_2 = L2_2.type
  L3_2.reward_type = L4_2
  L4_2 = L2_2.tag
  L3_2.reward_tag = L4_2
  L4_2 = L2_2.n
  L3_2.n = L4_2
  L4_2 = A1_2.item_id
  if L4_2 then
    L4_2 = L3_1.reward_type
    L4_2 = L4_2.item
    L3_2.reward_type = L4_2
    L4_2 = A1_2.item_id
    L3_2.reward_id = L4_2
  end
  A0_2.accepted = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.close
  L4_2(L5_2)
end

L7_1.on_reward_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L7_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    L2_2 = L2_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.action
    L3_2 = L3_2.end_at
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = L3_2 - L2_2
    if L4_2 < 0 then
      L6_2 = A0_2
      L5_2 = A0_2.close
      L5_2(L6_2)
    end
  end
end

L7_1.update = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L0_1.is_element_in_table
    L11_2 = A2_2
    L12_2 = L9_2.type
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      if A3_2 then
        L10_2 = A3_2
        L11_2 = L9_2
        L10_2 = L10_2(L11_2)
        if L10_2 then
      end
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = {}
        L12_2.def = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L4_2
end

L9_1.merge_items = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.tag
      if L8_2 == "legend" then
        L8_2 = L2_1.instance
        L9_2 = L8_2
        L8_2 = L8_2.server_time
        L8_2 = L8_2(L9_2)
        L9_2 = L4_1.get_legend_list
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L10_2 = ipairs
        L11_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L6_1.units
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L2_2
          L18_2 = {}
          L18_2.def = L7_2
          L19_2 = L15_2.soul_stone_id
          L18_2.item_id = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  return L2_2
end

L9_1.fill_heroes = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.tag
      if L8_2 == "pet" then
        L8_2 = L2_1.instance
        L9_2 = L8_2
        L8_2 = L8_2.server_time
        L8_2 = L8_2(L9_2)
        L9_2 = L4_1.get_pets_list
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L10_2 = ipairs
        L11_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L6_1.units
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L2_2
          L18_2 = {}
          L18_2.def = L7_2
          L19_2 = L15_2.soul_stone_id
          L18_2.item_id = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  return L2_2
end

L9_1.fill_pets = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.tag
      if L8_2 == "common_soul_stone" then
        L8_2 = L6_1
        L9_2 = L8_2
        L8_2 = L8_2.get_items_by_category
        L10_2 = L3_1.item_category_types
        L10_2 = L10_2.common_soul_stone
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = ipairs
        L10_2 = L8_2
        L9_2, L10_2, L11_2 = L9_2(L10_2)
        for L12_2, L13_2 in L9_2, L10_2, L11_2 do
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L2_2
          L16_2 = {}
          L16_2.def = L7_2
          L17_2 = L13_2.id
          L16_2.item_id = L17_2
          L14_2(L15_2, L16_2)
        end
      end
    end
  end
  return L2_2
end

L9_1.fill_common_soul_stone = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.tag
      if L8_2 == "legend_titan_soul_stone" then
        L8_2 = L2_1.instance
        L9_2 = L8_2
        L8_2 = L8_2.server_time
        L8_2 = L8_2(L9_2)
        L9_2 = L4_1.get_legend_titans_list
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L10_2 = ipairs
        L11_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L6_1.units
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L2_2
          L18_2 = {}
          L18_2.def = L7_2
          L19_2 = L15_2.soul_stone_id
          L18_2.item_id = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  return L2_2
end

L9_1.fill_legend_titans = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    L9_2 = L3_1.reward_type
    L9_2 = L9_2.item
    if L8_2 == L9_2 then
      L8_2 = L7_2.tag
      if L8_2 == "titan_soul_stone" then
        L8_2 = L2_1.instance
        L9_2 = L8_2
        L8_2 = L8_2.server_time
        L8_2 = L8_2(L9_2)
        L9_2 = L4_1.get_titans_list
        L10_2 = L8_2
        L9_2 = L9_2(L10_2)
        L10_2 = ipairs
        L11_2 = L9_2
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          L15_2 = L6_1.units
          L15_2 = L15_2.by_id
          L15_2 = L15_2[L14_2]
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L2_2
          L18_2 = {}
          L18_2.def = L7_2
          L19_2 = L15_2.soul_stone_id
          L18_2.item_id = L19_2
          L16_2(L17_2, L18_2)
        end
      end
    end
  end
  return L2_2
end

L9_1.fill_normal_titans = L10_1
return L7_1
