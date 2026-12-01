local L0_99525 = require, "utils.common"
local L0_99525, L1_99526 = L0_99525("utils.common"), "utils.common"
L1_99526 = require
local L1_99526, L2_99527 = L1_99526("isometric_battle.hero"), "isometric_battle.hero"
L2_99527 = require
L2_99527 = L2_99527("isometric_battle.goblin_hp_bar")
local L3_99528 = L0_99525.class, L1_99526
local L3_99528, L4_99529 = L3_99528(L1_99526), L1_99526

function L4_99529(A0_99530, A1_99531)
  local L2_99532, L5_99535 = L2_99527, false
  local L2_99532, L4_99534 = L2_99532(L5_99535, A0_99530), A0_99530
  A0_99530.bars = L2_99532
  if A1_99531 then
    L2_99532 = A0_99530.bars
    L2_99532 = L2_99532._transform
    L2_99532.ScaleX = -1
  end
  L2_99532 = A0_99530.bars
  L5_99535 = L2_99532
  L2_99532 = L2_99532.update_pos
  L4_99534 = A0_99530.pos_transform
  L4_99534 = L4_99534.TranslateX
  local L6_99536, L7_99537 = A0_99530.pos_transform.TranslateX, A0_99530:get_hp_pos()
  L2_99532(L5_99535, L4_99534, L6_99536, L7_99537, A0_99530:get_hp_pos())
end

L3_99528.initialize_bars = L4_99529

function L4_99529(A0_99538)
  ui_event_sound("snd_fang_ability_2")
  local L2_99539 = ui_event_sound
end

L3_99528.play_runaway_effect = L4_99529

function L4_99529(A0_99540)
  ui_event_sound("snd_fang_death_2")
  local L2_99541 = ui_event_sound
end

L3_99528.play_death_effect = L4_99529
return L3_99528
