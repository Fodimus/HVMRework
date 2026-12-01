local L0_155342 = require, "model.spaceport_hero"
local L0_155342, L1_155343 = L0_155342("model.spaceport_hero"), "model.spaceport_hero"
L1_155343 = require
local L1_155343, L2_155344 = L1_155343("model.mercenary"), "model.mercenary"
L2_155344 = require
L2_155344 = L2_155344("utils.common")
local L3_155345 = L2_155344.class, L0_155342
local L3_155345, L4_155346 = L3_155345(L0_155342), L0_155342
L4_155346 = L3_155345.is_exist
L3_155345.is_exist = L4_155346
L4_155346 = L3_155345.is_active
L3_155345.is_active = L4_155346
L4_155346 = L3_155345.setup
L3_155345.setup = L4_155346
L4_155346 = L3_155345.use
L3_155345.use = L4_155346

function L4_155346(A0_155347, A1_155348)
  local L3_155349 = L1_155343.setup, A0_155347, A1_155348
  L3_155349(A0_155347, A1_155348)
  local L4_155350 = A0_155347
  A0_155347.hp_percent = 0
  A0_155347.mp_percent = 0
end

L3_155345.setup = L4_155346

function L4_155346(A0_155351)
  local L1_155352 = L1_155343.dump, A0_155351
  L1_155352 = L1_155352(A0_155351)
  local L2_155353, L3_155354 = A0_155351:get_hp_percent(), A0_155351
  L1_155352.hp_percent = L2_155353
  L2_155353 = A0_155351.mp_percent
  L1_155352.mp_percent = L2_155353
  L2_155353 = A0_155351.is_dead
  if L2_155353 then
    L2_155353 = A0_155351.is_dead
    L2_155353 = L2_155353 == 1
  end
  L1_155352.is_dead = L2_155353
  return L1_155352
end

L3_155345.dump = L4_155346

function L4_155346(A0_155355)
  local L1_155356
  A0_155355.is_dead = 0
  A0_155355.hp_percent = 0
  A0_155355.mp_percent = 0
end

L3_155345.resurrect = L4_155346
return L3_155345
