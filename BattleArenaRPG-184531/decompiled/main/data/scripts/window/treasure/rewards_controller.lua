local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.rewards_fill"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.rewards_info_popup"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.money_get"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.counter"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()

function L11_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._tab = A1_2
  L3_2 = A1_2.window
  A0_2._window = L3_2
  L3_2 = A1_2._reskin
  A0_2._reskin = L3_2
  L3_2 = A1_2._reskin_icon
  A0_2._reskin_icon = L3_2
  L3_2 = A1_2._model
  A0_2._model = L3_2
  L3_2 = {}
  A0_2.rewards_collections = L3_2
  L3_2 = {}
  A0_2.widgets = L3_2
  A0_2.last_reward = 0
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = {}
  end
  A0_2.config = L3_2
end

L10_1._init = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  A0_2.scroll_w = A1_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "rewards_container"
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.container = L3_2
  L3_2 = A0_2._model
  L3_2 = L3_2.state
  L3_2 = L3_2.level
  A0_2.level = L3_2
  A0_2.disabled = A2_2
  L4_2 = A0_2
  L3_2 = A0_2.draw_rewards
  L3_2(L4_2)
end

L10_1.fill_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2._model
  L1_2 = L1_2.state
  L1_2 = L1_2.level
  L2_2 = A0_2.level
  if L1_2 == L2_2 then
    return
  end
  A0_2.level = L1_2
  L2_2 = A0_2.container
  L2_2 = L2_2.width
  L3_2 = A0_2._model
  L4_2 = L3_2
  L3_2 = L3_2.get_available_rewards
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.last_reward
  L4_2 = L4_2 + 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = A0_2._model
    L10_2 = L9_2
    L9_2 = L9_2.convert_drop_reward
    L11_2 = L2_1.instance
    L12_2 = L8_2
    L13_2 = L7_2
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    L11_2 = A0_2
    L10_2 = A0_2.add_reward
    L12_2 = L9_2
    L13_2 = L2_2
    L14_2 = true
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L2_2 = L10_2
  end
  L4_2 = #L3_2
  A0_2.last_reward = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.update_container_size
  L6_2 = L2_2
  L7_2 = true
  L4_2(L5_2, L6_2, L7_2)
end

L10_1.update_rewards = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  A0_2.rewards_collections = L1_2
  L1_2 = pairs
  L2_2 = A0_2.widgets
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = MyGUI
    L6_2 = L6_2.Gui
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.destroyWidget
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L1_2 = {}
  A0_2.widgets = L1_2
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.destroyAllChilds
  L1_2(L2_2)
  L1_2 = A0_2._model
  L2_2 = L1_2
  L1_2 = L1_2.get_available_rewards
  L1_2 = L1_2(L2_2)
  L2_2 = 0
  L3_2 = ipairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2._model
    L9_2 = L8_2
    L8_2 = L8_2.convert_drop_reward
    L10_2 = L2_1.instance
    L11_2 = L7_2
    L12_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L10_2 = A0_2
    L9_2 = A0_2.add_reward
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L2_2 = L9_2
  end
  L3_2 = #L1_2
  A0_2.last_reward = L3_2
  L3_2 = A0_2._model
  L4_2 = L3_2
  L3_2 = L3_2.is_ready
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A0_2._model
    L4_2 = L3_2
    L3_2 = L3_2.get_final_reward
    L3_2 = L3_2(L4_2)
    L4_2 = L5_1.extra_reward_type
    L4_2 = L4_2._tostring
    L5_2 = L3_2.type
    L4_2 = L4_2[L5_2]
    L3_2.string_type = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.add_reward
    L6_2 = L3_2
    L7_2 = L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L2_2 = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_container_size
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L10_1.draw_rewards = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = A1_2.string_type
  L5_2 = A1_2.id
  if L5_2 then
    L5_2 = L4_2
    L6_2 = "_"
    L7_2 = A1_2.id
    L4_2 = L5_2 .. L6_2 .. L7_2
  end
  L5_2 = nil
  L6_2 = nil
  L7_2 = A0_2.config
  L7_2 = L7_2.is_small
  if L7_2 then
    L7_2 = 40
    if L7_2 then
      goto lbl_18
    end
  end
  L7_2 = 60
  ::lbl_18::
  L8_2 = L2_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2._model
  L10_2 = L9_2
  L9_2 = L9_2.have_pass
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = 1
  L11_2 = ""
  if L9_2 then
    L12_2 = L9_1.treasure_settings
    L10_2 = L12_2.pass_multiplicator
    L11_2 = "#67EF54"
  end
  L12_2 = A1_2.amount
  L12_2 = L12_2 * L10_2
  A1_2.amount = L12_2
  L12_2 = A0_2.rewards_collections
  L12_2 = L12_2[L4_2]
  if L12_2 then
    L12_2 = A1_2.amount
    L13_2 = A0_2.rewards_collections
    A1_2 = L13_2[L4_2]
    if A3_2 then
      L13_2 = A1_2.amount
      if L13_2 then
        goto lbl_48
        L6_2 = L13_2 or L6_2
      end
    end
    L6_2 = nil
    ::lbl_48::
    L13_2 = A1_2.amount
    L13_2 = L13_2 + L12_2
    A1_2.amount = L13_2
    L13_2 = A0_2.widgets
    L5_2 = L13_2[L4_2]
  else
    L12_2 = A0_2.rewards_collections
    L12_2[L4_2] = A1_2
    L12_2 = A0_2.container
    L13_2 = L12_2
    L12_2 = L12_2.createWidget
    L14_2 = "Widget"
    L15_2 = "PanelEmpty"
    L16_2 = MyGUI
    L16_2 = L16_2.IntCoord
    L17_2 = A2_2
    L18_2 = 0
    L19_2 = L7_2
    L20_2 = L7_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L17_2 = MyGUI
    L17_2 = L17_2.Align
    L17_2 = L17_2()
    L18_2 = ""
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L5_2 = L12_2
    A2_2 = A2_2 + L7_2
    L12_2 = A0_2.widgets
    L12_2[L4_2] = L5_2
  end
  if L6_2 then
    L12_2 = L7_1
    L13_2 = {}
    L15_2 = L5_2
    L14_2 = L5_2.findWidget
    L16_2 = "x_value"
    L14_2 = L14_2(L15_2, L16_2)
    L13_2.object = L14_2
    L14_2 = A0_2._window
    L13_2.window = L14_2
    
    function L14_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = L11_2
      L2_3 = "x"
      L3_3 = L8_1.int_to_string
      L4_3 = A0_3
      L3_3 = L3_3(L4_3)
      L1_3 = L1_3 .. L2_3 .. L3_3
      return L1_3
    end
    
    L13_2.format = L14_2
    L12_2 = L12_2(L13_2)
    L14_2 = L12_2
    L13_2 = L12_2.set_value
    L15_2 = L6_2
    L13_2(L14_2, L15_2)
    L14_2 = L12_2
    L13_2 = L12_2.set_target
    L15_2 = A1_2.amount
    L13_2(L14_2, L15_2)
  else
    L12_2 = L1_1.fill_event_reward
    L13_2 = L5_2
    L14_2 = A1_2
    L15_2 = {}
    L16_2 = A0_2.config
    L16_2 = L16_2.is_small
    L15_2.is_small = L16_2
    L16_2 = A0_2._reskin_icon
    L15_2.reskin = L16_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L12_2.inheritsPick = false
    L13_2 = L4_1.get_reward_info
    L14_2 = A1_2
    L13_2 = L13_2(L14_2)
    L15_2 = L12_2
    L14_2 = L12_2.findWidget
    L16_2 = "x_value"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L11_2
    L16_2 = "x"
    L17_2 = L8_1.int_to_string
    L18_2 = A1_2.amount
    L17_2 = L17_2(L18_2)
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2.caption = L15_2
    L16_2 = L12_2
    L15_2 = L12_2.eventMouseButtonPressed
    
    function L17_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2._window
      L1_3 = L1_3.popup
      L2_3 = L1_3
      L1_3 = L1_3.show_on_widget
      L3_3 = A0_3
      L4_3 = L13_2.title
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L15_2(L16_2, L17_2)
  end
  return A2_2
end

L10_1.add_reward = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = 0
  L4_2 = A0_2.scroll_w
  L4_2 = L4_2.width
  if A1_2 < L4_2 then
    L5_2 = A0_2.container
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A1_2
    L8_2 = A0_2.container
    L8_2 = L8_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L4_2 - A1_2
    L6_2 = L6_2 / 2
    L5_2 = L5_2(L6_2)
    if A1_2 == 0 then
      L6_2 = A0_2.config
      L6_2 = L6_2.is_small
      if L6_2 then
        L6_2 = 40
        if L6_2 then
          goto lbl_29
        end
      end
      L6_2 = 60
      ::lbl_29::
      L5_2 = L5_2 - L6_2
    end
    L3_2 = L5_2
    L6_2 = A0_2.scroll_w
    L7_2 = MyGUI
    L7_2 = L7_2.IntSize
    L8_2 = L4_2
    L9_2 = A0_2.scroll_w
    L9_2 = L9_2.height
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.canvasSize = L7_2
  else
    L5_2 = A0_2.container
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A1_2
    L8_2 = A0_2.container
    L8_2 = L8_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.size = L6_2
    L5_2 = A0_2.scroll_w
    L6_2 = MyGUI
    L6_2 = L6_2.IntSize
    L7_2 = A1_2
    L8_2 = A0_2.scroll_w
    L8_2 = L8_2.height
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.canvasSize = L6_2
  end
  if A2_2 then
    L5_2 = A0_2._window
    L5_2 = L5_2.thread
    L6_2 = L5_2
    L5_2 = L5_2.AddThread
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2.container
      L0_3 = L0_3.left
      L1_3 = 0.5
      L2_3 = L3_2
      L2_3 = L2_3 - L0_3
      L2_3 = L2_3 / L1_3
      if L2_3 ~= 0 then
        L3_3 = 0
        while L1_3 > L3_3 do
          L4_3 = coroutine
          L4_3 = L4_3.yield
          L4_3 = L4_3()
          L3_3 = L3_3 + L4_3
          if L1_3 < L3_3 then
            L3_3 = L1_3
          end
          L4_3 = A0_2.container
          L5_3 = MyGUI
          L5_3 = L5_3.IntPoint
          L6_3 = L3_3 * L2_3
          L6_3 = L0_3 + L6_3
          L7_3 = 0
          L5_3 = L5_3(L6_3, L7_3)
          L4_3.position = L5_3
        end
      end
      L3_3 = A0_2.container
      L4_3 = MyGUI
      L4_3 = L4_3.IntPoint
      L5_3 = L3_2
      L6_3 = 0
      L4_3 = L4_3(L5_3, L6_3)
      L3_3.position = L4_3
    end
    
    L5_2(L6_2, L7_2)
  else
    L5_2 = A0_2.container
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L3_2
    L8_2 = 0
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
  end
end

L10_1.update_container_size = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.container
  L2_2 = L1_2
  L1_2 = L1_2.destroyAllChilds
  L1_2(L2_2)
  L1_2 = {}
  A0_2.rewards_collections = L1_2
  L1_2 = {}
  A0_2.widgets = L1_2
  A0_2.last_reward = 0
  L2_2 = A0_2
  L1_2 = A0_2.update_container_size
  L3_2 = 0
  L1_2(L2_2, L3_2)
end

L10_1.reset = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.widgets
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2.scroll_w
  L3_2 = L3_2.absolutePosition
  L4_2 = L3_2.left
  L5_2 = A0_2.scroll_w
  L5_2 = L5_2.width
  L5_2 = L4_2 + L5_2
  if L2_2 then
    L6_2 = L3_1.absolute_center
    L7_2 = L2_2
    L6_2 = L6_2(L7_2)
    L7_2 = L6_2[1]
    if L4_2 > L7_2 then
      L7_2 = {}
      L8_2 = L4_2
      L9_2 = L3_2.top
      L10_2 = L2_2.height
      L10_2 = L10_2 / 2
      L9_2 = L9_2 + L10_2
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      return L7_2
    else
      L7_2 = L6_2[1]
      if L5_2 < L7_2 then
        L7_2 = {}
        L8_2 = L5_2
        L9_2 = L3_2.top
        L10_2 = L2_2.height
        L10_2 = L10_2 / 2
        L9_2 = L9_2 + L10_2
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        return L7_2
      else
        return L6_2
      end
    end
  else
    L2_2 = A0_2.container
    L6_2 = A0_2.scroll_w
    L6_2 = L6_2.scroll
    L7_2 = {}
    L8_2 = L2_2.absolutePosition
    L8_2 = L8_2.left
    L9_2 = L2_2.width
    L8_2 = L8_2 + L9_2
    L8_2 = L8_2 - L6_2
    L9_2 = L2_2.absolutePosition
    L9_2 = L9_2.top
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = {}
    L9_2 = math
    L9_2 = L9_2.min
    L10_2 = L7_2[1]
    L11_2 = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L7_2[2]
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    return L8_2
  end
end

L10_1.get_drop_position = L11_1
L11_1 = L0_1.class
L11_1 = L11_1()

function L12_1(A0_2, A1_2)
  A0_2.value = A1_2
  A0_2.total = A1_2
end

L11_1._init = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.value
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.total
  L5_2 = A1_2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.value = L2_2
end

L11_1.accept = L12_1
return L10_1
