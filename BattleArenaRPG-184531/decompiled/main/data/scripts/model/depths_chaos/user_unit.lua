local L0_145318, L6_145324 = require, "utils.common"
L0_145318 = L0_145318(L6_145324)
L6_145324 = require
local L6_145324, L2_145320 = L6_145324("utils.unit_utils"), "utils.unit_utils"
L2_145320 = require
local L2_145320, L3_145321 = L2_145320("model.defs"), "model.defs"
L3_145321 = require
local L3_145321, L4_145322 = L3_145321("model.constants"), "model.constants"
L4_145322 = require
L4_145322 = L4_145322("model.hero")
local L5_145323 = L0_145318.class()
L5_145323.set_full_fields = L4_145322.set_full_fields

function L5_145323.get_hp_percent(A0_145325)
  local L1_145326, L2_145327
  L1_145326 = A0_145325.is_dead
  if L1_145326 == 0 then
    L2_145327 = A0_145325.hp_percent
    if L2_145327 ~= 0 then
      L2_145327 = A0_145325.hp_percent
      return L2_145327
    else
      L2_145327 = 100
      return L2_145327
    end
  else
    L2_145327 = 0
    return L2_145327
  end
end

function L5_145323.dump(A0_145328)
  local L1_145329 = L1_145319.get_unit_model, A0_145328.root
  L1_145329 = L1_145329(A0_145328.root, A0_145328.id)
  local L2_145330 = L1_145329:dump()
  L2_145330.hp_percent = A0_145328:get_hp_percent()
  L2_145330.mp_percent = A0_145328.mp_percent
  L2_145330.is_dead = A0_145328.is_dead == 1
  L2_145330.is_used = A0_145328.used == 1
  L2_145330.unit_type = A0_145328.def.unit_type
  local L3_145331, L4_145332 = A0_145328.root.depths_chaos.path_unit_proto, A0_145328.root.depths_chaos, L2_145330
  L3_145331(L4_145332, L2_145330)
  local L5_145333 = L2_145330
  return L2_145330
end

function L5_145323.save_state(A0_145334, A1_145335)
  if L2_145320.units.by_id[A0_145334.id].unit_type == L3_145321.unit_type.pet then
    A0_145334.hp_percent = A1_145335.hp_percent or 100
    A0_145334.mp_percent = A1_145335.mp_percent or 0
  elseif A1_145335.is_dead then
    A0_145334.hp_percent = 0
    A0_145334.mp_percent = 0
    A0_145334.is_dead = 1
  else
    A0_145334.hp_percent = A1_145335.hp_percent or 100
    A0_145334.mp_percent = A1_145335.mp_percent or 0
    A0_145334.is_dead = 0
    local L3_145336 = L2_145320.units.by_id[A0_145334.id], A1_145335.unused and A0_145334:set_unused()
  end
end

function L5_145323.do_health(A0_145337, A1_145338)
  local L2_145339, L3_145340 = A0_145337:dump(), A0_145337
  L3_145340 = L2_145339.is_dead
  if not L3_145340 then
    L3_145340 = L2_145339.hp_percent
    L3_145340 = L3_145340 + A1_145338
    if 0 < A1_145338 then
      A0_145337.hp_percent = math.min(L3_145340, 100)
    else
      local L4_145341 = math.max, L3_145340
      local L5_145342 = L3_145340, 1
      local L4_145341, L6_145343 = L4_145341(L5_145342, 1), 1
      A0_145337.hp_percent = L4_145341
    end
  end
end

function L5_145323.do_energy(A0_145344, A1_145345)
  local L2_145346, L3_145347 = A0_145344:dump(), A0_145344
  L3_145347 = L2_145346.is_dead
  if not L3_145347 then
    L3_145347 = L2_145346.mp_percent
    L3_145347 = L3_145347 + A1_145345
    if 0 < A1_145345 then
      A0_145344.mp_percent = math.min(L3_145347, 100)
    else
      local L4_145348 = math.max, L3_145347
      local L5_145349 = L3_145347, 0
      local L4_145348, L6_145350 = L4_145348(L5_145349, 0), 0
      A0_145344.mp_percent = L4_145348
    end
  end
end

function L5_145323.do_reborn(A0_145351, A1_145352)
  A0_145351.hp_percent = 100
  A0_145351.mp_percent = 0
  A0_145351.is_dead = 0
  if A1_145352 then
    A0_145351:set_used()
    local L2_145353, L3_145354 = A0_145351.set_used, A0_145351
  end
end

function L5_145323.set_used(A0_145355)
  local L1_145356
  A0_145355.used = 1
end

function L5_145323.set_unused(A0_145357)
  local L1_145358
  A0_145357.used = 0
end

function L5_145323.get_skin_skelet(A0_145359, A1_145360)
  local L2_145361, L3_145362
  L2_145361 = L2_145320.skins
  L2_145361 = L2_145361.by_id
  L2_145361 = L2_145361[A1_145360]
  if L2_145361 then
    L3_145362 = L2_145361.skelet
    return L3_145362
  end
  L3_145362 = nil
  return L3_145362
end

return L5_145323
