local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "mechanics_unlock"
L5_1 = {}
L5_1.titans = 3
L6_1 = {}
L7_1 = {}
L7_1.x = 50
L7_1.y = 110
L6_1.titans = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/alerts/mechanics_unlock.layout"
  L2_2 = A1_2.mechanics
  A0_2.mechanics = L2_2
  L2_2 = A1_2.announce_only
  A0_2.announce_only = L2_2
  A0_2.show_mechanics = nil
end

L4_1._init = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.announce_only
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "goto"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "window"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = MyGUI
    L3_2 = L3_2.IntSize
    L4_2 = L2_2.width
    L5_2 = L2_2.height
    L5_2 = L5_2 - 34
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.size = L3_2
    L3_2 = L2_2.position
    L4_2 = L3_2.top
    L4_2 = L4_2 + 17
    L3_2.top = L4_2
    L2_2.position = L3_2
    L4_2 = L1_2.position
    L5_2 = L4_2.top
    L5_2 = L5_2 - 17
    L4_2.top = L5_2
    L1_2.position = L4_2
  end
  L2_2 = A0_2.mechanics
  L3_2 = L3_1.get_building_id
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.building_types
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  if L4_2 then
    L5_2 = require
    L6_2 = "map.building_base"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L7_2 = L4_2
    L8_2 = {}
    L9_2 = A0_2.root_thread
    L8_2.thread = L9_2
    L9_2 = require
    L10_2 = "map.city_map"
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.images_prefix
    L8_2.images_prefix = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    
    function L7_2(A0_3, ...)
      local L1_3
      L1_3 = true
      return L1_3
    end
    
    L6_2.is_unlocked = L7_2
    
    function L7_2(A0_3, ...)
      local L1_3
    end
    
    L6_2.add_label = L7_2
    
    function L7_2(A0_3, ...)
      local L1_3
    end
    
    L6_2.update_visual = L7_2
    L8_2 = L6_2
    L7_2 = L6_2.load_visual
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.get_rect
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.mechanics
    L8_2 = L5_1[L8_2]
    if not L8_2 then
      L8_2 = 1
    end
    L9_2 = A0_2.mechanics
    L9_2 = L6_1[L9_2]
    if not L9_2 then
      L9_2 = {}
      L9_2.x = 0
      L9_2.y = 0
    end
    L10_2 = L1_2.height
    L11_2 = L7_2.height
    L10_2 = L10_2 / L11_2
    L11_2 = L6_2._container
    L12_2 = {}
    L13_2 = L1_2.width
    L14_2 = L7_2.width
    L14_2 = L14_2 * L10_2
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 * 0.5
    L14_2 = L9_2.x
    L13_2 = L13_2 + L14_2
    L14_2 = L9_2.y
    L14_2 = 0 + L14_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2.Translate = L12_2
    L11_2 = L6_2._container
    L12_2 = L11_2
    L11_2 = L11_2.GetTransformModificator
    L11_2 = L11_2(L12_2)
    L12_2 = L10_2 * L8_2
    L11_2.Scale = L12_2
    L11_2 = L6_2._container
    L1_2.object = L11_2
  end
  L5_2 = A0_2.root
  L6_2 = TRSTR
  L7_2 = "alert.mechanics_unlock.header_"
  L8_2 = L2_2
  L7_2 = L7_2 .. L8_2
  L6_2 = L6_2[L7_2]
  L5_2.caption = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "description"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L9_2 = "alert.mechanics_unlock.description_"
  L10_2 = L2_2
  L9_2 = L9_2 .. L10_2
  L8_2 = L8_2[L9_2]
  L7_2.stage = 1
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.align_window_title
  L5_2(L6_2)
end

L4_1.on_show = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L4_1.on_close = L7_1

function L7_1(A0_2)
  local L1_2, L2_2
  A0_2.show_mechanics = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L4_1.on_goto_MouseButtonClick = L7_1
return L4_1
