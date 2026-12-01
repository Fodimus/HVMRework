local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.do_die
  L3_2(L4_2)
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L1_1(A0_2)
  local L1_2
  L1_2 = 1
  return L1_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = A1_2.is_dandan
  if not L4_2 then
    A1_2.is_dandan = true
    L5_2 = A1_2
    L4_2 = A1_2.change_state
    L6_2 = Constants
    L6_2 = L6_2.unit_state
    L6_2 = L6_2.dying
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.remove_all_buffs
    L4_2(L5_2)
    A1_2.can_cast_manual = false
    A1_2.disable_cast_manual_reason = "die"
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    A1_2.walk_velocity = L4_2
    L4_2 = L1_1
    L5_2 = A1_2
    L4_2 = L4_2(L5_2)
    A1_2.hp = L4_2
    A1_2.mp = 0
    L4_2 = 158
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A1_2
    L9_2 = A1_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L7_2 = override_method
      L8_2 = L6_2.on_removed
      L9_2 = L0_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.on_removed = L7_2
    end
    L8_2 = A1_2
    L7_2 = A1_2.add_buff
    L9_2 = L6_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
    L4_2 = 126
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L5_2 = L7_2[L4_2]
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L5_2
    L9_2 = A1_2
    L10_2 = A1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = A1_2
    L8_2 = A1_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    L4_2 = 135
    L8_2 = Defs
    L8_2 = L8_2.buffs
    L8_2 = L8_2.by_id
    L5_2 = L8_2[L4_2]
    L9_2 = A1_2
    L8_2 = A1_2.add_buff
    L10_2 = L5_2
    L11_2 = A1_2
    L8_2(L9_2, L10_2, L11_2)
    L8_2 = Constants
    L8_2 = L8_2.unit_state
    L8_2 = L8_2.birth
    A1_2.state = L8_2
    L8_2 = A1_2.skills
    L8_2 = L8_2.BossShipGuardRelic_atk2
    if L8_2 then
      L10_2 = A1_2
      L9_2 = A1_2.cast_skill
      L11_2 = L8_2
      L12_2 = L8_2.target
      L9_2(L10_2, L11_2, L12_2)
    end
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = ipairs
  L5_2 = A1_2.buff_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.def
    L9_2 = L9_2.id
    if L9_2 == 158 then
      L9_2 = 1
      return L9_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  return L4_2(L5_2, L6_2, L7_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L10_2.amount = A3_2
  L10_2.damage_type = A4_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.coefficient = 0.25
  L10_2.crit_mod = A7_2
  L8_2 = L8_2(L9_2, L10_2)
  return L8_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = A1_2.def
  L4_2 = A1_2.attack_counter
  L5_2 = 0
  if L4_2 == 1 then
    L6_2 = 162
    L7_2 = Defs
    L7_2 = L7_2.buffs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L2_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L9_2 = L2_2.attribs
    L9_2 = L9_2.HP
    L9_2 = -L9_2
    L5_2 = L9_2 * 0.15
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = L8_2.def
    L11_2 = {}
    L11_2.HEALTH_SUPPLY = L5_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.def = L9_2
    L10_2 = L2_2
    L9_2 = L2_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
  end
  L6_2 = L2_2.attribs
  L6_2 = L6_2.HP
  L5_2 = L6_2 * 0.15
  L6_2 = L2_2.hp
  if L6_2 == 1 then
    L6_2 = nil
    L7_2 = ipairs
    L8_2 = L2_2.buff_list
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = L11_2.def
      L12_2 = L12_2.id
      if L12_2 == 31 then
        L6_2 = L11_2
        break
      end
    end
    if L6_2 then
      L7_2 = L5_2 * 0.8
      L8_2 = L6_2.shield
      if L7_2 < L8_2 then
        L8_2 = L6_2.shield
        L8_2 = L8_2 - L7_2
        L6_2.shield = L8_2
        return
      else
        L7_2 = L6_2.shield
        L6_2.shield = 0
        L9_2 = L2_2
        L8_2 = L2_2.remove_buff
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L2_2
        L8_2 = L2_2.do_die
        L8_2(L9_2)
      end
    end
    L8_2 = L2_2
    L7_2 = L2_2.do_die
    L7_2(L8_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 162
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 152 then
      A1_2.uncontroll = true
    else
      A1_2.uncontroll = false
    end
  end
  L3_2 = A1_2.uncontroll
  if not L3_2 then
    L3_2 = 152
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L4_2 = L4_2[L3_2]
    L6_2 = A1_2
    L5_2 = A1_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  A1_2.is_dandan = true
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      A1_2.is_dandan = true
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.position
  L3_2 = L2_2[1]
  L4_2 = L2_2[2]
  L5_2 = 130
  L6_2 = Engine
  L6_2 = L6_2.stage_rect
  L7_2 = L6_2.minX
  L7_2 = L7_2 + L5_2
  L7_2 = L3_2 < L7_2
  return L7_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.update
L15_1 = L7_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.disable_any_manual_casting
L15_1 = L8_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.disable_any_manual_casting = L13_1
L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.on_end_battle
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.on_end_battle = L13_1
L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.handle_unit_die_event
L15_1 = L10_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.handle_unit_die_event = L13_1
L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.is_out_of_view
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.is_out_of_view = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.BossShipGuardRelic_atk2
if L12_1 then
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_die
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.get_lost_hp_after_immunity
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.get_lost_hp_after_immunity = L14_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.BossShipGuardRelic_ult
if L13_1 then
  L13_1.cd_remaining = 0
  L14_1 = override_method
  L15_1 = L13_1.on_attack_frame
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.on_attack_frame = L14_1
  L14_1 = override_method
  L15_1 = L13_1.get_damage
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.get_damage = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.BossShipGuard_atk
if L14_1 then
  L14_1.cd_remaining = 999
end
