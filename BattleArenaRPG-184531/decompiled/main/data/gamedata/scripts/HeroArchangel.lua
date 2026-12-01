local L0_3510, L1_3511, L2_3512, L3_3513
L0_3510 = {}
L1_3511 = {}
L1_3511.ult_sword = "HeroArchangel_sp1"
L0_3510.HeroArchangel = L1_3511
L1_3511 = {}
L1_3511.ult_sword = "HeroArchangel_sp1"
L0_3510.HeroArchangel_rare_1 = L1_3511
L1_3511 = {}
L1_3511.ult_sword = "HeroArchangel_epic_1_sp1"
L0_3510.HeroArchangel_epic_1 = L1_3511

function L1_3511(A0_3518, A1_3519)
  local L2_3520 = A0_3518, A1_3519
  L2_3520(A1_3519)
  local L3_3521 = A1_3519
  L2_3520 = A1_3519.def
  L2_3520 = L2_3520.skelet
  L3_3521 = A1_3519.skills
  L3_3521 = L3_3521.HeroArchangel_ult
  if L3_3521 then
    local L4_3522 = common.wraptable, L3_3521.def
    local L5_3523 = L3_3521.def, {}
    local L8_3526 = {}, Defs.effects.by_name[L0_3510[L2_3520].ult_sword]
    L8_3526.impact_effect = Defs.effects.by_name[L0_3510[L2_3520].ult_sword]
    L8_3526.impact_effect_name = L0_3510[L2_3520].ult_sword
    L4_3522 = L4_3522(L5_3523, L8_3526)
    L3_3521.def = L4_3522
  end
end

function L2_3512(A0_3527, A1_3528, A2_3529)
  if A1_3528.def.impact_effect then
    if A1_3528.unit.direction ~= A2_3529.direction and A1_3528.def.impact_effect then
      A1_3528.need_effect_reflection = true
    else
      A1_3528.need_effect_reflection = false
    end
  end
  local L4_3530 = A1_3528.unit, A0_3527, A1_3528
  local L5_3531 = A0_3527, A1_3528, A2_3529
  L5_3531(A1_3528, A2_3529)
  local L6_3532 = A1_3528
end

L3_3513 = hero
L3_3513.reset = override_method(hero.reset, L1_3511)
L3_3513 = hero
L3_3513 = L3_3513.skills
L3_3513 = L3_3513.HeroArchangel_ult
local L4_3514, L5_3515 = L3_3513.register_additional_effect, L3_3513, Defs
L4_3514(L5_3515, Defs.effects.by_name[L0_3510[hero.def.skelet].ult_sword])
L4_3514 = hero
L4_3514 = L4_3514.skills
L4_3514 = L4_3514.HeroArchangel_atk3
if L4_3514 then
  L5_3515 = override_method
  local L6_3516 = L4_3514.take_effect_on, L2_3512
  local L5_3515, L7_3517 = L5_3515(L6_3516, L2_3512), L2_3512
  L4_3514.take_effect_on = L5_3515
end
