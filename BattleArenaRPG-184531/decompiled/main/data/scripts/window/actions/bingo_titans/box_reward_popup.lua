local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.string"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_1
  L5_2 = L2_2
  L4_2 = L2_2.loadLayout
  L6_2 = "ui/challenge/all_reward_popup.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L3_2 = L3_2(L4_2)
  A0_2.root = L3_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.update_info
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L5_1.show = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L5_1.hide = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "title"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "content"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "rewards_container"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.destroyAllChilds
  L5_2(L6_2)
  L5_2 = 6
  L6_2 = {}
  L6_2.x = 0
  L6_2.y = 0
  L7_2 = L4_1.instance
  L8_2 = L7_2.model
  L8_2 = L8_2.actions
  L8_2 = L8_2.bingo_titans
  L10_2 = L7_2
  L9_2 = L7_2.server_time
  L9_2 = L9_2(L10_2)
  L10_2 = ipairs
  L11_2 = A1_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L1_1.create_mini_reward_item
    L16_2 = L4_2
    L17_2 = L14_2
    L18_2 = L6_2
    L19_2 = {}
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = L6_2.x
    L17_2 = L15_2.width
    L16_2 = L16_2 + L17_2
    L16_2 = L16_2 + L5_2
    L6_2.x = L16_2
    L17_2 = L8_2
    L16_2 = L8_2.has_donate_pass
    L18_2 = L9_2
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L17_2 = L15_2
      L16_2 = L15_2.findSkinWidget
      L18_2 = "x_value"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = "#67e600"
      L18_2 = "x"
      L19_2 = L3_1.int_to_string
      L20_2 = L14_2.amount
      L19_2 = L19_2(L20_2)
      L17_2 = L17_2 .. L18_2 .. L19_2
      L16_2.caption = L17_2
    end
  end
  L10_2 = L6_2.x
  L10_2 = L10_2 - L5_2
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 80
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2["bingo_titans.line_reward"]
  L2_2.caption = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = 0
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L11_2
  L14_2 = L2_2.textSize
  L14_2 = L14_2.height
  L12_2 = L12_2(L13_2, L14_2)
  L2_2.size = L12_2
  L12_2 = L2_2.top
  L13_2 = L2_2.height
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 + L5_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = L11_2 - L10_2
  L14_2 = L14_2 / 2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.position = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L10_2
  L15_2 = 40
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.size = L13_2
  L13_2 = L4_2.height
  L13_2 = L12_2 + L13_2
  L12_2 = L13_2 + L5_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = 12
  L15_2 = 12
  L13_2 = L13_2(L14_2, L15_2)
  L3_2.position = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L11_2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L3_2.size = L13_2
  L13_2 = A0_2.root
  L13_2 = L13_2.widget
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L3_2.width
  L15_2 = L15_2 + 18
  L16_2 = L12_2 + 5
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.size = L14_2
end

L5_1.update_info = L6_1
return L5_1
