local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroOkdell_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroOkdell_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2 = L4_2[L5_2]
  if L4_2 then
    L4_2.timer = 0
  end
  L5_2 = L3_2.affected_unit
  L6_2 = A1_2.unit
  L5_2[L6_2] = A1_2
  L5_2 = L2_2.skills
  L5_2 = L5_2.HeroOkdell_atk2
  if L5_2 then
    L6_2 = L5_2.affected_unit
    if not L6_2 then
      L6_2 = {}
    end
    L7_2 = A1_2.unit
    L6_2 = L6_2[L7_2]
    if L6_2 then
      goto lbl_26
    end
  end
  L6_2 = nil
  ::lbl_26::
  if L6_2 then
    L6_2.timer = 0
  end
  L7_2 = A0_2
  L8_2 = A1_2
  return L7_2(L8_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 and A2_2 ~= L3_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    return L4_2(L5_2, L6_2)
  else
    L4_2 = A1_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[3]
    L4_2 = L4_2 * L5_2
    L5_2 = L3_2.skills
    L5_2 = L5_2.HeroOkdell_pasv2
    if L5_2 then
      L6_2 = L5_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L7_2 = L5_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[3]
      L6_2 = L6_2 * L7_2
      L4_2 = L4_2 + L6_2
    end
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L7_2 = L7_2[L8_2]
    L8_2 = {}
    L8_2.shield_value = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L8_2 = L6_2
    L9_2 = A2_2
    L10_2 = A1_2.unit
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = override_method
    L9_2 = L7_2.on_removed
    L10_2 = L0_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_removed = L8_2
    L8_2 = override_method
    L9_2 = L7_2.on_added
    L10_2 = L1_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.on_added = L8_2
    L9_2 = A2_2
    L8_2 = A2_2.add_buff
    L10_2 = L7_2
    L11_2 = L3_2
    L8_2(L9_2, L10_2, L11_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroOkdell_atk2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroOkdell_atk2
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L3_2.relic_ban = true
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.get_init_dir
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.walk_velocity
  L6_2 = L3_2.def
  L6_2 = L6_2.walk_speed
  L6_2 = L6_2 * L4_2
  L5_2[1] = L6_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L3_2.relic_ban = nil
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.current_skill
  if L2_2 then
    L2_2 = A1_2.current_skill
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroOkdell_atk2
    if L2_2 == L3_2 then
      return
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.buff_def
  L3_2 = L3_2.shield_value
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[3]
  L3_2 = L3_2 * L4_2
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = A1_2.buff_def
  L6_2 = {}
  L6_2.shield_value = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L6_2 = L4_2
  L7_2 = A2_2
  L8_2 = A1_2.unit
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroOkdell_ult
  if L6_2 then
    L7_2 = override_method
    L8_2 = L5_2.on_removed
    L9_2 = L4_1
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.on_removed = L7_2
    L7_2 = override_method
    L8_2 = L5_2.on_added
    L9_2 = L5_1
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.on_added = L7_2
  end
  return L5_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L4_2 = 1.2
  L5_2 = A1_2.buff_def
  L5_2 = L5_2.shield_value
  L5_2 = L5_2 * L3_2
  L5_2 = L5_2 * L4_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.invuln_buff
  if L2_2 then
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.remove_buff
    L4_2 = A1_2.invuln_buff
    L2_2(L3_2, L4_2)
    A1_2.invuln_buff = nil
  end
  A1_2.attack_counter = 0
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  if A2_2 == L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_heal
    L7_2 = A1_2.def
    L7_2 = L7_2.base_value
    L8_2 = "hp"
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
  else
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L6_2 = L6_2[L7_2]
    L7_2 = L4_2
    L8_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = override_method
    L7_2 = L5_2.is_conflict_invulnerable
    L8_2 = L12_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.is_conflict_invulnerable = L6_2
    L6_2 = override_method
    L7_2 = L5_2.is_conflict_invincible
    L8_2 = L12_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.is_conflict_invincible = L6_2
    L6_2 = override_method
    L7_2 = L5_2.is_conflict_with_unctontrolable
    L8_2 = L13_1
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.is_conflict_with_unctontrolable = L6_2
    L7_2 = L4_2
    L6_2 = L4_2.add_buff
    L8_2 = L5_2
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
    A1_2.invuln_buff = L5_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroOkdell_pasv
  L4_2 = L3_2.need_cast
  if 0 < L4_2 then
    L4_2 = A1_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.is_finished
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L6_2 = A1_2.self_camp
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        L9_2 = L7_2
        L8_2 = L7_2.take_heal
        L10_2 = L3_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L11_2 = "mp"
        L12_2 = A1_2.unit
        L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = L7_2
        L8_2 = L7_2.take_heal
        L10_2 = L3_2.def
        L10_2 = L10_2.base_value
        L11_2 = "hp"
        L12_2 = A1_2.unit
        L8_2(L9_2, L10_2, L11_2, L12_2)
        L9_2 = L7_2
        L8_2 = L7_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.heal_plus
        L10_2.def = L11_2
        L8_2(L9_2, L10_2)
      end
      L4_2 = L3_2.need_cast
      L4_2 = L4_2 - 1
      L3_2.need_cast = L4_2
    end
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroOkdell_pasv
        L5_2 = L4_2.need_cast
        L5_2 = L5_2 + 1
        L4_2.need_cast = L5_2
      end
    end
  end
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroOkdell_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroOkdell_ult
if L20_1 then
  L21_1 = {}
  L20_1.affected_unit = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L2_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L3_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroOkdell_atk2
if L21_1 then
  L22_1 = {}
  L21_1.affected_unit = L22_1
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.hurt
  L25_1 = L8_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.hurt = L23_1
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L21_1.def
  L24_1 = L24_1.script_args
  L24_1 = L24_1[1]
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.gs_by_buff
  L24_1 = L10_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.gs_by_buff = L22_1
  L22_1 = override_method
  L23_1 = L21_1.calc_aoe_multiplier
  L24_1 = L11_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.calc_aoe_multiplier = L22_1
  L22_1 = override_method
  L23_1 = L21_1.create_buff
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.create_buff = L22_1
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.finish
  L24_1 = L7_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.finish = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroOkdell_atk3
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L22_1.def
  L25_1 = L25_1.script_args
  L25_1 = L25_1[1]
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L15_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_on = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_at
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_at = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroOkdell_pasv
if L23_1 then
  L23_1.need_cast = 0
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.do_delay_damage
  L27_1 = L17_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.do_delay_damage = L25_1
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.handle_unit_die_event
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.handle_unit_die_event = L25_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroOkdell_pasv2
if L24_1 then
  L25_1 = override_method
  L26_1 = L20_1.power
  L27_1 = L19_1
  L25_1 = L25_1(L26_1, L27_1)
  L20_1.power = L25_1
end
