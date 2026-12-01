local L0_82740, L3_82743 = require, "utils.common"
L0_82740 = L0_82740(L3_82743)
L3_82743 = require
local L3_82743, L2_82742 = L3_82743("client.context"), "client.context"
L2_82742 = L0_82740.class
local L4_82744 = require("client.actions.action_with_btn")
L2_82742 = L2_82742(L4_82744, require("client.actions.action_with_btn"))
L2_82742.main_btn_layout = "ui/main/action_icon.layout"
L2_82742.priority = 6.2

function L4_82744(A0_82745)
  local L2_82746 = L2_82742.baseclass._init, A0_82745, "beginner_booster"
  L2_82746(A0_82745, "beginner_booster")
  local L3_82747 = A0_82745
end

L2_82742._init = L4_82744

function L4_82744(A0_82748)
  local L1_82749
  L1_82749 = L1_82741.instance
  L1_82749 = L1_82749.model
  L1_82749 = L1_82749.actions
  L1_82749 = L1_82749.beginner_booster
  if not L1_82749:is_prolongate() then
    local L2_82750 = require("window.actions.beginner_booster")()
    L2_82750:show()
    local L3_82751, L4_82752 = L2_82750.show, L2_82750
  end
end

L2_82742.on_click = L4_82744

function L4_82744(A0_82753)
  local L1_82754 = L2_82742.baseclass.get, A0_82753
  local L1_82754, L2_82755 = L1_82754(A0_82753), A0_82753
  L2_82755 = L1_82741.instance
  L2_82755 = L2_82755.model
  L2_82755 = L2_82755.actions
  L2_82755 = L2_82755.beginner_booster
  local L3_82756 = L1_82741.instance:server_time()
  if L2_82755:is_active(L3_82756) then
  else
    local L6_82759 = L2_82755:bonus_is_active(L3_82756)
    if L6_82759 then
      L6_82759 = L2_82755.is_prolongate
      local L6_82759, L5_82758 = L6_82759(L2_82755), L2_82755
      if L6_82759 then
        L6_82759 = TRSTR
        L6_82759 = L6_82759["action.beginner_booster.prolongate_text"]
        L1_82754.override_text = L6_82759
      else
        L6_82759 = TRSTR
        L6_82759 = L6_82759["action.beginner_booster.byu_text"]
        L1_82754.override_text = L6_82759
      end
    end
  end
  return L1_82754
end

L2_82742.get = L4_82744

function L4_82744(A0_82760)
  local L1_82761
  L1_82761 = L1_82741.instance
  L1_82761 = L1_82761.model
  L1_82761 = L1_82761.actions
  L1_82761 = L1_82761.beginner_booster
  local L2_82762 = L1_82741.instance:server_time()
  if not L1_82761:is_active(L2_82762) then
    local L5_82765 = L1_82761:bonus_is_active(L2_82762)
    if L5_82765 then
      L5_82765 = L1_82761.is_prolongate
      local L5_82765, L4_82764 = L5_82765(L1_82761), L1_82761
      L5_82765 = not L5_82765
    end
  end
  return L5_82765
end

L2_82742.need_show_btn = L4_82744
return L2_82742
