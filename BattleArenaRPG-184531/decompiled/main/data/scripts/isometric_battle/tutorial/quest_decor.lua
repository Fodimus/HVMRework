local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "isometric_battle.tutorial.decor"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)

function L4_1(A0_2)
  local L1_2
  L1_2 = L2_1.isometric_quests_map_config
  return L1_2
end

L3_1.get_map_config = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2.load
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2._battle
  L1_2 = L1_2.portal
  if L1_2 then
    L1_2 = A0_2._battle
    L1_2 = L1_2.portal
    L2_2 = L1_2
    L1_2 = L1_2.start_animation
    L3_2 = "Idle"
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
  end
  L1_2 = A0_2._battle
  L1_2 = L1_2.dark_bridge
  if L1_2 then
    L1_2 = A0_2._battle
    L1_2 = L1_2.dark_bridge
    L1_2 = L1_2.root
    L1_2.Visible = false
  end
  L1_2 = ipairs
  L2_2 = A0_2.model
  L2_2 = L2_2.interest_points
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = L5_2.proto
    if L6_2 then
      L6_2 = L5_2.proto
      L6_2 = L6_2.type
      if L6_2 == "persistent_chest" then
        L5_2.interacted = true
        L5_2.available = false
    end
    else
      L6_2 = L5_2._interest_type
      if L6_2 == "battle_tower" then
        L5_2.interacted = true
        L5_2.available = false
      end
    end
  end
  L1_2 = A0_2._cache_anim
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.castle
  if L2_2 then
    L2_2 = L1_2.castle
    L2_2 = L2_2.root
    L2_2.Visible = false
  end
  L2_2 = L1_2.big_light
  if L2_2 then
    L2_2 = L1_2.big_light
    L2_2 = L2_2.root
    L2_2.Visible = false
  end
end

L3_1.load = L4_1
return L3_1
