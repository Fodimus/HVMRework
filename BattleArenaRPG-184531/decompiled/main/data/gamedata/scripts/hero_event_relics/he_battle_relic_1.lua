local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 7
L1_1 = {}
L2_1 = 4135
L3_1 = 4136
L4_1 = 4137
L5_1 = 4138
L6_1 = 4139
L7_1 = 4140
L1_1[1] = L2_1
L1_1[2] = L3_1
L1_1[3] = L4_1
L1_1[4] = L5_1
L1_1[5] = L6_1
L1_1[6] = L7_1
L2_1 = require
L3_1 = "model.battle.buffs.fear"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2[1]
  if not L3_2 then
    return
  end
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2.battle
    L5_2 = L5_2.rand
    L7_2 = L5_2
    L6_2 = L5_2.random_element
    L8_2 = L1_1
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = nil
    if L6_2 ~= 4136 then
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L7_2
      L11_2 = L3_2
      L12_2 = nil
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L8_2 = L9_2
    else
      L9_2 = L2_1.create
      L10_2 = L7_2
      L11_2 = L3_2
      L12_2 = nil
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L8_2 = L9_2
    end
    L10_2 = L3_2
    L9_2 = L3_2.add_buff
    L11_2 = L8_2
    L12_2 = nil
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L3_2
    L9_2 = L3_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.HeroBabyDragon_transform_ult
    L11_2.def = L12_2
    L9_2(L10_2, L11_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 >= L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2._limit = L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBabyDragon_transform_ult
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Fairy_root
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroHeartbreaker_heart
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Harpy_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroJackVlad_sp3
  L3_2(L4_2, L5_2)
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.update
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.put_in_battle
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.put_in_battle = L8_1
