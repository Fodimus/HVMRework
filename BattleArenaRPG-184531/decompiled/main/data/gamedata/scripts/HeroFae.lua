local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroFae_sp1_goal"
L1_1.atk_goal = "HeroFae_atk_goal"
L0_1.HeroFae = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroFae_epic_1_sp1_goal"
L1_1.atk_goal = "HeroFae_epic_1_atk_goal"
L0_1.HeroFae_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroFae_epic_2_sp1_goal"
L1_1.atk_goal = "HeroFae_epic_2_atk_goal"
L0_1.HeroFae_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroFae_heroic_1_sp1_goal"
L1_1.atk_goal = "HeroFae_heroic_1_atk_goal"
L0_1.HeroFae_heroic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroFae_atk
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
    L8_2 = L8_2.atk_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.atk_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

L2_1 = 0.74
L3_1 = 0.6

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L2_2 = L1_2
    L1_2 = L1_2.interrupt
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.is_alive
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.set_action
  L3_2 = "Idle"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L1_2 = A0_2.change_state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.idle
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = 0
  L3_2 = 0
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  A0_2.walk_velocity = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_velocity
  L1_2(L2_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A0_2.action_loop = false
  A0_2.action_name = A1_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = 0
  L4_2 = A0_2.action_elapsed
  L5_2 = A0_2.action_duration
  L4_2 = L4_2 - L5_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.action_elapsed = L2_2
  A0_2.action_duration = 0
  L2_2 = A0_2.delegate
  if L2_2 and A1_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.do_action
    L4_2 = A1_2
    L5_2 = false
    L2_2(L3_2, L4_2, L5_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2
  L5_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L5_2
  return A2_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2
  if 0 < A2_2 and A4_2 then
    L5_2 = A4_2.source
    L6_2 = A1_2.caster
    if L5_2 == L6_2 then
      L5_2 = A4_2.skill_pasv_dmg
      if not L5_2 then
        L5_2 = A1_2.caster
        L5_2 = L5_2.HeroFae_hex_buff_damaged
        if not L5_2 then
          L5_2 = A1_2.caster
          L6_2 = {}
          L5_2.HeroFae_hex_buff_damaged = L6_2
        end
        L5_2 = table
        L5_2 = L5_2.insert
        L6_2 = A1_2.caster
        L6_2 = L6_2.HeroFae_hex_buff_damaged
        L7_2 = A1_2.unit
        L5_2(L6_2, L7_2)
      end
    end
  end
  L5_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L5_2
  return A2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.battle
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = {}
    L3_2 = A1_2.unit
    L3_2 = L3_2.position
    L3_2 = L3_2[1]
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L4_2 = L4_2[2]
    L2_2[1] = L3_2
    L2_2[2] = L4_2
    L3_2 = {}
    L4_2 = Defs
    L4_2 = L4_2.effects
    L4_2 = L4_2.by_name
    L4_2 = L4_2.ForestPriestess_crab_disappear
    L3_2.def = L4_2
    L3_2.origin = L2_2
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L2_2 = A1_2.unit
  L2_2 = L2_2.def
  L2_2 = L2_2.skelet
  if L2_2 then
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.change_unit_skeleton
    L5_2 = 1
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.unit
    L3_2.change_skeleton = false
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.reset_action
    L3_2(L4_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.do_idle
    L3_2(L4_2)
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.3
    L3_2(L4_2, L5_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.disappear_start
  if not L3_2 then
    L3_2 = A1_2.timer
    L4_2 = L2_1
    if L3_2 <= L4_2 then
      A1_2.disappear_start = true
      L3_2 = L5_1
      L4_2 = A1_2.unit
      L5_2 = "Death"
      L6_2 = false
      L7_2 = true
      L3_2(L4_2, L5_2, L6_2, L7_2)
    end
  end
  L3_2 = A1_2.appear_finish
  if not L3_2 then
    L3_2 = A1_2.all_time
    if L3_2 then
      L3_2 = A1_2.timer
      L4_2 = A1_2.all_time
      L5_2 = L3_1
      L4_2 = L4_2 - L5_2
      if L3_2 <= L4_2 then
        A1_2.appear_finish = true
        L3_2 = A1_2.unit
        L4_2 = L3_2
        L3_2 = L3_2.do_idle
        L3_2(L4_2)
      end
    end
  end
  L3_2 = A1_2.timer
  if A2_2 >= L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.unit
      L3_2 = L3_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.make_visible
      L5_2 = {}
      L5_2.alpha = 0
      L5_2.time = 0.1
      L3_2(L4_2, L5_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroFae_pasv
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_damaged
    L7_2 = L7_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_damaged = L5_2
  else
    L5_2 = override_method
    L6_2 = L3_2.on_damaged
    L7_2 = L6_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_damaged = L5_2
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2.dmg_mod = L5_2
  L5_2 = override_method
  L6_2 = L3_2.on_removed
  L7_2 = L8_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.on_removed = L5_2
  L5_2 = override_method
  L6_2 = L3_2.update
  L7_2 = L9_1
  L5_2 = L5_2(L6_2, L7_2)
  L3_2.update = L5_2
  L5_2 = L3_2.timer
  L3_2.all_time = L5_2
  L5_2 = L4_1
  L6_2 = A2_2
  L5_2(L6_2)
  L3_2.is_hex_buff = true
  L6_2 = A2_2
  L5_2 = A2_2.is_alive
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L6_2 = A2_2
    L5_2 = A2_2.change_unit_skeleton
    L7_2 = 1
    L8_2 = "HeroApprentice_sp2_pump"
    L5_2(L6_2, L7_2, L8_2)
    A2_2.change_skeleton = true
    L5_2 = L5_1
    L6_2 = A2_2
    L7_2 = "Birth"
    L8_2 = false
    L9_2 = true
    L5_2(L6_2, L7_2, L8_2, L9_2)
  end
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.is_hexed
  L3_2 = L3_2(L4_2)
  if L3_2 then
    return
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = A1_2.manual_position
      if not L3_2 then
        L4_2 = A1_2.target
        if L4_2 then
          L4_2 = A1_2.target
          L3_2 = L4_2.position
        end
      end
      if not L3_2 then
        return
      end
      L4_2 = L2_2.def
      L4_2 = L4_2.skelet
      L5_2 = L2_2.battle
      L5_2 = L5_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L9_2 = L0_1[L4_2]
      L9_2 = L9_2.sp1_goal
      L8_2 = L8_2[L9_2]
      L7_2.def = L8_2
      L7_2.origin = L3_2
      L8_2 = L2_2.direction
      L7_2.dir = L8_2
      L5_2(L6_2, L7_2)
      return
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A2_2.def
      L5_2 = L5_2.role
      L6_2 = Constants
      L6_2 = L6_2.unit_role
      L6_2 = L6_2.doctor
      if L5_2 == L6_2 then
        L5_2 = A1_2.unit
        L6_2 = {}
        L7_2 = -1
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L7_2 = A2_2.position
        L7_2 = L7_2[1]
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        if L7_2 == L8_2 then
          L7_2 = Engine
          L7_2 = L7_2.vec_normalize
          L8_2 = {}
          L9_2 = L5_2.direction
          L9_2 = -L9_2
          L10_2 = 0
          L8_2[1] = L9_2
          L8_2[2] = L10_2
          L7_2 = L7_2(L8_2)
          L6_2 = L7_2
        else
          L7_2 = Engine
          L7_2 = L7_2.vec_normalize
          L8_2 = Engine
          L8_2 = L8_2.vec_comp_mult
          L9_2 = {}
          L10_2 = -1
          L11_2 = 0
          L9_2[1] = L10_2
          L9_2[2] = L11_2
          L10_2 = Engine
          L10_2 = L10_2.vec_sub
          L11_2 = A2_2.position
          L12_2 = L5_2.position
          L10_2, L11_2, L12_2, L13_2 = L10_2(L11_2, L12_2)
          L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
          L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
          L6_2 = L7_2
        end
        L7_2 = math
        L7_2 = L7_2.abs
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L9_2 = A2_2.position
        L9_2 = L9_2[1]
        L8_2 = L8_2 - L9_2
        L7_2 = L7_2(L8_2)
        L7_2 = L7_2 - 100
        L9_2 = A2_2
        L8_2 = A2_2.knock_up
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L11_2 = Engine
        L11_2 = L11_2.vec_mult
        L12_2 = L6_2
        L13_2 = L7_2
        L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[2]
        L8_2 = L8_2[L9_2]
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = L8_2
        L11_2 = A2_2
        L12_2 = L5_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L11_2 = A2_2
        L10_2 = A2_2.add_buff
        L12_2 = L9_2
        L13_2 = L5_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
  return L3_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.HeroFae_hex_buff_damaged
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroFae_pasv
    L4_2 = ipairs
    L5_2 = A1_2.HeroFae_hex_buff_damaged
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L10_2 = L3_2
      L9_2 = L3_2.take_effect_on
      L11_2 = L8_2
      L12_2 = A1_2
      L9_2(L10_2, L11_2, L12_2)
    end
    A1_2.HeroFae_hex_buff_damaged = nil
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.amount = A3_2
  L10_2.damage_type = A4_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.crit_mod = A7_2
  L11_2 = A1_2.def
  L11_2 = L11_2.manual
  L10_2.ult = L11_2
  L11_2 = A1_2.def
  L11_2 = L11_2.aoe_form
  L10_2.aoe = L11_2
  L10_2.skill_pasv_dmg = true
  L8_2, L9_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L11_2 = A6_2
    L10_2 = A6_2.notify_get_damage
    L12_2 = A2_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
  end
  L11_2 = A1_2
  L10_2 = A1_2.get_bonus_damage
  L12_2 = L8_2
  L13_2 = L9_2
  L14_2 = A2_2
  L10_2(L11_2, L12_2, L13_2, L14_2)
  return L8_2
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.remove_positive_buffs
      L6_2(L7_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroFae_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L18_1 = hero
L19_1 = override_method
L20_1 = hero
L20_1 = L20_1.reset
L21_1 = L1_1
L19_1 = L19_1(L20_1, L21_1)
L18_1.reset = L19_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroFae_atk
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L22_1 = hero
  L22_1 = L22_1.def
  L22_1 = L22_1.skelet
  L22_1 = L0_1[L22_1]
  L22_1 = L22_1.atk_goal
  L21_1 = L21_1[L22_1]
  L19_1(L20_1, L21_1)
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroFae_ult
if L19_1 then
  L20_1 = hero
  L21_1 = L20_1
  L20_1 = L20_1.register_additional_skelet
  L22_1 = "HeroApprentice_sp2_pump"
  L23_1 = {}
  L24_1 = "Disappear"
  L25_1 = "Appear"
  L26_1 = "Move"
  L27_1 = "Damaged"
  L28_1 = "Idle"
  L29_1 = "atk"
  L23_1[1] = L24_1
  L23_1[2] = L25_1
  L23_1[3] = L26_1
  L23_1[4] = L27_1
  L23_1[5] = L28_1
  L23_1[6] = L29_1
  L20_1(L21_1, L22_1, L23_1)
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L0_1[L23_1]
  L23_1 = L23_1.sp1_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L22_1 = L22_1.ForestPriestess_crab_disappear
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.create_buff
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.create_buff = L20_1
  L20_1 = override_method
  L21_1 = L19_1.try_apply_buff
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.try_apply_buff = L20_1
  L20_1 = override_method
  L21_1 = L19_1.on_attack_frame
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.on_attack_frame = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroFae_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L20_1.def
  L23_1 = L23_1.script_args
  L23_1 = L23_1[2]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroFae_pasv
if L21_1 then
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.do_delay_damage
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.do_delay_damage = L23_1
  L22_1 = override_method
  L23_1 = L21_1.get_damage
  L24_1 = L15_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.get_damage = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroFae_pasv2
if L22_1 then
  L23_1 = override_method
  L24_1 = L19_1.power
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L19_1.power = L23_1
  L23_1 = override_method
  L24_1 = L19_1.take_effect_on
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L19_1.take_effect_on = L23_1
end
