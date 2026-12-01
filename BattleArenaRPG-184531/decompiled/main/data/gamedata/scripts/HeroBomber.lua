local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroBomber_atk5
  if L4_2 then
    L5_2 = A1_2.set_new_aoe
    if not L5_2 then
      L5_2 = A1_2.def
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = L5_2
      L8_2 = {}
      L9_2 = L5_2.aoe_radius
      L10_2 = L4_2.def
      L10_2 = L10_2.aoe_radius
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2 + L10_2
      L8_2.aoe_radius = L9_2
      L9_2 = L5_2.base_value
      L10_2 = L4_2.def
      L10_2 = L10_2.base_value
      if not L10_2 then
        L10_2 = 0
      end
      L9_2 = L9_2 + L10_2
      L8_2.base_value = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      A1_2.def = L6_2
      A1_2.set_new_aoe = true
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2.height = 300
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = {}
    L4_2 = A1_2.target
    L4_2 = L4_2.position
    L4_2 = L4_2[1]
    L5_2 = A1_2.target
    L5_2 = L5_2.position
    L5_2 = L5_2[2]
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L2_2.position = L3_2
  end
  return L2_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = true
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroBomber_atk3
  if L3_2 then
    L3_2 = A1_2.unit
    L3_2 = L3_2.current_skill
    L4_2 = A1_2.unit
    L4_2 = L4_2.skills
    L4_2 = L4_2.HeroBomber_atk3
    if L3_2 == L4_2 then
      L2_2 = false
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = L2_2
  end
  return L3_2
end

L5_1 = hero
L5_1 = L5_1.skills
L5_1 = L5_1.HeroBomber_ult
L6_1 = override_method
L7_1 = L5_1.start
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.start = L6_1
L6_1 = override_method
L7_1 = L5_1.create_projectile
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.create_projectile = L6_1
L6_1 = override_method
L7_1 = L5_1.will_cast
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.will_cast = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.direction
  if L3_2 == 1 then
    L3_2 = L2_2.position
    L3_2 = L3_2[1]
    L3_2 = 800 - L3_2
    L4_2 = A1_2.def
    L4_2 = L4_2.x_shift
    L3_2 = L3_2 - L4_2
    if L3_2 then
      goto lbl_18
    end
  end
  L3_2 = L2_2.position
  L3_2 = L3_2[1]
  L4_2 = A1_2.def
  L4_2 = L4_2.x_shift
  L3_2 = L3_2 - L4_2
  ::lbl_18::
  L4_2 = 2.8
  L5_2 = L3_2 / L4_2
  L6_2 = A1_2.attack_counter
  if L6_2 then
    L6_2 = A1_2.attack_counter
    if L6_2 == 0 then
      L6_2 = {}
      L7_2 = L2_2.direction
      L7_2 = L7_2 * L5_2
      L8_2 = 0
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L2_2.walk_velocity = L6_2
      L6_2 = {}
      L7_2 = L2_2.position
      L7_2 = L7_2[1]
      L8_2 = L2_2.position
      L8_2 = L8_2[2]
      L6_2[1] = L7_2
      L6_2[2] = L8_2
      L2_2.origin_position = L6_2
      L7_2 = L2_2
      L6_2 = L2_2.update_velocity
      L6_2(L7_2)
      L6_2 = Defs
      L6_2 = L6_2.buffs
      L6_2 = L6_2.by_id
      L7_2 = L0_1
      L6_2 = L6_2[L7_2]
      L7_2 = L1_1.create
      L8_2 = L6_2
      L9_2 = L2_2
      L10_2 = L2_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L2_2
      L8_2 = L2_2.add_buff
      L10_2 = L7_2
      L11_2 = L2_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.attack_counter
      L8_2 = L8_2 + 1
      A1_2.attack_counter = L8_2
  end
  else
    L6_2 = A1_2.attack_counter
    if L6_2 then
      L6_2 = A1_2.attack_counter
      if L6_2 == 12 then
        L6_2 = {}
        L7_2 = 0
        L8_2 = 0
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L2_2.walk_velocity = L6_2
        L6_2 = {}
        L7_2 = L2_2.origin_position
        L7_2 = L7_2[1]
        L8_2 = L2_2.origin_position
        L8_2 = L8_2[2]
        L6_2[1] = L7_2
        L6_2[2] = L8_2
        L2_2.position = L6_2
    end
    else
      L6_2 = A0_2
      L7_2 = A1_2
      L6_2(L7_2)
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 - 2
  return L2_2
end

L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroBomber_atk3
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_buff
  L12_1 = L0_1
  L10_1(L11_1, L12_1)
  L10_1 = override_method
  L11_1 = L9_1.on_attack_frame
  L12_1 = L6_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.on_attack_frame = L10_1
  L10_1 = override_method
  L11_1 = L9_1.calc_events_multiplier
  L12_1 = L8_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.calc_events_multiplier = L10_1
  L10_1 = override_method
  L11_1 = L9_1.finish
  L12_1 = L7_1
  L10_1 = L10_1(L11_1, L12_1)
  L9_1.finish = L10_1
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  return L2_2
end

L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroBomber_atk2
if L11_1 then
  L12_1 = override_method
  L13_1 = L11_1.create_projectile
  L14_1 = L10_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_projectile = L12_1
end
