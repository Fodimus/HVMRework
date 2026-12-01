local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.window = A1_2
  L2_2 = A1_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "expedition_start"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.root = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/guild/expedition_start_cell.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L3_2 = A0_2.root
  L3_2 = L3_2.size
  L2_2.size = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "btn_start"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_start_click
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "btn_rules"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_rules_click
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "expedition_opened"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "expedition_closed"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2._controller = A1_2
  if not A1_2 then
    L4_2 = A0_2.root
    L4_2.visible = false
    return
  end
  L4_2 = A0_2.root
  L4_2.visible = true
  L4_2 = A1_2.guild
  L5_2 = L4_2.model
  L5_2 = L5_2.expedition
  L6_2 = L5_2
  L5_2 = L5_2.is_unlocked
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "btn_start"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.stateSelected = L5_2
  L2_2.visible = L5_2
  L7_2 = not L5_2
  L3_2.visible = L7_2
  L7_2 = L4_2.model
  L7_2 = L7_2.main
  L8_2 = L7_2
  L7_2 = L7_2.get_resource_value
  L9_2 = "activity_points"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "bg"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.enabled = L5_2
  if L5_2 then
    L9_2 = L2_2
    L8_2 = L2_2.findWidget
    L10_2 = "activity_points_label"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L1_1.int_to_string
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  else
    L8_2 = L2_1.expedition_settings
    L8_2 = L8_2.open_activity_points
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = "rules"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["guild_expedition.need_more_activity_points.text"]
    L11_2.need_points = L8_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.caption = L10_2
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = "activity_progress_label"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L1_1.int_to_string
    L11_2 = L7_2
    L10_2 = L10_2(L11_2)
    L11_2 = " / "
    L12_2 = L1_1.int_to_string
    L13_2 = L8_2
    L12_2 = L12_2(L13_2)
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2.caption = L10_2
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = "activity_progress"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.progressRange = L8_2
    L10_2 = L3_2
    L9_2 = L3_2.findWidget
    L11_2 = "activity_progress"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.progressPosition = L7_2
  end
end

L5_1.fill = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2._controller
  L1_2 = L1_2.guild
  L2_2 = L1_2.model
  L2_2 = L2_2.expedition
  L3_2 = L2_2
  L2_2 = L2_2.is_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A0_2._controller
    L4_2 = L3_2
    L3_2 = L3_2.is_my_guild
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      return
    end
    L3_2 = L3_1.show
    L4_2 = {}
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["guild_expedition.need_more_activity_points.text"]
    L8_2 = L2_1.expedition_settings
    L8_2 = L8_2.open_activity_points
    L6_2.need_points = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L5_2 = TRSTR
    L5_2 = L5_2["guild_expedition.need_more_activity_points.caption"]
    L4_2.caption = L5_2
    L3_2(L4_2)
    return
  end
  L3_2 = require
  L4_2 = "window.guild.expedition_select_level_modal"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2
  L5_2 = A0_2._controller
  L5_2 = L5_2.guild
  L4_2 = L4_2(L5_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L5_1.on_start_click = L6_1

function L6_1(A0_2)
  local L1_2
end

L5_1.on_rules_click = L6_1
return L5_1
