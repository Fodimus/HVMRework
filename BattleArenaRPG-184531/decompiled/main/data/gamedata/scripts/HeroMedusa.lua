local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = {}
L1_1 = {}
L1_1.atk3 = "animation_HeroMedusa_Sp3_Arrow"
L0_1.HeroMedusa = L1_1
L1_1 = {}
L1_1.atk3 = "animation_HeroMedusa_Sp3_Arrow"
L0_1.HeroMedusa_rare_1 = L1_1
L1_1 = {}
L1_1.atk3 = "animation_HeroMedusa_Sp3_Arrow"
L0_1.HeroMedusa_epic_1 = L1_1
L1_1 = {}
L1_1.atk3 = "animation_HeroMedusa_epic_2_Sp3_Arrow"
L0_1.HeroMedusa_epic_2 = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L0_1[L5_2]
  L5_2 = L5_2.atk3
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroMedusa_atk3
  if L3_2 then
    L4_2 = L3_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk3
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.opp_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = 344
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = L3_2
    L6_2(L7_2, L8_2, L9_2)
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.Lily_sp1_impact_effect
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L8_2 = A2_2
    L7_2 = A2_2.add_effect
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  end
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = A0_2[1]
  L2_2 = L2_2.hp
  L3_2 = A0_2[1]
  L3_2 = L3_2.attribs
  L3_2 = L3_2.HP
  L2_2 = L2_2 / L3_2
  L3_2 = 2
  L4_2 = #A0_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2[L6_2]
    L7_2 = L7_2.hp
    L8_2 = A0_2[L6_2]
    L8_2 = L8_2.attribs
    L8_2 = L8_2.HP
    L7_2 = L7_2 / L8_2
    if L2_2 > L7_2 then
      L2_2 = L7_2
      L1_2 = L6_2
    end
  end
  return L1_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.unit
  L7_2 = L7_2.self_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L4_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L5_2 = table
  L5_2 = L5_2.sort
  L6_2 = L4_2
  
  function L7_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L5_2(L6_2, L7_2)
  L5_2 = #L4_2
  if L5_2 == 0 then
    return
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if not L5_2 then
    L5_2 = 1
  end
  L6_2 = #L4_2
  if L5_2 > L6_2 then
    L5_2 = #L4_2
  end
  L6_2 = 1
  L7_2 = L5_2
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L11_2 = A1_2
    L10_2 = A1_2.take_effect_on
    L12_2 = L4_2[L9_2]
    L13_2 = A1_2.unit
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.height
  L4_2 = L2_2.z_speed
  L5_2 = A1_2.def
  L5_2 = L5_2.tile_gravity
  L6_2 = 0.5 * L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  L9_2 = L7_2 ^ 2
  L10_2 = 4 * L6_2
  L10_2 = L10_2 * L8_2
  L9_2 = L9_2 - L10_2
  L10_2 = -L7_2
  L11_2 = L9_2 ^ 0.5
  L10_2 = L10_2 - L11_2
  L11_2 = 2 * L6_2
  L10_2 = L10_2 / L11_2
  L11_2 = {}
  L12_2 = -40
  L13_2 = -75
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = {}
  L13_2 = A1_2.target
  L13_2 = L13_2.position
  L13_2 = L13_2[1]
  L14_2 = L11_2[1]
  L15_2 = A1_2.unit
  L15_2 = L15_2.direction
  L14_2 = L14_2 * L15_2
  L13_2 = L13_2 + L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.position
  L14_2 = L14_2[2]
  L15_2 = L11_2[2]
  L14_2 = L14_2 + L15_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L10_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = {}
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.foreach_alive_unit
    L9_2 = A1_2.unit
    L9_2 = L9_2.self_camp
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      L11_2 = L10_2.config
      L11_2 = L11_2.is_summoned
      if not L11_2 then
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = L6_2
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
      end
    end
    L7_2 = #L6_2
    if 0 < L7_2 then
      L7_2 = L4_1
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = L6_2[L7_2]
      L9_2 = L8_2
      L8_2 = L8_2.take_heal
      L10_2 = L5_2
      L11_2 = "hp"
      L12_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.heal_plus
      L9_2 = L6_2[L7_2]
      L9_2 = L9_2.custom_effect
      if not L9_2 then
        L9_2 = L6_2[L7_2]
        L10_2 = L9_2
        L9_2 = L9_2.add_effect
        L11_2 = {}
        L11_2.def = L8_2
        L9_2(L10_2, L11_2)
        L9_2 = L6_2[L7_2]
        L9_2.custom_effect = true
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.custom_effect
    if L6_2 then
      L5_2.custom_effect = false
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A1_2.trigger_passive = true
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.trigger_passive
  if L3_2 then
    A1_2.trigger_passive = nil
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroMedusa_atk4
    if L3_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.self_camp
      L6_2 = -L6_2
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L9_2 = L3_2
        L8_2 = L3_2.take_effect_on
        L10_2 = L7_2
        L11_2 = A1_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroMedusa_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.Lily_sp1_impact_effect
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 344
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L3_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroMedusa_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroMedusa_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.preload_resources
  L16_1 = L1_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L16_1 = L16_1.heal_plus
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.create_projectile
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.create_projectile = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroMedusa_atk4
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_die
  L18_1 = L9_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_die = L16_1
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.do_delay_damage
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_delay_damage = L16_1
end
