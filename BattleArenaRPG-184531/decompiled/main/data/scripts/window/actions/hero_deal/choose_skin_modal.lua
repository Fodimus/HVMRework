local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.rewards_fill"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L11_1 = L2_1
L10_1 = L10_1(L11_1)
L10_1.name = "choose_skin_modal"
L10_1.parent_visible = true
L11_1 = "ui/actions/hero_deal/skin_list_item.layout"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L10_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/actions/hero_deal/choose_skin_window.layout"
  A0_2._chosen_hero_id = A1_2
end

L10_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L5_1
  L2_2 = A0_2.root
  L3_2 = "hero_deal"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.reward_popup = L1_2
  L1_2 = L6_1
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
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_ui
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_content
  L1_2(L2_2)
end

L10_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.items = L1_2
  L1_2 = L1_1.skins
  L1_2 = L1_2.by_hero_id
  L2_2 = A0_2._chosen_hero_id
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L9_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2._chosen_hero_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.is_unlocked
  L3_2 = L3_2(L4_2)
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.type
    L10_2 = L4_1.skin_types
    L10_2 = L10_2.epic
    if L9_2 == L10_2 then
      L9_2 = L8_2.blocked_for_hero_deal
      if not L9_2 then
        L9_2 = {}
        L10_2 = L8_2.id
        L9_2.skin_id = L10_2
        L9_2.skin_def = L8_2
        L10_2 = L3_2 or L10_2
        if L3_2 then
          L11_2 = L2_2
          L10_2 = L2_2.get_skin_level
          L12_2 = L8_2.id
          L10_2 = L10_2(L11_2, L12_2)
          L10_2 = 0 < L10_2
        end
        L9_2.owned = L10_2
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = A0_2.items
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.sort_items
  L4_2(L5_2)
end

L10_1.fill_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.items
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.owned
    L3_3 = A1_3.owned
    if L2_3 == L3_3 then
      L2_3 = A0_3.skin_id
      L3_3 = A1_3.skin_id
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A1_3.owned
    return L2_3
  end
  
  L1_2(L2_2, L3_2)
end

L10_1.sort_items = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.class
  L2_2 = L3_1.scroll_list_with_popup_delegate
  L1_2 = L1_2(L2_2)
  L1_2.window = A0_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = A0_3.window
    L1_3 = L1_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L1_2.getItemsCount = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.window
    L2_3 = L2_3.items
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
    L3_3 = A0_3.window
    L4_3 = L3_3
    L3_3 = L3_3.do_skin_chose
    L5_3 = A1_3
    L3_3(L4_3, L5_3)
  end
  
  L1_2.onItemClick = L2_2
  
  function L2_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L3_3 = MyGUI
    L3_3 = L3_3.LayoutManager
    L3_3 = L3_3.getInstancePtr
    L3_3 = L3_3()
    L4_3 = L3_3
    L3_3 = L3_3.loadLayout
    L5_3 = L11_1
    L6_3 = ""
    L7_3 = A1_3
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    if not L3_3 then
      L4_3 = nil
      return L4_3
    end
    L4_3 = L3_3[1]
    L5_3 = A1_3.size
    L4_3.size = L5_3
    L6_3 = L4_3
    L5_3 = L4_3.findWidget
    L7_3 = "info"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = L3_1.setup_button_click
    L7_3 = L5_3
    
    function L8_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = A0_3.window
      L1_4 = L0_4
      L0_4 = L0_4.show_skin_info
      L2_4 = L5_3
      L3_4 = A2_3
      L0_4(L1_4, L2_4, L3_4)
    end
    
    L6_3(L7_3, L8_3)
    return L4_3
  end
  
  L1_2.createWidget = L2_2
  
  function L2_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if L4_3 then
      L4_3 = A0_3.window
      L5_3 = L4_3
      L4_3 = L4_3.update_skin_item
      L6_3 = A1_3
      L7_3 = A2_3
      L4_3(L5_3, L6_3, L7_3)
    end
  end
  
  L1_2.updateWidget = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L1_2
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2.delegate = L3_2
end

L10_1.setup_ui = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = 86
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.items
  L3_2 = #L3_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L3_2 + 4
  L5_2 = L5_2 / 5
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 * L1_2
  L4_2 = L4_2 + 4
  L5_2 = L2_2.size
  L5_2 = L5_2.height
  L6_2 = L5_2 - L4_2
  if 0 < L6_2 then
    L2_2.manualScroll = false
    L7_2 = A0_2.root
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = A0_2.root
    L9_2 = L9_2.size
    L9_2 = L9_2.width
    L10_2 = A0_2.root
    L10_2 = L10_2.size
    L10_2 = L10_2.height
    L10_2 = L10_2 - L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.size = L8_2
    L8_2 = A0_2
    L7_2 = A0_2.center_root
    L7_2(L8_2)
  end
end

L10_1.update_content = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L1_1.skins
  L4_2 = L4_2.by_id
  L5_2 = A2_2.skin_id
  L4_2 = L4_2[L5_2]
  L5_2 = L8_1.get_skin_name
  L6_2 = L4_2.id
  L5_2 = L5_2(L6_2)
  L6_2 = L8_1.skin_type_to_color
  L7_2 = L4_2.type
  L6_2 = L6_2(L7_2)
  L7_2 = L6_2
  L8_2 = L5_2
  L7_2 = L7_2 .. L8_2
  L3_2.caption = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "skin"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "tick"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findSkinWidget
  L11_2 = "hero_icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L3_1.get_avatar_image
  L11_2 = L4_2.icon
  L10_2 = L10_2(L11_2)
  L9_2.image = L10_2
  L11_2 = L9_2
  L10_2 = L9_2.findSkinWidget
  L12_2 = "hero_frame"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L8_1.skin_type_to_color
  L12_2 = L4_2.type
  L11_2 = L11_2(L12_2)
  L12_2 = L9_1.instance
  L12_2 = L12_2.model
  L12_2 = L12_2.heroes
  L13_2 = A0_2._chosen_hero_id
  L12_2 = L12_2[L13_2]
  L14_2 = L12_2
  L13_2 = L12_2.is_unlocked
  L13_2 = L13_2(L14_2)
  if L13_2 then
    L14_2 = L12_2
    L13_2 = L12_2.get_skin_level
    L15_2 = L4_2.id
    L13_2 = L13_2(L14_2, L15_2)
    if 0 < L13_2 then
      L9_2.colour = "#969696"
      L13_2 = L7_1.get_passive_skin_color
      L14_2 = L11_2
      L13_2 = L13_2(L14_2)
      L10_2.colour = L13_2
      L8_2.visible = true
  end
  else
    L9_2.colour = "#ffffff"
    L10_2.colour = L11_2
    L8_2.visible = false
  end
end

L10_1.update_skin_item = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.items
  L4_2 = A2_2 + 1
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L4_2 = A0_2.reward_popup
    L5_2 = L4_2
    L4_2 = L4_2.show
    L6_2 = A1_2
    L7_2 = {}
    L8_2 = L4_1.reward_type
    L8_2 = L8_2.skin
    L7_2.reward_type = L8_2
    L8_2 = L3_2.skin_id
    L7_2.reward_id = L8_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

L10_1.show_skin_info = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.skin_id
  A0_2.skin = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L10_1.do_skin_chose = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.reward_popup
  if L1_2 then
    L1_2 = A0_2.reward_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L10_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L10_1.on_close = L12_1
return L10_1
