local L0_76476 = require, "utils.common"
local L0_76476, L1_76477 = L0_76476("utils.common"), "utils.common"
L1_76477 = require
L1_76477 = L1_76477("battle.hero_button")
local L2_76478 = L0_76476.class, L1_76477
local L2_76478, L3_76479 = L2_76478(L1_76477), L1_76477

function L3_76479(A0_76480, ...)
  local L1_76481, L2_76482, L3_76483
  L1_76481 = L2_76478.baseclass
  L1_76481 = L1_76481._init
  L2_76482 = A0_76480
  L3_76483 = ...
  L1_76481(L2_76482, L3_76483)
end

L2_76478._init = L3_76479

function L3_76479()
  L1_76477.preload_resources()
end

L2_76478.preload_resources = L3_76479

function L3_76479(A0_76484)
  L2_76478.baseclass.dead(A0_76484)
  local L1_76485, L2_76486 = A0_76484._layout.findWidget, A0_76484._layout, "arrow"
  local L1_76485, L3_76487 = L1_76485(L2_76486, "arrow"), "arrow"
  if L1_76485 then
    L2_76486 = L1_76485.visible
    if L2_76486 then
      L1_76485.colour = "#808080"
    end
  end
end

L2_76478.dead = L3_76479
return L2_76478
