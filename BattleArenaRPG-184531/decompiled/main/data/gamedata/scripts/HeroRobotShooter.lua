local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 2.3

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.damage_by_death
    if L3_2 then
      L3_2 = A1_2.dying_timer
      if not L3_2 then
        L3_2 = L0_1
        A1_2.dying_timer = L3_2
      end
      L3_2 = A1_2.dying_timer
      L3_2 = L3_2 - A2_2
      A1_2.dying_timer = L3_2
      L3_2 = A1_2.dying_timer
      if L3_2 <= 0 then
        A1_2.dying_timer = 99999
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroRobotShooter_ult
        L4_2 = A1_2.skills
        L4_2 = L4_2.HeroRobotShooter_pasv
        if L4_2 then
          L5_2 = L4_2.ult_count
          L6_2 = L4_2.max_count
          if L5_2 < L6_2 then
            L5_2 = L4_2.ult_count
            L5_2 = L5_2 + 1
            L4_2.ult_count = L5_2
          end
        end
        L6_2 = L3_2
        L5_2 = L3_2.take_effect_at
        L7_2 = A1_2.position
        L5_2(L6_2, L7_2)
        L6_2 = A1_2
        L5_2 = A1_2.show_skill
        L7_2 = L3_2.def
        L7_2 = L7_2.id
        L5_2(L6_2, L7_2)
        A1_2.damage_by_death = nil
      end
    end
  else
    A1_2.dying_timer = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRobotShooter_atk3
  if L4_2 then
    L5_2 = A2_2.config
    L5_2 = L5_2.is_summoned
    if not L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.take_effect_on
      L7_2 = A1_2
      L8_2 = A1_2
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A1_2
      L5_2 = A1_2.show_skill
      L7_2 = L4_2.def
      L7_2 = L7_2.id
      L5_2(L6_2, L7_2)
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.buff_def
  L2_2 = L2_2.PHYSICAL_DAMAGE
  L3_2 = A1_2.unit
  L3_2 = L3_2.attribs_gs
  L3_2 = L3_2.PHYSICAL_DAMAGE
  L3_2 = L2_2 * L3_2
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.battle
  L2_2 = L2_2.alive_camps
  L3_2 = A1_2.self_camp
  L2_2 = L2_2[L3_2]
  L3_2 = #L2_2
  L3_2 = 1 < L3_2
  L4_2 = A1_2.is_death_with_effect
  if not L4_2 then
    A1_2.damage_by_death = L3_2
    L5_2 = A1_2
    L4_2 = A1_2.set_action
    if L3_2 then
      L6_2 = "Death2"
      if L6_2 then
        goto lbl_21
      end
    end
    L6_2 = "Death"
    ::lbl_21::
    L7_2 = false
    L8_2 = true
    L4_2(L5_2, L6_2, L7_2, L8_2)
  else
    L5_2 = A1_2
    L4_2 = A1_2.reset_action
    L4_2(L5_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.damage_by_death
  if L3_2 then
    A1_2.killer = A2_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2.damage_by_death
  if L5_2 and A2_2 == "Death" then
    A2_2 = "Death2"
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2.def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = L4_2.x_shift
  L9_2 = A1_2.current_num
  L9_2 = L9_2 * 100
  L8_2 = L8_2 + L9_2
  L7_2.x_shift = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  A1_2.def = L4_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.current_num
  L2_2 = L2_2 + 1
  A1_2.current_num = L2_2
  L2_2 = A1_2.current_num
  if 3 <= L2_2 then
    A1_2.current_num = 0
    A1_2.cd_remaining = 12
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A1_2.unit
  L4_2 = L3_2.skills
  L4_2 = L4_2.HeroRobotShooter_pasv
  if L4_2 then
    L5_2 = L4_2.ult_count
    L6_2 = L4_2.max_count
    if L5_2 < L6_2 then
      L5_2 = L4_2.ult_count
      L5_2 = L5_2 + 1
      L4_2.ult_count = L5_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroRobotShooter_pasv
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.base_value
    L7_2 = L5_2.ult_count
    L7_2 = L7_2 - 1
    L6_2 = L6_2 * L7_2
    L3_2 = L3_2 + L6_2
  end
  return L3_2
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.update
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.set_death_action
L14_1 = L4_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.set_death_action = L12_1
L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.notify_die
L14_1 = L5_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.notify_die = L12_1
L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.handle_unit_die_event
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.handle_unit_die_event = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroRobotShooter_atk2
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
  L12_1 = override_method
  L13_1 = L11_1.finish
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.finish = L12_1
  L11_1.current_num = 0
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroRobotShooter_atk3
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.calc_gs
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_gs = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroRobotShooter_ult
if L13_1 then
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.power
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.power = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroRobotShooter_pasv
if L14_1 then
  L14_1.ult_count = 0
  L15_1 = L14_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  L15_1 = L15_1 + 1
  if not L15_1 then
    L15_1 = 3
  end
  L14_1.max_count = L15_1
end
