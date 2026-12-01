local L0_106421 = require, "utils.common"
local L0_106421, L1_106422 = L0_106421("utils.common"), "utils.common"
L1_106422 = require
L1_106422 = L1_106422("map.shared_building")
local L2_106423 = L0_106421.class, L1_106422
local L2_106423, L3_106424 = L2_106423(L1_106422), L1_106422

function L3_106424(A0_106425, ...)
  local L1_106426, L2_106427, L3_106428
  L1_106426 = L2_106423.baseclass
  L1_106426 = L1_106426._init
  L2_106427 = A0_106425
  L3_106428 = ...
  L1_106426(L2_106427, L3_106428)
end

L2_106423._init = L3_106424

function L3_106424(A0_106429)
  local L1_106430
  L1_106430 = A0_106429._skeleton
  A0_106429._skeleton = nil
  local L2_106431 = L2_106423.baseclass.build_outline, A0_106429
  L2_106431(A0_106429)
  local L3_106432 = A0_106429
  A0_106429._skeleton = L1_106430
end

L2_106423.build_outline = L3_106424

function L3_106424(A0_106433)
  local L1_106434
  L1_106434 = {}
  L1_106434.x = -490
  L1_106434.y = -150
  L1_106434.width = 130
  L1_106434.height = 180
  return L1_106434
end

L2_106423.get_delay_rect = L3_106424
return L2_106423
