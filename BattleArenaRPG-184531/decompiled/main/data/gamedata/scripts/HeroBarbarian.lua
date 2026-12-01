local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = {}
  L6_2 = L3_2
  L5_2 = L3_2.get_init_dir
  L5_2 = L5_2(L6_2)
  L5_2 = 120 * L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.walk_velocity = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.update_velocity
  L4_2(L5_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroBarbarian_atk3
  L4_2 = L2_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = L3_2
  L6_2 = L3_2.affected_camp
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.HeroBarbarian_shield_effect
    if L8_2 then
      L8_2 = L7_2.HeroBarbarian_shield_effect
      L9_2 = L8_2
      L8_2 = L8_2.destroy
      L8_2(L9_2)
      L7_2.HeroBarbarian_shield_effect = nil
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L1_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.HeroBarbarian_shield_effect
    if not L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.add_effect
      L11_2 = {}
      L12_2 = Defs
      L12_2 = L12_2.effects
      L12_2 = L12_2.by_name
      L12_2 = L12_2.Druid_shield
      L11_2.def = L12_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.HeroBarbarian_shield_effect = L9_2
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.def
  L5_2 = A1_2.unit
  L5_2 = L5_2.direction
  L6_2 = {}
  L7_2 = A2_2[1]
  L8_2 = L4_2.x_shift
  L8_2 = L8_2 * L5_2
  L7_2 = L7_2 + L8_2
  L8_2 = A2_2[2]
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L7_2 = L7_2.HeroBarbarian_explosion_ult
  L4_2.point_effect = L7_2
  L7_2 = L4_2.point_effect
  if L7_2 then
    L7_2 = A1_2.target
    if L7_2 then
      L7_2 = A1_2.target
      L7_2 = L7_2.battle
      L7_2 = L7_2.delegate
      if L7_2 then
        L7_2 = A1_2.target
        L7_2 = L7_2.battle
        L7_2 = L7_2.delegate
        L8_2 = L7_2
        L7_2 = L7_2.add_effect
        L9_2 = {}
        L10_2 = L4_2.point_effect
        L9_2.def = L10_2
        L9_2.origin = L6_2
        L10_2 = A1_2.target
        L10_2 = L10_2.direction
        L9_2.dir = L10_2
        L7_2(L8_2, L9_2)
      end
    end
  end
  L4_2.point_effect = nil
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroBarbarian_atk3
  if L2_2 then
    L3_2 = A1_2.battle
    L3_2 = L3_2.wave_id
    if L3_2 then
      L3_2 = A1_2.battle
      L3_2 = L3_2.wave_id
      if 1 < L3_2 then
        L2_2.cd_remaining = 0
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroBarbarian_atk4
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroBarbarian_atk3
  if L4_2 and L5_2 then
    L6_2 = L5_2.buff_def
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2
    L9_2 = {}
    L10_2 = L6_2.shield_value
    L11_2 = L4_2.def
    L11_2 = L11_2.base_value
    L10_2 = L10_2 + L11_2
    L9_2.shield_value = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.buff_def = L7_2
    L8_2 = L5_2
    L7_2 = L5_2.take_effect_at
    L9_2 = A1_2.position
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L5_2.buff_def = L6_2
  end
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.do_die
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.do_die = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroBarbarian_atk3
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L9_1 = L9_1.Druid_shield
  L7_1(L8_1, L9_1)
  L7_1 = override_method
  L8_1 = L6_1.start
  L9_1 = L0_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.start = L7_1
  L7_1 = override_method
  L8_1 = L6_1.create_buff
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_buff = L7_1
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroBarbarian_ult
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L10_1 = L10_1.HeroBarbarian_explosion_ult
  L8_1(L9_1, L10_1)
  L8_1 = override_method
  L9_1 = L7_1.take_effect_at
  L10_1 = L3_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.take_effect_at = L8_1
end
