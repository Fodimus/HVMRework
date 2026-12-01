local L0_188719, L5_188724, L6_188725 = require, "utils.common", nil
L0_188719 = L0_188719(L5_188724)
L5_188724 = require
L6_188725 = "ui.anim.icon"
L5_188724 = L5_188724(L6_188725)
L6_188725 = require
L6_188725 = L6_188725("ui.drop_target")
local L3_188722 = L0_188719.class, L6_188725
local L3_188722, L4_188723 = L3_188722(L6_188725), L6_188725
L4_188723 = 0.3

function L3_188722._init(A0_188726, A1_188727)
  local L3_188728 = L3_188722.baseclass._init, A0_188726, A1_188727
  L3_188728(A0_188726, A1_188727)
  local L4_188729 = A0_188726
end

function L3_188722.start_drop(A0_188730, A1_188731)
  log.debug("resource anim info", "hidden_drop_target:start_drop")
  if A0_188730._root then
    A0_188730._drop_count = A0_188730._drop_count + 1
    if A0_188730._drop_count == 1 then
      A0_188730._root.visible = true
      A0_188730._root.alpha = 0
      local L2_188732 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
      L2_188732 = L2_188732(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
      L2_188732.alpha = 1
      L2_188732.coef = 1 / L4_188723
      local L3_188733 = MyGUI.ControllerManager.getInstancePtr().addItem, MyGUI.ControllerManager.getInstancePtr(), A0_188730._root
      L3_188733(MyGUI.ControllerManager.getInstancePtr(), A0_188730._root, L2_188732)
      L3_188733 = L1_188720.animate_widget
      local L4_188734 = A0_188730._root, nil
      local L5_188735 = nil, 1.1
      L3_188733(L4_188734, L5_188735, 1.1)
      local L6_188736 = 1.1
    end
  end
end

function L3_188722.end_drop(A0_188737)
  log.debug("resource anim info", "hidden_drop_target:end_drop")
  if A0_188737._root then
    A0_188737._drop_count = A0_188737._drop_count - 1
    if A0_188737._drop_count == 0 then
      local L1_188738 = MyGUI.ControllerManager.getInstancePtr().createItem, MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha"
      L1_188738 = L1_188738(MyGUI.ControllerManager.getInstancePtr(), "ControllerFadeAlpha")
      L1_188738.alpha = 0
      L1_188738.coef = 1 / L5_188724
      L1_188738:eventPostAction(function(A0_188743, A1_188744)
        local L2_188745
        L2_188745 = A0_188737._root
        L2_188745.visible = false
      end)
      MyGUI.ControllerManager.getInstancePtr():addItem(A0_188737._root, L1_188738)
      local L2_188739 = A0_188737._root.isUserString, A0_188737._root, "EndDropSound"
      L2_188739 = L2_188739(A0_188737._root, "EndDropSound")
      if L2_188739 then
        L2_188739 = ui_event_sound
        local L3_188740, L4_188741 = A0_188737._root.getUserString, A0_188737._root, "EndDropSound"
        local L3_188740, L4_188741, L5_188742 = L3_188740(L4_188741, "EndDropSound")
        L2_188739(L3_188740, L4_188741, L5_188742)
      end
    end
  end
end

return L3_188722
