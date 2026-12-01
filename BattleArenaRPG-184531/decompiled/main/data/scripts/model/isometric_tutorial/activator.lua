local L0_157425 = require, "utils.common"
local L0_157425, L1_157426 = L0_157425("utils.common"), "utils.common"
L1_157426 = require
L1_157426 = L1_157426("model.isometric_battle.activator")
local L2_157427 = L0_157425.class, L1_157426
local L2_157427, L3_157428 = L2_157427(L1_157426), L1_157426

function L3_157428(A0_157429, ...)
  local L1_157430, L2_157431, L3_157432
  L1_157430 = L2_157427.baseclass
  L1_157430 = L1_157430._init
  L2_157431 = A0_157429
  L3_157432 = ...
  L1_157430(L2_157431, L3_157432)
  A0_157429.time_to_activation = 0.3
end

L2_157427._init = L3_157428

function L3_157428(A0_157433)
  if A0_157433._entity.available then
    A0_157433.activating = true
    A0_157433.activation_timer = A0_157433._entity.battle.time
  end
end

L2_157427.start_activation = L3_157428

function L3_157428(A0_157434, A1_157435)
  if A1_157435 < A0_157434.activation_radius and not A0_157434.activating then
    if A0_157434._entity.is_ready_for_interact then
      do return A0_157434._entity:is_ready_for_interact() end
      local L2_157436, L3_157437 = A0_157434._entity.is_ready_for_interact, A0_157434._entity
    end
    L2_157436 = true
    return L2_157436
  end
  L2_157436 = false
  return L2_157436
end

L2_157427.can_start_activation = L3_157428
return L2_157427
