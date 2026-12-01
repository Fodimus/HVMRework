local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.attribs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.modal_base"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.titan_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.actions"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.icon"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.titans.enchantment.item_enchant_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.titans.info.content_craft"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.titans.info.content_direct"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "model.constants"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L6_1
L16_1 = L16_1(L17_1)
L16_1.parent_visible = true
L16_1.name = "titan_get_item"

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L16_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/titans/equip_item_window.layout"
  A0_2.root_data = A2_2
  L3_2 = {}
  L4_2 = {}
  L5_2 = A2_2.id
  L4_2.id = L5_2
  L4_2.required = 1
  L5_2 = A2_2.level
  L4_2.level = L5_2
  L5_2 = A2_2.star
  L4_2.star = L5_2
  L5_2 = A2_2.max_stars
  L4_2.max_stars = L5_2
  L3_2[1] = L4_2
  A0_2.top_list = L3_2
  A0_2.hero_data = A1_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2.position
  A0_2.base_window_position = L2_2
  L2_2 = L1_2.size
  A0_2.base_window_size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "recipe_window"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.detail_panel = L2_2
  L2_2 = A0_2.detail_panel
  L2_2.visible = false
  L2_2 = L10_1
  L3_2 = MyGUI
  L3_2 = L3_2.LayoutManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.loadLayout
  L5_2 = "ui/common/notification_popup.layout"
  L6_2 = ""
  L7_2 = A0_2.root
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L3_2[1]
  L2_2 = L2_2(L3_2)
  A0_2.err_msg_popup = L2_2
  L2_2 = L4_1.titans_items
  L2_2 = L2_2.by_id
  L3_2 = A0_2.root_data
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.fragment_id
  L3_2 = not L3_2
  L3_2 = not L3_2
  if L3_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "recipe"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2.RECIPE
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "recipe"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = TRSTR
    L5_2 = L5_2["inventory.get"]
    L4_2.caption = L5_2
  end
  L5_2 = A0_2
  L4_2 = A0_2.update_window
  L4_2(L5_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.check_equiped
  L1_2(L2_2)
  L1_2 = A0_2.top_list
  L2_2 = A0_2.top_list
  L2_2 = #L2_2
  L1_2 = L1_2[L2_2]
  L3_2 = A0_2
  L2_2 = A0_2.fill_item_info
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.detail_panel
  L2_2 = L2_2.visible
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.fill_item_detail
    L4_2 = L1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2.root_data
  L2_2 = L2_2.equiped
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "recipe"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.enabled = false
  end
end

L16_1.update_window = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.top_list
  L1_2 = #L1_2
  if 1 < L1_2 then
    L2_2 = A0_2.top_list
    L2_2 = L2_2[L1_2]
    L3_2 = L2_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.inventory
    L4_2 = L3_2
    L3_2 = L3_2.get_titans_items_count
    L5_2 = L2_2.id
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.has = L3_2
    L5_2 = A0_2
    L4_2 = A0_2.update_window
    L4_2(L5_2)
  else
    L3_2 = A0_2
    L2_2 = A0_2.update_window
    L2_2(L3_2)
  end
end

L16_1.on_item_get = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L16_1.on_window_back_pressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_back_pressed
  L1_2(L2_2)
end

L16_1.on_window_close_pressed = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.check_equip
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L3_1.use_titan_item
  L2_2 = {}
  L3_2 = A0_2.root_data
  L3_2 = L3_2.hero_id
  L2_2.hero_id = L3_2
  L3_2 = A0_2.root_data
  L3_2 = L3_2.idx
  L2_2.equipment_position_id = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L1_1.spent_titan_items_stat
    L3_2 = {}
    L4_2 = {}
    L5_2 = L1_2.item_id
    L4_2.id = L5_2
    L4_2.amount = 1
    L3_2[1] = L4_2
    L4_2 = {}
    L5_2 = "equip_titan"
    L6_2 = A0_2.root_data
    L6_2 = L6_2.hero_id
    L4_2.k1 = L6_2
    L4_2[1] = L5_2
    L2_2(L3_2, L4_2)
    A0_2._upgraded = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L16_1.equip_item = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_equip_available
  L3_2 = A0_2.root_data
  L3_2 = L3_2.id
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L4_2 = true
    return L4_2
  end
  L4_2 = L2_1.instance
  L4_2 = L4_2.tutorial
  L5_2 = L4_2
  L4_2 = L4_2.is_active
  L4_2 = L4_2(L5_2)
  L4_2 = not L4_2
  if L4_2 and L2_2 then
    L6_2 = A0_2
    L5_2 = A0_2.prepare_equip
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = true
      return L5_2
    end
  end
  L5_2 = false
  return L5_2
end

L16_1.check_equip = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root_data
  L1_2 = L1_2.id
  L2_2 = L4_1.titans_items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  L3_2 = L4_1.titans_items_evolve
  L3_2 = L3_2.by_id
  L4_2 = L2_2.min_star
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.quality
  L4_2 = L4_2.by_id
  L5_2 = L2_2.quality
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.price
  L6_2 = L4_2.need_fragments
  L5_2 = L5_2 * L6_2
  L6_2 = L2_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  if L5_2 > L6_2 then
    L7_2 = L9_1.need_more_gold
    L8_2 = {}
    L8_2.cost = L5_2
    L7_2(L8_2)
    L7_2 = false
    return L7_2
  end
  L7_2 = L3_1.titan_craft_item
  L8_2 = {}
  L9_2 = A0_2.root_data
  L9_2 = L9_2.id
  L8_2.item_id = L9_2
  L8_2.count = 1
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.execute
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2 = L7_2.craft_data
    L9_2 = L1_1.spent_titan_items_stat
    L10_2 = {}
    L11_2 = {}
    L12_2 = L8_2.fragment_id
    L11_2.id = L12_2
    L12_2 = L8_2.fragment_amount
    L11_2.amount = L12_2
    L10_2[1] = L11_2
    L11_2 = {}
    L12_2 = "craft"
    L13_2 = L8_2.id
    L11_2.k1 = L13_2
    L11_2[1] = L12_2
    L9_2(L10_2, L11_2)
    L9_2 = L1_1.stat_rewards
    L10_2 = {}
    L11_2 = {}
    L12_2 = L15_1.reward_type
    L12_2 = L12_2.titan_item
    L11_2.type = L12_2
    L12_2 = L8_2.amount
    L11_2.amount = L12_2
    L12_2 = L8_2.id
    L11_2.id = L12_2
    L10_2[1] = L11_2
    L11_2 = "craft"
    L9_2(L10_2, L11_2)
    L9_2 = application
    L9_2 = L9_2.stat
    L10_2 = L9_2
    L9_2 = L9_2.spent
    L11_2 = {}
    L11_2.currency = "gold"
    L12_2 = L8_2.price
    L11_2.amount = L12_2
    L12_2 = {}
    L13_2 = "craft"
    L14_2 = L8_2.id
    L12_2.k1 = L14_2
    L12_2[1] = L13_2
    L11_2.mechanics = L12_2
    L12_2 = L2_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.user
    L12_2 = L12_2.resources
    L12_2 = L12_2.gold
    L11_2.value = L12_2
    L9_2(L10_2, L11_2)
    L9_2 = true
    return L9_2
  end
end

L16_1.prepare_equip = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root_data
  L2_2 = L2_2.id
  L3_2 = L4_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.level
  L5_2 = A0_2.root_data
  L5_2 = L5_2.hero_level
  if not L5_2 or L4_2 > L5_2 then
    L6_2 = A0_2.err_msg_popup
    L7_2 = L6_2
    L6_2 = L6_2.show_on_widget
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["titan_item.equip_block"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A1_2.stateSelected
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.equip_item
    L6_2(L7_2)
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_equip_count
    L8_2 = L2_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2["titan_item.equip_block"]
    L8_2 = A0_2.root_data
    L8_2 = L8_2.equiped
    if L8_2 then
      L8_2 = TRSTR
      L7_2 = L8_2["titan_item.equip_yet"]
    elseif L6_2 < 1 then
      L8_2 = TRSTR
      L7_2 = L8_2["titan_item.have_not"]
    end
    L8_2 = A0_2.err_msg_popup
    L9_2 = L8_2
    L8_2 = L8_2.show_on_widget
    L10_2 = A1_2
    L11_2 = L7_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L16_1.on_equip_MouseButtonClick = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root_data
  L1_2 = L1_2.id
  if L1_2 then
    L1_2 = A0_2.hero_data
    if L1_2 then
      L1_2 = L4_1.titans_items
      L1_2 = L1_2.by_id
      L2_2 = A0_2.root_data
      L2_2 = L2_2.id
      L1_2 = L1_2[L2_2]
      L2_2 = A0_2.root_data
      L2_2 = L2_2.max_star
      L3_2 = A0_2.root_data
      L3_2 = L3_2.star
      L2_2 = L2_2 > L3_2
      if L2_2 then
        L3_2 = A0_2.thread
        L4_2 = L3_2
        L3_2 = L3_2.AddThread
        
        function L5_2()
          local L0_3, L1_3, L2_3
          L0_3 = L12_1
          L1_3 = A0_2.hero_data
          L2_3 = A0_2.root_data
          L2_3 = L2_3.idx
          L0_3 = L0_3(L1_3, L2_3)
          L2_3 = L0_3
          L1_3 = L0_3.show
          L1_3(L2_3)
          L2_3 = L0_3
          L1_3 = L0_3.wait_close
          L1_3(L2_3)
          L1_3 = L0_3._upgraded
          A0_2._upgraded = L1_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.close
          L1_3(L2_3)
        end
        
        L3_2(L4_2, L5_2)
      else
        L4_2 = A0_2
        L3_2 = A0_2.update_window
        L3_2(L4_2)
      end
    end
  end
end

L16_1.enchant_item = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.enchant_item
    L2_2(L3_2)
  else
    L2_2 = A0_2.err_msg_popup
    L3_2 = L2_2
    L2_2 = L2_2.show_on_widget
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["titan_item.stars_max"]
    L2_2(L3_2, L4_2, L5_2)
  end
end

L16_1.on_enchant_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.content
  if L2_2 then
    L2_2 = A0_2.content
    L3_2 = L2_2
    L2_2 = L2_2.is_same
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = A0_2.content
      L3_2 = L2_2
      L2_2 = L2_2.update_info
      L2_2(L3_2)
      return
    end
    L2_2 = A0_2.content
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = L4_1.titans_items
  L2_2 = L2_2.by_id
  L3_2 = A1_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.fragment_id
  L3_2 = not L3_2
  L3_2 = not L3_2
  if L3_2 then
    L4_2 = L13_1
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.content = L4_2
  else
    L4_2 = L14_1
    L5_2 = A0_2
    L6_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2)
    A0_2.content = L4_2
  end
  L4_2 = A0_2.content
  L5_2 = L4_2
  L4_2 = L4_2.build
  L6_2 = A0_2.detail_panel
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.content
  L5_2 = L4_2
  L4_2 = L4_2.update_info
  L4_2(L5_2)
end

L16_1.fill_item_detail = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.resize
  L3_2 = MyGUI
  L3_2 = L3_2.IntSize
  L4_2 = 464
  L5_2 = 304
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.detail_panel
  L1_2.visible = true
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "recipe"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = A0_2
  L1_2 = A0_2.fill_item_detail
  L3_2 = A0_2.top_list
  L4_2 = A0_2.top_list
  L4_2 = #L4_2
  L3_2 = L3_2[L4_2]
  L1_2(L2_2, L3_2)
end

L16_1.on_recipe_MouseButtonClick = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.inventory
  L3_2 = L2_2
  L2_2 = L2_2.get_titans_items_count
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L16_1.get_equip_count = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L11_1.animate_widget
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "item_count_animate"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L16_1.animate_items_count = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = A1_2.id
  L3_2 = L4_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L7_1.fill_item_slot
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "item_widget"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L6_2.id = L2_2
  L7_2 = A1_2.level
  L6_2.level = L7_2
  L7_2 = A1_2.star
  L6_2.star = L7_2
  L7_2 = A1_2.max_stars
  L6_2.max_stars = L7_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_equip_count
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L1_1.get_titan_item_name
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_count_animate"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_label"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L5_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_count"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "x"
  L9_2 = L8_1.int_to_string
  L10_2 = L4_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 .. L9_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "item_count_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L7_2.textSize
  L9_2 = L6_2.position
  L10_2 = L7_2.position
  L10_2 = L10_2.left
  L11_2 = L8_2.width
  L10_2 = L10_2 + L11_2
  L10_2 = L10_2 + 5
  L9_2.left = L10_2
  L6_2.position = L9_2
  L10_2 = {}
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 0
  L13_2 = A1_2.level
  L13_2 = L13_2 - 1
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = math
  L12_2 = L12_2.max
  L13_2 = 0
  L14_2 = A1_2.star
  L14_2 = L14_2 - 1
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = ipairs
  L14_2 = L5_1.attrib_names
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L3_2[L17_2]
    if not L18_2 then
      L18_2 = 0
    end
    L19_2 = "INC_"
    L20_2 = L17_2
    L19_2 = L19_2 .. L20_2
    L19_2 = L3_2[L19_2]
    if not L19_2 then
      L19_2 = 0
    end
    L19_2 = L19_2 * L11_2
    L20_2 = L17_2
    L21_2 = "_S"
    L20_2 = L20_2 .. L21_2
    L20_2 = L3_2[L20_2]
    if not L20_2 then
      L20_2 = 0
    end
    L20_2 = L20_2 * L12_2
    L19_2 = L19_2 + L20_2
    if L18_2 ~= 0 or L19_2 ~= 0 then
      L21_2 = table
      L21_2 = L21_2.insert
      L22_2 = L10_2
      L23_2 = {}
      L23_2.base = L18_2
      L23_2.add = L19_2
      L24_2 = TRSTR
      L25_2 = "ATTR_"
      L26_2 = L17_2
      L25_2 = L25_2 .. L26_2
      L24_2 = L24_2[L25_2]
      L23_2.name = L24_2
      L21_2(L22_2, L23_2)
    end
  end
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "improve_list"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = L13_2
  L14_2 = L13_2.destroyAllChilds
  L14_2(L15_2)
  L14_2 = ipairs
  L15_2 = L10_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L18_2.base
    L20_2 = L18_2.add
    L19_2 = L19_2 + L20_2
    L21_2 = L13_2
    L20_2 = L13_2.createWidget
    L22_2 = "TextBox"
    L23_2 = "nx_label_h4"
    L24_2 = MyGUI
    L24_2 = L24_2.IntCoord
    L25_2 = 10
    L26_2 = L17_2 - 1
    L26_2 = L26_2 * 14
    L26_2 = 1 + L26_2
    L27_2 = 190
    L28_2 = 14
    L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
    L25_2 = MyGUI
    L25_2 = L25_2.Align
    L25_2 = L25_2()
    L26_2 = "improvement_label_"
    L27_2 = L17_2
    L26_2 = L26_2 .. L27_2
    L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
    L21_2 = L18_2.name
    L22_2 = ": "
    L23_2 = L1_1.colors
    L23_2 = L23_2.attrib
    L24_2 = L8_1.int_to_string_plus
    L25_2 = L19_2
    L24_2 = L24_2(L25_2)
    L21_2 = L21_2 .. L22_2 .. L23_2 .. L24_2
    L20_2.caption = L21_2
    L22_2 = L20_2
    L21_2 = L20_2.setProperty
    L23_2 = "TextAlign"
    L24_2 = "VCenter Left"
    L21_2(L22_2, L23_2, L24_2)
  end
  L14_2 = #L10_2
  L14_2 = L14_2 * 14
  L15_2 = L13_2.canvasSize
  L16_2 = math
  L16_2 = L16_2.max
  L17_2 = L15_2.height
  L18_2 = L14_2
  L16_2 = L16_2(L17_2, L18_2)
  L15_2.height = L16_2
  L13_2.canvasSize = L15_2
  L16_2 = L3_2.level
  L17_2 = A0_2.root_data
  L17_2 = L17_2.hero_level
  L18_2 = A0_2.root
  L19_2 = L18_2
  L18_2 = L18_2.findWidget
  L20_2 = "needs_level"
  L18_2 = L18_2(L19_2, L20_2)
  L19_2 = TRSTR
  L19_2 = L19_2.NEEDS_HERO_LEVEL
  L20_2 = " "
  L21_2 = tostring
  L22_2 = L16_2
  L21_2 = L21_2(L22_2)
  L19_2 = L19_2 .. L20_2 .. L21_2
  L18_2.caption = L19_2
  if L17_2 then
    if L16_2 > L17_2 then
      L19_2 = L1_1.colors
      L19_2 = L19_2.insufficient_dark
      L18_2.textColour = L19_2
    else
      L18_2.textColour = "#29ff4f"
    end
  else
    L18_2.textColour = "#ffffff"
  end
  L20_2 = A0_2
  L19_2 = A0_2.setup_equip_button
  L21_2 = L2_2
  L19_2(L20_2, L21_2)
end

L16_1.fill_item_info = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_titan_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L16_1.get_equip_available = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = L4_1.titans_items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  L3_2 = L2_2.level
  L4_2 = A0_2.root_data
  L4_2 = L4_2.hero_level
  L6_2 = A0_2
  L5_2 = A0_2.get_equip_available
  L7_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.tutorial
  L9_2 = L8_2
  L8_2 = L8_2.is_active
  L8_2 = L8_2(L9_2)
  L8_2 = not L8_2
  L9_2 = L5_2 or L9_2
  L9_2 = L8_2 or L9_2
  if not L5_2 and L8_2 then
    L9_2 = L6_2
  end
  L10_2 = A0_2.root_data
  L10_2 = L10_2.equiped
  L10_2 = A0_2.root_data
  L10_2 = L10_2.id
  L10_2 = L4_2 or L10_2
  L10_2 = not L10_2 and L10_2
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "equip"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "enchant"
  L12_2 = L12_2(L13_2, L14_2)
  L11_2.stateSelected = L10_2
  L13_2 = A0_2.root_data
  L13_2 = L13_2.max_star
  L14_2 = L2_2.min_star
  L13_2 = L13_2 > L14_2
  L14_2 = A0_2.root_data
  L14_2 = L14_2.equiped
  if L14_2 then
    L12_2.visible = L13_2
    L14_2 = not L13_2
    L11_2.visible = L14_2
    L14_2 = A0_2.root_data
    L14_2 = L14_2.max_star
    L15_2 = A0_2.root_data
    L15_2 = L15_2.star
    L14_2 = L14_2 > L15_2
    L12_2.stateSelected = L14_2
    L11_2.stateSelected = false
  else
    L12_2.visible = false
    L11_2.visible = true
    L11_2.stateSelected = L10_2
    if L10_2 and not L5_2 then
      L14_2 = L4_1.titans_items_evolve
      L14_2 = L14_2.by_id
      L15_2 = L2_2.min_star
      L14_2 = L14_2[L15_2]
      L15_2 = L14_2.quality
      L15_2 = L15_2.by_id
      L16_2 = L2_2.quality
      L15_2 = L15_2[L16_2]
      L16_2 = L15_2.price
      L17_2 = L15_2.need_fragments
      L16_2 = L16_2 * L17_2
      L17_2 = L2_1.instance
      L17_2 = L17_2.model
      L17_2 = L17_2.user
      L17_2 = L17_2.resources
      L17_2 = L17_2.gold
      if L16_2 > L17_2 then
        L18_2 = L1_1.colors
        L18_2 = L18_2.insufficient
        if L18_2 then
          goto lbl_110
        end
      end
      L18_2 = ""
      ::lbl_110::
      L19_2 = L0_1.format
      L20_2 = {}
      L21_2 = TRSTR
      L21_2 = L21_2["hero_get_item.craft_and_equip"]
      L22_2 = L18_2
      L23_2 = L8_1.int_to_string
      L24_2 = L16_2
      L23_2 = L23_2(L24_2)
      L24_2 = " #ffffff"
      L25_2 = TRSTR
      L25_2 = L25_2.icon_gold
      L22_2 = L22_2 .. L23_2 .. L24_2 .. L25_2
      L20_2.price = L22_2
      L20_2[1] = L21_2
      L19_2 = L19_2(L20_2)
      L11_2.caption = L19_2
    else
      L14_2 = TRSTR
      L14_2 = L14_2.EQUIP
      L11_2.caption = L14_2
    end
  end
end

L16_1.setup_equip_button = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root_data
  L1_2 = L1_2.hero_id
  if L1_2 then
    L1_2 = L2_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.titans
    L2_2 = A0_2.root_data
    L2_2 = L2_2.hero_id
    L1_2 = L1_2[L2_2]
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_curr_equip_id
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L3_2 = not L3_2
    L3_2 = not L3_2
    L2_2.equiped = L3_2
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_level
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.level = L3_2
    L2_2 = A0_2.root_data
    L3_2 = A0_2.root_data
    L5_2 = L1_2
    L4_2 = L1_2.get_equip_max_level
    L6_2 = A0_2.root_data
    L6_2 = L6_2.idx
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2.max_level_q = L5_2
    L2_2.max_level = L4_2
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_star
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.star = L3_2
    L2_2 = A0_2.root_data
    L4_2 = L1_2
    L3_2 = L1_2.get_equip_max_star
    L5_2 = A0_2.root_data
    L5_2 = L5_2.idx
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.max_star = L3_2
  else
    L1_2 = A0_2.root_data
    L1_2.equiped = false
    L1_2 = A0_2.root_data
    L1_2.level = 0
    L1_2 = A0_2.root_data
    L2_2 = A0_2.root_data
    L3_2 = 0
    L2_2.max_level_q = 0
    L1_2.max_level = L3_2
    L1_2 = A0_2.root_data
    L1_2.star = 1
    L1_2 = A0_2.root_data
    L1_2.max_star = 1
  end
end

L16_1.check_equiped = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.on_item_get
  L1_2(L2_2)
end

L16_1.on_show_modal = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.err_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L16_1.on_close = L17_1

function L17_1(A0_2)
  local L1_2
  L1_2 = A0_2.top_list
  return L1_2
end

L16_1.get_item_path = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  while true do
    L2_2 = table
    L2_2 = L2_2.remove
    L3_2 = A0_2.top_list
    L4_2 = A1_2 + 1
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      break
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L16_1.pop_path_to = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.top_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_window
  L2_2(L3_2)
end

L16_1.push_path = L17_1
return L16_1
