local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.guild.battle_pass.reward_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.notification_popup"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_1
  L7_2 = L4_2
  L6_2 = L4_2.loadLayout
  L8_2 = "ui/actions/popup_with_rewards.layout"
  L9_2 = ""
  L10_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L6_2 = L6_2[1]
  L5_2 = L5_2(L6_2)
  A0_2.root = L5_2
  L5_2 = assert
  L6_2 = A2_2
  L5_2 = L5_2(L6_2)
  A0_2._window = L5_2
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L2_1.show
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end

L5_1.show = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A1_2.conf
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "content"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "rewards_container"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "info_lb"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 6
  L9_2 = L5_2
  L8_2 = L5_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = {}
  L9_2 = 0
  L10_2 = nil
  L11_2 = ipairs
  L12_2 = A1_2.rewards
  if not L12_2 then
    L12_2 = {}
  end
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L1_1.prepear_reward_data
    L17_2 = L15_2
    L16_2 = L16_2(L17_2)
    L17_2 = MyGUI
    L17_2 = L17_2.LayoutManager
    L17_2 = L17_2.getInstancePtr
    L17_2 = L17_2()
    L18_2 = L17_2
    L17_2 = L17_2.loadLayout
    L19_2 = "ui/treasure/reward_empty.layout"
    L20_2 = ""
    L21_2 = L5_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
    L17_2 = L17_2[1]
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L8_2
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = L1_1.fill_event_reward
    L19_2 = L17_2
    L20_2 = L16_2
    L21_2 = L2_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = L18_2.width
    L9_2 = L9_2 + L19_2
    L10_2 = L18_2.height
    L19_2 = MyGUI
    L19_2 = L19_2.IntSize
    L20_2 = L18_2.width
    L21_2 = L10_2
    L19_2 = L19_2(L20_2, L21_2)
    L17_2.size = L19_2
  end
  L11_2 = #L8_2
  L11_2 = L11_2 - 1
  L11_2 = L11_2 * 4
  L9_2 = L9_2 + L11_2
  L11_2 = MyGUI
  L11_2 = L11_2.IntSize
  L12_2 = L9_2
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  L5_2.size = L11_2
  L11_2 = L3_1.center_widgets_in_container_h
  L12_2 = L5_2
  L13_2 = L8_2
  L14_2 = nil
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = math
  L11_2 = L11_2.max
  L12_2 = 180
  L13_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = A1_2.title
  L3_2.caption = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = 0
  L14_2 = 0
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.position = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L11_2
  L14_2 = L3_2.textSize
  L14_2 = L14_2.height
  L12_2 = L12_2(L13_2, L14_2)
  L3_2.size = L12_2
  L12_2 = L3_2.top
  L13_2 = L3_2.height
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 + L7_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = L11_2 - L9_2
  L14_2 = L14_2 / 2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L5_2.position = L13_2
  L13_2 = L5_2.height
  L13_2 = L12_2 + L13_2
  L12_2 = L13_2 + L7_2
  if L6_2 then
    L13_2 = A1_2.info_text
    if L13_2 then
      L6_2.visible = true
      L13_2 = A1_2.info_text
      L6_2.caption = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntPoint
      L14_2 = 0
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L6_2.position = L13_2
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = L11_2
      L15_2 = L6_2.textSize
      L15_2 = L15_2.height
      L13_2 = L13_2(L14_2, L15_2)
      L6_2.size = L13_2
      L13_2 = L6_2.height
      L13_2 = L12_2 + L13_2
      L12_2 = L13_2 + L7_2
  end
  elseif L6_2 then
    L6_2.visible = false
  end
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = 12
  L15_2 = 12
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.position = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L11_2
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L4_2.size = L13_2
  L13_2 = A0_2.root
  L13_2 = L13_2.widget
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L4_2.width
  L15_2 = L15_2 + 18
  L16_2 = L12_2 + 18
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.size = L14_2
end

L5_1.update_info = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
end

L5_1.close = L6_1
return L5_1
