local L0_146397, L6_146403 = require, "utils.common"
L0_146397 = L0_146397(L6_146403)
L6_146403 = require
local L6_146403, L2_146399 = L6_146403("model.hero"), "model.hero"
L2_146399 = require
local L2_146399, L3_146400 = L2_146399("model.constants"), "model.constants"
L3_146400 = require
L3_146400 = L3_146400("model.defs")
local L4_146401 = L0_146397.class, L6_146403
local L4_146401, L5_146402 = L4_146401(L6_146403), L6_146403

function L5_146402()
  local L0_146404, L1_146405
  L0_146404 = L3_146400.settings
  L0_146404 = L0_146404.protect_timeout
  L0_146404 = L0_146404 or 86400
  return L0_146404
end

function L4_146401.is_exist(A0_146406, A1_146407)
  local L2_146408
  L2_146408 = A0_146406.ds
  L2_146408 = L2_146408.donated_heroes
  L2_146408 = L2_146408[A1_146407]
  if L2_146408 then
    L2_146408 = A0_146406.ds
    L2_146408 = L2_146408.donated_heroes
    L2_146408 = L2_146408[A1_146407]
    L2_146408 = L2_146408.level
    L2_146408 = 0 < L2_146408
  end
  return L2_146408
end

function L4_146401.is_valid(A0_146409)
  local L1_146410
  L1_146410 = A0_146409.level
  if L1_146410 then
    L1_146410 = A0_146409.level
    L1_146410 = 0 < L1_146410
  end
  return L1_146410
end

function L4_146401.can_leave_camp(A0_146411, A1_146412)
  local L2_146413, L3_146414, L4_146415, L5_146416
  L2_146413 = A0_146411.donated_at
  L2_146413 = A1_146412 - L2_146413
  L3_146414 = L3_146400.settings
  L3_146414 = L3_146414.min_protect_time
  L3_146414 = L3_146414 or 1800
  L4_146415 = L2_146413 >= L3_146414
  L5_146416 = L3_146414 - L2_146413
  return L4_146415, L5_146416
end

function L4_146401.is_active(A0_146417, A1_146418)
  local L2_146419
  L2_146419 = A0_146417.donated_at
  L2_146419 = A1_146418 - L2_146419
  local L3_146420 = L5_146402()
  L2_146419 = L2_146419 < L3_146420
  return L2_146419
end

function L4_146401.get_received_gold(A0_146421)
  if not A0_146421.gold_received then
    return 0
  end
  if A0_146421.gold_received > 0 then
    local L1_146422 = math.floor, A0_146421.gold_received
    local L1_146422, L2_146423 = L1_146422(A0_146421.gold_received + 0.5), A0_146421.gold_received + 0.5
    if L1_146422 then
      goto lbl_17
    end
  end
  L1_146422 = 0
  ::lbl_17::
  return L1_146422
end

function L4_146401.get_max_protect_time(A0_146424)
  return L5_146402()
end

function L4_146401.get_protect_time(A0_146425, A1_146426)
  local L2_146427
  L2_146427 = A0_146425.donated_at
  L2_146427 = A1_146426 - L2_146427
  if L2_146427 > L5_146402() then
    local L3_146428 = L5_146402()
    L2_146427 = L3_146428
  end
  return L2_146427
end

function L4_146401.get_protect_gold(A0_146429, A1_146430)
  local L2_146431 = A0_146429.get_protect_time, A0_146429, A1_146430
  L2_146431 = L2_146431(A0_146429, A1_146430)
  local L3_146432 = math.floor, L2_146431 / 60
  L3_146432 = L3_146432(L2_146431 / 60 / 60)
  local L6_146434 = L3_146400.settings.protect_income_base, L3_146400.settings.protect_income_multiplier * A0_146429.power
  L6_146434 = L6_146434 + L3_146400.settings.protect_income_multiplier * A0_146429.power
  L3_146432 = L3_146432 * L6_146434
  if 0 < L3_146432 then
    L6_146434 = math
    L6_146434 = L6_146434.floor
    L6_146434 = L6_146434(L3_146432 + 0.5)
    if L6_146434 then
      goto lbl_26
    end
  end
  L6_146434 = 0
  ::lbl_26::
  return L6_146434
end

function L4_146401.dump(A0_146435)
  local L1_146436 = L4_146401.baseclass.dump, A0_146435
  local L1_146436, L2_146437 = L1_146436(A0_146435), A0_146435
  L2_146437 = A0_146435.donated_at
  L1_146436.donated_at = L2_146437
  L2_146437 = A0_146435.gold_received
  L1_146436.gold_received = L2_146437
  L2_146437 = A0_146435.power
  L1_146436.power = L2_146437
  L2_146437 = A0_146435.position
  L1_146436.position = L2_146437
  return L1_146436
end

return L4_146401
