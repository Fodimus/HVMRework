local L0_1, L1_1, L2_1, L3_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L2_1 = L2_1()

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.def
  L2_2 = {}
  L3_2 = L1_2.id
  L2_2.buff_id = L3_2
  L3_2 = A0_2.stars
  L2_2.stars = L3_2
  L3_2 = A0_2.quality
  L2_2.quality = L3_2
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_relic_def
  L5_2 = L1_2.skill_id
  L6_2 = L2_2.quality
  L7_2 = L2_2.stars
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.relic_def = L3_2
  return L2_2
end

L2_1.dump = L3_1

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.stars
  A0_2.stars = L2_2
  L2_2 = A1_2.quality
  A0_2.quality = L2_2
end

L2_1.set_data = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.exist
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.max_quality
  L4_2 = L2_2.quality
  L3_2 = L3_2 - L4_2
  L4_2 = A1_2.max_star
  L5_2 = L2_2.stars
  L4_2 = L4_2 - L5_2
  L3_2 = L3_2 + L4_2
  L4_2 = A1_2.upgrade_value
  L4_2 = L3_2 >= L4_2
  return L4_2
end

L2_1.can_upgrade = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L2_2 = A0_2.dump
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.stars
  if L3_2 == 0 then
    L3_2 = A1_2.min_quality
    L2_2.quality = L3_2
    L3_2 = A1_2.min_star
    L2_2.stars = L3_2
  else
    L3_2 = 1
    L4_2 = A1_2.upgrade_value
    L5_2 = 1
    for L6_2 = L3_2, L4_2, L5_2 do
      L7_2 = L2_2.quality
      L8_2 = A1_2.max_quality
      if L7_2 < L8_2 then
        L7_2 = L2_2.quality
        L7_2 = L7_2 + 1
        L2_2.quality = L7_2
      else
        L7_2 = L2_2.stars
        L8_2 = A1_2.max_star
        if L7_2 < L8_2 then
          L7_2 = L2_2.stars
          L7_2 = L7_2 + 1
          L2_2.stars = L7_2
        end
      end
    end
  end
  L3_2 = L1_1
  L4_2 = L3_2
  L3_2 = L3_2.get_relic_def
  L5_2 = A0_2.def
  L5_2 = L5_2.skill_id
  L6_2 = L2_2.quality
  L7_2 = L2_2.stars
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.relic_def = L3_2
  return L2_2
end

L2_1.create_update_buff = L3_1

function L3_1(A0_2)
  local L1_2
  L1_2 = A0_2.stars
  L1_2 = 0 < L1_2
  return L1_2
end

L2_1.exist = L3_1
return L2_1
