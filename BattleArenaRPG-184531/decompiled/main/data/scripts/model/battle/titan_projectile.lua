local L0_124457 = require, "utils.common"
local L0_124457, L1_124458 = L0_124457("utils.common"), "utils.common"
L1_124458 = require
L1_124458 = L1_124458("model.battle.projectile")
local L2_124459 = L0_124457.class, L1_124458
local L2_124459, L3_124460 = L2_124459(L1_124458), L1_124458

function L3_124460(A0_124461, A1_124462)
  local L3_124463 = L2_124459.baseclass._init, A0_124461, A1_124462
  L3_124463(A0_124461, A1_124462)
  local L4_124464 = A0_124461
  L3_124463 = A1_124462.unit
  A0_124461.source = L3_124463
end

L2_124459._init = L3_124460

function L3_124460(A0_124465, A1_124466)
  local L2_124467
  L2_124467 = A0_124465.skill
  L2_124467 = L2_124467.def
  L2_124467 = L2_124467.aoe_origin
  if L2_124467 ~= "" then
    A0_124465.skill:take_effect_at(A1_124466.position, A0_124465.source)
  else
    local L3_124468, L4_124469 = A0_124465.skill.take_effect_on, A0_124465.skill, A1_124466
    local L5_124470 = A1_124466, A0_124465.source
    L3_124468(L4_124469, L5_124470, A0_124465.source)
    local L6_124471 = A0_124465.source
  end
  L3_124468 = A0_124465.affect_times
  L4_124469 = A0_124465.affect_times
  L4_124469 = L4_124469[A1_124466]
  L4_124469 = L4_124469 or 0
  L4_124469 = L4_124469 + 1
  L3_124468[A1_124466] = L4_124469
end

L2_124459.hit = L3_124460

function L3_124460(A0_124472)
  local L2_124473 = A0_124472.skill.take_effect_at, A0_124472.skill, A0_124472.position
  local L3_124474 = A0_124472.skill, A0_124472.position, A0_124472.source
  L2_124473(L3_124474, A0_124472.position, A0_124472.source)
  local L4_124475 = A0_124472.position
end

L2_124459.take_effect_at_position = L3_124460
return L2_124459
