local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L5_2 = L5_2.HeroDarkLord_pasv2
  if L5_2 then
    L6_2 = A1_2.state
    L7_2 = Constants
    L7_2 = L7_2.unit_state
    L7_2 = L7_2.birth
    if L6_2 == L7_2 then
  end
  else
    if L5_2 then
      L6_2 = A1_2.custom_data
      if not L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.set_action
        L8_2 = "Death"
        L9_2 = false
        L10_2 = true
        L6_2(L7_2, L8_2, L9_2, L10_2)
        L7_2 = A1_2
        L6_2 = A1_2.change_state
        L8_2 = Constants
        L8_2 = L8_2.unit_state
        L8_2 = L8_2.dying
        L6_2(L7_2, L8_2)
        A1_2.rebirth_timer = 2.5
        A1_2.custom_data = 1
        L7_2 = A1_2
        L6_2 = A1_2.remove_all_buffs
        L6_2(L7_2)
        A1_2.can_cast_manual = false
        A1_2.disable_cast_manual_reason = "die"
        L6_2 = {}
        L7_2 = 0
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        A1_2.walk_velocity = L6_2
        L7_2 = A1_2
        L6_2 = A1_2.set_hp
        L8_2 = L5_2.def
        L8_2 = L8_2.base_value
        L9_2 = A1_2.config
        L9_2 = L9_2.hp_mod
        if not L9_2 then
          L9_2 = 1
        end
        L8_2 = L8_2 * L9_2
        L6_2(L7_2, L8_2)
        A1_2.mp = 0
        L6_2 = L5_2.buff_def
        L7_2 = Buff
        L7_2 = L7_2.create
        L8_2 = L6_2
        L9_2 = A1_2
        L10_2 = A1_2
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L8_2 = override_method
        L9_2 = L7_2.is_conflict_with_unctontrolable
        L10_2 = L0_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.is_conflict_with_unctontrolable = L8_2
        L9_2 = A1_2
        L8_2 = A1_2.add_buff
        L10_2 = L7_2
        L11_2 = A1_2
        L8_2(L9_2, L10_2, L11_2)
        L9_2 = A1_2
        L8_2 = A1_2.change_state
        L10_2 = Constants
        L10_2 = L10_2.unit_state
        L10_2 = L10_2.birth
        L8_2(L9_2, L10_2)
    end
    else
      L6_2 = A0_2
      L7_2 = A1_2
      L8_2 = A2_2
      L9_2 = A3_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    return
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.rebirth_timer
  if L2_2 then
  else
    L2_2 = A0_2
    L3_2 = A1_2
    L2_2(L3_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L3_2 = A1_2.rebirth_timer
  if L3_2 then
    L3_2 = A1_2.rebirth_timer
    L3_2 = L3_2 - A2_2
    A1_2.rebirth_timer = L3_2
    L3_2 = A1_2.rebirth_timer
    if L3_2 <= 0 then
      A1_2.rebirth_timer = nil
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroDarkLord_pasv2
      L5_2 = A1_2
      L4_2 = A1_2.do_summon
      L4_2(L5_2)
      L5_2 = A1_2
      L4_2 = A1_2.show_skill
      L6_2 = L3_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = 1
  L3_2 = A1_2.def
  L3_2 = L3_2.base_value
  L3_2 = L3_2 * L2_2
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.state
  L3_2 = Constants
  L3_2 = L3_2.unit_state
  L3_2 = L3_2.birth
  if L2_2 == L3_2 then
    L2_2 = A1_2.rebirth_timer
    if L2_2 then
      L2_2 = true
      return L2_2
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroDarkLord_pasv2
if L7_1 then
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.do_die
  L11_1 = L1_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.do_die = L9_1
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.hurt
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.hurt = L9_1
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.on_action_finished
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.on_action_finished = L9_1
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.update
  L11_1 = L4_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.update = L9_1
  L8_1 = override_method
  L9_1 = L7_1.calc_gs
  L10_1 = L5_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.calc_gs = L8_1
  L8_1 = hero
  L9_1 = override_method
  L10_1 = hero
  L10_1 = L10_1.is_reborn
  L11_1 = L6_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.is_reborn = L9_1
end
