local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.caster
  L5_2 = A1_2.unit
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = A2_2 - L6_2
  if 0 < L7_2 then
    L9_2 = L5_2
    L8_2 = L5_2.take_heal
    L10_2 = L7_2
    L11_2 = "hp"
    L12_2 = L4_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = L5_2
    L8_2 = L5_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.heal_plus
    L10_2.def = L11_2
    L8_2(L9_2, L10_2)
    L8_2 = L5_2.count_ult
    if L8_2 then
      L8_2 = L5_2.count_ult
      L9_2 = A1_2.max_count
      if not (L8_2 < L9_2) then
        goto lbl_91
      end
    end
    L8_2 = 412
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L8_2]
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.phisical
    if A3_2 == L10_2 then
      L10_2 = L4_2.skills
      L10_2 = L10_2.HeroRider_ult
      L10_2 = L10_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[2]
      L11_2 = common
      L11_2 = L11_2.wraptable
      L12_2 = Defs
      L12_2 = L12_2.buffs
      L12_2 = L12_2.by_id
      L12_2 = L12_2[L8_2]
      L13_2 = {}
      L13_2.MAGIC_RESISTANCE = 0
      L13_2.PHYSICAL_ARMOR = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L9_2 = L11_2
    else
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.magic
      if A3_2 == L10_2 then
        L10_2 = L4_2.skills
        L10_2 = L10_2.HeroRider_ult
        L10_2 = L10_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[3]
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = Defs
        L12_2 = L12_2.buffs
        L12_2 = L12_2.by_id
        L12_2 = L12_2[L8_2]
        L13_2 = {}
        L13_2.MAGIC_RESISTANCE = L10_2
        L13_2.PHYSICAL_ARMOR = 0
        L11_2 = L11_2(L12_2, L13_2)
        L9_2 = L11_2
      else
        return L6_2
      end
    end
    L11_2 = L5_2
    L10_2 = L5_2.add_buff
    L12_2 = L9_2
    L13_2 = L4_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L5_2.count_ult
    if not L10_2 then
      L10_2 = 0
    end
    L10_2 = L10_2 + 1
    L5_2.count_ult = L10_2
  end
  ::lbl_91::
  return L6_2
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_damaged
  L6_2 = L0_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_damaged = L4_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.max_count = L4_2
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L4_2 = 30
  L5_2 = L3_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L3_1(A0_2, A1_2)
  local L2_2
  L2_2 = 8
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.skills
  L5_2 = L5_2.HeroRider_atk5
  if L3_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_on
    L8_2 = A2_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.time
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + A2_2
    A1_2.time = L3_2
    L3_2 = A1_2.time
    L4_2 = A1_2.interval
    if L3_2 > L4_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroRider_atk4
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_on
      L6_2 = A1_2
      L7_2 = A1_2
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = A1_2
      L4_2 = A1_2.show_skill
      L6_2 = L3_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
      A1_2.time = nil
    end
  end
end

L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroRider_ult
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.heal_plus
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L1_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
  L7_1 = override_method
  L8_1 = L6_1.calc_gs
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.calc_gs = L7_1
  L7_1 = override_method
  L8_1 = L6_1.calc_events_multiplier
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.calc_events_multiplier = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroRider_atk4
if L7_1 then
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.update
  L11_1 = L5_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.update = L9_1
  L8_1 = hero
  L9_1 = L7_1.def
  L9_1 = L9_1.script_args
  L9_1 = L9_1[1]
  L8_1.interval = L9_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroRider_atk5
if L8_1 then
  L9_1 = hero
  L9_1 = L9_1.skills
  L9_1 = L9_1.HeroRider_atk3
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L4_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
