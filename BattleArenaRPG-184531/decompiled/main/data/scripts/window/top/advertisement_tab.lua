local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.top.top_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.guild_info"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.guild_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.notification_popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.top.advertisement_modal"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1.base_tab
L11_1 = L11_1(L12_1)
L11_1.name = "advertisement"

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/advertisements/"
  L5_2 = A1_2
  L6_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.image = L2_2
end

L11_1.set_label_icon = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = _G
  L2_2 = L2_2.default_guild_badge
  L2_2 = L2_2.bg
  L1_2.bg = L2_2
  L2_2 = _G
  L2_2 = L2_2.default_guild_badge
  L2_2 = L2_2.fg
  L1_2.fg = L2_2
  if A0_2 then
    L2_2 = A0_2.bg
    if L2_2 then
      L2_2 = A0_2.bg
      L1_2.bg = L2_2
    end
    L2_2 = A0_2.fg
    if L2_2 then
      L2_2 = A0_2.fg
      L1_2.fg = L2_2
    end
  end
  return L1_2
end

L11_1.set_guild_badge = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  A0_2.element_layout = "ui/top/squad_advertisement_cell.layout"
  L3_2 = {}
  A0_2.selected_labels = L3_2
  L3_2 = {}
  A0_2.lables_set = L3_2
  A0_2.time_elapsed = 0
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L9_1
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
  A0_2.popup = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_button
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_list
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "send"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.eventMouseButtonClick
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.open_create_modal
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
  end
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.update_button
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_list
  L1_2(L2_2)
end

L11_1.on_data_loaded = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.elements
  if L1_2 then
    L1_2 = A0_2.elements
    L1_2 = #L1_2
    if 0 < L1_2 then
      L1_2 = true
      return L1_2
    end
  end
  L1_2 = A0_2.advertisements
  if not L1_2 then
    L1_2 = L3_1.instance
    L2_2 = L1_2
    L1_2 = L1_2.get_squad_advertisiments
    L1_2 = L1_2(L2_2)
    A0_2.advertisements = L1_2
  end
  L1_2 = A0_2.advertisements
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = {}
  A0_2.elements = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.advertisements
  L2_2 = L2_2.advertisements
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = {}
    L7_2 = L5_2.squad_id
    L6_2.id = L7_2
    L7_2 = L5_2.name
    L6_2.name = L7_2
    L7_2 = L5_2.type
    L6_2.type = L7_2
    L7_2 = L5_2.fame
    L6_2.fame = L7_2
    L7_2 = L5_2.min_fame
    L6_2.min_fame = L7_2
    L7_2 = L5_2.members_count
    L6_2.members_count = L7_2
    L7_2 = L5_2.place
    L6_2.place = L7_2
    L7_2 = L5_2.region
    L6_2.region = L7_2
    L7_2 = L5_2.tags
    L6_2.tags = L7_2
    L7_2 = 0
    L8_2 = ipairs
    L9_2 = L5_2.tags
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L6_1.squad_tags
      L13_2 = L13_2.by_id
      L14_2 = tonumber
      L15_2 = L12_2
      L14_2 = L14_2(L15_2)
      L13_2 = L13_2[L14_2]
      L13_2 = L13_2.enabled
      if L13_2 then
        L7_2 = L7_2 + 1
      end
    end
    L8_2 = json
    L8_2 = L8_2.decode
    L9_2 = L5_2.badge
    L8_2 = L8_2(L9_2)
    L9_2 = L11_1.set_guild_badge
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L6_2.badge = L9_2
    if 0 < L7_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = A0_2.elements
      L11_2 = L6_2
      L9_2(L10_2, L11_2)
    end
  end
  L1_2 = true
  return L1_2
end

L11_1.load_data = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "place_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.place
  if not L5_2 then
    L5_2 = 0
  end
  if L5_2 == 0 then
    L4_2.visible = false
  else
    L4_2.visible = true
  end
  L6_2 = L5_1.fill_layout
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A2_2.id
  L10_2 = L3_1.instance
  L10_2 = L10_2.guild
  L10_2 = L10_2.id
  L9_2 = L9_2 == L10_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = TRSTR
  L6_2 = L6_2["guild_boss.boss_place"]
  L7_2 = " #0fe7ff"
  L8_2 = L4_1.int_to_string
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2.caption = L6_2
  L6_2 = {}
  L7_2 = ipairs
  L8_2 = A2_2.tags
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L6_1.squad_tags
    L12_2 = L12_2.by_id
    L13_2 = tonumber
    L14_2 = L11_2
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2[L13_2]
    L13_2 = L12_2.enabled
    if L13_2 then
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L6_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A1_2
    L12_2 = A1_2.findWidget
    L14_2 = "guild_label_"
    L15_2 = L10_2
    L14_2 = L14_2 .. L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L11_2.enabled
    if L13_2 then
      L14_2 = L12_2
      L13_2 = L12_2.eventMouseButtonClick
      
      function L15_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = A0_2.popup
        L2_3 = L1_3
        L1_3 = L1_3.show_on_widget
        L3_3 = A0_3
        L4_3 = TRSTR
        L5_3 = "advertisement."
        L6_3 = L11_2.name
        L5_3 = L5_3 .. L6_3
        L4_3 = L4_3[L5_3]
        L1_3(L2_3, L3_3, L4_3)
      end
      
      L13_2(L14_2, L15_2)
      L14_2 = L12_2
      L13_2 = L12_2.findWidget
      L15_2 = "icon"
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L11_1.set_label_icon
      L15_2 = L13_2
      L16_2 = L11_2.name
      L14_2(L15_2, L16_2)
    end
  end
end

L11_1.fill_element_layout = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  
  function L2_2()
    local L0_3, L1_3
    L0_3 = require
    L1_3 = "window.guild.guild_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = "guild"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
    L0_3 = A0_2.window
    if L0_3 then
      L0_3 = A0_2.window
      L1_3 = L0_3
      L0_3 = L0_3.close
      L0_3(L1_3)
    end
  end
  
  L3_2 = L2_1
  L4_2 = A1_2.id
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L11_1.on_element_click = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.is_valid
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = L3_1.instance
        L2_2 = L2_2.guild
        L3_2 = L2_2
        L2_2 = L2_2.get_my_role
        L2_2 = L2_2(L3_2)
        L3_2 = L8_1.guild_member_role
        L3_2 = L3_2.commander
        L3_2 = L2_2 == L3_2
        return L3_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L11_1.is_guild_commander = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.is_guild_commander
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "send"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "scroll_w"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.visible = L1_2
  if L1_2 then
    L4_2 = L3_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2 = L4_2(L5_2)
    L5_2 = L3_1.instance
    L5_2 = L5_2.ds
    L5_2 = L5_2.user
    L5_2 = L5_2.stats
    L5_2 = L5_2.last_advertisement_create_at
    L6_2 = L6_1.advertisement_settings
    L6_2 = L6_2.period
    L6_2 = L5_2 + L6_2
    L6_2 = L6_2 - L4_2
    if 0 < L6_2 then
      L8_2 = L2_2
      L7_2 = L2_2.changeWidgetSkin
      L9_2 = "nx_common_gray_button"
      L7_2(L8_2, L9_2)
      L7_2 = TRSTR
      L7_2 = L7_2["vip_shop.next_reward_after"]
      L8_2 = ": "
      L9_2 = L7_1.timediff_tostring
      L10_2 = L6_2
      L9_2 = L9_2(L10_2)
      L7_2 = L7_2 .. L8_2 .. L9_2
      L2_2.caption = L7_2
    else
      L8_2 = L2_2
      L7_2 = L2_2.changeWidgetSkin
      L9_2 = "nx_common_green_button"
      L7_2(L8_2, L9_2)
      L7_2 = TRSTR
      L7_2 = L7_2["chat.item_send"]
      L2_2.caption = L7_2
    end
    if L3_2 then
      L7_2 = MyGUI
      L7_2 = L7_2.IntSize
      L8_2 = L3_2.size
      L8_2 = L8_2.width
      L9_2 = 238
      L7_2 = L7_2(L8_2, L9_2)
      L3_2.size = L7_2
    end
  elseif L3_2 then
    L4_2 = MyGUI
    L4_2 = L4_2.IntSize
    L5_2 = L3_2.size
    L5_2 = L5_2.width
    L6_2 = 270
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.size = L4_2
  end
end

L11_1.update_button = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scroll_w"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.redrawAllItems
    L2_2(L3_2)
  end
end

L11_1.update_list = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.time_elapsed
  L2_2 = L2_2 + A1_2
  A0_2.time_elapsed = L2_2
  L2_2 = A0_2.time_elapsed
  if 1 < L2_2 then
    A0_2.time_elapsed = 0
    L3_2 = A0_2
    L2_2 = A0_2.update_button
    L2_2(L3_2)
  end
end

L11_1.update = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.is_guild_commander
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L6_1.advertisement_settings
  L1_2 = L1_2.period
  L2_2 = L3_1.instance
  L2_2 = L2_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.last_advertisement_create_at
  L3_2 = L3_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 + L1_2
  if L3_2 <= L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.start_thread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L10_1
    L0_3 = L0_3()
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.my_guild_info
    if L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.send_advertisement
      L3_3 = L0_3.my_guild_info
      L1_3(L2_3, L3_3)
    end
  end
  
  L4_2(L5_2, L6_2)
end

L11_1.open_create_modal = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2
  L3_2 = L11_1.set_guild_badge
  L4_2 = A1_2.badge
  L3_2 = L3_2(L4_2)
  L2_2.badge = L3_2
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2.elements
  L5_2 = 1
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.update_list
  L3_2(L4_2)
end

L11_1.send_advertisement = L12_1
return L11_1
