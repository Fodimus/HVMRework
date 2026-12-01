local L0_126757, L2_126759 = require, "model.defs"
L0_126757 = L0_126757(L2_126759)
L2_126759 = {}

function L2_126759.get_bonus(A0_126760, A1_126761)
  local L2_126762, L3_126763, L4_126764
  L2_126762 = L0_126757.champion_privilege_levels
  L3_126763 = L2_126762.spec
  L3_126763 = L3_126763.field_by_name
  L3_126763 = L3_126763[A1_126761]
  if L3_126763 then
    L4_126764 = A0_126760[A1_126761]
    return L4_126764
  end
end

return L2_126759
