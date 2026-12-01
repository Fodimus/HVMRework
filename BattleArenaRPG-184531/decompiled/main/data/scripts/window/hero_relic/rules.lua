local L0_262084 = require, "utils.common"
local L0_262084, L1_262085 = L0_262084("utils.common"), "utils.common"
L1_262085 = require
L1_262085 = L1_262085("ui.modal_base")
local L2_262086 = L0_262084.class, L1_262085
local L2_262086, L3_262087 = L2_262086(L1_262085), L1_262085
L2_262086.name = "relic_rules"
L2_262086.parent_visible = true

function L3_262087(A0_262088)
  L2_262086.baseclass._init(A0_262088)
  local L2_262089 = L2_262086.baseclass._init
  A0_262088.layout = "ui/titans/rules_window.layout"
end

L2_262086._init = L3_262087

function L3_262087(A0_262090)
  L2_262086.baseclass.on_show(A0_262090)
  local L4_262094 = A0_262090.root, MyGUI.IntSize(300, 320)
  L4_262094.size = MyGUI.IntSize(300, 320)
  L4_262094 = A0_262090.root
  L4_262094 = L4_262094.findWidget
  L4_262094 = L4_262094(L4_262094, "wnd_caption")
  L4_262094.caption = TRSTR["relic_socket.rules.title"]
  L4_262094 = A0_262090.fill_data
  L4_262094(A0_262090)
  local L2_262092 = A0_262090
end

L2_262086.on_show = L3_262087

function L3_262087(A0_262095)
  L5_262100 = A0_262095.root
  local L4_262099, L5_262100, L6_262101, L7_262102 = A0_262095.root.findWidget, A0_262095.root, nil, nil
  L6_262101 = "scroll_area"
  L4_262099 = L4_262099(L5_262100, L6_262101)
  L5_262100 = L4_262099.width
  L6_262101 = 0
  L7_262102 = L5_262100 - 12
  local L8_262103 = 6 + L2_262086.create_text_widget(L4_262099, L6_262101, 6, L7_262102, "nx_label_h4_ol", TRSTR["relic_socket.rules.descr"]).height + 4, 4, L2_262086.create_text_widget(L4_262099, L6_262101, 6, L7_262102, "nx_label_h4_ol", TRSTR["relic_socket.rules.descr"]), MyGUI.IntSize, L4_262099.canvasSize
  L4_262099.canvasSize = MyGUI.IntSize(L4_262099.canvasSize.width, L8_262103)
  local L11_262106 = 4, L2_262086.create_text_widget(L4_262099, L6_262101, 6, L7_262102, "nx_label_h4_ol", TRSTR["relic_socket.rules.descr"]), 320, A0_262095.root, MyGUI.IntSize, A0_262095.root.width, math
  local L12_262107 = L2_262086.create_text_widget(L4_262099, L6_262101, 6, L7_262102, "nx_label_h4_ol", TRSTR["relic_socket.rules.descr"]), 320, A0_262095.root, MyGUI.IntSize, A0_262095.root.width, math.min, 320
  local L13_262108 = 320, A0_262095.root, MyGUI.IntSize, A0_262095.root.width, math.min, 320, L8_262103 + 42
  local L14_262109 = A0_262095.root
  L14_262109.size = MyGUI.IntSize(A0_262095.root.width, math.min(320, L8_262103 + 42 + 12))
  L14_262109 = A0_262095.root
  L14_262109 = L14_262109.size
  L14_262109 = L14_262109.height
  if L13_262108 >= L14_262109 then
    L4_262099.manualScroll = false
  end
  L14_262109 = A0_262095.center_root
  L14_262109(A0_262095)
end

L2_262086.fill_data = L3_262087

function L3_262087(A0_262110, A1_262111, A2_262112, A3_262113, A4_262114, A5_262115)
  local L6_262116 = A0_262110.createWidget, A0_262110, "TextWidget"
  local L13_262123 = A0_262110, "TextWidget", A4_262114, MyGUI.IntCoord, A1_262111, A2_262112, A3_262113, 10
  local L14_262124 = "TextWidget", A4_262114, MyGUI.IntCoord(A1_262111, A2_262112, A3_262113, 10)
  L6_262116 = L6_262116(L13_262123, L14_262124, A4_262114, MyGUI.IntCoord(A1_262111, A2_262112, A3_262113, 10), MyGUI.Align(), "")
  L14_262124 = L6_262116
  L13_262123 = L6_262116.setProperty
  L13_262123(L14_262124, "WordWrap", "true")
  L6_262116.caption = A5_262115
  L13_262123 = MyGUI
  L13_262123 = L13_262123.IntSize
  L14_262124 = L6_262116.width
  local L13_262123, L9_262119 = L13_262123(L14_262124, L6_262116.textSize.height), L6_262116.textSize.height
  L6_262116.size = L13_262123
  return L6_262116
end

L2_262086.create_text_widget = L3_262087
return L2_262086
