local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = L1_1.class
L3_1 = require
L4_1 = "client.actions.action_with_btn"
L3_1, L4_1 = L3_1(L4_1)
L2_1 = L2_1(L3_1, L4_1)
L2_1.main_btn_layout = "ui/main/action_icon.layout"
L2_1.priority = 13.5

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "quantum_converter"
  L1_2(L2_2, L3_2)
end

L2_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L0_1.instance
    L2_2 = L2_2.model
    L2_2 = L2_2.actions
    L2_2 = L2_2.quantum_converter
    L3_2 = L2_2
    L2_2 = L2_2.need_give_stone
    L4_2 = L0_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "quantum_converter_start opened by click"
      L2_2(L3_2)
      L2_2 = require
      L3_2 = "window.actions.quantum_converter.quantum_converter_start"
      L2_2 = L2_2(L3_2)
      L2_2 = L2_2()
      L4_2 = L2_2
      L3_2 = L2_2.show
      L3_2(L4_2)
    else
      L2_2 = require
      L3_2 = "window.actions.quantum_converter.quantum_converter"
      L2_2 = L2_2(L3_2)
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.show
      L2_2(L3_2)
    end
  end
end

L2_1.on_click = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.quantum_converter
  L3_2 = L2_2
  L2_2 = L2_2.get_actual_reward
  L2_2 = L2_2(L3_2)
  L3_2 = L0_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.converter_stone
  L4_2 = L2_2 or L4_2
  L4_2 = L2_2 or L3_2 ~= 0
  L1_2.need_notification = L4_2
  return L1_2
end

L2_1.get = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L2_1.need_show_btn = L3_1
return L2_1
