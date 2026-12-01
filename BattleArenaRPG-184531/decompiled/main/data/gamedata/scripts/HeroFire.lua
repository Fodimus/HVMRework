local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = 413
L1_1 = {}
L2_1 = {}
L2_1.atk_impact = "Flame_common_hit"
L2_1.atk_bullet = "animation_HeroFire_fireball"
L2_1.sp1_impact = "Flame_sp1"
L2_1.sp3_impact = "Flame_hit"
L2_1.sp3_bullet = "animation_Flame_fireball"
L1_1.HeroFire = L2_1
L2_1 = {}
L2_1.atk_impact = "HeroFire_rare_1_atk_explosion"
L2_1.atk_bullet = "animation_HeroFire_rare_1_atk_fireball"
L2_1.sp1_impact = "HeroFire_rare_1_sp1_explosion"
L2_1.sp3_impact = "HeroFire_rare_1_Sp3_Explosion"
L2_1.sp3_bullet = "animation_HeroFire_rare_1_sp3_fireball"
L1_1.HeroFire_rare_1 = L2_1
L2_1 = {}
L2_1.atk_impact = "Flame_common_hit"
L2_1.atk_bullet = "animation_HeroFire_fireball"
L2_1.sp1_impact = "Flame_sp1"
L2_1.sp3_impact = "Flame_hit"
L2_1.sp3_bullet = "animation_Flame_fireball"
L1_1.HeroFire_epic_1 = L2_1
L2_1 = {}
L2_1.atk_impact = "HeroFire_epic_2_atk_explosion"
L2_1.atk_bullet = "animation_HeroRagnaros_epic_1_Attack_Fireball"
L2_1.sp1_impact = "HeroFire_epic_2_sp1_explosion"
L2_1.sp3_impact = "HeroFire_epic_2_Sp3_Explosion"
L2_1.sp3_bullet = "animation_HeroFire_epic_2_sp3_fireball"
L1_1.HeroFire_epic_2 = L2_1
L2_1 = {}
L2_1.atk_impact = "HeroFire_epic_2_atk_explosion"
L2_1.atk_bullet = "animation_HeroFire_epic_3_atk_fireball"
L2_1.sp1_impact = "HeroFire_epic_2_sp1_explosion"
L2_1.sp3_impact = "HeroFire_epic_2_Sp3_Explosion"
L2_1.sp3_bullet = "animation_HeroFire_epic_3_sp3_fireball"
L1_1.HeroFire_epic_3 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroFire_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFire_atk3
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroFire_ult
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.atk_impact
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp1_impact
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp3_impact
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp3_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroFire_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroFire_pasv2
  L4_2 = L3_2.affected
  L5_2 = A1_2.unit
  L4_2[L5_2] = true
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroFire_pasv2
  if L3_2 then
    L4_2 = L3_2.affected
    L4_2 = L4_2[A1_2]
    if not L4_2 then
      L4_2 = false
    end
    if not L4_2 then
      L5_2 = 390
      L6_2 = A1_2.attribs
      L6_2 = L6_2.PHYSICAL_ARMOR
      L7_2 = L3_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      L6_2 = L6_2 * L7_2
      L6_2 = L6_2 / 100
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L5_2]
      L9_2 = {}
      L10_2 = -L6_2
      L9_2.PHYSICAL_ARMOR = L10_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = L7_2
      L10_2 = A1_2
      L11_2 = L2_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = override_method
      L10_2 = L8_2.on_added
      L11_2 = L4_1
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.on_added = L9_2
      L10_2 = A1_2
      L9_2 = A1_2.add_buff
      L11_2 = L8_2
      L12_2 = L2_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L8_2 = L6_2
    L7_2 = L6_2.get_affected_camp
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2 = L9_2(L10_2)
    L9_2 = -L9_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = #L7_2
    L9_2 = L5_1
    L10_2 = A1_2
    L11_2 = A2_2
    L9_2(L10_2, L11_2)
    if L8_2 < 1 then
      return
    end
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = A1_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[2]
    L10_2 = L5_2 * L10_2
    L10_2 = L10_2 / 100
    L10_2 = 0.5 + L10_2
    L9_2 = L9_2(L10_2)
    L10_2 = math
    L10_2 = L10_2.min
    L11_2 = A1_2.def
    L11_2 = L11_2.script_args
    L11_2 = L11_2[1]
    L12_2 = L8_2
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L6_2.battle
    L11_2 = L11_2.rand
    L12_2 = 1
    L13_2 = L10_2
    L14_2 = 1
    for L15_2 = L12_2, L13_2, L14_2 do
      L17_2 = L11_2
      L16_2 = L11_2.random
      L18_2 = 1
      L19_2 = #L7_2
      L16_2 = L16_2(L17_2, L18_2, L19_2)
      L17_2 = L7_2[L16_2]
      L19_2 = L17_2
      L18_2 = L17_2.take_heal
      L20_2 = L9_2
      L21_2 = "hp"
      L22_2 = L6_2
      L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = table
      L18_2 = L18_2.remove
      L19_2 = L7_2
      L20_2 = L16_2
      L18_2(L19_2, L20_2)
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L7_2 = L4_2
  L6_2 = L4_2.add_buff
  L8_2 = L5_2
  L9_2 = L4_2
  L6_2(L7_2, L8_2, L9_2)
end

function L8_1(A0_2, A1_2)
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

function L9_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L10_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.sp3_bullet
  L4_2(L5_2, L6_2)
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
L11_1 = L11_1.HeroFire_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L1_1[L15_1]
  L15_1 = L15_1.sp1_impact
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroFire_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L1_1[L16_1]
  L16_1 = L16_1.atk_impact
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.preload_resources
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.preload_resources = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroFire_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.sp3_impact
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
  L14_1 = override_method
  L15_1 = L13_1.preload_resources
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroFire_pasv2
if L14_1 then
  L15_1 = {}
  L14_1.affected = L15_1
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = 390
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L11_1.power
  L17_1 = L3_1
  L15_1 = L15_1(L16_1, L17_1)
  L11_1.power = L15_1
end
