local L0_300193, L4_300197, L5_300198 = require, "utils.common", nil
L0_300193 = L0_300193(L4_300197)
L4_300197 = require
L5_300198 = "utils.load_ui"
L4_300197 = L4_300197(L5_300198)
L5_300198 = require
L5_300198 = L5_300198("utils.animation")
local L3_300196 = L0_300193.class()

function L3_300196._init(A0_300199, A1_300200)
  A0_300199.layout = "ui/tournament/new_phase_alert.layout"
  A0_300199.root = assert(L1_300194.loadLayout({
    name = assert(A0_300199.layout),
    parent = A1_300200
  }))
  A0_300199.root.size = A1_300200.size
  local L2_300201 = Sandbox.ContainerBlend()
  local L3_300202, L4_300203 = A0_300199.root.findWidget, A0_300199.root, "animation"
  L3_300202 = L3_300202(L4_300203, "animation")
  L4_300203 = L2_300195.load_skeleton_animation
  L4_300203 = L4_300203({
    skelet = "/images/animations/tournament_request.nxa",
    scale = 0.25
  })
  A0_300199.root.Thread:AddThread(L4_300203.controller)
  A0_300199.root.Thread.Speed = 1.5
  A0_300199.skeleton = L4_300203
  local L5_300204 = A0_300199.skeleton.controller.StartAnimation, A0_300199.skeleton.controller, "Idle"
  L5_300204(A0_300199.skeleton.controller, "Idle", 0)
  L5_300204 = {
    L3_300202.width / 2 - 75,
    L3_300202.height / 2 - 85
  }
  L4_300203.transform.Translate = L5_300204
  local L6_300205, L7_300206 = L2_300201.AddObject, L2_300201, L4_300203.container
  L6_300205(L7_300206, L4_300203.container)
  local L8_300207 = L4_300203.container
  L3_300202.object = L2_300201
  A0_300199._state = "none"
end

function L3_300196.show(A0_300208, A1_300209)
  A0_300208.root.visible = true
  local L2_300210 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
  L2_300210 = L2_300210(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
  L2_300210.coef = 1.5
  MyGUI.ControllerManager.getInstancePtr():addItem(A0_300208.root, L2_300210)
  local L3_300211, L4_300212 = A0_300208.root.findWidget, A0_300208.root, "label"
  L3_300211 = L3_300211(L4_300212, "label")
  L4_300212 = L0_300193.format
  local L6_300214 = {
    TRSTR["tournament.repeats.phase_num"],
    phase = A1_300209
  }
  L4_300212 = L4_300212(L6_300214)
  L3_300211.caption = L4_300212
  A0_300208._state = "show"
  A0_300208._time = 0
end

function L3_300196.hide(A0_300215)
  if A0_300215._state ~= "show" then
    return
  end
  local L1_300216 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
  L1_300216 = L1_300216(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
  L1_300216.alpha = 0
  L1_300216.coef = 2
  local L2_300217, L3_300218 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_300215.root
  local L4_300219 = A0_300215.root, L1_300216
  L2_300217(L3_300218, L4_300219, L1_300216)
  local L5_300220 = L1_300216
  A0_300215._state = "hide"
end

function L3_300196.update(A0_300221, A1_300222)
  if A0_300221._state == "show" then
    A0_300221._time = A0_300221._time + A1_300222
    if not (A0_300221._time > L4_300197) then
      goto lbl_24
    end
    A0_300221:hide()
    local L2_300223, L3_300224 = A0_300221.hide, A0_300221
    repeat
      do break end -- pseudo-goto
      L2_300223 = A0_300221._state
      if L2_300223 == "hide" then
        L2_300223 = A0_300221.root
        L2_300223 = L2_300223.alpha
        if L2_300223 < 0.1 then
          L2_300223 = A0_300221.root
          L2_300223.visible = false
          A0_300221._state = "none"
        end
      end
    until true
  end
  ::lbl_24::
end

return L3_300196
