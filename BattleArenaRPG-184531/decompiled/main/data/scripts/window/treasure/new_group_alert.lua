local L0_302669, L3_302672, L4_302673 = require, "utils.common", nil
L0_302669 = L0_302669(L3_302672)
L3_302672 = require
L4_302673 = "utils.load_ui"
L3_302672 = L3_302672(L4_302673)
L4_302673 = L0_302669.class
L4_302673 = L4_302673()

function L4_302673._init(A0_302674, A1_302675)
  local L2_302676
  A0_302674.layout = "ui/treasure/update_alert.layout"
  local L2_302676, L3_302677 = assert, nil
  L3_302677 = L1_302670.loadLayout
  local L6_302680 = {}, assert(A0_302674.layout)
  L6_302680.name = assert(A0_302674.layout)
  L6_302680.parent = A1_302675
  L3_302677, L6_302680 = L3_302677(L6_302680)
  L2_302676 = L2_302676(L3_302677, L6_302680, L3_302677(L6_302680))
  A0_302674.root = L2_302676
  L2_302676 = A0_302674.root
  L3_302677 = A1_302675.size
  L2_302676.size = L3_302677
  A0_302674._state = "none"
end

function L4_302673.show(A0_302681, A1_302682)
  A0_302681.root.visible = true
  local L2_302683 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
  L2_302683 = L2_302683(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
  L2_302683.coef = 1.5
  local L3_302684, L4_302685 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_302681.root
  local L5_302686 = A0_302681.root, L2_302683
  L3_302684(L4_302685, L5_302686, L2_302683)
  local L6_302687 = L2_302683
  A0_302681._state = "show"
  A0_302681._time = 0
end

function L4_302673.hide(A0_302688)
  if A0_302688._state ~= "show" then
    return
  end
  local L1_302689 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
  L1_302689 = L1_302689(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
  L1_302689.alpha = 0
  L1_302689.coef = 2
  local L2_302690, L3_302691 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_302688.root
  local L4_302692 = A0_302688.root, L1_302689
  L2_302690(L3_302691, L4_302692, L1_302689)
  local L5_302693 = L1_302689
  A0_302688._state = "hide"
end

function L4_302673.update(A0_302694, A1_302695)
  if A0_302694._state == "show" then
    A0_302694._time = A0_302694._time + A1_302695
    if not (A0_302694._time > L3_302672) then
      goto lbl_24
    end
    A0_302694:hide()
    local L2_302696, L3_302697 = A0_302694.hide, A0_302694
    repeat
      do break end -- pseudo-goto
      L2_302696 = A0_302694._state
      if L2_302696 == "hide" then
        L2_302696 = A0_302694.root
        L2_302696 = L2_302696.alpha
        if L2_302696 < 0.1 then
          L2_302696 = A0_302694.root
          L2_302696.visible = false
          A0_302694._state = "none"
        end
      end
    until true
  end
  ::lbl_24::
end

return L4_302673
