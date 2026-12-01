local L0_141126, L3_141129 = require, "model.defs"
L0_141126 = L0_141126(L3_141129)
L3_141129 = require
local L3_141129, L2_141128 = L3_141129("utils.common"), "utils.common"
L2_141128 = {}

function L2_141128.is_accepted(A0_141130, A1_141131)
  local L2_141132
  L2_141132 = L0_141126.custom_gdpr
  L2_141132 = L2_141132.by_platform
  L2_141132 = L2_141132[A1_141131]
  if not L2_141132 then
    L2_141132 = true
    return L2_141132
  end
  L2_141132 = L0_141126.custom_gdpr
  L2_141132 = L2_141132.by_platform
  L2_141132 = L2_141132[A1_141131]
  L2_141132 = L2_141132.need_accept
  if not L2_141132 then
    L2_141132 = true
    return L2_141132
  end
  L2_141132 = A0_141130[A1_141131]
  L2_141132 = L2_141132.version
  L2_141132 = L2_141132 == L0_141126.custom_gdpr.by_platform[A1_141131].version
  return L2_141132
end

function L2_141128.accept(A0_141133, A1_141134)
  local L2_141135, L3_141136, L4_141137
  L2_141135 = L0_141126.custom_gdpr
  L2_141135 = L2_141135.by_platform
  L2_141135 = L2_141135[A1_141134]
  if L2_141135 then
    L3_141136 = A0_141133[A1_141134]
    L4_141137 = L2_141135.version
    L3_141136.version = L4_141137
  end
end

return L2_141128
