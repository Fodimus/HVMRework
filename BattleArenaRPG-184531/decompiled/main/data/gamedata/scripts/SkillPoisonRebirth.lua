local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.25
L1_1 = 2

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  if 0 < L4_2 then
    L5_2 = L0_1
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2 = L5_2.active_in_battle
      if not L5_2 then
        L5_2 = relic
        L6_2 = L5_2
        L5_2 = L5_2.activate
        L5_2(L6_2)
      end
    end
  end
  return L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = A1_2.revival_time
    if L4_2 then
      goto lbl_14
    end
  end
  do return end
  ::lbl_14::
  A1_2.revival_time = nil
  A1_2.update_all_time = nil
  L5_2 = L3_2
  L4_2 = L3_2.change_state
  L6_2 = Constants
  L6_2 = L6_2.unit_state
  L6_2 = L6_2.dying
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.walk_velocity = L4_2
  L3_2.hp = 0
  L3_2.mp = 0
  L3_2.can_cast_manual = false
  L3_2.disable_cast_manual_reason = "die"
  L5_2 = L3_2
  L4_2 = L3_2.set_hp
  L6_2 = 1
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.remove_all_buffs
  L4_2(L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.change_state
  L6_2 = Constants
  L6_2 = L6_2.unit_state
  L6_2 = L6_2.birth
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.set_hp
  L6_2 = L3_2.attribs
  L6_2 = L6_2.HP
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.set_mp
  L6_2 = L3_2.attribs
  L6_2 = L6_2.MP
  L4_2(L5_2, L6_2)
  L5_2 = L3_2
  L4_2 = L3_2.do_idle
  L4_2(L5_2)
  L4_2 = true
  return L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  A0_2.revival_time = L3_2
  A0_2.update_all_time = true
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L2_2
  L4_2 = math
  L4_2 = L4_2.ceil
  L5_2 = L2_2.attribs
  L5_2 = L5_2.HP
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2 = L5_2 * L6_2
  L5_2 = L5_2 / 100
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.take_damage
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L2_2
    L5_2 = L2_2.add_effect
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L8_2 = L8_2.DarkLord_explosion
    L7_2.def = L8_2
    L5_2(L6_2, L7_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.revival_time
  if L3_2 then
    L3_2 = A1_2.revival_time
    L3_2 = L3_2 - A2_2
    A1_2.revival_time = L3_2
    L3_2 = A1_2.revival_time
    if L3_2 <= 0 then
      A1_2.revival_time = nil
      A1_2.update_all_time = nil
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.DarkLord_explosion
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.revival_hero
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.revival_hero = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.1
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L5_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
