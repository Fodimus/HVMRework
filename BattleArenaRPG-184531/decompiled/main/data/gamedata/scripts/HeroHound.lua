local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L1_1.atk_bullet = "animation_Hound_bullet_rings"
L1_1.atk2_bullet = "animation_Hound_bullet"
L0_1.HeroHound = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_Hound_rare_1_bullet_rings"
L1_1.atk2_bullet = "animation_Hound_rare_1_bullet"
L0_1.HeroHound_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroHound_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroHound_atk2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk2_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.target
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = L3_2 / 100
  L4_2 = 0
  L6_2 = A1_2
  L5_2 = A1_2.select_force_target
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    if 5 <= L4_2 then
      break
    end
    L4_2 = L4_2 + 1
    L10_2 = L5_2 or L10_2
    if not L5_2 then
      L10_2 = L9_2
    end
    A1_2.target = L10_2
    L10_2 = A0_2
    L11_2 = A1_2
    L10_2 = L10_2(L11_2)
    if L9_2 == L2_2 then
      L11_2 = 1
      if L11_2 then
        goto lbl_32
      end
    end
    L11_2 = L3_2
    ::lbl_32::
    L10_2.damage_modifier = L11_2
    L12_2 = L10_2
    L11_2 = L10_2.enable_track
    L13_2 = A1_2.target
    L11_2(L12_2, L13_2)
    L11_2 = A1_2.unit
    L11_2 = L11_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_projectile
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.damage_modifier
  L3_2 = L3_2 * L4_2
  L4_2 = A2_2.damage_modifier
  return L3_2, L4_2
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = 200
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = L3_2 * L2_2
  L5_2 = A1_2
  L4_2 = A1_2.calc_events_multiplier
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.calc_aoe_multiplier
  L5_2 = L5_2(L6_2)
  L7_2 = A1_2
  L6_2 = A1_2.calc_track_multiplier
  L6_2 = L6_2(L7_2)
  L8_2 = A1_2
  L7_2 = A1_2.calc_skill_portion
  L7_2 = L7_2(L8_2)
  L8_2 = L3_2 * L4_2
  L8_2 = L8_2 * L5_2
  L8_2 = L8_2 * L7_2
  L3_2 = L8_2 * L6_2
  return L3_2
end

L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroHound_atk2
if L6_1 then
  L7_1 = override_method
  L8_1 = L6_1.create_projectile
  L9_1 = L2_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.create_projectile = L7_1
  L7_1 = override_method
  L8_1 = L6_1.power
  L9_1 = L3_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.power = L7_1
  L7_1 = override_method
  L8_1 = L6_1.calc_events_multiplier
  L9_1 = L4_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.calc_events_multiplier = L7_1
  L7_1 = override_method
  L8_1 = L6_1.calc_gs
  L9_1 = L5_1
  L7_1 = L7_1(L8_1, L9_1)
  L6_1.calc_gs = L7_1
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = 34
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.remove_buff_by_id
  L8_2 = L4_2
  L6_2(L7_2, L8_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if A2_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if L4_2 then
      return
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroHound_atk5
  if L4_2 and L6_2 then
    L7_2 = A1_2.def
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L8_2 = L8_2.VAMPIREV
    L9_2 = L5_2 * L8_2
    L10_2 = 100 + L8_2
    L11_2 = A2_2.level
    L10_2 = L10_2 + L11_2
    L9_2 = L9_2 / L10_2
    L10_2 = L7_2.vampirev_p
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 * 0.01
    L10_2 = A1_2.unit
    L10_2 = L10_2.battle
    L10_2 = L10_2.rand
    L11_2 = {}
    L12_2 = A1_2.unit
    L12_2 = L12_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.foreach_alive_unit
    L14_2 = A1_2.unit
    L14_2 = L14_2.self_camp
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    for L15_2 in L12_2, L13_2, L14_2 do
      L16_2 = A1_2.unit
      if L15_2 ~= L16_2 then
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L11_2
        L18_2 = L15_2
        L16_2(L17_2, L18_2)
      end
    end
    L12_2 = #L11_2
    if 0 < L12_2 then
      L14_2 = L10_2
      L13_2 = L10_2.random
      L15_2 = 1
      L16_2 = #L11_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = L11_2[L13_2]
      L6_2.ally_target = L14_2
      L14_2 = L11_2[L13_2]
      L15_2 = L14_2
      L14_2 = L14_2.take_heal
      L16_2 = L9_2
      L17_2 = "mp"
      L18_2 = A1_2.unit
      L14_2(L15_2, L16_2, L17_2, L18_2)
    end
    L14_2 = L6_2
    L13_2 = L6_2.take_effect_on
    L15_2 = A2_2
    L16_2 = A1_2.unit
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.level
  L4_2 = A1_2.group_def
  L4_2 = L4_2.growths
  L4_2 = L4_2[1]
  L4_2 = L4_2.value
  L5_2 = A1_2.group_def
  L5_2 = L5_2.growths
  L5_2 = L5_2[1]
  L5_2 = L5_2.mul
  L6_2 = L5_2 * L4_2
  L6_2 = L6_2 * L3_2
  L7_2 = L6_2
  L8_2 = 1
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.def
  L7_2 = A1_2.unit
  L7_2 = L7_2.attribs
  L7_2 = L7_2.VAMPIREV
  if L4_2 then
    L8_2 = A1_2.ally_target
    if L8_2 then
      L8_2 = L5_2 * L7_2
      L9_2 = 100 + L7_2
      L10_2 = A2_2.level
      L9_2 = L9_2 + L10_2
      L8_2 = L8_2 / L9_2
      L9_2 = L6_2.vampirev_p
      L8_2 = L8_2 * L9_2
      L8_2 = L8_2 * 0.01
      L9_2 = A1_2.ally_target
      L10_2 = L9_2
      L9_2 = L9_2.take_heal
      L11_2 = L8_2
      L12_2 = "hp"
      L13_2 = A1_2.unit
      L9_2(L10_2, L11_2, L12_2, L13_2)
    end
  end
  A1_2.ally_target = nil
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

function L12_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

L13_1 = hero
L14_1 = override_method
L15_1 = hero
L15_1 = L15_1.reset
L16_1 = L1_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroHound_atk
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.preload_resources
  L16_1 = L11_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.preload_resources = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroHound_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.preload_resources
  L17_1 = L12_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.preload_resources = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroHound_atk3
if L15_1 then
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroHound_atk5
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.power
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.power = L17_1
end
