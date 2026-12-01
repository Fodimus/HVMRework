local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "model.battle.buffs.retract"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.timer
  if L3_2 then
    L3_2 = A1_2.caster
    L3_2 = L3_2.abilities
    L3_2 = L3_2.HeroLich_ult
    L4_2 = A1_2.timer
    L4_2 = L4_2 - A2_2
    A1_2.timer = L4_2
    L4_2 = L3_2.retractioners
    L4_2 = L4_2 == 0
    L5_2 = A1_2.timer
    if L5_2 < 0 or L4_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2
      L5_2 = L5_2.remove_buff
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.target
  A1_2.orig_target = L4_2
  A1_2.retractioners = 0
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.orig_target
  if A2_2 == L5_2 then
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[3002]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A1_2.orig_target
    L9_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L7_2 = override_method
    L8_2 = L6_2.update
    L9_2 = L1_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.update = L7_2
    L7_2 = A1_2.orig_target
    L8_2 = L7_2
    L7_2 = L7_2.add_buff
    L9_2 = L6_2
    L10_2 = L4_2
    L7_2(L8_2, L9_2, L10_2)
  else
    L5_2 = A2_2.def
    L5_2 = L5_2.no_retraction
    L5_2 = L5_2 == true
    L7_2 = A2_2
    L6_2 = A2_2.is_invulnerable
    L6_2 = L6_2(L7_2)
    if not L5_2 and not L6_2 then
      L7_2 = A1_2.orig_target
      L4_2.target = L7_2
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[3001]
      L8_2 = L0_1.create
      L9_2 = L7_2
      L10_2 = A2_2
      L11_2 = A1_2.unit
      L12_2 = 70
      L13_2 = A1_2.orig_target
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_buff
      L11_2 = L8_2
      L12_2 = L4_2
      L9_2(L10_2, L11_2, L12_2)
      L10_2 = A2_2
      L9_2 = A2_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.HeroLich_Sp1_Ring
      L11_2.def = L12_2
      L9_2(L10_2, L11_2)
      L9_2 = A1_2.retractioners
      L9_2 = L9_2 + 1
      A1_2.retractioners = L9_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

L4_1 = ability
L5_1 = L4_1
L4_1 = L4_1.register_additional_buff
L6_1 = 3001
L4_1(L5_1, L6_1)
L4_1 = ability
L5_1 = L4_1
L4_1 = L4_1.register_additional_buff
L6_1 = 3002
L4_1(L5_1, L6_1)
L4_1 = ability
L5_1 = L4_1
L4_1 = L4_1.register_additional_effect
L6_1 = Defs
L6_1 = L6_1.effects
L6_1 = L6_1.by_name
L6_1 = L6_1.HeroLich_Sp1_Ring
L4_1(L5_1, L6_1)
L4_1 = ability
L4_1.retractioners = 0
L4_1 = ability
L5_1 = override_method
L6_1 = ability
L6_1 = L6_1.take_effect_on
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.take_effect_on = L5_1
L4_1 = ability
L5_1 = override_method
L6_1 = ability
L6_1 = L6_1.take_effect_at
L7_1 = L2_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.take_effect_at = L5_1
