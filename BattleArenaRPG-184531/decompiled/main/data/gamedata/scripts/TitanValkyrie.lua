local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1

function L0_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.unit
  L2_2.pasv1_timer = -1
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = A1_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      goto lbl_15
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  do return end
  ::lbl_15::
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
  L5_2 = L5_2.TitanValkyrie_pasv1
  if L5_2 then
    L6_2 = A1_2.pasv1_timer
    if not L6_2 then
      L6_2 = {}
      L6_2.killer = A2_2
      L6_2.buff = A3_2
      A1_2.killer_data = L6_2
      L7_2 = A1_2
      L6_2 = A1_2.change_state
      L8_2 = Constants
      L8_2 = L8_2.unit_state
      L8_2 = L8_2.dying
      L6_2(L7_2, L8_2)
      L6_2 = L5_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      A1_2.pasv1_timer = L6_2
      L6_2 = A1_2.delegate
      if L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.is_titan
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L6_2 = A1_2.delegate
          L7_2 = L6_2
          L6_2 = L6_2.show_skill
          L8_2 = L5_2.def
          L8_2 = L8_2.id
          L6_2(L7_2, L8_2)
        end
      end
      L6_2 = {}
      L7_2 = 0
      L8_2 = 0
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      A1_2.walk_velocity = L6_2
      L6_2 = A1_2.current_skill
      if L6_2 then
        L6_2 = A1_2.current_skill
        L7_2 = L6_2
        L6_2 = L6_2.interrupt
        L6_2(L7_2)
      end
      L7_2 = A1_2
      L6_2 = A1_2.set_hp
      L8_2 = 1
      L6_2(L7_2, L8_2)
      A1_2.mp = 0
      A1_2.can_cast_manual = false
      A1_2.disable_cast_manual_reason = "die"
      L7_2 = A1_2
      L6_2 = A1_2.remove_all_buffs
      L6_2(L7_2)
      L6_2 = 318
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[L6_2]
      L8_2 = common
      L8_2 = L8_2.wraptable
      L9_2 = L7_2
      L10_2 = {}
      L11_2 = A1_2.pasv1_timer
      L10_2.time = L11_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = L8_2
      L11_2 = A1_2
      L12_2 = A1_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L10_2 = override_method
      L11_2 = L9_2.on_removed_damage
      L12_2 = L0_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_removed = L10_2
      L11_2 = A1_2
      L10_2 = A1_2.add_buff
      L12_2 = L9_2
      L13_2 = A1_2
      L10_2(L11_2, L12_2, L13_2)
      L11_2 = A1_2
      L10_2 = A1_2.change_state
      L12_2 = Constants
      L12_2 = L12_2.unit_state
      L12_2 = L12_2.birth
      L10_2(L11_2, L12_2)
      L11_2 = A1_2
      L10_2 = A1_2.do_idle
      L10_2(L11_2)
  end
  else
    L6_2 = A1_2.pasv1_timer
    if 0 < L6_2 then
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "[TitanValkyrie] birth error"
      L6_2(L7_2)
    else
      L7_2 = L5_2
      L6_2 = L5_2.take_effect_at
      L8_2 = A1_2.position
      L6_2(L7_2, L8_2)
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.pasv2_timer
  if L3_2 then
    L3_2 = A1_2.pasv2_timer
    L3_2 = L3_2 - A2_2
    A1_2.pasv2_timer = L3_2
    L3_2 = A1_2.pasv2_timer
    if L3_2 <= 0 then
      L3_2 = A1_2.pasv2_timer
      L3_2 = L3_2 + 1
      A1_2.pasv2_timer = L3_2
      L3_2 = A1_2.skills
      L3_2 = L3_2.TitanValkyrie_pasv2
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L6_2 = A1_2.position
      L4_2(L5_2, L6_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv1_timer
  if L3_2 then
    L3_2 = A1_2.pasv1_timer
    if L3_2 < 0 then
      L3_2 = A1_2.killer_data
      if not L3_2 then
        L3_2 = {}
      end
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L6_2 = L3_2.killer
      L7_2 = L3_2.buff
      L4_2(L5_2, L6_2, L7_2)
      A1_2.pasv1_timer = nil
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.id
  L5_2 = A2_2
  L4_2 = A2_2.remove_buff_by_id
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  return L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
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
      L5_2 = A2_2.take_damage
      L7_2 = {}
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[1]
      L7_2.amount = L8_2
      L8_2 = Constants
      L8_2 = L8_2.damage_type
      L8_2 = L8_2.holy
      L7_2.damage_type = L8_2
      L7_2.field = "mp"
      L8_2 = A1_2.unit
      L7_2.source = L8_2
      L5_2(L6_2, L7_2)
    end
  end
  return L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = 0.001
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A1_2.unit
  L5_2 = L5_2.attribs
  L5_2 = L5_2.HP
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L6_2 = L2_2 + L5_2
  return L6_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.buff_def
  L2_2 = L2_2.DODGE
  if not L2_2 then
    L2_2 = 0
  end
  L2_2 = L2_2 * 100
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.HIT
  if not L3_2 then
    L3_2 = 0
  end
  L3_2 = L3_2 * 200
  L2_2 = L2_2 + L3_2
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.time
  L3_2 = L2_2 * L3_2
  L2_2 = L3_2 * -1
  return L2_2
end

L8_1 = titan
L8_1 = L8_1.skills
L8_1 = L8_1.TitanValkyrie_pasv1
L9_1 = titan
L9_1 = L9_1.skills
L9_1 = L9_1.TitanValkyrie_pasv2
if L8_1 or L9_1 then
  L10_1 = titan
  L11_1 = override_method
  L12_1 = titan
  L12_1 = L12_1.update
  L13_1 = L2_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.update = L11_1
  if L8_1 then
    L10_1 = titan
    L11_1 = override_method
    L12_1 = titan
    L12_1 = L12_1.do_die
    L13_1 = L1_1
    L11_1 = L11_1(L12_1, L13_1)
    L10_1.do_die = L11_1
    L10_1 = titan
    L11_1 = L10_1
    L10_1 = L10_1.register_additional_effect
    L12_1 = Defs
    L12_1 = L12_1.effects
    L12_1 = L12_1.by_name
    L12_1 = L12_1.Shield_universal
    L10_1(L11_1, L12_1)
    L10_1 = override_method
    L11_1 = L8_1.calc_gs
    L12_1 = L6_1
    L10_1 = L10_1(L11_1, L12_1)
    L8_1.calc_gs = L10_1
    L10_1 = override_method
    L11_1 = L8_1.calc_events_multiplier
    L12_1 = L5_1
    L10_1 = L10_1(L11_1, L12_1)
    L8_1.calc_events_multiplier = L10_1
  end
  if L9_1 then
    L10_1 = titan
    L10_1.pasv2_timer = 1
    L10_1 = override_method
    L11_1 = L9_1.calc_events_multiplier
    L12_1 = L5_1
    L10_1 = L10_1(L11_1, L12_1)
    L9_1.calc_events_multiplier = L10_1
  end
end
L10_1 = titan
L10_1 = L10_1.support_skills
L10_1 = L10_1.TitanValkyrie_atk_support
if L10_1 then
  L11_1 = override_method
  L12_1 = L10_1.create_buff
  L13_1 = L3_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_buff = L11_1
  L11_1 = override_method
  L12_1 = L10_1.calc_support_gs
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.calc_support_gs = L11_1
end
L11_1 = titan
L11_1 = L11_1.support_skills
L11_1 = L11_1.TitanValkyrie_ult_support
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_on
  L14_1 = L4_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_on = L12_1
end
