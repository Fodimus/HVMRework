local L0_240665 = require, "utils.common"
local L0_240665, L1_240666 = L0_240665("utils.common"), "utils.common"
L1_240666 = require
local L1_240666, L2_240667 = L1_240666("utils.animation"), "utils.animation"
L2_240667 = require
local L2_240667, L3_240668 = L2_240667("battle.unit"), "battle.unit"
L3_240668 = require
L3_240668 = L3_240668("window.dungeon.unit")
local L4_240669 = L0_240665.class, L3_240668
local L4_240669, L5_240670 = L4_240669(L3_240668), L3_240668
L5_240670 = battle
L5_240670 = L5_240670.HeroContainer
if L5_240670 then
  L5_240670 = battle
  L5_240670 = L5_240670.HeroContainer
  L4_240669.container_class = L5_240670
else
  L5_240670 = Sandbox
  L5_240670 = L5_240670.ContainerShader
  L4_240669.container_class = L5_240670
end

function L5_240670(A0_240671, A1_240672, A2_240673)
  local L4_240674 = L4_240669.baseclass._init, A0_240671, A1_240672
  local L5_240675 = A0_240671, A1_240672, A2_240673
  L4_240674(L5_240675, A1_240672, A2_240673)
  local L6_240676 = A1_240672
end

L4_240669._init = L5_240670

function L5_240670(A0_240677)
  do return A0_240677.scene:get_start_pet_pos() end
  local L2_240678 = A0_240677.scene.get_start_pet_pos
end

L4_240669.get_start_pos = L5_240670

function L5_240670(A0_240679)
  local L1_240680, L2_240681 = A0_240679.scene:get_unit_scale(), A0_240679.scene
  L2_240681 = L1_240666.play_skeleton_animation
  local L2_240681, L3_240682 = L2_240681({
    skelet = "/images/animations/pet_loading.nxa",
    scale = 0.15 * L1_240680,
    play = {"Idle"},
    thread = A0_240679.thread or application.thread,
    dnt_remove = true
  }), {
    skelet = "/images/animations/pet_loading.nxa",
    scale = 0.15 * L1_240680,
    play = {"Idle"},
    thread = A0_240679.thread or application.thread,
    dnt_remove = true
  }
  A0_240679.busy_indicator = L2_240681
  A0_240679.busy_indicator_action = "Idle"
  L3_240682 = L2_240667.attach_load_bar
  local L4_240683 = L2_240681, A0_240679.thread
  L3_240682(L4_240683, A0_240679.thread)
  local L5_240684 = A0_240679.thread
  L3_240682 = L2_240681.container
  return L3_240682
end

L4_240669.create_busy = L5_240670
return L4_240669
