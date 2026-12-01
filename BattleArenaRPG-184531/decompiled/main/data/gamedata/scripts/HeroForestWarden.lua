local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_Explosion = "HeroForestWarden_Sp1_Explosion"
L1_1.sp2_t_disappear = "HeroForestWarden_Sp2_Teleport_disappear"
L1_1.sp2_t_appear = "HeroForestWarden_Sp2_Teleport_appear"
L0_1.HeroForestWarden = L1_1
L1_1 = {}
L1_1.sp1_Explosion = "HeroForestWarden_rare_1_Sp1_Explosion"
L1_1.sp2_t_disappear = "HeroForestWarden_rare_1_Sp2_disappear"
L1_1.sp2_t_appear = "HeroForestWarden_rare_1_Sp2_appear"
L0_1.HeroForestWarden_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = 1
  L3_2 = #A0_2
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L7_2 = A1_2
    L6_2 = A1_2.take_effect_on
    L8_2 = A0_2[L5_2]
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.heal_plus
  L7_2 = Defs
  L7_2 = L7_2.effects
  L7_2 = L7_2.by_name
  L8_2 = A1_2.unit
  L8_2 = L8_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.sp1_Explosion
  L7_2 = L7_2[L8_2]
  L8_2 = A1_2.unit
  L8_2 = L8_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.foreach_alive_unit
  L11_2 = A1_2
  L10_2 = A1_2.affected_camp
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L11_2 in L8_2, L9_2, L10_2 do
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
  L8_2 = A1_2.unit
  L8_2 = L8_2.skills
  L8_2 = L8_2.HeroForestWarden_atk4
  if L8_2 then
    L9_2 = L1_1
    L10_2 = L4_2
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = 1
  L10_2 = 3
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = A1_2.manual_target
    if L13_2 then
      L14_2 = A1_2
      L13_2 = A1_2.take_effect_on
      L15_2 = A1_2.manual_target
      L16_2 = A1_2.unit
      L13_2(L14_2, L15_2, L16_2)
    else
      L13_2 = #L4_2
      if L13_2 == 0 then
        break
      end
      L14_2 = L5_2
      L13_2 = L5_2.random
      L15_2 = 1
      L16_2 = #L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L15_2 = A1_2
      L14_2 = A1_2.take_effect_on
      L16_2 = L4_2[L13_2]
      L17_2 = A1_2.unit
      L14_2(L15_2, L16_2, L17_2)
      L14_2 = L4_2[L13_2]
      L14_2 = L14_2.custom_effect
      if not L14_2 then
        L14_2 = L4_2[L13_2]
        L15_2 = L14_2
        L14_2 = L14_2.add_effect
        L16_2 = {}
        L16_2.def = L6_2
        L14_2(L15_2, L16_2)
        L14_2 = L4_2[L13_2]
        L15_2 = L14_2
        L14_2 = L14_2.add_effect
        L16_2 = {}
        L16_2.def = L7_2
        L14_2(L15_2, L16_2)
        L14_2 = L4_2[L13_2]
        L14_2.custom_effect = true
      end
    end
  end
  L9_2 = A1_2.unit
  L9_2 = L9_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.foreach_alive_unit
  L12_2 = A1_2
  L11_2 = A1_2.affected_camp
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L11_2(L12_2)
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = L12_2.custom_effect
    if L13_2 then
      L12_2.custom_effect = false
    end
  end
  L9_2 = A1_2.manual_target
  if L9_2 then
    L9_2 = A1_2.manual_target
    L10_2 = L9_2
    L9_2 = L9_2.add_effect
    L11_2 = {}
    L11_2.def = L6_2
    L9_2(L10_2, L11_2)
    L9_2 = A1_2.manual_target
    L10_2 = L9_2
    L9_2 = L9_2.add_effect
    L11_2 = {}
    L11_2.def = L7_2
    L9_2(L10_2, L11_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = Defs
  L2_2 = L2_2.effects
  L2_2 = L2_2.by_name
  L3_2 = A1_2.caster
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L3_2 = L0_1[L3_2]
  L3_2 = L3_2.sp2_t_disappear
  L2_2 = L2_2[L3_2]
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.add_effect
  L5_2 = {}
  L5_2.def = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.caster
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroForestWarden_atk2
  L4_2 = L3_2.def
  L4_2 = L4_2.base_value
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.take_heal
  L7_2 = L4_2
  L8_2 = "hp"
  L9_2 = A1_2.unit
  L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0.3
    L6_2.time = 0.5
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = A1_2.unit
    L8_2 = L8_2.def
    L8_2 = L8_2.skelet
    L8_2 = L0_1[L8_2]
    L8_2 = L8_2.sp2_t_appear
    L7_2 = L7_2[L8_2]
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L7_2 = A2_2.direction
    L6_2.dir = L7_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L3_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L5_1(A0_2)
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.unit
  L7_2 = L7_2.self_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = A1_2.unit
    if L8_2 ~= L9_2 then
      L9_2 = L8_2.config
      L9_2 = L9_2.is_summoned
      if not L9_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L4_2
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
      end
    end
  end
  L5_2 = #L4_2
  if 0 < L5_2 then
    L5_2 = L5_1
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    L7_2 = A1_2
    L6_2 = A1_2.take_effect_on
    L8_2 = L4_2[L5_2]
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.def
  L1_2 = L1_2.script_args
  L1_2 = L1_2[1]
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A0_2.unit
  L4_2 = L4_2.self_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = A0_2.unit
    if L5_2 ~= L6_2 then
      L6_2 = L5_2.config
      L6_2 = L6_2.is_summoned
      if not L6_2 then
        L6_2 = L5_2.hp
        L7_2 = L5_2.attribs
        L7_2 = L7_2.HP
        L6_2 = L6_2 / L7_2
        if L1_2 > L6_2 then
          L6_2 = false
          return L6_2
        end
      end
    end
  end
  L2_2 = true
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "not_enough_enemies"
    return L3_2, L4_2
  end
  L3_2 = L7_1
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = false
    L4_2 = "allies_full_health"
    return L3_2, L4_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = 374
  L7_2 = 375
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L6_2 = L6_2.rand
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L7_2 = 2
  L8_2 = #L4_2
  if L7_2 > L8_2 then
    L7_2 = #L4_2
  end
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = L6_2
    L12_2 = L6_2.random
    L14_2 = 1
    L15_2 = #L4_2
    L12_2 = L12_2(L13_2, L14_2, L15_2)
    L13_2 = L4_2[L12_2]
    L15_2 = A1_2
    L14_2 = A1_2.take_effect_on
    L16_2 = L13_2
    L17_2 = A1_2.unit
    L14_2(L15_2, L16_2, L17_2)
    L15_2 = L6_2
    L14_2 = L6_2.random
    L16_2 = 1
    L17_2 = #L5_2
    L14_2 = L14_2(L15_2, L16_2, L17_2)
    L15_2 = L5_2[L14_2]
    L16_2 = Defs
    L16_2 = L16_2.buffs
    L16_2 = L16_2.by_id
    L16_2 = L16_2[L15_2]
    L18_2 = L13_2
    L17_2 = L13_2.add_buff
    L19_2 = L16_2
    L20_2 = A1_2
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = table
    L17_2 = L17_2.remove
    L18_2 = L4_2
    L19_2 = L12_2
    L17_2(L18_2, L19_2)
  end
end

L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroForestWarden_ult
L12_1 = L10_1
L11_1 = L10_1.register_additional_effect
L13_1 = Defs
L13_1 = L13_1.effects
L13_1 = L13_1.by_name
L13_1 = L13_1.heal_plus
L11_1(L12_1, L13_1)
L12_1 = L10_1
L11_1 = L10_1.register_additional_effect
L13_1 = Defs
L13_1 = L13_1.effects
L13_1 = L13_1.by_name
L14_1 = hero
L14_1 = L14_1.def
L14_1 = L14_1.skelet
L14_1 = L0_1[L14_1]
L14_1 = L14_1.sp1_Explosion
L13_1 = L13_1[L14_1]
L11_1(L12_1, L13_1)
L11_1 = override_method
L12_1 = L10_1.take_effect_at
L13_1 = L2_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.take_effect_at = L11_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroForestWarden_atk2
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp2_t_appear
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.sp2_t_disappear
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
  L12_1 = override_method
  L13_1 = L11_1.can_cast_with_target
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.can_cast_with_target = L12_1
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroForestWarden_atk3
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.Shield_physic
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.Shield_magic
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
end
