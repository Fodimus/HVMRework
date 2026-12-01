local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_epic_1 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord_rare_1 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord_epic_2 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord_epic_3 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_epic_4 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord_epic_5 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_epic_6 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_heroic_1 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_epic_7 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_epic_8 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_heroic_2 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_epic_1_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord_epic_1#animation_HeroOverlord_epic_1_sp1_aura"
L1_1.HeroOverlord_heroic_3 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroOverlord_sp1_aura"
L2_1.sp1_aura_effect = "HeroOverlord#animation_HeroOverlord_sp1_aura"
L1_1.HeroOverlord_epic_9 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = A1_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.area
  L2_2 = L2_2.affected_unit
  L3_2 = A1_2.unit
  L2_2[L3_2] = nil
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time
  if not (L3_2 <= 0) then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_16
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.terminate
  L3_2(L4_2)
  do return end
  ::lbl_16::
  L3_2 = A1_2.time
  if L3_2 < 0.4 then
    L3_2 = A1_2.end_loop
    if not L3_2 then
      A1_2.end_loop = true
      L3_2 = A1_2.delegate
      if L3_2 then
        L3_2 = A1_2.delegate
        L4_2 = L3_2
        L3_2 = L3_2.do_action
        L5_2 = "End"
        L6_2 = false
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A1_2.affect_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = A1_2.affected_unit
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_sq
      L8_2 = L6_2.position
      L9_2 = A1_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L7_2 = L7_2 ^ 0.5
      L8_2 = A1_2.aoe
      if not (L7_2 < L8_2) then
        goto lbl_129
      end
      L8_2 = L6_2.self_camp
      L9_2 = A1_2.self_camp
      L8_2 = L8_2 == L9_2
      if L8_2 then
        L9_2 = A1_2.healing
        if L9_2 then
          goto lbl_62
        end
      end
      L9_2 = A1_2.damage
      ::lbl_62::
      L10_2 = A1_2.skill_pasv
      if L10_2 and L8_2 then
        L10_2 = A1_2.skill_pasv
        L10_2 = L10_2[2]
        L9_2 = L9_2 + L10_2
      else
        L10_2 = A1_2.skill_pasv
        if L10_2 then
          L10_2 = A1_2.skill_pasv
          L10_2 = L10_2[1]
          L9_2 = L9_2 + L10_2
        end
      end
      L10_2 = common
      L10_2 = L10_2.wraptable
      L11_2 = Defs
      L11_2 = L11_2.buffs
      L11_2 = L11_2.by_id
      L12_2 = A1_2.buff_id
      L11_2 = L11_2[L12_2]
      L12_2 = {}
      L13_2 = L9_2 or L13_2
      if not L9_2 then
        L13_2 = 0
      end
      L12_2.HEALTH_SUPPLY = L13_2
      if L8_2 then
        L13_2 = {}
        L14_2 = "uncontrollable"
        L13_2[1] = L14_2
        if L13_2 then
          goto lbl_97
        end
      end
      L13_2 = {}
      ::lbl_97::
      L12_2.control_effects = L13_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = Buff
      L11_2 = L11_2.create
      L12_2 = L10_2
      L13_2 = L6_2
      L14_2 = A1_2.unit
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L11_2.area = A1_2
      L12_2 = override_method
      L13_2 = L11_2.on_added
      L14_2 = L2_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_added = L12_2
      L12_2 = override_method
      L13_2 = L11_2.on_removed
      L14_2 = L3_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.on_removed = L12_2
      L13_2 = L6_2
      L12_2 = L6_2.add_buff
      L14_2 = L11_2
      L15_2 = A1_2.unit
      L12_2(L13_2, L14_2, L15_2)
    else
      L7_2 = A1_2.affected_unit
      L7_2 = L7_2[L6_2]
      if L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.remove_buff
        L9_2 = A1_2.affected_unit
        L9_2 = L9_2[L6_2]
        L7_2(L8_2, L9_2)
      end
    end
    ::lbl_129::
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.delegate
  if L2_2 then
    L2_2 = A1_2.delegate
    L2_2 = L2_2._show_end
    if L2_2 then
    else
      L2_2 = A1_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.show_end_anim
      L2_2(L3_2)
    end
  end
  L2_2 = pairs
  L3_2 = A1_2.affected_unit
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L5_2
    L7_2 = L5_2.remove_buff
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.aoe_radius
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L7_2 = L4_2.position
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.camp
  L9_2 = L9_2.both
  L8_2.affected_camp = L9_2
  L8_2.position = L7_2
  L9_2 = A1_2.unit
  L9_2 = L9_2.def
  L9_2 = L9_2.skelet
  L9_2 = L1_1[L9_2]
  L9_2 = L9_2.sp1_aura_effect
  L8_2.effect = L9_2
  L8_2.effect_scale = 0.15
  L9_2 = L6_2 + 1
  L8_2.interval = L9_2
  L8_2.time = L6_2
  L9_2 = A1_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[2]
  L11_2 = L4_2.skills
  L11_2 = L11_2.HeroOverlord_pasv2
  if L11_2 then
    L12_2 = L11_2.def
    L12_2 = L12_2.script_args
    L12_2 = L12_2[1]
    L9_2 = L9_2 + L12_2
    L12_2 = L11_2.def
    L12_2 = L12_2.script_args
    L12_2 = L12_2[2]
    L10_2 = L10_2 + L12_2
  end
  L12_2 = {}
  L12_2.aoe = L5_2
  L12_2.healing = L9_2
  L12_2.damage = L10_2
  L13_2 = A1_2.buff_def
  L13_2 = L13_2.id
  L12_2.buff_id = L13_2
  L13_2 = L0_1.create
  L14_2 = L4_2
  L15_2 = L8_2
  L16_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.update
  L16_2 = L4_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.update = L14_2
  L14_2 = override_method
  L15_2 = L13_2.terminate
  L16_2 = L5_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.terminate = L14_2
  L14_2 = {}
  L13_2.affected_unit = L14_2
  L14_2 = L4_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_area
  L16_2 = L13_2
  L14_2(L15_2, L16_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.def
  L5_2 = A1_2.unit
  L5_2 = L5_2.direction
  L6_2 = {}
  L7_2 = A1_2.unit
  A2_2 = L7_2.position
  L7_2 = {}
  L8_2 = A2_2[1]
  L9_2 = L4_2.x_shift
  L9_2 = L9_2 * L5_2
  L8_2 = L8_2 + L9_2
  L9_2 = A2_2[2]
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = A1_2.unit
  L8_2 = L8_2.battle
  L9_2 = L8_2
  L8_2 = L8_2.foreach_alive_unit
  L11_2 = A1_2
  L10_2 = A1_2.affected_camp
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L10_2(L11_2)
  L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L11_2 in L8_2, L9_2, L10_2 do
    L12_2 = A1_2.unit
    if L11_2 == L12_2 then
      L12_2 = A1_2.unit
      L13_2 = L12_2
      L12_2 = L12_2.take_heal
      L14_2 = A1_2.def
      L14_2 = L14_2.script_args
      L14_2 = L14_2[1]
      L15_2 = "hp"
      L16_2 = A1_2.unit
      L12_2(L13_2, L14_2, L15_2, L16_2)
    else
      L12_2 = Engine
      L12_2 = L12_2.vec_sub
      L13_2 = L11_2.position
      L14_2 = L7_2
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L12_2[1]
      L13_2 = L13_2 * L5_2
      L12_2[1] = L13_2
      L13_2 = A1_2.test_point_in_shape
      L14_2 = L12_2
      L16_2 = A1_2
      L15_2 = A1_2.is_manual_aoe
      L15_2, L16_2 = L15_2(L16_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      if L13_2 then
        L13_2 = table
        L13_2 = L13_2.insert
        L14_2 = L6_2
        L15_2 = L11_2
        L13_2(L14_2, L15_2)
      else
      end
    end
  end
  L8_2 = #L6_2
  L8_2 = 1 < L8_2
  A1_2.extra_damage = L8_2
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = A1_2
    L13_2 = A1_2.take_effect_on
    L15_2 = L12_2
    L16_2 = A3_2
    L13_2(L14_2, L15_2, L16_2)
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.extra_damage
  if L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[2]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  A1_2.knock_count = 0
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.knock_count
  if 1 < L4_2 then
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_heal
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L7_2 = "hp"
    L8_2 = A1_2.unit
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.is_stable
      L5_2 = L5_2(L6_2)
      if not L5_2 then
        L5_2 = A1_2.unit
        L6_2 = math
        L6_2 = L6_2.abs
        L7_2 = L5_2.position
        L7_2 = L7_2[1]
        L8_2 = A2_2.position
        L8_2 = L8_2[1]
        L7_2 = L7_2 - L8_2
        L6_2 = L6_2(L7_2)
        L6_2 = L6_2 - 100
        L8_2 = A2_2
        L7_2 = A2_2.knock_up
        L9_2 = 0.2
        L10_2 = {}
        L11_2 = L5_2.direction
        L11_2 = -L11_2
        L11_2 = L11_2 * L6_2
        L12_2 = L5_2.speeder
        L11_2 = L11_2 * L12_2
        L12_2 = 0.5
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = A1_2.knock_count
        L7_2 = L7_2 + 1
        A1_2.knock_count = L7_2
      end
    end
  end
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroOverlord_ult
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
  L15_1 = L15_1.sp1_aura
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroOverlord_atk2
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.take_effect_at
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_at = L13_1
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroOverlord_atk3
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
  L14_1 = override_method
  L15_1 = L13_1.take_effect_on
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_on = L14_1
end
