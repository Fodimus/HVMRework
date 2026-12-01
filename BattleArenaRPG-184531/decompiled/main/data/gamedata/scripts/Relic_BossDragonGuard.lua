local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 3
L1_1 = 161
L2_1 = 4047

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 or L3_2 == 4 or L3_2 == 8 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = L1_1
    L5_2 = L5_2[L6_2]
    L6_2 = {}
    L7_2 = L0_1
    L6_2.time = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = Defs
    L6_2 = L6_2.buffs
    L6_2 = L6_2.by_id
    L7_2 = L2_1
    L6_2 = L6_2[L7_2]
    L7_2 = {}
    L8_2 = L0_1
    L7_2.time = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2 = L5_2
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = L4_2
    L7_2 = A2_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.enable_track
      L5_2 = A1_2.target
      L3_2(L4_2, L5_2)
      L3_2 = A1_2.target
      L2_2.my_target = L3_2
    end
  end
  L4_2 = A1_2
  L3_2 = A1_2.select_target
  L5_2 = nil
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.attack_counter
  L5_2 = A1_2.unit
  L5_2 = L5_2.direction
  L6_2 = L3_2.position
  L7_2 = L2_2.position
  L7_2 = L7_2[1]
  L8_2 = 93.2715 * L5_2
  L7_2 = L7_2 + L8_2
  L6_2[1] = L7_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.add_projectile
  L8_2 = L3_2
  L6_2(L7_2, L8_2)
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2, A6_2, A7_2)
  local L8_2, L9_2, L10_2, L11_2
  L9_2 = A2_2
  L8_2 = A2_2.take_damage
  L10_2 = {}
  L11_2 = A3_2 * 2.5
  L10_2.amount = L11_2
  L11_2 = Constants
  L11_2 = L11_2.damage_type
  L11_2 = L11_2.holy
  L10_2.damage_type = L11_2
  L10_2.field = A5_2
  L10_2.source = A6_2
  L10_2.coefficient = 0.25
  L10_2.crit_mod = A7_2
  L8_2 = L8_2(L9_2, L10_2)
  return L8_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2.time_to_die = true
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

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.field
  if L3_2 then
    L3_2 = A2_2.field
    if L3_2 == "hp" then
      L3_2 = A1_2.hp
      if L3_2 < 1 then
        L4_2 = A1_2
        L3_2 = A1_2.set_hp
        L5_2 = 0
        L3_2(L4_2, L5_2)
        L4_2 = A1_2
        L3_2 = A1_2.do_die
        L5_2 = A2_2.source
        L3_2(L4_2, L5_2)
        L3_2 = 1
        return L3_2
      end
      L3_2 = A2_2.damage_type
      if L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.add_immune_popup
        L3_2(L4_2)
        L3_2 = 0.01
        return L3_2
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A2_2 then
    L4_2 = A1_2.dmg_timer
    if not L4_2 then
      A1_2.dmg_timer = 1
    end
    L4_2 = A1_2.lost_saved
    if not L4_2 then
      L4_2 = 0
    end
    L4_2 = L4_2 + A2_2
    A1_2.lost_saved = L4_2
    L5_2 = A1_2.skills
    L5_2 = L5_2.BossDragonGuard_atk
    L5_2 = L5_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L6_2 = A1_2.dmg_timer
    if L5_2 <= L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.add_info_popup
      L8_2 = {}
      L8_2.field = "hp"
      L9_2 = math
      L9_2 = L9_2.modf
      L10_2 = L4_2
      L9_2 = L9_2(L10_2)
      L8_2.str = L9_2
      L6_2(L7_2, L8_2)
      A1_2.dmg_timer = 1
      A1_2.lost_saved = 0
    else
      L6_2 = A1_2.dmg_timer
      L6_2 = L6_2 + 1
      A1_2.dmg_timer = L6_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.lost_saved
  if not L3_2 then
    L3_2 = 0
  end
  if 0 < L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.add_info_popup
    L6_2 = {}
    L6_2.field = "hp"
    L7_2 = math
    L7_2 = L7_2.modf
    L8_2 = L3_2
    L7_2 = L7_2(L8_2)
    L6_2.str = L7_2
    L4_2(L5_2, L6_2)
    A1_2.lost_saved = 0
    A1_2.dmg_timer = 1
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.time_to_die
  if L3_2 then
    A1_2.time_to_die = nil
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  end
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.update
L19_1 = L7_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.update = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.disable_any_manual_casting
L19_1 = L8_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.disable_any_manual_casting = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.on_end_battle
L19_1 = L9_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.on_end_battle = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.handle_unit_die_event
L19_1 = L10_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.handle_unit_die_event = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.take_damage
L19_1 = L12_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.take_damage = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.on_hp_damaged
L19_1 = L13_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.on_hp_damaged = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.on_buff_removed
L19_1 = L14_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.on_buff_removed = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.is_out_of_view
L19_1 = L11_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.is_out_of_view = L17_1
L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.do_delay_damage
L19_1 = L15_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.do_delay_damage = L17_1
L16_1 = pairs
L17_1 = {}
L18_1 = "BossDragonGuard_atk"
L19_1 = "BossDragonGuard_atk2"
L20_1 = "BossDragonGuard_atk3"
L21_1 = "BossDragonGuard_atk4"
L17_1[1] = L18_1
L17_1[2] = L19_1
L17_1[3] = L20_1
L17_1[4] = L21_1
L16_1, L17_1, L18_1 = L16_1(L17_1)
for L19_1, L20_1 in L16_1, L17_1, L18_1 do
  L21_1 = hero
  L21_1 = L21_1.skills
  L21_1 = L21_1[L20_1]
  if L21_1 then
    L21_1.cd_remaining = 999
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.BossDragonGuard_ult
if L16_1 then
  L16_1.cd_remaining = 0
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L1_1
  L17_1(L18_1, L19_1)
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L2_1
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.get_damage
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.get_damage = L17_1
  L17_1 = override_method
  L18_1 = L16_1.finish
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.finish = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_projectile
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_projectile = L17_1
end
