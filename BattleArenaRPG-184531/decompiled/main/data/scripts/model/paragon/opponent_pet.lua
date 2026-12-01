local L0_161064, L3_161067 = require, "model.pet"
L0_161064 = L0_161064(L3_161067)
L3_161067 = require
L3_161067 = L3_161067("utils.common")
local L2_161066 = L3_161067.class()

function L2_161066.dump(A0_161068)
  local L1_161069 = L0_161064.get_ideal_bot, A0_161068.def
  local L2_161070 = A0_161068.def.id, A0_161068.level
  L1_161069 = L1_161069(L2_161070, A0_161068.level)
  L2_161070 = {}
  L2_161070.id = A0_161068.def.id
  L2_161070.level = A0_161068.level
  L2_161070.exp = 0
  L2_161070.rank = L1_161069.rank
  local L3_161071 = math.max, 1
  local L4_161072 = 1, L1_161069.stars
  local L6_161074 = L1_161069.stars - A0_161068.stars_to_down
  L3_161071 = L3_161071(L4_161072, L6_161074)
  L2_161070.stars = L3_161071
  L3_161071 = L1_161069.skills
  L2_161070.skills = L3_161071
  L3_161071 = L1_161069.equip
  L2_161070.equip = L3_161071
  L3_161071 = A0_161068.paragon
  L2_161070.paragon = L3_161071
  L3_161071 = A0_161068.is_dead
  if L3_161071 then
    L3_161071 = A0_161068.is_dead
    L3_161071 = L3_161071 == 1
  end
  L2_161070.hp_percent = 100
  L4_161072 = A0_161068.mp_percent
  L2_161070.mp_percent = L4_161072
  L2_161070.is_dead = L3_161071
  return L2_161070
end

return L2_161066
