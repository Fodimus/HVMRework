local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.resource_drop_label"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.bastion.defenders_list"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.bastion.trophy_road"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.actions"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.load_ui"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L9_1 = L9_1()

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2.container = A1_2
  A0_2.layout = "ui/bastion/class_not_started.layout"
  A0_2.parent = A2_2
  L3_2 = A2_2.window
  A0_2.window = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_layout
  L3_2(L4_2)
  L3_2 = L5_1
  L4_2 = A0_2.root
  L5_2 = A0_2.parent
  L6_2 = "ui/bastion/defender_slot.layout"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  A0_2.defenders_list = L3_2
  L3_2 = L4_1
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bastion_tickets_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.parent
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.tickets_label = L3_2
  L3_2 = L6_1
  L4_2 = A0_2.root
  L5_2 = A0_2.parent
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.trophy_road = L3_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = assert
  L2_2 = L8_1.loadLayout
  L3_2 = {}
  L4_2 = assert
  L5_2 = A0_2.layout
  L4_2 = L4_2(L5_2)
  L3_2.name = L4_2
  L4_2 = A0_2.container
  L3_2.parent = L4_2
  L2_2, L3_2, L4_2, L5_2, L6_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  A0_2.root = L1_2
  L1_2 = L8_1.bindEvents
  L2_2 = A0_2.root
  L3_2 = A0_2.__index
  L4_2 = A0_2
  L5_2 = nil
  L6_2 = false
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L9_1.load_layout = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = true
end

L9_1.activate = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.container
  L1_2.visible = false
end

L9_1.deactivate = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.defenders_list
  L2_2 = L1_2
  L1_2 = L1_2.fill
  L1_2(L2_2)
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.update_visual
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_buttons
  L1_2(L2_2)
  L1_2 = A0_2.tickets_label
  L2_2 = L1_2
  L1_2 = L1_2.update_value
  L1_2(L2_2)
end

L9_1.fill = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.defenders_list
  L3_2 = L2_2
  L2_2 = L2_2.update_defenders
  L2_2(L3_2)
end

L9_1.update_defenders = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.bastion
  L3_2 = L1_2
  L2_2 = L1_2.get_multy_type_def
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L3_2.tickets = "join_btn"
  L4_2 = L2_2.type
  L3_2[L4_2] = "multy_join_btn"
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.bastion_tickets
  L5_2 = pairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L1_1.bastion_types
    L10_2 = L10_2.by_type
    L10_2 = L10_2[L8_2]
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = L9_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 and L10_2 then
      L12_2 = L10_2.join_cost
      if L4_2 < L12_2 then
        L12_2 = L3_1.colors
        L12_2 = L12_2.insufficient
        if L12_2 then
          goto lbl_37
        end
      end
      L12_2 = "#ffffff"
      ::lbl_37::
      L13_2 = L0_1.format
      L14_2 = {}
      L15_2 = TRSTR
      L15_2 = L15_2["bastion.join_btn.caption"]
      L16_2 = L12_2
      L17_2 = L10_2.join_cost
      L18_2 = "#ffffff"
      L16_2 = L16_2 .. L17_2 .. L18_2
      L14_2.amount = L16_2
      L14_2[1] = L15_2
      L13_2 = L13_2(L14_2)
      L11_2.caption = L13_2
      L14_2 = L1_2
      L13_2 = L1_2.before_try_join
      L15_2 = L10_2
      L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
      L11_2.stateSelected = L13_2
      L16_2 = L2_1.instance
      L17_2 = L16_2
      L16_2 = L16_2.check_server_update
      L16_2 = L16_2(L17_2)
      if L16_2 then
        L11_2.stateSelected = false
      end
      L17_2 = L11_2
      L16_2 = L11_2.findWidget
      L18_2 = "lock_pass_icon"
      L16_2 = L16_2(L17_2, L18_2)
      if L16_2 then
        L16_2.visible = false
      end
      if L16_2 and not L13_2 and L14_2 == "need_pass" then
        L16_2.visible = true
        L17_2 = Sandbox
        L17_2 = L17_2.Container
        L17_2 = L17_2()
        L18_2 = images
        L18_2 = L18_2.bastion
        L18_2 = L18_2.pass
        L19_2 = L0_1.new
        L20_2 = {}
        L21_2 = Sandbox
        L21_2 = L21_2.SpriteBox
        L21_2 = L21_2()
        L20_2.Image = L18_2
        L22_2 = {}
        L23_2 = 0
        L24_2 = 0
        L22_2[1] = L23_2
        L22_2[2] = L24_2
        L20_2.Pos = L22_2
        L22_2 = {}
        L23_2 = L16_2.width
        L24_2 = L16_2.height
        L22_2[1] = L23_2
        L22_2[2] = L24_2
        L20_2.Size = L22_2
        L20_2[1] = L21_2
        L19_2 = L19_2(L20_2)
        L21_2 = L17_2
        L20_2 = L17_2.AddObject
        L22_2 = L19_2
        L20_2(L21_2, L22_2)
        L16_2.object = L17_2
      end
    end
  end
end

L9_1.update_buttons = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.on_show_modal
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_buttons
  L1_2(L2_2)
end

L9_1.on_show_modal = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.defenders_list
  L2_2 = L1_2
  L1_2 = L1_2.on_hide
  L1_2(L2_2)
end

L9_1.on_hide = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.tickets_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
  L1_2 = A0_2.defenders_list
  L2_2 = L1_2
  L1_2 = L1_2.on_close
  L1_2(L2_2)
end

L9_1.on_close = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.update = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_buttons
  L2_2(L3_2)
  L2_2 = A0_2.tickets_label
  L3_2 = L2_2
  L2_2 = L2_2.update_value
  L2_2(L3_2)
end

L9_1.update_current_state = L10_1

function L10_1(A0_2)
  local L1_2
  L1_2 = L7_1.add_bastion_tickets
  L1_2()
end

L9_1.go_to_buy_resource = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.go_to_buy_resource
  L1_2(L2_2)
end

L9_1.on_add_tickets_button_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.go_to_buy_resource
  L1_2(L2_2)
end

L9_1.on_bastion_tickets_panel_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.window
  L2_2 = L1_2
  L1_2 = L1_2.show_pass_window
  L1_2(L2_2)
end

L9_1.on_pass_bnt_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_join_btn_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_join_btn_MouseButtonClick = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.window
  L3_2 = L2_2
  L2_2 = L2_2.on_multy_join_btn_click
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L9_1.on_multy_join_btn_MouseButtonClick = L10_1

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  L2_2 = L1_2
  L1_2 = L1_2.need_notification
  return L1_2(L2_2)
end

L9_1.get_need_notification = L10_1
return L9_1
