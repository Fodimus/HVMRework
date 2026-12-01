local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = hero
L0_1.company_boss = true

function L0_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = 30
  L7_2 = {}
  L7_2.id = 125
  L8_2 = A1_2.level
  L7_2.level = L8_2
  L8_2 = A1_2.stars
  L7_2.stars = L8_2
  L8_2 = A1_2.rank
  L7_2.rank = L8_2
  L8_2 = {}
  L8_2.is_monster = true
  L8_2.hp_mod = A3_2
  L8_2.pd_mod = A4_2
  L8_2.estimate_skill = true
  L9_2 = Unit
  L9_2 = L9_2.create
  L10_2 = L7_2
  L11_2 = A1_2.self_camp
  L12_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  if A2_2 <= 2 then
    L6_2 = 60
  else
    L10_2 = A2_2 - 1
    L6_2 = 120 / L10_2
  end
  L10_2 = A1_2.direction
  L9_2.direction = L10_2
  L10_2 = {}
  L11_2 = 740
  L12_2 = L6_2 - 1
  L13_2 = A5_2 - 1
  L12_2 = L12_2 * L13_2
  L12_2 = 60 - L12_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = A1_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.summon_unit
  L13_2 = L9_2
  L14_2 = L10_2
  L15_2 = A1_2
  L16_2 = "Damaged"
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  return L9_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = 1
  L4_2 = 3
  L5_2 = 2
  L6_2 = A1_2.unit
  L6_2 = L6_2.level
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = #L7_2
  L7_2 = L7_2 - 3
  L8_2 = 1
  L9_2 = -4
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = A1_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[L10_2]
    if L6_2 >= L11_2 then
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L12_2 = L10_2 + 1
      L3_2 = L11_2[L12_2]
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L12_2 = L10_2 + 2
      L4_2 = L11_2[L12_2]
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L12_2 = L10_2 + 3
      L5_2 = L11_2[L12_2]
      break
    end
  end
  L7_2 = 1
  L8_2 = L3_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L0_1
    L12_2 = A1_2
    L13_2 = A1_2.unit
    L14_2 = L3_2
    L15_2 = L4_2
    L16_2 = L5_2
    L17_2 = L10_2
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L11_2 = A1_2.unit
    L12_2 = L11_2
    L11_2 = L11_2.rebuild
    L11_2(L12_2)
  end
  L7_2 = A1_2.unit
  L8_2 = L7_2.skills
  L8_2 = L8_2.BossHeroDarkLord_atk2
  if L8_2 then
    L10_2 = L8_2
    L9_2 = L8_2.take_effect_at
    L11_2 = A2_2.position
    L9_2(L10_2, L11_2)
  end
end

L2_1 = hero
L2_1 = L2_1.skills
L2_1 = L2_1.BossHeroDarkLord_atk6
if L2_1 then
  function L3_1()
    local L0_2, L1_2
    
    L0_2 = true
    return L0_2
  end
  
  L2_1.target_selector = L3_1
  L3_1 = override_method
  L4_1 = L2_1.take_effect_on
  L5_1 = L1_1
  L3_1 = L3_1(L4_1, L5_1)
  L2_1.take_effect_on = L3_1
end
L3_1 = hero
L4_1 = L3_1
L3_1 = L3_1.register_additional_unit
L5_1 = 125
L6_1 = {}
L7_1 = "Death"
L8_1 = "Damaged"
L9_1 = "Death2"
L10_1 = "atk"
L6_1[1] = L7_1
L6_1[2] = L8_1
L6_1[3] = L9_1
L6_1[4] = L10_1
L3_1(L4_1, L5_1, L6_1)
