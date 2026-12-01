local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L0_1.__index = L0_1
L1_1 = "gdpr_erasure_modal"
L2_1 = require
L3_1 = "loader.protocol"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  A0_2._scene = A1_2
  A0_2._data = A2_2
  A0_2.complete = false
end

L0_1._init = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "show game GDPR erasure modal"
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = 310
  L3_2 = 180
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  L2_2 = {}
  L2_2.self = A0_2
  L3_2 = {}
  L3_2.size = L1_2
  L2_2.window = L3_2
  L3_2 = A0_2._scene
  L3_2 = L3_2.ui
  L4_2 = L3_2
  L3_2 = L3_2.msg_create_message_box
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._scene
  L3_2 = L3_2.ui
  L4_2 = L3_2
  L3_2 = L3_2.make_textbox
  L5_2 = A0_2.container
  L6_2 = {}
  L7_2 = 20
  L8_2 = 10
  L9_2 = 270
  L10_2 = 20
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L7_2 = fonts
  L7_2 = L7_2.main_12
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L4_2 = A0_2._data
  L4_2 = L4_2.caption
  L3_2.Text = L4_2
  L4_2 = L3_2.Pos
  L4_2 = L4_2.y
  L5_2 = L3_2.Size
  L5_2 = L5_2.h
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 + 15
  L5_2 = A0_2._scene
  L5_2 = L5_2.ui
  L6_2 = L5_2
  L5_2 = L5_2.make_textbox
  L7_2 = A0_2.container
  L8_2 = {}
  L9_2 = 20
  L10_2 = L4_2
  L11_2 = 270
  L12_2 = 90
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L9_2 = fonts
  L9_2 = L9_2.main_10
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2._data
  L6_2 = L6_2.time_left
  L7_2 = A0_2._data
  L7_2 = L7_2.text
  L9_2 = L7_2
  L8_2 = L7_2.gsub
  L10_2 = "${time}"
  L12_2 = A0_2
  L11_2 = A0_2.format_time
  L13_2 = L6_2
  L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2, L13_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L5_2.Text = L8_2
  L8_2 = L5_2.Size
  L8_2 = L8_2.h
  L4_2 = L4_2 + L8_2
  L8_2 = Sandbox
  L8_2 = L8_2.LuaThread
  
  function L9_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    while true do
      L0_3 = coroutine
      L0_3 = L0_3.yield
      L0_3 = L0_3()
      L1_3 = L6_2
      L1_3 = L1_3 - L0_3
      L6_2 = L1_3
      L1_3 = L7_2
      L2_3 = L1_3
      L1_3 = L1_3.gsub
      L3_3 = "${time}"
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.format_time
      L6_3 = L6_2
      L4_3, L5_3, L6_3 = L4_3(L5_3, L6_3)
      L1_3 = L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
      L5_2.Text = L1_3
      L1_3 = L6_2
      if L1_3 < 0 then
        L1_3 = application
        L1_3 = L1_3.app
        L2_3 = L1_3
        L1_3 = L1_3.Restart
        L1_3(L2_3)
      end
    end
  end
  
  L8_2 = L8_2(L9_2)
  A0_2._timer_thread = L8_2
  L8_2 = application
  L8_2 = L8_2.thread
  L9_2 = L8_2
  L8_2 = L8_2.AddThread
  L10_2 = A0_2._timer_thread
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.set_height
  L10_2 = L4_2 + 64
  L8_2(L9_2, L10_2)
  L8_2 = {}
  L9_2 = L1_2[1]
  L9_2 = L9_2 - 130
  L9_2 = L9_2 / 2
  L10_2 = L1_2[2]
  L10_2 = L10_2 - 32
  L10_2 = L10_2 - 10
  L11_2 = 130
  L12_2 = 32
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L9_2 = A0_2._scene
  L9_2 = L9_2.ui
  L10_2 = L9_2
  L9_2 = L9_2.make_button
  L11_2 = A0_2.container
  L12_2 = L8_2
  L13_2 = A0_2._data
  L13_2 = L13_2.cancel_button
  L14_2 = A0_2._scene
  L14_2 = L14_2.images
  L14_2 = L14_2.button_green
  L15_2 = fonts
  L15_2 = L15_2.main_12
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  
  function L10_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_cancel_delete
    L0_3(L1_3)
  end
  
  L9_2.on_up = L10_2
  L11_2 = A0_2
  L10_2 = A0_2.add_button
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
end

L0_1.show = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 < 3600 then
    L2_2 = TRSTR
    L2_2 = L2_2["time.mm"]
    L3_2 = L2_2
    L2_2 = L2_2.gsub
    L4_2 = "${mm}"
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "%d"
    L7_2 = A1_2 / 60
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  elseif A1_2 < 86400 then
    L2_2 = TRSTR
    L2_2 = L2_2["time.hh"]
    L3_2 = L2_2
    L2_2 = L2_2.gsub
    L4_2 = "${hh}"
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "%d"
    L7_2 = A1_2 / 3600
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  else
    L2_2 = TRSTR
    L2_2 = L2_2["time.dd_hh"]
    L3_2 = L2_2
    L2_2 = L2_2.gsub
    L4_2 = "${dd}"
    L5_2 = math
    L5_2 = L5_2.floor
    L6_2 = A1_2 / 86400
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    L3_2 = L2_2
    L2_2 = L2_2.gsub
    L4_2 = "${hh}"
    L5_2 = string
    L5_2 = L5_2.format
    L6_2 = "%d"
    L7_2 = A1_2 % 86400
    L7_2 = L7_2 / 3600
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  end
end

L0_1.format_time = L3_1

function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.input_blocked
  if L1_2 then
    return
  end
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = L1_1
  L3_2 = "on cancel delete request"
  L1_2(L2_2, L3_2)
  A0_2.input_blocked = true
  L1_2 = application
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_1
    L1_3 = L0_3
    L0_3 = L0_3.post
    L2_3 = "user_gdpr_erasure"
    L3_3 = {}
    L3_3.action = "cancel_delete"
    L4_3 = application
    L4_3 = L4_3.profile
    L4_3 = L4_3.user_id
    L3_3.user = L4_3
    L4_3 = L2_1
    L5_3 = L4_3
    L4_3 = L4_3.get_platform
    L4_3 = L4_3(L5_3)
    L3_3.platform = L4_3
    L4_3 = true
    L0_3, L1_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    A0_2.complete = true
    if L0_3 then
      L2_3 = json
      L2_3 = L2_3.decode
      L3_3 = L0_3
      L2_3 = L2_3(L3_3)
      L0_3 = L2_3
    end
    if L0_3 then
      L2_3 = L0_3.status
      if L2_3 == "ok" then
        L2_3 = log
        L2_3 = L2_3.info
        L3_3 = L1_1
        L4_3 = "status is \"ok\", restart the game"
        L2_3(L3_3, L4_3)
        L2_3 = application
        L2_3 = L2_3.app
        L3_3 = L2_3
        L2_3 = L2_3.Restart
        L2_3(L3_3)
      end
    end
    L2_3 = log
    L2_3 = L2_3.info
    L3_3 = L1_1
    L4_3 = "failed, continue with error"
    L5_3 = L1_3 or L5_3
    if not L1_3 then
      L5_3 = L0_3
    end
    L2_3(L3_3, L4_3, L5_3)
    L2_3 = application
    L2_3 = L2_3.thread
    L3_3 = L2_3
    L2_3 = L2_3.RemoveThread
    L4_3 = A0_2._timer_thread
    L2_3(L3_3, L4_3)
  end
  
  L1_2(L2_2, L3_2)
end

L0_1.on_cancel_delete = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = setmetatable
  L3_2 = {}
  L4_2 = L0_1
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  return L2_2
end

L0_1.create = L3_1
return L0_1
