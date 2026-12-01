local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.manual_target
    if not L5_2 then
      L5_2 = A1_2.target
    end
    if L5_2 then
      L7_2 = L4_2
      L6_2 = L4_2.set_position_near_target
      L8_2 = L5_2
      L9_2 = 65
      L10_2 = 1
      L11_2 = 100
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    end
  else
    L5_2 = A1_2.manual_target
    if not L5_2 then
      L5_2 = A1_2.target
    end
    L6_2 = nil
    if L5_2 then
      L6_2 = L5_2.position
    end
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L6_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = hero
    L7_2 = L7_2.skills
    L7_2 = L7_2.HeroBandit_atk4
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_at
      L10_2 = L7_2
      L11_2 = L6_2
      L12_2 = A3_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
      L8_2 = A1_2.unit
      L8_2 = L8_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.foreach_alive_unit
      L11_2 = L7_2
      L10_2 = L7_2.affected_camp
      L10_2 = L10_2(L11_2)
      L10_2 = -L10_2
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      for L11_2 in L8_2, L9_2, L10_2 do
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = A1_2.unit
        L14_2 = L14_2.position
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L7_2.def
        L13_2 = L13_2.aoe_radius
        if L12_2 <= L13_2 then
          L13_2 = L7_2.def
          L13_2 = L13_2.script_args
          L13_2 = L13_2[1]
          L15_2 = L11_2
          L14_2 = L11_2.take_heal
          L16_2 = L13_2
          L17_2 = "hp"
          L18_2 = A1_2.unit
          L14_2(L15_2, L16_2, L17_2, L18_2)
          L15_2 = L11_2
          L14_2 = L11_2.add_effect
          L16_2 = {}
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L17_2 = L17_2.heal_plus
          L16_2.def = L17_2
          L14_2(L15_2, L16_2)
        end
      end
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

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.buff_effects
  L2_2 = L2_2.enchanted
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L3_2 = L3_2.alive_camps
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L5_2 = L5_2.rand
  L7_2 = L5_2
  L6_2 = L5_2.random
  L8_2 = 5
  L9_2 = 7
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = 1
  L8_2 = L6_2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L3_2[L10_2]
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L4_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    else
      L13_2 = L5_2
      L12_2 = L5_2.random
      L14_2 = 1
      L15_2 = #L3_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L4_2
      L15_2 = L3_2[L12_2]
      L13_2(L14_2, L15_2)
    end
  end
  L7_2 = pairs
  L8_2 = L4_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.buff_effects
    L12_2 = L12_2.untargetable
    if L12_2 then
    else
      if L2_2 then
        L12_2 = A1_2.unit
        if L11_2 == L12_2 then
      end
      else
        A1_2.target = L11_2
        L12_2 = A0_2
        L13_2 = A1_2
        L12_2 = L12_2(L13_2)
        L14_2 = L12_2
        L13_2 = L12_2.enable_track
        L15_2 = A1_2.target
        L13_2(L14_2, L15_2)
        L13_2 = A1_2.unit
        L13_2 = L13_2.battle
        L14_2 = L13_2
        L13_2 = L13_2.add_projectile
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 6
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L0_1
  L4_2 = L4_2[L5_2]
  L5_2 = L1_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_hide_hp
  L6_2(L7_2)
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.unit
  L4_2.atk3_casting = true
  L5_2 = {}
  L4_2.affected_units = L5_2
  L4_2.step = 0
  L5_2 = A1_2.unit
  L6_2 = L5_2
  L5_2 = L5_2.get_jump_borders
  L5_2 = L5_2(L6_2)
  L7_2 = L4_2
  L6_2 = L4_2.get_jump_borders
  L6_2 = L6_2(L7_2)
  L4_2._jump_borders = L6_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2.atk3_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
  L2_2 = A1_2.unit
  L2_2._jump_borders = nil
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroBandit_atk3
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 or not A2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2._jump_borders
  if not L4_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_battle_borders
    L4_2 = L4_2(L5_2)
  end
  L3_2._jump_borders = L4_2
  L5_2 = A2_2.position
  L5_2 = L5_2[1]
  L6_2 = L4_2.minX
  L5_2 = L5_2 >= L6_2
  L6_2 = A2_2.position
  L6_2 = L6_2[2]
  L7_2 = L4_2.minY
  L6_2 = L6_2 >= L7_2
  L7_2 = L5_2 or L7_2
  if L5_2 then
    L7_2 = L6_2
  end
  return L7_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.atk3_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 70
    L7_2.step = L8_2
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.step
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = A1_2.unit
    L8_2 = L8_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.affected_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      else
        L12_2 = A1_2.unit
        L12_2 = L12_2.affected_units
        L13_2 = L12_2[L11_2]
        if not L13_2 then
          L13_2 = Engine
          L13_2 = L13_2.calc_distance_linear
          L14_2 = L11_2.position
          L15_2 = L7_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = A1_2.min_range
          if L13_2 >= L14_2 then
            L14_2 = A1_2.def
            L14_2 = L14_2.aoe_radius
            if L13_2 <= L14_2 then
              L12_2[L11_2] = true
              L15_2 = A1_2
              L14_2 = A1_2.take_effect_on
              L16_2 = L11_2
              L17_2 = A1_2.unit
              L14_2(L15_2, L16_2, L17_2)
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L15_1(A0_2, A1_2)
  A1_2._jump_borders = nil
end

function L16_1(A0_2, A1_2)
  A1_2._jump_borders = nil
end

L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroBandit_ult
L19_1 = L17_1
L18_1 = L17_1.register_additional_buff
L20_1 = L0_1
L18_1(L19_1, L20_1)
L18_1 = override_method
L19_1 = L17_1.start
L20_1 = L2_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.start = L18_1
L18_1 = override_method
L19_1 = L17_1.take_effect_at
L20_1 = L3_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.take_effect_at = L18_1
L18_1 = override_method
L19_1 = L17_1.finish
L20_1 = L4_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.finish = L18_1
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroBandit_atk2
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.create_projectile
  L21_1 = L6_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.create_projectile = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroBandit_atk3
if L19_1 then
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.update
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_events_multiplier
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_events_multiplier = L20_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.on_end_battle
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.on_end_battle = L21_1
  L20_1 = override_method
  L21_1 = L19_1.can_cast_with_target
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.can_cast_with_target = L20_1
  L20_1 = hero
  L20_1 = L20_1.on_monsters_pack_clear
  if L20_1 then
    L20_1 = hero
    L21_1 = override_method
    L22_1 = hero
    L22_1 = L22_1.on_monsters_pack_clear
    L23_1 = L16_1
    L21_1 = L21_1(L22_1, L23_1)
    L20_1.on_monsters_pack_clear = L21_1
    L20_1 = hero
    L21_1 = override_method
    L22_1 = hero
    L22_1 = L22_1.on_change_monsters_packs
    L23_1 = L15_1
    L21_1 = L21_1(L22_1, L23_1)
    L20_1.on_change_monsters_packs = L21_1
  end
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroBandit_atk4
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L23_1 = L23_1.heal_plus
  L21_1(L22_1, L23_1)
end
