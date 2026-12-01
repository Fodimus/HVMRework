local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.defs"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.notification_popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.recommended_squads_islands_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.battle_start_base_modal1"
L8_1 = L8_1(L9_1)
L9_1 = L1_1.class
L10_1 = L2_1
L9_1 = L9_1(L10_1)
L9_1.name = "island_not_available"

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = nil
  L3_2 = 1
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.special_stages
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L9_2.stars
    if 0 < L10_2 then
      L2_2 = L8_2.id
      L3_2 = L7_2
    end
  end
  L4_2 = #A1_2
  if L3_2 < L4_2 then
    L4_2 = L3_2 + 1
    L4_2 = A1_2[L4_2]
    L2_2 = L4_2.id
  end
  return L2_2
end

L9_1.get_last_available_stage = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  A0_2.type = "islands"
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.parent_visible = true
  A0_2.layout = "ui/portals/not_available_info.layout"
  A0_2.id = A1_2
  if A2_2 == "day" then
    L3_2 = L4_1.get_exercise_days_string
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    A0_2.opens_text = L3_2
  elseif A2_2 == "no_chances" then
    L3_2 = TRSTR
    L3_2 = L3_2["exercises.no_chance"]
    A0_2.opens_text = L3_2
  end
  L3_2 = L1_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L6_2 = "exercise."
  L7_2 = A1_2
  L8_2 = ".descr"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2[1] = L5_2
  L3_2 = L3_2(L4_2)
  A0_2.descr = L3_2
  L3_2 = L0_1.exercises
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = {}
  A0_2.loot = L4_2
  L4_2 = {}
  A0_2.enemies = L4_2
  L4_2 = ipairs
  L5_2 = L3_2.ui_rewards
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = {}
    L9_2.id = L8_2
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = A0_2.loot
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
  end
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_last_available_stage
  L3_2 = L0_1.exercises
  L3_2 = L3_2.by_id
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.stages
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.info_stage_id = L1_2
  L2_2 = L4_1.fill_stage_enemies
  L3_2 = L1_2
  L4_2 = A0_2.type
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.enemies
  A0_2.enemies = L3_2
  L3_2 = L6_1
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/baloon_title.layout"
  L7_2 = ""
  L8_2 = A0_2.root
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.item_popup = L3_2
  L3_2 = {}
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opens_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "enemy_hex"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "enemy_label"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "loot_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "loot_hex"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "continue"
  L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L4_2 = A0_2.root
  L5_2 = TRSTR
  L6_2 = "exercise."
  L7_2 = A0_2.id
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = A0_2.opens_text
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "opens_text"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = string
    L5_2 = L5_2.gsub
    L6_2 = A0_2.opens_text
    L7_2 = "\n"
    L8_2 = " "
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "opens_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  end
  L4_2 = A0_2.descr
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = A0_2.descr
    L4_2.caption = L5_2
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "descr"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2.size
    L4_2 = L4_2.height
    L4_2 = L4_2 + 8
    L5_2 = 1
    L6_2 = 6
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L3_2[L8_2]
      L10_2 = MyGUI
      L10_2 = L10_2.IntPoint
      L11_2 = L3_2[L8_2]
      L11_2 = L11_2.position
      L11_2 = L11_2.left
      L12_2 = L3_2[L8_2]
      L12_2 = L12_2.position
      L12_2 = L12_2.top
      L12_2 = L12_2 - L4_2
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.position = L10_2
    end
    L5_2 = A0_2.root
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A0_2.root
    L7_2 = L7_2.width
    L8_2 = A0_2.root
    L8_2 = L8_2.height
    L8_2 = L8_2 - L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
    L6_2 = A0_2
    L5_2 = A0_2.center_root
    L5_2(L6_2)
  end
  L4_2 = A0_2.enemies
  L4_2 = #L4_2
  if L4_2 == 1 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "enemy_label"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_loot
  L4_2(L5_2)
  L4_2 = L8_1.fill_enemies
  L5_2 = A0_2
  L4_2(L5_2)
end

L9_1.on_show = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.msg_popup
  if L3_2 then
    L3_2 = A0_2.msg_popup
    L4_2 = L3_2
    L3_2 = L3_2.hide
    L3_2(L4_2)
  end
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1.show_baloon_popup = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = L9_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L5_1.delegate
  L3_2 = A0_2.loot
  L4_2 = A0_2
  L5_2 = "nx_item_51x46"
  L6_2 = L1_2
  L7_2 = A0_2.item_popup
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L1_2.delegate = L2_2
end

L9_1.fill_loot = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_window_close_pressed
  L1_2(L2_2)
end

L9_1.on_continue_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1
  L2_2 = A0_2.info_stage_id
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L9_1.on_squads_button_MouseButtonClick = L10_1
return L9_1
