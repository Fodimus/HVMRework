local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L1_1.atk_impact = "HeroSuperman_attack_explosion"
L1_1.atk_bullet = "animation_HeroSuperman_attack_bullet"
L0_1.HeroSuperman = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroSuperman_rare_1_attack_explosion"
L1_1.atk_bullet = "animation_HeroSuperman_rare_1_attack_bullet"
L0_1.HeroSuperman_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSuperman_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk_bullet
    L6_2.tile_art = L7_2
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_impact
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = 332
  L6_2 = Defs
  L6_2 = L6_2.buffs
  L6_2 = L6_2.by_id
  L6_2 = L6_2[L5_2]
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = 332
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = 3
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L6_2 = {}
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L6_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = #L6_2
  if L4_2 > L7_2 then
    L4_2 = #L6_2
  end
  L8_2 = A1_2
  L7_2 = A1_2.select_force_target
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L8_2 = 1
    L9_2 = L4_2
    L10_2 = 1
    for L11_2 = L8_2, L9_2, L10_2 do
      L13_2 = A1_2
      L12_2 = A1_2.take_effect_on
      L14_2 = L7_2
      L15_2 = A1_2
      L12_2(L13_2, L14_2, L15_2)
    end
    return
  end
  L8_2 = 1
  L9_2 = L4_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L5_2
    L12_2 = L5_2.random
    L14_2 = 1
    L15_2 = #L6_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L6_2[L12_2]
    L16_2 = A1_2
    L13_2(L14_2, L15_2, L16_2)
    L13_2 = table
    L13_2 = L13_2.remove
    L14_2 = L6_2
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.target
  L2_2 = L2_2.position
  L3_2 = A1_2.unit
  L5_2 = A1_2
  L4_2 = A1_2.select_force_target
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.vec_sub
      L10_2 = L8_2.position
      L11_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L9_2[1]
      L11_2 = A1_2.unit
      L11_2 = L11_2.direction
      L10_2 = L10_2 * L11_2
      L9_2[1] = L10_2
      L10_2 = A1_2.test_point_in_shape
      L11_2 = L9_2
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L10_2 = L4_2 or L10_2
        if not L4_2 then
          L10_2 = L8_2
        end
        A1_2.target = L10_2
        L11_2 = A1_2
        L10_2 = A1_2.do_attack
        L10_2(L11_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A2_2 then
    L4_2 = A2_2
    L3_2 = A2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = A1_2.skill
  L4_2 = L3_2
  L3_2 = L3_2.take_effect_on
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.affect_times
  L4_2 = A1_2.affect_times
  L4_2 = L4_2[A2_2]
  if not L4_2 then
    L4_2 = 0
  end
  L4_2 = L4_2 + 1
  L3_2[A2_2] = L4_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.hit
  L5_2 = L7_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.hit = L3_2
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 and A3_2 == A1_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A2_2.self_camp
      L5_2 = A1_2.self_camp
      if L4_2 ~= L5_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroSuperman_pasv2
        L6_2 = L4_2
        L5_2 = L4_2.take_effect_at
        L7_2 = A1_2.position
        L8_2 = A1_2
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2
    L8_2 = A1_2.take_effect_on
    L10_2 = L7_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L1_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroSuperman_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.atk_impact
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.preload_resources
  L15_1 = L11_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.preload_resources = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroSuperman_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroSuperman_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L5_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSuperman_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.on_attack_frame
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.on_attack_frame = L16_1
  L16_1 = override_method
  L17_1 = L15_1.create_chain
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.create_chain = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroSuperman_pasv2
if L16_1 then
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.handle_unit_die_event
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.handle_unit_die_event = L18_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
