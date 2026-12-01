local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1
L0_1 = 1.7
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L3_1.phoenix = "phoenix"
L3_1.egg = "egg"
L4_1 = {}
L4_1.egg_appear = "egg_appear"
L4_1.egg_idle = "egg_idle"
L4_1.egg_disappear = "egg_disappear"
L4_1.egg_death = "egg_death"
L5_1 = {}
L6_1 = {}
L6_1.atk_hit = "HeroDoublehead_atk_Explosion"
L6_1.sp3_hit = "HeroRagnaros_Sp3_Explosion"
L5_1.HeroPhoenix = L6_1
L6_1 = {}
L6_1.atk_hit = "HeroDoublehead_atk_Explosion"
L6_1.sp3_hit = "HeroRagnaros_Sp3_Explosion"
L5_1.HeroPhoenix_epic_1 = L6_1
L6_1 = {}
L6_1.atk_hit = "HeroEvilHarbinger_epic2_atk2_explosion"
L6_1.sp3_hit = "HeroEvilHarbinger_epic2_atk_explosion"
L5_1.HeroPhoenix_epic_2 = L6_1
L6_1 = {}
L6_1.atk_hit = "HeroEvilHarbinger_epic2_atk2_explosion"
L6_1.sp3_hit = "HeroEvilHarbinger_epic2_atk_explosion"
L5_1.HeroPhoenix_epic_3 = L6_1

function L6_1(A0_2)
  local L1_2
  L1_2 = A0_2._origin_def
  if not L1_2 then
    L1_2 = A0_2.def
    A0_2._origin_def = L1_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPhoenix_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroPhoenix_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.atk_hit
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk_hit
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L5_1[L2_2]
    L9_2 = L9_2.sp3_hit
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.sp3_hit
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = common
  L1_2 = L1_2.wraptable
  L2_2 = A0_2._origin_def
  L3_2 = {}
  L3_2.height = 0.3
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.def = L1_2
  L1_2 = L3_1.egg
  A0_2.state_hero_skelet = L1_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.start_animation
    L3_2 = "Egg_Appear"
    L4_2 = false
    L1_2(L2_2, L3_2, L4_2)
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.add_animation
    L3_2 = "Egg_Idle"
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
  end
end

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = common
  L1_2 = L1_2.wraptable
  L2_2 = A0_2._origin_def
  L3_2 = {}
  L3_2.height = 1.1
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.def = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.remove_buff_by_id
  L3_2 = 430
  L1_2(L2_2, L3_2)
  L1_2 = L3_1.phoenix
  A0_2.state_hero_skelet = L1_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L2_2 = L1_2
    L1_2 = L1_2.add_animation
    L3_2 = "Idle"
    L4_2 = true
    L1_2(L2_2, L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.disappear_timer
  if L3_2 then
    L3_2 = A1_2.disappear_timer
    if 0 < L3_2 then
      L3_2 = A1_2.disappear_timer
      L3_2 = L3_2 - A2_2
      A1_2.disappear_timer = L3_2
    else
      A1_2.disappear_timer = nil
      L3_2 = L9_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2.state_changing_skelet
    L4_2 = L4_1.egg_death
    if L3_2 ~= L4_2 then
      L3_2 = L2_2.skills
      L3_2 = L3_2.HeroPhoenix_ult
      L3_2 = L3_2.def
      L5_2 = L2_2
      L4_2 = L2_2.set_hp
      L6_2 = L2_2.attribs
      L6_2 = L6_2.HP
      L7_2 = L3_2.script_args
      L7_2 = L7_2[2]
      L6_2 = L6_2 * L7_2
      L6_2 = L6_2 / 100
      if not L6_2 then
        L6_2 = 100
      end
      L4_2(L5_2, L6_2)
      L4_2 = L2_2.delegate
      if L4_2 then
        L4_2 = L2_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2.start_animation
        L6_2 = "Egg_Disappear"
        L7_2 = false
        L4_2(L5_2, L6_2, L7_2)
      end
      L4_2 = 430
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L7_2 = L2_2
      L6_2 = L2_2.add_buff
      L8_2 = L5_2
      L9_2 = L2_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = L4_1.egg_disappear
      L2_2.state_changing_skelet = L6_2
      L6_2 = L0_1
      L2_2.disappear_timer = L6_2
    else
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2, A2_2)
  return A2_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L5_2 = A4_2.field
  if not L5_2 then
    L5_2 = "hp"
  end
  if L5_2 ~= "hp" then
    return A2_2
  end
  L6_2 = A1_2.unit
  if 0 < A2_2 then
    L7_2 = 1
    if L7_2 then
      goto lbl_15
    end
  end
  L7_2 = 0
  ::lbl_15::
  L8_2 = A1_2.shield
  L8_2 = L8_2 - L7_2
  A1_2.shield = L8_2
  L8_2 = A1_2.shield
  if L8_2 <= 0 then
    L8_2 = L4_1.egg_death
    L6_2.state_changing_skelet = L8_2
    L9_2 = L6_2
    L8_2 = L6_2.set_hp
    L10_2 = 0
    L8_2(L9_2, L10_2)
    L9_2 = L6_2
    L8_2 = L6_2.remove_buff
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
    L8_2 = A2_2 - L7_2
    return L8_2
  end
  return L7_2
end

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.dying
  L1_2(L2_2, L3_2)
  L1_2 = L4_1.egg_idle
  A0_2.state_changing_skelet = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.remove_all_buffs
  L1_2(L2_2)
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
  A0_2.mp = 0
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  L1_2(L2_2, L3_2)
  L1_2 = 428
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L1_2]
  L4_2 = {}
  L4_2.not_need_mod = true
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.create
  L4_2 = L2_2
  L5_2 = A0_2
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L4_2 = override_method
    L5_2 = L3_2.on_removed
    L6_2 = L11_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_removed = L4_2
    L4_2 = override_method
    L5_2 = L3_2.on_damaged
    L6_2 = L12_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_damaged = L4_2
    L4_2 = override_method
    L5_2 = L3_2.on_count_damaged
    L6_2 = L13_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.on_count_damaged = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.add_buff
    L6_2 = L3_2
    L7_2 = A0_2
    L4_2(L5_2, L6_2, L7_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.set_hp
  L6_2 = L3_2.shield
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L8_1
  L5_2 = A0_2
  L4_2(L5_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroPhoenix_atk4
  L5_2 = L3_2.opp_camp
  L6_2 = A2_2.self_camp
  if L5_2 == L6_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L5_2, L6_2 = L5_2(L6_2, L7_2)
    L7_2 = A1_2.attack_counter
    if L7_2 == 1 and L5_2 and L4_2 then
      L8_2 = L4_2
      L7_2 = L4_2.take_effect_on
      L9_2 = A2_2
      L10_2 = L3_2
      L7_2(L8_2, L9_2, L10_2)
    end
  elseif L3_2 ~= A2_2 then
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L7_2 = A2_2
    L6_2 = A2_2.take_heal
    L8_2 = L5_2
    L9_2 = "hp"
    L10_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    if L4_2 then
      L6_2 = L4_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L8_2 = A2_2
      L7_2 = A2_2.take_heal
      L9_2 = L6_2
      L10_2 = "hp"
      L11_2 = L3_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.attribs
  L2_2 = L2_2.HP
  L2_2 = L2_2 / 5
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.set_hp
  L5_2 = A1_2.unit
  L5_2 = L5_2.hp
  L5_2 = L5_2 - L2_2
  L6_2 = A1_2.unit
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.hp
    if L3_2 == 0 then
      L3_2 = A1_2.unit
      L4_2 = L3_2
      L3_2 = L3_2.get_affected_camp
      L5_2 = A1_2.unit
      L5_2 = L5_2.opp_camp
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = #L3_2
      if L4_2 == 0 then
        L4_2 = A1_2.unit
        L5_2 = L4_2
        L4_2 = L4_2.set_hp
        L6_2 = 10
        L7_2 = A1_2.unit
        L4_2(L5_2, L6_2, L7_2)
        return
      end
      L4_2 = A1_2.unit
      L5_2 = L4_1.egg_appear
      L4_2.state_changing_skelet = L5_2
      L4_2 = A1_2.unit
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2 / 2
  return L3_2
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.is_death_with_effect
  if not L2_2 then
    L2_2 = A1_2.state_hero_skelet
    L3_2 = L3_1.egg
    if L2_2 == L3_2 then
      L3_2 = A1_2
      L2_2 = A1_2.set_action
      L4_2 = "Egg_Death"
      L5_2 = false
      L6_2 = true
      L2_2(L3_2, L4_2, L5_2, L6_2)
    else
      L3_2 = A1_2
      L2_2 = A1_2.set_action
      L4_2 = "Death"
      L5_2 = false
      L6_2 = true
      L2_2(L3_2, L4_2, L5_2, L6_2)
    end
  else
    L3_2 = A1_2
    L2_2 = A1_2.reset_action
    L2_2(L3_2)
  end
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if L5_2 then
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A2_2
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      return
    end
  end
  L6_2 = A1_2
  L5_2 = A1_2.must_unit_die
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
    return
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroPhoenix_ult
  L6_2 = A1_2.state_changing_skelet
  L7_2 = L4_1.egg_appear
  if L6_2 ~= L7_2 then
    L6_2 = A1_2.current_skill
    if not L6_2 then
      goto lbl_47
    end
    L6_2 = A1_2.current_skill
    if L6_2 ~= L5_2 then
      goto lbl_47
    end
  end
  L6_2 = A1_2.current_skill
  if L6_2 then
    L6_2 = A1_2.current_skill
    L7_2 = L6_2
    L6_2 = L6_2.interrupt
    L6_2(L7_2)
  end
  L6_2 = L14_1
  L7_2 = A1_2
  L6_2(L7_2)
  do return end
  ::lbl_47::
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 ~= L3_2 then
    L2_2 = A1_2.disappear_timer
    if not L2_2 then
      goto lbl_11
    end
  end
  do return end
  ::lbl_11::
  L2_2 = A1_2.state_changing_skelet
  L3_2 = L4_1.egg_appear
  if L2_2 ~= L3_2 then
    L2_2 = A1_2.state_changing_skelet
    L3_2 = L4_1.egg_idle
    if L2_2 ~= L3_2 then
      L2_2 = A1_2.state_changing_skelet
      L3_2 = L4_1.egg_disappear
      if L2_2 ~= L3_2 then
        goto lbl_25
      end
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_25::
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L1_1
  L4_2 = L4_2[L5_2]
  L5_2 = L2_1.create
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

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.unit
  L4_2.atk3_casting = true
  L5_2 = {}
  L4_2.affected_units = L5_2
  L4_2.step = 0
end

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.opp_camp
  L5_2 = A2_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L6_2 = A2_2
    L5_2 = A2_2.take_heal
    L7_2 = L4_2
    L8_2 = "mp"
    L9_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
end

function L24_1(A0_2, A1_2)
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
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.atk3_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L25_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPhoenix_atk2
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

function L26_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.atk3_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 70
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
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      else
        L12_2 = A1_2.unit
        L12_2 = L12_2.affected_units
        L13_2 = L12_2[L11_2]
        if not L13_2 then
          L13_2 = Engine
          L13_2 = L13_2.calc_distance_linear
          L14_2 = L11_2.position
          L15_2 = L7_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = A1_2.min_range
          if L13_2 >= L14_2 then
            L14_2 = A1_2.def
            L14_2 = L14_2.aoe_radius
            if L13_2 <= L14_2 then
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
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L27_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L28_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L7_2 = L7_2.rand
  L8_2 = {}
  L9_2 = {}
  L10_2 = A1_2.unit
  L10_2 = L10_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.foreach_alive_unit
  L13_2 = A1_2
  L12_2 = A1_2.affected_camp
  L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L12_2(L13_2)
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  for L13_2 in L10_2, L11_2, L12_2 do
    L14_2 = L13_2.config
    L14_2 = L14_2.is_summoned
    if not L14_2 then
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L8_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  L10_2 = A1_2.unit
  L10_2 = L10_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.foreach_alive_unit
  L13_2 = A1_2
  L12_2 = A1_2.affected_camp
  L12_2 = L12_2(L13_2)
  L12_2 = -L12_2
  L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
  for L13_2 in L10_2, L11_2, L12_2 do
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L9_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
  end
  L10_2 = #L8_2
  if L10_2 ~= 0 then
    L10_2 = #L9_2
    if L10_2 ~= 0 then
      goto lbl_55
    end
  end
  do return end
  ::lbl_55::
  L11_2 = A1_2
  L10_2 = A1_2.select_force_target
  L10_2 = L10_2(L11_2)
  if L10_2 then
    L11_2 = 1
    L12_2 = L4_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = A1_2
      L15_2 = A1_2.take_effect_on
      L17_2 = L10_2
      L18_2 = A1_2
      L15_2(L16_2, L17_2, L18_2)
    end
  else
    L11_2 = 1
    L12_2 = L4_2
    L13_2 = 1
    for L14_2 = L11_2, L12_2, L13_2 do
      L16_2 = L7_2
      L15_2 = L7_2.random
      L17_2 = 1
      L18_2 = #L8_2
      L15_2 = L15_2(L16_2, L17_2, L18_2)
      L17_2 = A1_2
      L16_2 = A1_2.take_effect_on
      L18_2 = L8_2[L15_2]
      L19_2 = A1_2
      L16_2(L17_2, L18_2, L19_2)
    end
  end
  L11_2 = 1
  L12_2 = L5_2
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L16_2 = L7_2
    L15_2 = L7_2.random
    L17_2 = 1
    L18_2 = #L9_2
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L16_2 = L9_2[L15_2]
    L18_2 = L16_2
    L17_2 = L16_2.take_heal
    L19_2 = L6_2
    L20_2 = "hp"
    L21_2 = A1_2.unit
    L17_2(L18_2, L19_2, L20_2, L21_2)
    L17_2 = L16_2.heal_effect
    if not L17_2 then
      L18_2 = L16_2
      L17_2 = L16_2.add_effect
      L19_2 = {}
      L20_2 = Defs
      L20_2 = L20_2.effects
      L20_2 = L20_2.by_name
      L20_2 = L20_2.heal_plus
      L19_2.def = L20_2
      L17_2(L18_2, L19_2)
      L16_2.heal_effect = true
    end
  end
end

function L29_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.heal_effect
    if L6_2 then
      L5_2.heal_effect = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L30_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[2]
  L2_2 = L2_2 + L3_2
  return L2_2
end

function L31_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2.buff_effects
  L5_2 = L5_2.noheal
  if L5_2 then
    return
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L32_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.state_hero_skelet
  L3_2 = L3_1.egg
  if L2_2 == L3_2 then
    L2_2 = log
    L2_2 = L2_2.info
    L3_2 = "[HeroPhoenix] path skelet key after revival"
    L2_2(L3_2)
    L2_2 = L3_1.phoenix
    A1_2.state_hero_skelet = L2_2
  end
end

L33_1 = hero
L34_1 = L3_1.phoenix
L33_1.state_hero_skelet = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.hurt
L36_1 = L20_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.hurt = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.do_die
L36_1 = L19_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.do_die = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.update
L36_1 = L10_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.update = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.set_death_action
L36_1 = L18_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.set_death_action = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.take_heal
L36_1 = L31_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.take_heal = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.do_idle
L36_1 = L32_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.do_idle = L34_1
L33_1 = hero
L34_1 = override_method
L35_1 = hero
L35_1 = L35_1.reset
L36_1 = L7_1
L34_1 = L34_1(L35_1, L36_1)
L33_1.reset = L34_1
L33_1 = L6_1
L34_1 = hero
L33_1(L34_1)
L33_1 = hero
L33_1 = L33_1.skills
L33_1 = L33_1.HeroPhoenix_ult
if L33_1 then
  L35_1 = L33_1
  L34_1 = L33_1.register_additional_buff
  L36_1 = 428
  L34_1(L35_1, L36_1)
  L35_1 = L33_1
  L34_1 = L33_1.register_additional_buff
  L36_1 = 430
  L34_1(L35_1, L36_1)
  L34_1 = override_method
  L35_1 = L33_1.on_attack_frame
  L36_1 = L16_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.on_attack_frame = L34_1
  L34_1 = override_method
  L35_1 = L33_1.take_effect_on
  L36_1 = L15_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.take_effect_on = L34_1
  L34_1 = override_method
  L35_1 = L33_1.calc_gs
  L36_1 = L17_1
  L34_1 = L34_1(L35_1, L36_1)
  L33_1.calc_gs = L34_1
end
L34_1 = hero
L34_1 = L34_1.skills
L34_1 = L34_1.HeroPhoenix_atk
if L34_1 then
  L36_1 = L34_1
  L35_1 = L34_1.register_additional_effect
  L37_1 = Defs
  L37_1 = L37_1.effects
  L37_1 = L37_1.by_name
  L37_1 = L37_1.HeroEvilHarbinger_epic2_atk2_explosion
  L35_1(L36_1, L37_1)
end
L35_1 = hero
L35_1 = L35_1.skills
L35_1 = L35_1.HeroPhoenix_atk2
if L35_1 then
  L36_1 = override_method
  L37_1 = L35_1.take_effect_on
  L38_1 = L23_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.take_effect_on = L36_1
  L37_1 = L35_1
  L36_1 = L35_1.register_additional_buff
  L38_1 = L1_1
  L36_1(L37_1, L38_1)
  L36_1 = override_method
  L37_1 = L35_1.start
  L38_1 = L21_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.start = L36_1
  L36_1 = override_method
  L37_1 = L35_1.take_effect_at
  L38_1 = L22_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.take_effect_at = L36_1
  L36_1 = override_method
  L37_1 = L35_1.update
  L38_1 = L26_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.update = L36_1
  L36_1 = override_method
  L37_1 = L35_1.finish
  L38_1 = L24_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.finish = L36_1
  L36_1 = override_method
  L37_1 = L35_1.calc_events_multiplier
  L38_1 = L27_1
  L36_1 = L36_1(L37_1, L38_1)
  L35_1.calc_events_multiplier = L36_1
  L36_1 = hero
  L37_1 = override_method
  L38_1 = hero
  L38_1 = L38_1.on_end_battle
  L39_1 = L25_1
  L37_1 = L37_1(L38_1, L39_1)
  L36_1.on_end_battle = L37_1
end
L36_1 = hero
L36_1 = L36_1.skills
L36_1 = L36_1.HeroPhoenix_atk3
if L36_1 then
  L38_1 = L36_1
  L37_1 = L36_1.register_additional_effect
  L39_1 = Defs
  L39_1 = L39_1.effects
  L39_1 = L39_1.by_name
  L39_1 = L39_1.heal_plus
  L37_1(L38_1, L39_1)
  L38_1 = L36_1
  L37_1 = L36_1.register_additional_effect
  L39_1 = Defs
  L39_1 = L39_1.effects
  L39_1 = L39_1.by_name
  L39_1 = L39_1.HeroEvilHarbinger_epic2_atk_explosion
  L37_1(L38_1, L39_1)
  L37_1 = override_method
  L38_1 = L36_1.take_effect_at
  L39_1 = L28_1
  L37_1 = L37_1(L38_1, L39_1)
  L36_1.take_effect_at = L37_1
  L37_1 = override_method
  L38_1 = L36_1.finish
  L39_1 = L29_1
  L37_1 = L37_1(L38_1, L39_1)
  L36_1.finish = L37_1
  L37_1 = override_method
  L38_1 = L36_1.calc_events_multiplier
  L39_1 = L30_1
  L37_1 = L37_1(L38_1, L39_1)
  L36_1.calc_events_multiplier = L37_1
end
