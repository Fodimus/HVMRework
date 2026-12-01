local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.count
  if L6_2 then
    L6_2 = A1_2.count
    L7_2 = A1_2.max_count
    if L6_2 <= L7_2 then
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L7_2 = A1_2.count
      L7_2 = L6_2 * L7_2
      L4_2 = L4_2 + L7_2
    end
  end
  L6_2 = A1_2.count
  if not L6_2 then
    L6_2 = 0
  end
  L6_2 = L6_2 + 1
  A1_2.count = L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.target
  if L4_2 then
    L4_2 = A1_2.target
    A1_2.orig_target = L4_2
  end
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = A1_2.unit
  L6_2 = L1_1.create
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L5_2
  L7_2 = L5_2.add_buff
  L9_2 = L6_2
  L10_2 = L5_2
  L7_2(L8_2, L9_2, L10_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.orig_target
  if L3_2 then
    L3_2 = A1_2.orig_target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if not L6_2 then
      goto lbl_74
    end
    L6_2 = A1_2.orig_target
    if not L6_2 then
      goto lbl_74
    end
    L7_2 = {}
    L8_2 = L6_2.position
    L8_2 = L8_2[1]
    L9_2 = L4_2.direction
    L9_2 = L9_2 * 65
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2.position
    L9_2 = L9_2[2]
    L9_2 = L9_2 + 1
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = L4_2.position
    L7_2 = L7_2[1]
    if not (799 < L7_2) then
      L7_2 = L4_2.position
      L7_2 = L7_2[1]
      if not (L7_2 < 1) then
        goto lbl_37
      end
    end
    L7_2 = L4_2.position
    L8_2 = L6_2.position
    L8_2 = L8_2[1]
    L9_2 = L4_2.direction
    L9_2 = L9_2 * 100
    L8_2 = L8_2 - L9_2
    L7_2[1] = L8_2
    ::lbl_37::
    L7_2 = L4_2.position
    L7_2 = L7_2[1]
    L8_2 = L6_2.position
    L8_2 = L8_2[1]
    L7_2 = L7_2 > L8_2
    if L7_2 then
      L8_2 = L4_2.direction
      if L8_2 == 1 then
        goto lbl_55
      end
    end
    L8_2 = L4_2.direction
    ::lbl_55::
    if L8_2 == -1 and not L7_2 then
      L8_2 = L4_2.direction
      L8_2 = -L8_2
      L4_2.direction = L8_2
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L6_2 = A1_2.orig_target
      L7_2 = nil
      if L6_2 then
        L7_2 = L6_2.position
      end
      L8_2 = A0_2
      L9_2 = A1_2
      L10_2 = L7_2
      L11_2 = A3_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  ::lbl_74::
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroIllidan_pasv2
  L6_2 = L4_2
  L5_2 = L4_2.take_effect_at
  L7_2 = A1_2.position
  L8_2 = A1_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L5_2 = A1_2
  L4_2 = A1_2.check_level
  L6_2 = A2_2
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroIllidan_atk2
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.power
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.power = L11_1
  L11_1 = L10_1.def
  L11_1 = L11_1.script_args
  L11_1 = L11_1[2]
  if not L11_1 then
    L11_1 = 1
  end
  L10_1.max_count = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroIllidan_atk3
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = L0_1
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.start
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.start = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
  L12_1 = override_method
  L13_1 = L11_1.finish
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.finish = L12_1
  L12_1 = override_method
  L13_1 = L11_1.calc_events_multiplier
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.calc_events_multiplier = L12_1
  L12_1 = override_method
  L13_1 = L11_1.select_target
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.select_target = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroIllidan_pasv2
if L12_1 then
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_die
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
end
