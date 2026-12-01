local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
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
L9_1 = "client.actions.special_actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "window.newbie_offer.offer_modal"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.item_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.anim.chest"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.scene_manager"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.notification_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.campaign.chest_opening_modal"
L15_1 = L15_1(L16_1)
L16_1 = L0_1.class
L17_1 = L1_1
L16_1 = L16_1(L17_1)
L16_1.name = "offer_reward_modal"
L17_1 = L9_1.on_hero_scene_click_MouseButtonClick
L16_1.on_hero_scene_click_MouseButtonClick = L17_1
L17_1 = L9_1.fill_stars
L16_1.fill_stars = L17_1
L17_1 = L9_1.show_info_popup
L16_1.show_info_popup = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/newbie_offer/rewards_window.layout"
  L1_2 = L8_1.newbie_offer
  L2_2 = L1_2
  L1_2 = L1_2.get
  L1_2 = L1_2(L2_2)
  A0_2.action = L1_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.newbie_offer
  L1_2 = L1_2.variant_id
  A0_2.variant_id = L1_2
end

L16_1._init = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1.load_hero
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_days
  L1_2(L2_2)
  L1_2 = L14_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/calendar/day_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = {}
  L3_2.resizable = true
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.info_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "descr"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.format
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["newbie_offer.reward_descr"]
  L5_2 = L3_1.newbie_offer
  L5_2 = L5_2.by_id
  L6_2 = A0_2.variant_id
  L5_2 = L5_2[L6_2]
  L5_2 = L5_2.rewards
  L5_2 = L5_2.by_day_sorted
  L5_2 = #L5_2
  L3_2.days = L5_2
  L5_2 = A0_2.quantum_count
  L3_2.amount = L5_2
  L3_2[1] = L4_2
  L2_2 = L2_2(L3_2)
  L1_2.caption = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_stars
  L1_2(L2_2)
end

L16_1.on_show = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.action
  L2_2 = L2_2.unit_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.stars
  if not L2_2 then
    L2_2 = 1
  end
  L3_2 = 1
  L4_2 = 5
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "star_"
    L10_2 = tostring
    L11_2 = L6_2
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2 <= L2_2
    L7_2.enabled = L8_2
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "evo_progress"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "evo_progress_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.evolve_levels
  L5_2 = L5_2.by_id
  L6_2 = L2_2 + 1
  L5_2 = L5_2[L6_2]
  if not L5_2 then
    L3_2.progressRange = 1
    L3_2.progressPosition = 1
    L6_2 = TRSTR
    L6_2 = L6_2["inventory.MAXIMUM"]
    L4_2.caption = L6_2
  else
    L6_2 = L6_1.instance
    L6_2 = L6_2.model
    L6_2 = L6_2.inventory
    L7_2 = L6_2
    L6_2 = L6_2.get_hero_stones
    L8_2 = A0_2.action
    L8_2 = L8_2.unit_id
    L6_2 = L6_2(L7_2, L8_2)
    L8_2 = L1_2
    L7_2 = L1_2.get_required_soul_stones
    L7_2 = L7_2(L8_2)
    L3_2.progressRange = L7_2
    L8_2 = math
    L8_2 = L8_2.min
    L9_2 = L6_2
    L10_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2)
    L3_2.progressPosition = L8_2
    L8_2 = L4_1.int_to_string
    L9_2 = L6_2
    L8_2 = L8_2(L9_2)
    L9_2 = "/"
    L10_2 = L4_1.int_to_string
    L11_2 = L7_2
    L10_2 = L10_2(L11_2)
    L8_2 = L8_2 .. L9_2 .. L10_2
    L4_2.caption = L8_2
  end
end

L16_1.fill_stars = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L6_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.newbie_offer
  L2_2 = L6_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  A0_2.days = L3_2
  A0_2.quantum_count = 0
  L3_2 = ipairs
  L4_2 = L3_1.newbie_offer
  L4_2 = L4_2.by_id
  L5_2 = A0_2.variant_id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.rewards
  L4_2 = L4_2.by_day_sorted
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = "not_available"
    L9_2 = L1_2.reward_taken
    if L6_2 <= L9_2 then
      L8_2 = "recieved"
    else
      L9_2 = L1_2.reward_taken
      L9_2 = L9_2 + 1
      if L6_2 == L9_2 then
        L10_2 = L1_2
        L9_2 = L1_2.daily_reward_available
        L11_2 = L2_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L8_2 = "available"
        end
      end
    end
    L9_2 = A0_2.days
    L10_2 = {}
    L10_2.id = L6_2
    L11_2 = L6_2 - 1
    L10_2.idx = L11_2
    L10_2.reward = L7_2
    L10_2.status = L8_2
    L9_2[L6_2] = L10_2
    L9_2 = L7_2.type
    L10_2 = L2_1.newbie_offer_reward
    L10_2 = L10_2.action_quantum
    if L9_2 == L10_2 then
      L9_2 = A0_2.quantum_count
      L10_2 = L7_2.count
      L9_2 = L9_2 + L10_2
      A0_2.quantum_count = L9_2
    end
  end
end

L16_1.fill_data = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.class
  L3_2 = L12_1.scroll_list_with_popup_delegate
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.days
  L2_2.days_list = L3_2
  L2_2.window = A0_2
  
  function L3_2(A0_3)
    local L1_3
    L1_3 = A0_3.days_list
    L1_3 = #L1_3
    return L1_3
  end
  
  L2_2.getItemsCount = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.days_list
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L2_2.getItemData = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    if A1_3 then
      L3_3 = A1_3.status
      if L3_3 == "available" then
        L3_3 = L1_2
        L4_3 = L3_3
        L3_3 = L3_3.getWidgetByIndex
        L5_3 = A2_3
        L3_3 = L3_3(L4_3, L5_3)
        L4_3 = A0_3.window
        L5_3 = L4_3
        L4_3 = L4_3.get_reward
        L6_3 = L3_3
        L7_3 = A2_3
        L8_3 = A1_3
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
    end
  end
  
  L2_2.onItemClick = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    if A2_3 then
      L3_3 = A2_3.status
      if L3_3 ~= "available" then
        L3_3 = A0_3.window
        L4_3 = L3_3
        L3_3 = L3_3.show_info_popup
        L5_3 = A1_3
        L6_3 = A2_3.reward
        L3_3(L4_3, L5_3, L6_3)
      end
    end
  end
  
  L2_2.show_popup = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/newbie_offer/day_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L3_3 = L2_3[1]
    return L3_3
  end
  
  L2_2.createWidget = L3_2
  
  function L3_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.status
    L4_3 = L4_3 == "recieved"
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "item_container"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3.reward
    L6_3 = L6_3.type
    L7_3 = L2_1.newbie_offer_reward
    L7_3 = L7_3.chest
    if L6_3 == L7_3 then
      L5_3.visible = false
      L7_3 = A1_3
      L6_3 = A1_3.findWidget
      L8_3 = "scene"
      L6_3 = L6_3(L7_3, L8_3)
      L7_3 = L11_1
      L7_3 = L7_3()
      L9_3 = L7_3
      L8_3 = L7_3.load
      L10_3 = {}
      L11_3 = A2_3.reward
      L11_3 = L11_3.subtype
      L10_3.type = L11_3
      L10_3.widget = L6_3
      L11_3 = {}
      L12_3 = L6_3.width
      L12_3 = L12_3 / 2
      L13_3 = L6_3.height
      L13_3 = L13_3 - 10
      L11_3[1] = L12_3
      L11_3[2] = L13_3
      L10_3.pos = L11_3
      L10_3.scale = 0.3
      L8_3(L9_3, L10_3)
      L9_3 = L7_3
      L8_3 = L7_3.play
      if L4_3 then
        L10_3 = "disable"
        if L10_3 then
          goto lbl_47
        end
      end
      L10_3 = "static"
      ::lbl_47::
      L11_3 = true
      L8_3(L9_3, L10_3, L11_3)
      A2_3.chest_obj = L7_3
      L9_3 = A1_3
      L8_3 = A1_3.findWidget
      L10_3 = "item_name"
      L8_3 = L8_3(L9_3, L10_3)
      L9_3 = TRSTR
      L10_3 = "chest."
      L11_3 = A2_3.reward
      L11_3 = L11_3.subtype
      L12_3 = ".name"
      L10_3 = L10_3 .. L11_3 .. L12_3
      L9_3 = L9_3[L10_3]
      L8_3.caption = L9_3
    else
      L6_3 = A2_3.reward
      L6_3 = L6_3.type
      L7_3 = L2_1.newbie_offer_reward
      L7_3 = L7_3.resource
      if L6_3 == L7_3 then
        L5_3.visible = true
        L6_3 = L10_1.resource_cell
        L7_3 = A1_3
        L8_3 = {}
        L9_3 = A2_3.reward
        L9_3 = L9_3.count
        L8_3.amount = L9_3
        L9_3 = A2_3.reward
        L9_3 = L9_3.subtype
        L8_3.resource_name = L9_3
        L8_3.disabled = L4_3
        L6_3(L7_3, L8_3)
        L7_3 = A1_3
        L6_3 = A1_3.findWidget
        L8_3 = "item_name"
        L6_3 = L6_3(L7_3, L8_3)
        L7_3 = TRSTR
        L8_3 = A2_3.reward
        L8_3 = L8_3.subtype
        L7_3 = L7_3[L8_3]
        L6_3.caption = L7_3
      else
        L6_3 = A2_3.reward
        L6_3 = L6_3.type
        L7_3 = L2_1.newbie_offer_reward
        L7_3 = L7_3.action_quantum
        if L6_3 == L7_3 then
          L5_3.visible = true
          L6_3 = L10_1.fill_layout
          L7_3 = A1_3
          L8_3 = L3_1.units
          L8_3 = L8_3.by_id
          L9_3 = L6_1.instance
          L9_3 = L9_3.model
          L9_3 = L9_3.actions
          L9_3 = L9_3.newbie_offer
          L9_3 = L9_3.unit_id
          L8_3 = L8_3[L9_3]
          L8_3 = L8_3.soul_stone_id
          L9_3 = L4_3
          L6_3(L7_3, L8_3, L9_3)
          L7_3 = A1_3
          L6_3 = A1_3.findSkinWidget
          L8_3 = "x_value"
          L6_3 = L6_3(L7_3, L8_3)
          L7_3 = "x"
          L8_3 = A2_3.reward
          L8_3 = L8_3.count
          L7_3 = L7_3 .. L8_3
          L6_3.caption = L7_3
          L7_3 = A1_3
          L6_3 = A1_3.findWidget
          L8_3 = "item_name"
          L6_3 = L6_3(L7_3, L8_3)
          L7_3 = L7_1.get_hero_name
          L8_3 = L6_1.instance
          L8_3 = L8_3.model
          L8_3 = L8_3.actions
          L8_3 = L8_3.newbie_offer
          L8_3 = L8_3.unit_id
          L7_3 = L7_3(L8_3)
          L6_3.caption = L7_3
        end
      end
    end
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "day_label"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L0_1.format
    L8_3 = {}
    L9_3 = TRSTR
    L9_3 = L9_3["newbie_offer.day_format"]
    L10_3 = A2_3.id
    L8_3.day = L10_3
    L8_3[1] = L9_3
    L7_3 = L7_3(L8_3)
    L6_3.caption = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "tick"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.visible = L4_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_bg"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.status
    L7_3 = L7_3 ~= "available"
    L6_3.inheritsPick = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_bg"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = L6_3
    L6_3 = L6_3.eventMouseButtonClick
    
    function L8_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3
      L1_4 = L0_4
      L0_4 = L0_4.onItemClick
      L2_4 = A2_3
      L3_4 = A2_3.idx
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L6_3(L7_3, L8_3)
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_bg_open"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.status
    L7_3 = L7_3 == "available"
    L6_3.visible = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_bg_opened"
    L6_3 = L6_3(L7_3, L8_3)
    L6_3.visible = L4_3
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "item_bg_unavailable"
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = A2_3.status
    L7_3 = L7_3 == "not_available"
    L6_3.visible = L7_3
    L7_3 = A1_3
    L6_3 = A1_3.updateChilds
    L6_3(L7_3)
  end
  
  L2_2.updateWidget = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = L2_2.baseclass
    L1_3 = L1_3.onBeginScroll
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = A0_3.window
    L1_3 = L1_3.info_popup
    L2_3 = L1_3
    L1_3 = L1_3.hide
    L1_3(L2_3)
  end
  
  L2_2.onBeginScroll = L3_2
  L3_2 = L2_2
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L1_2.delegate = L3_2
end

L16_1.add_days = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L5_1.get_newbie_reward
  L6_2 = {}
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.execute_drop
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = A3_2.reward
  L7_2 = L7_2.type
  L8_2 = L2_1.newbie_offer_reward
  L8_2 = L8_2.chest
  if L7_2 == L8_2 then
    L7_2 = A0_2.thread
    L8_2 = L7_2
    L7_2 = L7_2.AddThread
    
    function L9_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L15_1.send_stat
      L1_3 = L5_2
      L2_3 = "newbie"
      L0_3(L1_3, L2_3)
      L0_3 = {}
      L1_3 = A3_2.chest_obj
      L2_3 = L1_3
      L1_3 = L1_3.get_scale
      L1_3 = L1_3(L2_3)
      L0_3.scale = L1_3
      L1_3 = A3_2.chest_obj
      L2_3 = L1_3
      L1_3 = L1_3.get_absolute_position
      L1_3 = L1_3(L2_3)
      L0_3.chest_pos = L1_3
      L1_3 = A3_2.reward
      L1_3 = L1_3.subtype
      L0_3.type = L1_3
      L1_3 = L5_2.chest
      L1_3 = L1_3.level
      L0_3.league = L1_3
      L1_3 = A3_2.chest_obj
      L2_3 = L1_3
      L1_3 = L1_3.destroy
      L1_3(L2_3)
      L1_3 = L15_1
      L2_3 = L0_3
      L3_3 = {}
      L4_3 = L5_2.rewards
      L3_3[1] = L4_3
      L4_3 = L6_2
      L1_3 = L1_3(L2_3, L3_3, L4_3)
      L3_3 = L1_3
      L2_3 = L1_3.show
      L2_3(L3_3)
      L3_3 = L1_3
      L2_3 = L1_3.wait_close
      L2_3(L3_3)
      A3_2.status = "recieved"
      L2_3 = L4_2
      L3_3 = L2_3
      L2_3 = L2_3.redrawItemAt
      L4_3 = A2_2
      L2_3(L3_3, L4_3)
    end
    
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = L5_2.rewards
  L8_2 = L7_1.stat_rewards
  L9_2 = L7_2
  L10_2 = {}
  L11_2 = "newbie"
  L12_2 = A0_2.has_reward
  L10_2.k1 = L12_2
  L10_2[1] = L11_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.animate_drop
  L10_2 = A1_2
  L11_2 = A3_2
  L12_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2
  L8_2 = A0_2.fill_stars
  L8_2(L9_2)
  L8_2 = ui_event_sound
  L9_2 = "tap_gui"
  L8_2(L9_2)
  A3_2.status = "recieved"
  L9_2 = L4_2
  L8_2 = L4_2.redrawItemAt
  L10_2 = A2_2
  L8_2(L9_2, L10_2)
end

L16_1.get_reward = L17_1

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2.reward
  L4_2 = L4_2.type
  L5_2 = L2_1.newbie_offer_reward
  L5_2 = L5_2.resource
  if L4_2 == L5_2 then
    L4_2 = L13_1.current_scene
    L5_2 = L4_2
    L4_2 = L4_2.drop_resource
    L6_2 = {}
    L7_2 = L12_1.absolute_center
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_container"
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L6_2.start_pos = L7_2
    L7_2 = A2_2.reward
    L7_2 = L7_2.count
    L6_2.count = L7_2
    L8_2 = A3_2
    L7_2 = A3_2.get_locker
    L9_2 = A2_2.reward
    L9_2 = L9_2.subtype
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.locker = L7_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A2_2.reward
    L4_2 = L4_2.type
    L5_2 = L2_1.newbie_offer_reward
    L5_2 = L5_2.action_quantum
    if L4_2 == L5_2 then
      L4_2 = Sandbox
      L4_2 = L4_2.mygui
      L4_2 = L4_2.RenderManager
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2()
      L5_2 = L4_2
      L4_2 = L4_2.renderLayout
      L6_2 = {}
      L7_2 = 51
      L8_2 = 44
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L7_2 = "ui/items/item_medium.layout"
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = L10_1.fill_layout
      L6_2 = L4_2
      L7_2 = L3_1.units
      L7_2 = L7_2.by_id
      L8_2 = L6_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.actions
      L8_2 = L8_2.newbie_offer
      L8_2 = L8_2.unit_id
      L7_2 = L7_2[L8_2]
      L7_2 = L7_2.soul_stone_id
      L5_2(L6_2, L7_2)
      L6_2 = L4_2
      L5_2 = L4_2.render
      L5_2(L6_2)
      L5_2 = L4_2.image
      L6_2 = {}
      L7_2 = L4_2.width
      L7_2 = L7_2 / 2
      L8_2 = L4_2.height
      L8_2 = L8_2 / 2
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L5_2.Hotspot = L6_2
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "item_container"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = L12_1.drop_item
      L8_2 = {}
      L9_2 = L12_1.absolute_center
      L10_2 = L6_2
      L9_2 = L9_2(L10_2)
      L8_2.from = L9_2
      L8_2.image = L5_2
      L8_2.drop_to = "heroes"
      L9_2 = L13_1.current_scene
      L7_2(L8_2, L9_2)
    end
  end
end

L16_1.animate_drop = L17_1

function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.info_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L16_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
end

L16_1.on_close = L17_1
return L16_1
