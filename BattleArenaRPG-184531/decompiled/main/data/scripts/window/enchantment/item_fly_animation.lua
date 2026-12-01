local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rune_cell"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.item_cell"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.titan_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.money_get"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.popup"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L7_1 = L7_1()

function L8_1(A0_2, A1_2)
  local L2_2
  A0_2.window = A1_2
  L2_2 = {}
  A0_2._fly_objects = L2_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._fly_objects
  L1_2 = L1_2[1]
  if not L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = A0_2._fly_objects
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.force_end
    if L6_2 then
      L6_2 = L5_2.force_end
      L6_2()
    end
    L6_2 = L5_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.finish
    L6_2(L7_2)
  end
  L1_2 = {}
  A0_2._fly_objects = L1_2
end

L7_1.cancel = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = 0.4
  L4_2 = 0.1
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3
    L2_3 = Sandbox
    L2_3 = L2_3.mygui
    L2_3 = L2_3.RenderManager
    L2_3 = L2_3.getInstancePtr
    L2_3 = L2_3()
    L3_3 = L2_3
    L2_3 = L2_3.renderLayout
    L4_3 = A1_3
    L5_3 = A0_3
    return L2_3(L3_3, L4_3, L5_3)
  end
  
  L6_2 = nil
  if A2_2 and A2_2 == "rune" then
    L7_2 = L5_2
    L8_2 = "ui/rune/rune_small.layout"
    L9_2 = {}
    L10_2 = 40
    L11_2 = 40
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L7_2 = L1_1.fill_layout
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = assert
    L11_2 = A1_2.id
    L10_2 = L10_2(L11_2)
    L9_2.id = L10_2
    L7_2(L8_2, L9_2)
  elseif A2_2 and A2_2 == "titans_item" then
    L7_2 = L5_2
    L8_2 = "ui/items/item_small.layout"
    L9_2 = {}
    L10_2 = 38
    L11_2 = 33
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L7_2 = L3_1.fill_item_layout
    L8_2 = L6_2
    L9_2 = assert
    L10_2 = A1_2.id
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  else
    L7_2 = L5_2
    L8_2 = "ui/items/item_small.layout"
    L9_2 = {}
    L10_2 = 38
    L11_2 = 33
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L7_2 = L2_1.fill_layout
    L8_2 = L6_2
    L9_2 = assert
    L10_2 = A1_2.id
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L9_2(L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  end
  L8_2 = L6_2
  L7_2 = L6_2.render
  L7_2(L8_2)
  L7_2 = L6_2.image
  L8_2 = {}
  L9_2 = L6_2.width
  L9_2 = L9_2 / 2
  L10_2 = L6_2.height
  L10_2 = L10_2 / 2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.Hotspot = L8_2
  L8_2 = assert
  L9_2 = A1_2.start_pos
  L8_2 = L8_2(L9_2)
  L9_2 = assert
  L10_2 = A1_2.end_pos
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2 - L9_2
  L10_2 = L8_2
  L9_2 = L8_2.length
  L9_2 = L9_2(L10_2)
  L10_2 = 60
  L11_2 = nil
  L12_2 = L10_2 * 3
  if L9_2 > L12_2 then
    L12_2 = math
    L12_2 = L12_2.log
    L13_2 = L9_2 / L10_2
    L12_2 = L12_2(L13_2)
    L11_2 = L12_2
  else
    L11_2 = 1
  end
  L12_2 = {}
  L13_2 = A1_2.force_end
  L12_2.force_end = L13_2
  L13_2 = table
  L13_2 = L13_2.insert
  L14_2 = A0_2._fly_objects
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L13_2 = L5_1.play
  L14_2 = {}
  L15_2 = A1_2.start_pos
  L14_2.start_pos = L15_2
  L15_2 = A1_2.end_pos
  L14_2.end_pos = L15_2
  L14_2.icon = L7_2
  L15_2 = A0_2.window
  L14_2.modal = L15_2
  L14_2.count = 1
  L15_2 = L3_2 * L11_2
  L14_2.time = L15_2
  L14_2.hide_time = L4_2
  L14_2.fade = false
  L15_2 = {}
  L16_2 = 1
  L17_2 = 10
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L14_2.delta = L15_2
  
  function L15_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.remove
    L1_3 = A0_2._fly_objects
    L2_3 = L12_2
    L0_3(L1_3, L2_3)
    L0_3 = A1_2.on_end
    if L0_3 then
      L0_3 = A1_2.on_end
      L0_3()
    end
  end
  
  L14_2.on_end = L15_2
  L13_2 = L13_2(L14_2)
  L12_2.delegate = L13_2
end

L7_1.start_fly_item = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "new_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.absoluteLeft
  L3_2 = L1_2.width
  L3_2 = L3_2 / 2
  L2_2 = L2_2 + L3_2
  L3_2 = L1_2.absoluteTop
  L4_2 = L1_2.height
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  return L2_2, L3_2
end

L7_1.item_fly_destinition = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = assert
  L3_2 = A1_2.layout
  L2_2 = L2_2(L3_2)
  L3_2 = assert
  L4_2 = A1_2.item_info
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.start_fly_item
  L6_2 = {}
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L2_2.absoluteLeft
  L9_2 = L2_2.width
  L9_2 = L9_2 / 2
  L8_2 = L8_2 + L9_2
  L9_2 = L2_2.absoluteTop
  L10_2 = L2_2.height
  L10_2 = L10_2 / 2
  L9_2 = L9_2 + L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.start_pos = L7_2
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L9_2 = A0_2
  L8_2 = A0_2.item_fly_destinition
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.end_pos = L7_2
  L7_2 = L3_2.id
  L6_2.id = L7_2
  L7_2 = A1_2.on_end
  L6_2.on_end = L7_2
  L7_2 = A1_2.force_end
  L6_2.force_end = L7_2
  L7_2 = A1_2.item_type
  L4_2(L5_2, L6_2, L7_2)
end

L7_1.start_fly_to_progress = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.layout
  L3_2 = assert
  L4_2 = A1_2.item_info
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.start
  L5_2 = L2_2 or L5_2
  if not L2_2 then
    L5_2 = A0_2.window
    L5_2 = L5_2.items_list_w
  end
  L6_2 = nil
  L7_2 = nil
  if L4_2 then
    L8_2 = L4_2.x
    L7_2 = L4_2.y
    L6_2 = L8_2
  else
    L9_2 = A0_2
    L8_2 = A0_2.item_fly_destinition
    L8_2, L9_2 = L8_2(L9_2)
    L7_2 = L9_2
    L6_2 = L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.start_fly_item
  L10_2 = {}
  L11_2 = Sandbox
  L11_2 = L11_2.Vector2f
  L12_2 = L6_2
  L13_2 = L7_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.start_pos = L11_2
  L11_2 = Sandbox
  L11_2 = L11_2.Vector2f
  L12_2 = L5_2.absoluteLeft
  L13_2 = L5_2.width
  L13_2 = L13_2 / 2
  L12_2 = L12_2 + L13_2
  L13_2 = L5_2.absoluteTop
  L14_2 = L5_2.height
  L14_2 = L14_2 / 2
  L13_2 = L13_2 + L14_2
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.end_pos = L11_2
  L11_2 = L3_2.id
  L10_2.id = L11_2
  L11_2 = A1_2.on_end
  L10_2.on_end = L11_2
  L11_2 = A1_2.force_end
  L10_2.force_end = L11_2
  L11_2 = A1_2.item_type
  L8_2(L9_2, L10_2, L11_2)
end

L7_1.start_fly_item_from_progress = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = {}
  L3_2 = table
  L3_2 = L3_2.insert
  L4_2 = A0_2._fly_objects
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = L6_1.play
  L4_2 = {}
  L5_2 = A0_2.window
  L4_2.modal = L5_2
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.item_fly_destinition
  L6_2, L7_2 = L6_2(L7_2)
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.pos = L5_2
  L5_2 = L4_1.int_to_string_plus
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L4_2.text = L5_2
  L4_2.color = "#e8f60e"
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L0_1.remove
    L1_3 = A0_2._fly_objects
    L2_3 = L2_2
    L0_3(L1_3, L2_3)
  end
  
  L4_2.on_end = L5_2
  L3_2 = L3_2(L4_2)
  L2_2.delegate = L3_2
end

L7_1.show_added_points = L8_1
return L7_1
