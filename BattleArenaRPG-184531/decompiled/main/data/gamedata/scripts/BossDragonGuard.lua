local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 or L3_2 == 4 or L3_2 == 8 then
    L4_2 = 161
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L5_2 = L5_2[L4_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.unit
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.direction
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.position
  L4_2[2] = -120
  L4_2 = A1_2.target
  if L4_2 then
    L4_2 = A1_2.target
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.enable_track
      L6_2 = A1_2.target
      L4_2(L5_2, L6_2)
      L4_2 = A1_2.target
      L3_2.my_target = L4_2
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L6_2 = nil
  L4_2(L5_2, L6_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.position
  L6_2 = L3_2.position
  L6_2 = L6_2[1]
  L7_2 = 53 * L2_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = L4_2.position
  L5_2[2] = -120
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.target
    L6_2 = L5_2
    L5_2 = L5_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.enable_track
      L7_2 = A1_2.target
      L5_2(L6_2, L7_2)
      L5_2 = A1_2.target
      L4_2.my_target = L5_2
    end
  end
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_projectile
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  return L3_2
end

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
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

function L5_1(A0_2, A1_2, A2_2)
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

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = ipairs
  L4_2 = A1_2.buff_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.id
    if L8_2 == 134 then
      A1_2.stable = true
    else
      A1_2.stable = false
    end
  end
  L3_2 = A1_2.stable
  if not L3_2 then
    L3_2 = 134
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

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.position
  L3_2 = L2_2[1]
  L4_2 = L2_2[2]
  L5_2 = 30
  L6_2 = Engine
  L6_2 = L6_2.stage_rect
  L7_2 = A1_2.direction
  L8_2 = L6_2.maxX
  L8_2 = L8_2 / 2
  L8_2 = L8_2 - L3_2
  L7_2 = L7_2 * L8_2
  if 0 <= L7_2 then
    L5_2 = 200
  end
  L7_2 = L6_2.minX
  L7_2 = L7_2 + L5_2
  L7_2 = L3_2 < L7_2
  return L7_2
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.update
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.take_damage
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.take_damage = L9_1
L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.on_hp_damaged
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_hp_damaged = L9_1
L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.on_buff_removed
L11_1 = L5_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.on_buff_removed = L9_1
L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.is_out_of_view
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.is_out_of_view = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.BossDragonGuard_atk4
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.BossDragonGuard_ult
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = 161
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.create_projectile
  L12_1 = L1_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.create_projectile = L10_1
  L10_1 = override_method
  L11_1 = L9_1.take_effect_on
  L12_1 = L0_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.take_effect_on = L10_1
end
