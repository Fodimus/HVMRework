local L0_84637, L4_84641 = require, "client.context"
L0_84637 = L0_84637(L4_84641)
L4_84641 = require
local L4_84641, L2_84639 = L4_84641("utils.common"), "utils.common"
L2_84639 = require
local L2_84639, L3_84640 = L2_84639("model.defs"), "model.defs"
L3_84640 = L4_84641.class
local L5_84642 = require("client.actions.action_with_btn")
L3_84640 = L3_84640(L5_84642, require("client.actions.action_with_btn"))
L3_84640.main_btn_layout = "ui/main/action_icon.layout"
L5_84642 = L4_84641.class
local L6_84643 = require("client.actions.action_btn")
L5_84642 = L5_84642(L6_84643, require("client.actions.action_btn"))
L3_84640.btn = L5_84642
L3_84640.priority = 14

function L5_84642(A0_84644)
  local L2_84645 = L3_84640.baseclass._init, A0_84644, "return_reward"
  L2_84645(A0_84644, "return_reward")
  local L3_84646 = A0_84644
end

L3_84640._init = L5_84642

function L5_84642(A0_84647)
  local L1_84648 = A0_84647:get()
  if L1_84648.active then
  else
    local L2_84649 = L1_84648.accepted
    if L1_84648.accepted then
      L2_84649 = require
      L2_84649 = L2_84649("window.actions.return_reward_bonus")
      local L3_84650 = L2_84649()
      L3_84650:show()
      local L4_84651, L5_84652 = L3_84650.show, L3_84650
    end
  end
end

L3_84640.on_click = L5_84642

function L5_84642(A0_84653)
  local L1_84654 = A0_84653:get()
  local L2_84655 = L1_84654.active
  if L1_84654.active then
    L2_84655 = require
    L2_84655 = L2_84655("window.heroes_info.heroes_info_modal")
    local L3_84656 = L2_84655()
    L3_84656:show()
    local L4_84657, L5_84658 = L3_84656.show, L3_84656
  end
end

L3_84640.on_action_click = L5_84642

function L5_84642(A0_84659)
  local L1_84660, L2_84661 = A0_84659:get(), A0_84659
  L2_84661 = L1_84660.active
  L2_84661 = L2_84661 and L1_84660.completed
  L2_84661 = not L2_84661 or L1_84660.accepted
  return L2_84661
end

L3_84640.need_show_btn = L5_84642

function L5_84642(A0_84662)
  local L1_84663 = L3_84640.baseclass.get, A0_84662
  local L1_84663, L2_84664 = L1_84663(A0_84662), A0_84662
  L2_84664 = L1_84663.hero_id
  if L2_84664 then
    L2_84664 = L2_84639
    L2_84664 = L2_84664.get_unit_icon
    local L6_84668 = L2_84664
    L2_84664 = L2_84664(L6_84668, L1_84663.hero_id, L0_84637.instance:server_time())
    L6_84668 = "avatar/"
    local L4_84666 = L2_84664, ".jpg"
    local L6_84668, L5_84667 = L6_84668 .. L4_84666 .. ".jpg", ".jpg"
    L1_84663.icon = L6_84668
  end
  L2_84664 = L1_84663.unlimited_skillpoints
  if L2_84664 then
    L2_84664 = TRSTR
    L2_84664 = L2_84664["action.return_reward_skills.title"]
    L1_84663.override_title = L2_84664
    L2_84664 = TRSTR
    L2_84664 = L2_84664["action.return_reward_skills.text"]
    L1_84663.override_text = L2_84664
  else
    L1_84663.skip_actions_window = true
  end
  return L1_84663
end

L3_84640.get = L5_84642

function L5_84642(A0_84669, A1_84670, A2_84671)
  local L3_84672
  L3_84672 = L0_84637.instance
  L3_84672 = L3_84672.model
  L3_84672 = L3_84672.actions
  L3_84672 = L3_84672.get
  local L7_84676 = L3_84672
  L3_84672 = A2_84671 or L3_84672(L7_84676, "return_reward", L0_84637.instance:server_time())
  L7_84676 = A1_84670.findWidget
  L7_84676 = L7_84676(A1_84670, "bonus_panel")
  L7_84676.visible = L3_84672.active
  L7_84676 = A1_84670.findWidget
  L7_84676 = L7_84676(A1_84670, "x_value")
  local L5_84674 = "x", L2_84639.action_settings
  local L5_84674, L6_84675 = L5_84674 .. L2_84639.action_settings.action_return_reward_x_value, L2_84639.action_settings.action_return_reward_x_value
  L7_84676.caption = L5_84674
end

L3_84640.additional_gui_setup = L5_84642
L5_84642 = L3_84640.btn

function L6_84643(A0_84677, A1_84678, A2_84679)
  L3_84640.btn.baseclass.update(A0_84677, A1_84678, A2_84679)
  local L6_84682 = L3_84640.btn.baseclass.update
  L6_84682 = A0_84677._layout
  if L6_84682 then
    L6_84682 = A0_84677._prev_active
    if L6_84682 then
      L6_84682 = A0_84677._prev_active
      if L6_84682 == A1_84678.active then
        goto lbl_24
      end
    end
    L6_84682 = L3_84640
    L6_84682 = L6_84682.additional_gui_setup
    L6_84682(L6_84682, A0_84677._layout)
    local L5_84681 = L6_84682
    L6_84682 = A1_84678.active
    A0_84677._prev_active = L6_84682
  end
  ::lbl_24::
end

L5_84642.update = L6_84643
return L3_84640
