local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1

function L0_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.summon_flower
  if L4_2 then
    L4_2 = A1_2.summon_flower
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.summon_flower
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  L5_2 = A1_2.def
  L6_2 = L5_2.aoe_origin
  L7_2 = A1_2.unit
  L7_2 = L7_2.direction
  L9_2 = A1_2
  L8_2 = A1_2.is_manual_aoe
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = A1_2.manual_position
    A2_2 = L8_2 or A2_2
    if not L8_2 then
    end
  end
  if not A2_2 then
    L8_2 = A1_2.target
    if L8_2 then
      L8_2 = A1_2.target
      A2_2 = L8_2.position
    end
  end
  if not A2_2 then
    return
  end
  L8_2 = {}
  L9_2 = A2_2[1]
  L10_2 = L5_2.x_shift
  L10_2 = L10_2 * L7_2
  L9_2 = L9_2 + L10_2
  L10_2 = A2_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  if L6_2 ~= "" then
    L9_2 = A1_2.unit
    L9_2 = L9_2.battle
    L10_2 = L9_2
    L9_2 = L9_2.foreach_alive_unit
    L12_2 = A1_2
    L11_2 = A1_2.affected_camp
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L12_2 in L9_2, L10_2, L11_2 do
      L13_2 = A1_2.unit
      if L12_2 == L13_2 then
      else
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = L12_2.position
        L15_2 = L8_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = L13_2[1]
        L14_2 = L14_2 * L7_2
        L13_2[1] = L14_2
        L14_2 = A1_2.test_point_in_shape
        L15_2 = L13_2
        L17_2 = A1_2
        L16_2 = A1_2.is_manual_aoe
        L16_2, L17_2 = L16_2(L17_2)
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        if L14_2 then
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L4_2
          L16_2 = L12_2
          L14_2(L15_2, L16_2)
          L15_2 = A1_2
          L14_2 = A1_2.take_effect_on
          L16_2 = L12_2
          L14_2(L15_2, L16_2)
        else
        end
      end
    end
  else
    L10_2 = A1_2
    L9_2 = A1_2.take_effect_on
    L11_2 = A1_2.target
    L12_2 = A3_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L9_2 = math
  L9_2 = L9_2.huge
  L10_2 = nil
  L11_2 = 1
  L12_2 = #L4_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = Engine
    L15_2 = L15_2.calc_distance_linear
    L16_2 = A1_2.unit
    L16_2 = L16_2.position
    L17_2 = L4_2[L14_2]
    L17_2 = L17_2.position
    L15_2 = L15_2(L16_2, L17_2)
    if L9_2 > L15_2 then
      L9_2 = L15_2
      L16_2 = L4_2[L14_2]
      L10_2 = L16_2.position
    end
  end
  L11_2 = L5_2.point_effect
  if L11_2 then
    L11_2 = A1_2.unit
    L11_2 = L11_2.battle
    L11_2 = L11_2.delegate
    if L11_2 then
      L11_2 = A1_2.unit
      L11_2 = L11_2.battle
      L11_2 = L11_2.delegate
      L12_2 = L11_2
      L11_2 = L11_2.add_effect
      L13_2 = {}
      L14_2 = L5_2.point_effect
      L13_2.def = L14_2
      L14_2 = L10_2 or L14_2
      if not L10_2 then
        L14_2 = L8_2
      end
      L13_2.origin = L14_2
      L14_2 = A1_2.unit
      L14_2 = L14_2.direction
      L13_2.dir = L14_2
      L11_2(L12_2, L13_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.self_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[293]
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2
    L8_2 = {}
    L8_2.MAGIC_STRENGTH = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2 = L6_2
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L4_2
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.battle
  L2_2 = {}
  L3_2 = nil
  L4_2 = nil
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = A0_2.opp_camp
  L8_2 = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_out_of_view
    L11_2 = L11_2(L12_2)
    if not L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  L6_2 = A0_2.battle
  L6_2 = L6_2.rand
  L7_2 = #L2_2
  if 0 < L7_2 then
    L9_2 = L6_2
    L8_2 = L6_2.random
    L10_2 = 1
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L4_2 = L8_2
    L9_2 = A0_2
    L8_2 = A0_2.get_position_near_target
    L10_2 = L2_2[L4_2]
    L10_2 = L10_2.position
    L11_2 = A0_2.direction
    L12_2 = -60
    L13_2 = 1
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L3_2 = L8_2
  else
    L8_2 = nil
    return L8_2
  end
  return L3_2
end

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L1_2.summon_flower = nil
  L2_2 = {}
  L2_2.id = 174
  L3_2 = A0_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L2_2.level = L3_2
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L3_2 = L1_2.proto
  L3_2 = L3_2.selected_at
  L2_2.selected_at = L3_2
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L3_2.stable_place = true
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L1_2.direction
  L4_2.direction = L5_2
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L1_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L4_2.caster = L1_2
  L5_2 = A0_2.level
  L4_2.skill_level = L5_2
  L5_2 = 294
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L1_2
  L7_2(L8_2, L9_2, L10_2)
  return L4_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.summon_flower
  if L4_2 then
    L4_2 = L3_2.summon_flower
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.summon_flower
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = L5_1
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_1
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L6_2 = L3_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = L3_2
  L11_2 = "Birth"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2.summon_flower = L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.level
  L3_2 = L2_2 / 10
  L3_2 = 20 + L3_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2 * L3_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

L8_1 = hero
L9_1 = L8_1
L8_1 = L8_1.register_additional_unit
L10_1 = 174
L11_1 = {}
L12_1 = "Death"
L13_1 = "Damaged"
L14_1 = "Birth"
L15_1 = "atk"
L11_1[1] = L12_1
L11_1[2] = L13_1
L11_1[3] = L14_1
L11_1[4] = L15_1
L8_1(L9_1, L10_1, L11_1)
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroOlen_atk2
if L8_1 then
  L9_1 = hero
  L10_1 = override_method
  L11_1 = hero
  L11_1 = L11_1.do_die
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.do_die = L10_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_at = L9_1
  L9_1 = override_method
  L10_1 = L8_1.calc_gs
  L11_1 = L7_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.calc_gs = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroOlen_ult
if L9_1 then
  L10_1 = override_method
  L11_1 = L9_1.take_effect_at
  L12_1 = L2_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_at = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L3_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
