local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 747
L1_1 = {}
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_sp2_bullet"
L1_1.HeroUndead = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_1_sp2_bullet"
L1_1.HeroUndead_epic_1 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_2_sp2_bullet"
L1_1.HeroUndead_epic_2 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_3_sp2_bullet"
L1_1.HeroUndead_epic_3 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_4_sp2_bullet"
L1_1.HeroUndead_epic_4 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_5_sp2_bullet"
L1_1.HeroUndead_epic_5 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_6_sp2_bullet"
L1_1.HeroUndead_epic_6 = L2_1
L2_1 = {}
L2_1.sp2_bullet = "animation_HeroUndead_epic_7_sp2_bullet"
L1_1.HeroUndead_epic_7 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroUndead_atk2
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.sp2_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L5_2 = A1_2.trigger_count
      L6_2 = A1_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      if not (L5_2 >= L6_2) then
        L5_2 = A1_2.trigger_count
        L5_2 = L5_2 + 1
        A1_2.trigger_count = L5_2
        L5_2 = A1_2.unit
        L6_2 = L5_2
        L5_2 = L5_2.set_mp
        L7_2 = A1_2.unit
        L7_2 = L7_2.attribs
        L7_2 = L7_2.MP
        L5_2(L6_2, L7_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.enchanted
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.alive_camps
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L13_2 = L5_2
      L12_2 = L5_2.random
      L14_2 = 1
      L15_2 = #L3_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L3_2[L12_2]
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = pairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.buff_effects
    L12_2 = L12_2.untargetable
    if L12_2 then
    else
      if L2_2 then
        L12_2 = A1_2.unit
        if L11_2 == L12_2 then
      end
      else
        A1_2.target = L11_2
        L12_2 = A0_2
        L13_2 = A1_2
        L12_2 = L12_2(L13_2)
        L14_2 = L12_2
        L13_2 = L12_2.enable_track
        L15_2 = A1_2.target
        L13_2(L14_2, L15_2)
        L13_2 = A1_2.unit
        L13_2 = L13_2.battle
        L14_2 = L13_2
        L13_2 = L13_2.add_projectile
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L5_2 = {}
    L6_2 = -1
    L7_2 = 0
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L6_2 = A2_2.position
    L6_2 = L6_2[1]
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    if L6_2 == L7_2 then
      L6_2 = Engine
      L6_2 = L6_2.vec_normalize
      L7_2 = {}
      L8_2 = L3_2.direction
      L8_2 = -L8_2
      L9_2 = 0
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L6_2 = L6_2(L7_2)
      L5_2 = L6_2
    else
      L6_2 = Engine
      L6_2 = L6_2.vec_normalize
      L7_2 = Engine
      L7_2 = L7_2.vec_comp_mult
      L8_2 = {}
      L9_2 = -1
      L10_2 = 0
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L9_2 = Engine
      L9_2 = L9_2.vec_sub
      L10_2 = A2_2.position
      L11_2 = L3_2.position
      L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
      L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
      L5_2 = L6_2
    end
    L6_2 = math
    L6_2 = L6_2.abs
    L7_2 = L3_2.position
    L7_2 = L7_2[1]
    L8_2 = A2_2.position
    L8_2 = L8_2[1]
    L7_2 = L7_2 - L8_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2 - 50
    L8_2 = A2_2
    L7_2 = A2_2.knock_up
    L9_2 = A1_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L10_2 = Engine
    L10_2 = L10_2.vec_mult
    L11_2 = L5_2
    L12_2 = L6_2
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = A2_2
        L7_2 = A2_2.has_buff
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[3]
        L7_2 = L7_2(L8_2, L9_2)
        if L7_2 then
          L7_2 = Defs
          L7_2 = L7_2.buffs
          L7_2 = L7_2.by_id
          L8_2 = A1_2.def
          L8_2 = L8_2.script_args
          L8_2 = L8_2[2]
          L7_2 = L7_2[L8_2]
          L8_2 = Buff
          L8_2 = L8_2.create
          L9_2 = L7_2
          L10_2 = A2_2
          L11_2 = L3_2
          L8_2 = L8_2(L9_2, L10_2, L11_2)
          L10_2 = A2_2
          L9_2 = A2_2.add_buff
          L11_2 = L8_2
          L12_2 = L3_2
          L9_2(L10_2, L11_2, L12_2)
        end
      end
    end
    return L5_2
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A2_2
    L5_2 = A2_2.is_a
    if L5_2 then
      L5_2 = A2_2.is_a
      L6_2 = Buff
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_23
      end
    end
    L5_2 = Buff
    L6_2 = A2_2
    L7_2 = A1_2
    L8_2 = A3_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = L5_2
    ::lbl_23::
    L6_2 = L4_2
    L5_2 = L4_2.has_negative_controll_effect
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.skills
      L5_2 = L5_2.HeroUndead_pasv
      if L5_2 then
        L7_2 = L5_2
        L6_2 = L5_2.take_effect_on
        L8_2 = A1_2
        L6_2(L7_2, L8_2)
      end
    end
    L5_2 = true
    return L5_2
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroUndead_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.dying
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hp
  L3_2 = 1
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.attribs
  L1_2 = L1_2.MP
  A0_2.mp = L1_2
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L2_2 = A0_2
  L1_2 = A0_2.remove_all_buffs
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_revival_defend_buff
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.do_summon
  L3_2 = "Idle"
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.add_info_popup
  L3_2 = {}
  L3_2.field = "cure"
  L3_2.key = "battle.popup.resurrection"
  L1_2(L2_2, L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 == A1_2 then
    L3_2 = Defs
    L3_2 = L3_2.buffs
    L3_2 = L3_2.by_id
    L4_2 = L0_1
    L3_2 = L3_2[L4_2]
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = L3_2
    L6_2 = A1_2
    L7_2 = A1_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invulnerable
    L7_2 = L11_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invulnerable = L5_2
    L5_2 = override_method
    L6_2 = L4_2.is_conflict_invincible
    L7_2 = L11_1
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.is_conflict_invincible = L5_2
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.pasv_triggered
  if not L4_2 then
    L4_2 = L10_1
    L5_2 = A1_2
    L4_2(L5_2)
    A1_2.pasv_triggered = true
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L14_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L2_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroUndead_ult
if L15_1 then
  L15_1.trigger_count = 0
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroUndead_atk2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L14_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_projectile
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_projectile = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroUndead_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.select_target
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.select_target = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroUndead_pasv
if L18_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.add_buff
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.add_buff = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroUndead_pasv2
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L0_1
  L20_1(L21_1, L22_1)
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.on_remove_revival_defend
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.on_remove_revival_defend = L21_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_die
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_die = L21_1
  L20_1 = override_method
  L21_1 = L15_1.power
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L15_1.power = L20_1
end
