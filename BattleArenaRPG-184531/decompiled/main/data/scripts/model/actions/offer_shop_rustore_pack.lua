local L0_114489 = require, "utils.common"
local L0_114489, L1_114490 = L0_114489("utils.common"), "utils.common"
L1_114490 = require
local L1_114490, L2_114491 = L1_114490("model.defs"), "model.defs"
L2_114491 = require
L2_114491 = L2_114491("model.actions.simple")
local L3_114492 = L0_114489.class, L2_114491
local L3_114492, L4_114493 = L3_114492(L2_114491), L2_114491
L3_114492.name = "offer_shop_rustore_pack"

function L4_114493(A0_114494, A1_114495, A2_114496)
  local L3_114497 = A0_114494:get_def()
  if not A0_114494:available_for_platform() then
    return {
      name = A0_114494.name,
      def = L3_114497,
      active = false
    }
  end
  if L3_114497.level and L3_114497.level ~= 0 and A0_114494.root.user.team.level < L3_114497.level and (not A2_114496 or not A2_114496.without_level_limit) then
    do return {
      name = A0_114494.name,
      def = L3_114497,
      active = false
    } end
    local L4_114498 = {
      name = A0_114494.name,
      def = L3_114497,
      active = false
    }
  end
  L4_114498 = L3_114492.get_action_info
  local L5_114499 = L3_114497, A1_114495
  local L6_114500 = A1_114495, A0_114494.root
  do return L4_114498(L5_114499, L6_114500, A0_114494.root.user.stats.tz) end
  local L7_114501 = A0_114494.root.user.stats.tz
end

L3_114492.get_info = L4_114493

function L4_114493(A0_114502, A1_114503)
  local L2_114504 = A1_114503 or A0_114502.root:get_context()
  local L3_114505, L4_114506 = L2_114504:get_platform(), L2_114504
  if L3_114505 == "rustore" then
    L4_114506 = true
    return L4_114506
  end
  L4_114506 = false
  return L4_114506
end

L3_114492.available_for_platform = L4_114493
return L3_114492
