local L0_1, L1_1, L2_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = L0_1.class
L1_1 = L1_1()

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2._window = A1_2
  L2_2 = assert
  L3_2 = A0_2._layout
  L4_2 = "need layout"
  L2_2(L3_2, L4_2)
end

L1_1._init = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2._layout
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  A0_2._layout = L2_2
end

L1_1.load_ui = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._layout
  L3_2.size = A1_2
end

L1_1.resize = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._layout
  L3_2 = {}
  L4_2 = 0
  L5_2 = A1_2
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.position = L3_2
  L2_2 = A0_2._layout
  L2_2 = L2_2.height
  L2_2 = A1_2 + L2_2
  return L2_2
end

L1_1.set_y_pos = L2_1

function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.destroyWidget
  L3_2 = A0_2._layout
  L1_2(L2_2, L3_2)
  A0_2._layout = nil
end

L1_1.destroy_ui = L2_1

function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L1_1.update_data = L2_1

function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._window
  L1_2 = L1_2.guild_info_controller
  L2_2 = L1_2
  L1_2 = L1_2.is_my_guild
  return L1_2(L2_2)
end

L1_1.is_my_guild = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = false
  L4_2 = "need implement"
  L2_2(L3_2, L4_2)
end

L1_1.get_container = L2_1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = false
  return L3_2
end

L1_1.need_create = L2_1

function L2_1(A0_2, A1_2)
end

L1_1.update = L2_1

function L2_1(A0_2)
  local L1_2
end

L1_1.on_close = L2_1
return L1_1
