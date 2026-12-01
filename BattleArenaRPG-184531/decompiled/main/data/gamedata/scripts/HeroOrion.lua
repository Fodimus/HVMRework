local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp3_bullet = "animation_HeroOrion_sp3_bullet"
L2_1.HeroOrion = L3_1
L3_1 = {}
L3_1.sp3_bullet = "animation_HeroOrion_rare_1_sp3_bullet"
L2_1.HeroOrion_rare_1 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 then
    L3_2 = A1_2.attack_counter
    if L3_2 == 0 then
      L4_2 = L2_2
      L3_2 = L2_2.get_jump_borders
      L3_2 = L3_2(L4_2)
      L4_2 = L2_2.direction
      if L4_2 == 1 then
        L4_2 = L3_2.maxX
        L5_2 = L2_2.position
        L5_2 = L5_2[1]
        L4_2 = L4_2 - L5_2
        L5_2 = A1_2.def
        L5_2 = L5_2.x_shift
        L4_2 = L4_2 - L5_2
        if L4_2 then
          goto lbl_29
        end
      end
      L4_2 = L2_2.position
      L4_2 = L4_2[1]
      L5_2 = L3_2.minX
      L4_2 = L4_2 - L5_2
      L5_2 = A1_2.def
      L5_2 = L5_2.x_shift
      L4_2 = L4_2 + L5_2
      ::lbl_29::
      L5_2 = L2_2.direction
      if L5_2 == 1 then
        L5_2 = L3_2.maxY
        L6_2 = L2_2.position
        L6_2 = L6_2[2]
        L5_2 = L5_2 - L6_2
        if L5_2 then
          goto lbl_42
        end
      end
      L5_2 = L2_2.position
      L5_2 = L5_2[2]
      L6_2 = L3_2.minY
      L5_2 = L5_2 - L6_2
      ::lbl_42::
      L6_2 = 2.2
      L7_2 = L4_2 / L6_2
      L8_2 = L5_2 / L6_2
      L9_2 = {}
      L10_2 = L2_2.direction
      L10_2 = L10_2 * L7_2
      L11_2 = L2_2.direction
      L11_2 = L11_2 * L8_2
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L2_2.walk_velocity = L9_2
      L9_2 = {}
      L10_2 = L2_2.position
      L10_2 = L10_2[1]
      L11_2 = L2_2.position
      L11_2 = L11_2[2]
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L2_2.origin_position = L9_2
      L10_2 = L2_2
      L9_2 = L2_2.update_velocity
      L9_2(L10_2)
      L9_2 = Defs
      L9_2 = L9_2.buffs
      L9_2 = L9_2.by_id
      L10_2 = L0_1
      L9_2 = L9_2[L10_2]
      L10_2 = L1_1.create
      L11_2 = L9_2
      L12_2 = L2_2
      L13_2 = L2_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L12_2 = L2_2
      L11_2 = L2_2.add_buff
      L13_2 = L10_2
      L14_2 = L2_2
      L11_2(L12_2, L13_2, L14_2)
      L11_2 = A1_2.attack_counter
      L11_2 = L11_2 + 1
      A1_2.attack_counter = L11_2
  end
  else
    L3_2 = A1_2.attack_counter
    if L3_2 then
      L3_2 = A1_2.attack_counter
      if L3_2 == 12 then
        L3_2 = {}
        L4_2 = 0
        L5_2 = 0
        L3_2[1] = L4_2
        L3_2[2] = L5_2
        L2_2.walk_velocity = L3_2
        L3_2 = 317
        L4_2 = A1_2.def
        L4_2 = L4_2.script_args
        L4_2 = L4_2[2]
        L5_2 = common
        L5_2 = L5_2.wraptable
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L6_2 = L6_2[L3_2]
        L7_2 = {}
        L7_2.shield_value = L4_2
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = Buff
        L6_2 = L6_2.create
        L7_2 = L5_2
        L8_2 = L2_2
        L9_2 = L2_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L8_2 = L2_2
        L7_2 = L2_2.add_buff
        L9_2 = L6_2
        L10_2 = L2_2
        L7_2(L8_2, L9_2, L10_2)
    end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L4_1(A0_2, A1_2)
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

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroOrion_atk5
  if L4_2 then
    L5_2 = true
    L6_2 = ipairs
    L7_2 = A2_2.buff_list
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = L10_2.def
      L11_2 = L11_2.id
      if L11_2 == 315 then
        L5_2 = false
        break
      end
    end
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.take_effect_on
      L8_2 = A2_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 - 2
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = 304
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 304
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 304
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L2_1[L3_2]
  L6_2 = L6_2.sp3_bullet
  L4_2(L5_2, L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroOrion_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = L2_1[L2_2]
    L7_2 = L7_2.sp3_bullet
    L6_2.tile_art = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L11_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroOrion_ult
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_buff
  L15_1 = L0_1
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.on_attack_frame
  L15_1 = L3_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.on_attack_frame = L13_1
  L13_1 = override_method
  L14_1 = L12_1.finish
  L15_1 = L4_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.finish = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L5_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroOrion_atk2
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_buff
  L16_1 = 304
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.start
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.start = L14_1
  L14_1 = override_method
  L15_1 = L13_1.interrupt
  L16_1 = L8_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.interrupt = L14_1
  L14_1 = override_method
  L15_1 = L13_1.finish
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.finish = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroOrion_atk3
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.preload_resources
  L17_1 = L10_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.preload_resources = L15_1
end
