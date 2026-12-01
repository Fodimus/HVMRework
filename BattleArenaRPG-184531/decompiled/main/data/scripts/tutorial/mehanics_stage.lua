local L0_185643 = require, "tutorial.base_stage"
local L0_185643, L1_185644 = L0_185643("tutorial.base_stage"), "tutorial.base_stage"
L1_185644 = require
L1_185644 = L1_185644("utils.common")
local L2_185645 = L1_185644.class, L0_185643
local L2_185645, L3_185646 = L2_185645(L0_185643), L0_185643

function L3_185646(A0_185647)
  local L3_185650 = L2_185645.baseclass._init
  L3_185650(A0_185647)
  local L2_185649 = A0_185647
  L3_185650 = {
    L2_185649,
    "CampaignScene"
  }
  L2_185649 = "MainScene"
  A0_185647._scene = L3_185650
end

L2_185645._init = L3_185646

function L3_185646(A0_185651, A1_185652)
  if A0_185651.patch_scenes then
    local L2_185653, L3_185654 = A0_185651.patch_scenes, A0_185651, A1_185652
    local L2_185653, L4_185655 = L2_185653(L3_185654, A1_185652), A1_185652
    if L2_185653 then
      A0_185651._scene = L2_185653
    end
  end
end

L2_185645.patch_scenes_data = L3_185646

function L3_185646(A0_185656, A1_185657)
  if A0_185656.check_marker == A1_185657.tutorial.check_marker then
    return false
  end
  if not A1_185657.tutorial:is_line_complete("intro") then
    return false
  end
  A0_185656:patch_scenes_data(A1_185657)
  if not L2_185645.baseclass.check_start(A0_185656, A1_185657) then
    return false
  end
  local L2_185658 = MyGUI.InputManager.getInstancePtr():getTopModalWidget()
  if L2_185658 then
    return false
  end
  local L3_185659, L4_185660 = A0_185656.check_mehanics_ready, A0_185656, A1_185657
  local L3_185659, L5_185661 = L3_185659(L4_185660, A1_185657), A1_185657
  L4_185660 = A1_185657.tutorial
  L4_185660 = L4_185660.check_marker
  A0_185656.check_marker = L4_185660
  return L3_185659
end

L2_185645.check_start = L3_185646

function L3_185646(A0_185662, ...)
  return false
end

L2_185645.check_mehanics_ready = L3_185646

function L3_185646(A0_185663)
  local L1_185664 = L2_185645.baseclass.start, A0_185663
  L1_185664(A0_185663)
  L1_185664 = require
  L1_185664 = L1_185664("client.context")
  L1_185664 = L1_185664.instance
  L1_185664:execute(require("model.commands").tutorial_complete({
    line = A0_185663._line,
    stage = A0_185663._next_stage
  }))
  local L2_185665 = log.debug, "[tutorial]"
  local L3_185666 = "[tutorial]", "start mechanic stage "
  local L5_185668 = "start mechanic stage ", A0_185663._line, A0_185663._stage
  local L5_185668, L6_185669 = L5_185668 .. A0_185663._line .. A0_185663._stage, A0_185663._line
  L2_185665(L3_185666, L5_185668)
end

L2_185645.start = L3_185646

function L3_185646(A0_185670)
  A0_185670._active = false
  local L1_185671 = log.debug, "[tutorial]"
  local L2_185672 = "[tutorial]", "end stage "
  local L4_185674 = "end stage ", A0_185670._line, A0_185670._stage
  local L4_185674, L5_185675 = L4_185674 .. A0_185670._line .. A0_185670._stage, A0_185670._line
  L1_185671(L2_185672, L4_185674)
end

L2_185645.complete = L3_185646
return L2_185645
