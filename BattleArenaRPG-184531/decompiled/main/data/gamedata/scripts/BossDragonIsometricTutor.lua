local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = hero
L0_1.sentinel_island_boss = true

function L0_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = common
  L2_2 = L2_2.wraptable
  L3_2 = A1_2.def
  L4_2 = {}
  L4_2.walk_speed = 0
  L2_2 = L2_2(L3_2, L4_2)
  A1_2.def = L2_2
  L2_2 = hero
  L2_2 = L2_2.skills
  L2_2 = L2_2.BossDragonGuard_atk4
  L3_2 = hero
  L3_2 = L3_2.skills
  L3_2 = L3_2.BossDragonGuard_atk
  if L2_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2.def
    L6_2 = {}
    L7_2 = Constants
    L7_2 = L7_2.skill_track_type
    L7_2 = L7_2.basic
    L6_2.track_type = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
  end
  L4_2 = A1_2.skip_camera_controll
  if not L4_2 then
    L4_2 = A1_2.position
    L4_2[1] = 400
    L4_2 = A1_2.position
    L4_2[2] = 20
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.position
  L4_2 = L2_2.position
  L4_2 = L4_2[2]
  L4_2 = L4_2 + 30
  L3_2[2] = L4_2
  L3_2 = L2_2.prev_position
  L4_2 = L2_2.prev_position
  L4_2 = L4_2[2]
  L4_2 = L4_2 + 30
  L3_2[2] = L4_2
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
  return L2_2
end

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.position
  L4_2 = L2_2.position
  L4_2 = L4_2[2]
  L4_2 = L4_2 + 50
  L3_2[2] = L4_2
  L3_2 = L2_2.prev_position
  L4_2 = L2_2.prev_position
  L4_2 = L4_2[2]
  L4_2 = L4_2 + 50
  L3_2[2] = L4_2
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
  L4_2 = A1_2.unit
  L4_2 = L4_2.direction
  L5_2 = L3_2.position
  L6_2 = L2_2.position
  L6_2 = L6_2[1]
  L7_2 = 90 * L4_2
  L6_2 = L6_2 + L7_2
  L5_2[1] = L6_2
  L5_2 = L3_2.position
  L6_2 = L3_2.position
  L6_2 = L6_2[2]
  L6_2 = L6_2 + 50
  L5_2[2] = L6_2
  L5_2 = L3_2.prev_position
  L6_2 = L3_2.prev_position
  L6_2 = L6_2[2]
  L6_2 = L6_2 + 50
  L5_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.add_projectile
  L7_2 = L3_2
  L5_2(L6_2, L7_2)
  return L2_2
end

function L4_1(A0_2, A1_2, A2_2)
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
  L3_2 = A1_2.buff_effects
  L3_2.immoblilize = true
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A1_2.position
  L3_2 = L2_2[1]
  L4_2 = L2_2[2]
  L5_2 = 30
  L7_2 = A1_2
  L6_2 = A1_2.get_jump_borders
  L6_2 = L6_2(L7_2)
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

function L6_1(A0_2, A1_2, A2_2)
  A1_2.collide = false
end

L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.reset
L10_1 = L0_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.reset = L8_1
L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.update
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.is_out_of_view
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.is_out_of_view = L8_1
L7_1 = hero
L8_1 = override_method
L9_1 = hero
L9_1 = L9_1.process_collide
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.process_collide = L8_1
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.BossDragonGuard_atk
if L7_1 then
  L8_1 = override_method
  L9_1 = L7_1.create_projectile
  L10_1 = L1_1
  L8_1 = L8_1(L9_1, L10_1)
  L7_1.create_projectile = L8_1
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.BossDragonGuard_ult
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_buff
  L11_1 = 161
  L9_1(L10_1, L11_1)
  L9_1 = override_method
  L10_1 = L8_1.create_projectile
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_projectile = L9_1
  L9_1 = override_method
  L10_1 = L8_1.take_effect_on
  L11_1 = L2_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.take_effect_on = L9_1
end
