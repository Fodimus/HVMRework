local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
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
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.bubble"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.vip.vip_chest_panel"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.vip.vip_info_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.anim.glow_star"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L1_1
L13_1 = L13_1(L14_1)
L13_1.parent_visible = true
L13_1.name = "vip_description_modal"
L14_1 = 0.15
L15_1 = 0.3
L16_1 = 0.05
L17_1 = 0.1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/vip_shop/description.layout"
  A0_2.prev_level = A1_2
end

L13_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L10_1
  L2_2 = A0_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_chest_reward"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2._vip_chest_panel = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_items
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.prepare_star
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.start_animation
  L1_2(L2_2)
end

L13_1.on_show = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_header
  L1_2(L2_2)
end

L13_1.on_show_modal = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.root
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2["vip.congrats"]
  L6_2 = L8_1.format_vip
  L7_2 = L1_2.level
  L6_2 = L6_2(L7_2)
  L4_2.level = L6_2
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.caption = L3_2
  L2_2 = A0_2._vip_chest_panel
  L3_2 = L2_2
  L2_2 = L2_2.update
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._vip_chest_panel
    L2_2 = L2_2._root
    L2_2.visible = true
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "close"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "close"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = true
    L2_2 = A0_2._vip_chest_panel
    L2_2 = L2_2._root
    L2_2.visible = false
  end
end

L13_1.update_header = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.vip_levels
  L2_2 = L2_2.by_level
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_vip_level_settings
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.prev_level
  if not L4_2 then
    L4_2 = L3_2.level
    L4_2 = L4_2 - 1
  end
  L4_2 = L2_2[L4_2]
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = {}
  L6_2 = {}
  L5_2.items = L6_2
  L6_2 = ipairs
  L7_2 = L11_1.info_fields
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2.items
    L13_2 = {}
    L13_2.info = L10_2
    L14_2 = L10_2.field
    L14_2 = L3_2[L14_2]
    L13_2.value = L14_2
    L14_2 = L10_2.field
    L14_2 = L4_2[L14_2]
    L13_2.prev = L14_2
    L13_2.visible = false
    L11_2(L12_2, L13_2)
  end
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L5_2.getItemsCount = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L5_2.getItemData = L6_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = MyGUI
    L2_3 = L2_3.LayoutManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.loadLayout
    L4_3 = "ui/vip_shop/vip_field_cell.layout"
    L5_3 = ""
    L6_3 = A1_3
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3)
    L2_3 = L2_3[1]
    return L2_3
  end
  
  L5_2.createWidget = L6_2
  
  function L6_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = A2_3.visible
    A1_3.visible = L4_3
    L4_3 = A2_3.info
    L4_3 = L4_3.name
    if not L4_3 then
      L4_3 = A2_3.info
      L4_3 = L4_3.field
    end
    L5_3 = A2_3.value
    L6_3 = A2_3.prev
    L8_3 = A1_3
    L7_3 = A1_3.findWidget
    L9_3 = "icon"
    L7_3 = L7_3(L8_3, L9_3)
    L7_3.is_stone = false
    L8_3 = application
    L8_3 = L8_3.resources
    L9_3 = L8_3
    L8_3 = L8_3.GetImage
    L10_3 = "gamedata/art/"
    L11_3 = A2_3.info
    L11_3 = L11_3.icon
    L10_3 = L10_3 .. L11_3
    L8_3 = L8_3(L9_3, L10_3)
    L7_3.image = L8_3
    L9_3 = A1_3
    L8_3 = A1_3.findWidget
    L10_3 = "description"
    L8_3 = L8_3(L9_3, L10_3)
    L9_3 = TRSTR
    L10_3 = "vip_info."
    L11_3 = L4_3
    L12_3 = ".descr"
    L10_3 = L10_3 .. L11_3 .. L12_3
    L9_3 = L9_3[L10_3]
    L8_3.caption = L9_3
    L10_3 = A1_3
    L9_3 = A1_3.findWidget
    L11_3 = "value"
    L9_3 = L9_3(L10_3, L11_3)
    L10_3 = A2_3.info
    L10_3 = L10_3.ext_format
    L11_3 = L5_3
    L12_3 = L6_3
    L10_3 = L10_3(L11_3, L12_3)
    L9_3.caption = L10_3
  end
  
  L5_2.updateWidget = L6_2
  A0_2.data_delegate = L5_2
  L1_2.delegate = L5_2
end

L13_1.fill_items = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L0_1.class
  L1_2 = L1_2()
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = L12_1
    L3_3 = {}
    L4_3 = A1_3.thread
    L3_3.thread = L4_3
    L5_3 = A1_3
    L4_3 = A1_3.get_effects_scene
    L4_3 = L4_3(L5_3)
    L3_3.scene = L4_3
    L2_3 = L2_3(L3_3)
    A0_3.star = L2_3
    L2_3 = A1_3.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "star_rect"
    L2_3 = L2_3(L3_3, L4_3)
    L2_3 = L2_3.absoluteRect
    A0_3.rect = L2_3
  end
  
  L1_2._init = L2_2
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L2_3 = math
    L2_3 = L2_3.random
    L2_3 = L2_3()
    L3_3 = {}
    L4_3 = A0_3.rect
    L4_3 = L4_3.left
    L5_3 = A0_3.rect
    L5_3 = L5_3.width
    L5_3 = L1_3 * L5_3
    L4_3 = L4_3 + L5_3
    L5_3 = A0_3.rect
    L5_3 = L5_3.top
    L6_3 = A0_3.rect
    L6_3 = L6_3.height
    L6_3 = L2_3 * L6_3
    L5_3 = L5_3 + L6_3
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    return L3_3
  end
  
  L1_2.get_new_pos = L2_2
  
  function L2_2(A0_3)
    local L1_3
    L1_3 = math
    L1_3 = L1_3.random
    L1_3 = L1_3()
    L1_3 = 1.8 * L1_3
    L1_3 = 1.4 + L1_3
    return L1_3
  end
  
  L1_2.get_new_time = L2_2
  
  function L2_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = A0_3.lost_time
    if not L2_3 then
      L3_3 = A0_3
      L2_3 = A0_3.get_new_time
      L2_3 = L2_3(L3_3)
      A0_3.lost_time = L2_3
      L2_3 = A0_3.star
      L3_3 = L2_3
      L2_3 = L2_3.start
      L5_3 = A0_3
      L4_3 = A0_3.get_new_pos
      L4_3, L5_3 = L4_3(L5_3)
      L2_3(L3_3, L4_3, L5_3)
    else
      L2_3 = A0_3.lost_time
      L2_3 = L2_3 - A1_3
      A0_3.lost_time = L2_3
      L2_3 = A0_3.lost_time
      if L2_3 <= 0 then
        L3_3 = A0_3
        L2_3 = A0_3.get_new_time
        L2_3 = L2_3(L3_3)
        A0_3.lost_time = L2_3
        L2_3 = A0_3.star
        L3_3 = L2_3
        L2_3 = L2_3.move
        L5_3 = A0_3
        L4_3 = A0_3.get_new_pos
        L4_3, L5_3 = L4_3(L5_3)
        L2_3(L3_3, L4_3, L5_3)
      end
    end
  end
  
  L1_2.update = L2_2
  L2_2 = {}
  A0_2.stars = L2_2
  L2_2 = 1
  L3_2 = 5
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A0_2.stars
    L8_2 = L1_2
    L9_2 = A0_2
    L8_2, L9_2 = L8_2(L9_2)
    L6_2(L7_2, L8_2, L9_2)
  end
end

L13_1.prepare_star = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = L0_1.pause
    L1_3 = L14_1
    L0_3(L1_3)
    L0_3 = {}
    L0_3.phases = 2
    L0_3.hard = 5
    L1_3 = L15_1
    L0_3.time = L1_3
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "container"
    L1_3 = L1_3(L2_3, L3_3)
    L1_3.needMouse = false
    L2_3 = false
    L3_3 = 1
    L4_3 = A0_2.data_delegate
    L5_3 = L4_3
    L4_3 = L4_3.getItemsCount
    L4_3 = L4_3(L5_3)
    L5_3 = 1
    for L6_3 = L3_3, L4_3, L5_3 do
      L8_3 = L1_3
      L7_3 = L1_3.getWidgetByIndex
      L9_3 = L6_3 - 1
      L7_3 = L7_3(L8_3, L9_3)
      if L7_3 then
        L8_3 = L8_1.is_widget_visisble_part_v
        L9_3 = L7_3
        L10_3 = L1_3.absoluteRect
        L11_3 = L17_1
        L8_3 = L8_3(L9_3, L10_3, L11_3)
        if L8_3 then
          if L2_3 then
            L8_3 = L0_1.pause
            L9_3 = L16_1
            L8_3(L9_3)
          else
            L2_3 = true
          end
          L8_3 = A0_2.data_delegate
          L9_3 = L8_3
          L8_3 = L8_3.getItemData
          L10_3 = L6_3 - 1
          L8_3 = L8_3(L9_3, L10_3)
          L8_3.visible = true
          L9_3 = L1_3
          L8_3 = L1_3.redrawItemAt
          L10_3 = L6_3 - 1
          L8_3(L9_3, L10_3)
          L9_3 = L1_3
          L8_3 = L1_3.upWidget
          L10_3 = L7_3
          L8_3(L9_3, L10_3)
          L8_3 = assert
          L10_3 = L7_3
          L9_3 = L7_3.findWidget
          L11_3 = "root"
          L9_3, L10_3, L11_3 = L9_3(L10_3, L11_3)
          L8_3 = L8_3(L9_3, L10_3, L11_3)
          L9_3 = {}
          L10_3 = L8_3.width
          L10_3 = L10_3 / 2
          L11_3 = L8_3.height
          L11_3 = L11_3 / 2
          L9_3[1] = L10_3
          L9_3[2] = L11_3
          L8_3.Origin = L9_3
          L9_3 = L9_1
          L10_3 = L8_3
          L11_3 = L0_3
          L9_3 = L9_3(L10_3, L11_3)
          L11_3 = L9_3
          L10_3 = L9_3.show
          L10_3(L11_3)
          L11_3 = L9_3
          L10_3 = L9_3.wait
          L10_3(L11_3)
          need_wait = true
      end
      else
        L8_3 = A0_2.data_delegate
        L9_3 = L8_3
        L8_3 = L8_3.getItemData
        L10_3 = L6_3 - 1
        L8_3 = L8_3(L9_3, L10_3)
        L8_3.visible = true
        L9_3 = L1_3
        L8_3 = L1_3.redrawItemAt
        L10_3 = L6_3 - 1
        L8_3(L9_3, L10_3)
      end
    end
    L1_3.needMouse = true
  end
  
  L1_2(L2_2, L3_2)
end

L13_1.start_animation = L18_1

function L18_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L13_1.on_close_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = pairs
  L3_2 = A0_2.stars
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L13_1.update = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L13_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.world_change
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_header
    L2_2(L3_2)
  end
end

L13_1.process_events = L18_1
return L13_1
