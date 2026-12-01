local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.skills
  L1_2 = L1_2.HeroZhelchel_atk4
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroZhelchel_atk5
  if L1_2 then
    L4_2 = L1_2
    L3_2 = L1_2.take_effect_on
    L5_2 = A0_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
  end
  if L2_2 then
    L3_2 = A0_2.atk5_buffs
    if L3_2 then
      L3_2 = A0_2.atk5_buffs
      if not (L3_2 < 3) then
        goto lbl_29
      end
    end
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A0_2
    L6_2 = A0_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A0_2.atk5_buffs
    if not L3_2 then
      L3_2 = 0
    end
    L3_2 = L3_2 + 1
    A0_2.atk5_buffs = L3_2
  end
  ::lbl_29::
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  A1_2.orig_target = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = 70
      L11_2 = 1
      L12_2 = 140
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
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
    L8_2 = L2_1
    L9_2 = A1_2.unit
    L8_2(L9_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = L1_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_hide_hp
  L6_2(L7_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.unit
  L4_2.atk2_casting = true
  L5_2 = {}
  L4_2.affected_units = L5_2
  L4_2.step = 0
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.atk2_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroZhelchel_atk2
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.atk2_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 140
    L7_2.step = L8_2
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.step
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = A1_2.unit
      L12_2 = L12_2.affected_units
      L13_2 = L12_2[L11_2]
      if not L13_2 then
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L11_2.position
        L15_2 = L7_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L13_2[1]
        L14_2 = L14_2 * L5_2
        L13_2[1] = L14_2
        L14_2 = A1_2.test_point_in_shape
        L15_2 = L13_2
        L14_2 = L14_2(L15_2)
        if L14_2 then
          L12_2[L11_2] = true
          L15_2 = A1_2
          L14_2 = A1_2.take_effect_on
          L16_2 = L11_2
          L17_2 = A1_2.unit
          L14_2(L15_2, L16_2, L17_2)
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.physical_damage_buffs
    if L6_2 then
      L6_2 = A1_2.physical_damage_buffs
      if not (L6_2 < 3) then
        goto lbl_29
      end
    end
    L6_2 = 380
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2.unit
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = A1_2.physical_damage_buffs
    if not L8_2 then
      L8_2 = 0
    end
    L8_2 = L8_2 + 1
    A1_2.physical_damage_buffs = L8_2
  end
  ::lbl_29::
end

L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroZhelchel_ult
L16_1 = L14_1
L15_1 = L14_1.register_additional_buff
L17_1 = L0_1
L15_1(L16_1, L17_1)
L15_1 = override_method
L16_1 = L14_1.start
L17_1 = L3_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.start = L15_1
L15_1 = override_method
L16_1 = L14_1.take_effect_at
L17_1 = L4_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.take_effect_at = L15_1
L15_1 = override_method
L16_1 = L14_1.finish
L17_1 = L5_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.finish = L15_1
L15_1 = override_method
L16_1 = L14_1.calc_events_multiplier
L17_1 = L6_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.calc_events_multiplier = L15_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroZhelchel_atk2
if L15_1 then
  L16_1 = hero
  L17_1 = override_method
  L18_1 = hero
  L18_1 = L18_1.on_end_battle
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.on_end_battle = L17_1
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.update
  L18_1 = L11_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.update = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L12_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroZhelchel_atk3
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = 380
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
end
