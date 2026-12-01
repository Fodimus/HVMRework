local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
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
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = L4_2.direction
  A1_2.init_dir = L5_2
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

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  L6_2 = nil
  L7_2 = A1_2.target
  if L7_2 then
    L7_2 = A1_2.target
    L6_2 = L7_2.position
  end
  L7_2 = A1_2.manual_position
  if not L7_2 then
    L7_2 = L6_2
  end
  L8_2 = L4_2.buff_effects
  L8_2 = L8_2.enchanted
  if L5_2 == 1 then
    L9_2 = A1_2.target
    if L9_2 then
      L11_2 = L4_2
      L10_2 = L4_2.set_position_near_target
      L12_2 = L9_2
      L13_2 = 65
      L14_2 = 1
      L15_2 = 100
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    end
  elseif L5_2 == 2 then
    if L7_2 then
      L9_2 = A1_2.unit
      L9_2 = L9_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.foreach_alive_unit
      L12_2 = A1_2
      L11_2 = A1_2.affected_camp
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L11_2(L12_2)
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
      for L12_2 in L9_2, L10_2, L11_2 do
        L13_2 = L12_2.buff_effects
        L13_2 = L13_2.untargetable
        if L13_2 then
        elseif L8_2 and L12_2 == L4_2 then
        else
          L13_2 = Engine
          L13_2 = L13_2.vec_sub
          L14_2 = L12_2.position
          L15_2 = L7_2
          L13_2 = L13_2(L14_2, L15_2)
          L14_2 = L13_2[1]
          L15_2 = A1_2.unit
          L15_2 = L15_2.direction
          L14_2 = L14_2 * L15_2
          L13_2[1] = L14_2
          L14_2 = A1_2.test_point_in_shape
          L15_2 = L13_2
          L14_2 = L14_2(L15_2)
          if L14_2 then
            L14_2 = 353
            L15_2 = Defs
            L15_2 = L15_2.buffs
            L15_2 = L15_2.by_id
            L15_2 = L15_2[L14_2]
            L17_2 = L12_2
            L16_2 = L12_2.add_buff
            L18_2 = L15_2
            L19_2 = L4_2
            L16_2(L17_2, L18_2, L19_2)
          end
        end
      end
    end
  elseif L5_2 == 3 then
    L9_2 = A1_2.target
    L10_2 = nil
    if L9_2 then
      L10_2 = L9_2.position
    end
    L11_2 = A1_2.unit
    L11_2 = L11_2.battle
    L11_2 = L11_2.rand
    L12_2 = A1_2.def
    L13_2 = A1_2.def
    L13_2 = L13_2.script_args
    L13_2 = L13_2[1]
    if not L13_2 then
      L13_2 = 30
    end
    L14_2 = A1_2.def
    L14_2 = L14_2.script_args
    L14_2 = L14_2[2]
    if not L14_2 then
      L14_2 = 100
    end
    L15_2 = A1_2.def
    L15_2 = L15_2.script_args
    L15_2 = L15_2[3]
    if not L15_2 then
      L15_2 = 1
    end
    L16_2 = A1_2.def
    L16_2 = L16_2.script_args
    L16_2 = L16_2[4]
    if not L16_2 then
      L16_2 = 5
    end
    if not L7_2 then
      goto lbl_227
    end
    L17_2 = L4_2._jump_borders
    if not L17_2 then
      L18_2 = L4_2
      L17_2 = L4_2.get_battle_borders
      L17_2 = L17_2(L18_2)
    end
    L4_2._jump_borders = L17_2
    L18_2 = A1_2.unit
    L18_2 = L18_2.battle
    L19_2 = L18_2
    L18_2 = L18_2.foreach_alive_unit
    L21_2 = A1_2
    L20_2 = A1_2.affected_camp
    L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2 = L20_2(L21_2)
    L18_2, L19_2, L20_2 = L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2)
    for L21_2 in L18_2, L19_2, L20_2 do
      L22_2 = L21_2.buff_effects
      L22_2 = L22_2.untargetable
      if L22_2 then
      elseif L8_2 and L21_2 == L4_2 then
      else
        L22_2 = Engine
        L22_2 = L22_2.vec_sub
        L23_2 = L21_2.position
        L24_2 = L7_2
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = L22_2[1]
        L24_2 = A1_2.unit
        L24_2 = L24_2.direction
        L23_2 = L23_2 * L24_2
        L22_2[1] = L23_2
        L23_2 = A1_2.test_point_in_shape
        L24_2 = L22_2
        L23_2 = L23_2(L24_2)
        if L23_2 then
          L24_2 = L11_2
          L23_2 = L11_2.random
          L25_2 = L13_2
          L26_2 = L14_2
          L23_2 = L23_2(L24_2, L25_2, L26_2)
          L25_2 = L11_2
          L24_2 = L11_2.random
          L26_2 = L15_2
          L27_2 = L16_2
          L24_2 = L24_2(L25_2, L26_2, L27_2)
          L25_2 = Engine
          L25_2 = L25_2.vec_sub
          L26_2 = L21_2.position
          L27_2 = L4_2.position
          L25_2 = L25_2(L26_2, L27_2)
          L26_2 = L25_2[1]
          if L26_2 == 0 then
            L26_2 = 0
            if L26_2 then
              goto lbl_175
            end
          end
          L26_2 = L25_2[1]
          L27_2 = math
          L27_2 = L27_2.abs
          L28_2 = L25_2[1]
          L27_2 = L27_2(L28_2)
          L26_2 = L26_2 / L27_2
          ::lbl_175::
          if 0 <= L26_2 then
            L27_2 = L21_2.position
            L27_2 = L27_2[1]
            L27_2 = L27_2 + L23_2
            L28_2 = L17_2.maxX
            if L27_2 > L28_2 then
              L27_2 = L17_2.maxX
              L28_2 = L21_2.position
              L28_2 = L28_2[1]
              L27_2 = L27_2 - L28_2
              L23_2 = L27_2 - 40
          end
          elseif L26_2 < 0 then
            L27_2 = L21_2.position
            L27_2 = L27_2[1]
            L27_2 = L27_2 - L23_2
            L28_2 = L17_2.minX
            if L27_2 < L28_2 then
              L27_2 = L21_2.position
              L27_2 = L27_2[1]
              L28_2 = L17_2.minX
              L27_2 = L27_2 - L28_2
              L23_2 = L27_2 - 40
            end
          end
          L24_2 = L24_2 / 10
          L27_2 = common
          L27_2 = L27_2.wraptable
          L28_2 = L12_2
          L29_2 = {}
          L29_2.knock_up = L24_2
          L29_2.knock_back = L23_2
          L29_2.no_dodge = true
          L27_2 = L27_2(L28_2, L29_2)
          A1_2.def = L27_2
          L28_2 = A1_2
          L27_2 = A1_2.take_effect_on
          L29_2 = L21_2
          L30_2 = A1_2.unit
          L27_2(L28_2, L29_2, L30_2)
        end
      end
    end
  else
    L9_2 = L4_2.orig_position
    L4_2.position = L9_2
    L9_2 = A1_2.init_dir
    if not L9_2 then
      L9_2 = L4_2.direction
    end
    L4_2.direction = L9_2
    A1_2.init_dir = nil
  end
  ::lbl_227::
end

function L5_1(A0_2, A1_2)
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

function L6_1(A0_2, A1_2)
  A1_2._jump_borders = nil
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L3_2 = 353
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = 100
  L6_2 = L4_2.time
  L7_2 = 10 * L6_2
  L7_2 = L7_2 - 1
  L7_2 = L7_2 * 0.04
  L6_2 = 1 + L7_2
  L7_2 = A1_2.level
  L7_2 = L7_2 * L5_2
  L7_2 = L7_2 * L6_2
  L2_2 = L2_2 + L7_2
  return L2_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L2_2 = 0
  L3_2 = A1_2.unit
  L3_2 = L3_2.buff_effects
  L3_2 = L3_2.enchanted
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L4_2 = L4_2.rand
  L6_2 = L4_2
  L5_2 = L4_2.random
  L7_2 = 1
  L8_2 = 4
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.foreach_alive_unit
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L8_2(L9_2)
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  for L9_2 in L6_2, L7_2, L8_2 do
    L10_2 = L9_2.buff_effects
    L10_2 = L10_2.untargetable
    if L10_2 then
    else
      if L3_2 then
        L10_2 = A1_2.unit
        if L9_2 == L10_2 then
      end
      else
        if L2_2 >= L5_2 then
          break
        end
        L2_2 = L2_2 + 1
        A1_2.target = L9_2
        L10_2 = A0_2
        L11_2 = A1_2
        L10_2 = L10_2(L11_2)
        L12_2 = L10_2
        L11_2 = L10_2.enable_track
        L13_2 = A1_2.target
        L11_2(L12_2, L13_2)
        L11_2 = L10_2.height
        L12_2 = L10_2.z_speed
        L13_2 = A1_2.def
        L13_2 = L13_2.tile_gravity
        L14_2 = 0.5 * L13_2
        L15_2 = L12_2
        L16_2 = L11_2
        L17_2 = L15_2 ^ 2
        L18_2 = 4 * L14_2
        L18_2 = L18_2 * L16_2
        L17_2 = L17_2 - L18_2
        L18_2 = -L15_2
        L19_2 = L17_2 ^ 0.5
        L18_2 = L18_2 - L19_2
        L19_2 = 2 * L14_2
        L18_2 = L18_2 / L19_2
        L19_2 = {}
        L20_2 = A1_2.target
        L20_2 = L20_2.position
        L20_2 = L20_2[1]
        L21_2 = A1_2.target
        L21_2 = L21_2.position
        L21_2 = L21_2[2]
        L19_2[1] = L20_2
        L19_2[2] = L21_2
        L20_2 = Engine
        L20_2 = L20_2.vec_sub
        L21_2 = L19_2
        L22_2 = A1_2.unit
        L22_2 = L22_2.position
        L20_2 = L20_2(L21_2, L22_2)
        L21_2 = Engine
        L21_2 = L21_2.vec_mult
        L22_2 = L20_2
        L23_2 = 1 / L18_2
        L21_2 = L21_2(L22_2, L23_2)
        L10_2.velocity = L21_2
        L21_2 = A1_2.unit
        L21_2 = L21_2.battle
        L22_2 = L21_2
        L21_2 = L21_2.add_projectile
        L23_2 = L10_2
        L21_2(L22_2, L23_2)
      end
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroRush_atk5
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.def
  L3_2 = L3_2.base_value
  L4_2 = A0_2.buff_effects
  L4_2 = L4_2.enchanted
  L5_2 = A1_2 * L3_2
  L5_2 = L5_2 / 100
  L6_2 = A0_2.battle
  L6_2 = L6_2.rand
  L8_2 = A0_2
  L7_2 = A0_2.get_affected_camp
  L9_2 = A0_2.opp_camp
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = #L7_2
  if 0 < L8_2 then
    L8_2 = A2_2.reflected_damage
    if L8_2 then
      L9_2 = L6_2
      L8_2 = L6_2.random
      L10_2 = 1
      L11_2 = #L7_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L9_2 = L7_2[L8_2]
      L10_2 = A2_2.reflected_damage
      L10_2 = L10_2[L9_2]
      if not L10_2 then
        L10_2 = A2_2.reflected_damage
        L10_2[L9_2] = L5_2
      else
        L10_2 = A2_2.reflected_damage
        L10_2 = L10_2[L9_2]
        L10_2 = L10_2 + L5_2
        L11_2 = A2_2.reflected_damage
        L11_2[L9_2] = L10_2
      end
    end
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroRush_atk4
  if L5_2 then
    L6_2 = A2_2.damage_type
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.magic
    if L6_2 == L7_2 then
      L6_2 = L12_1
      L7_2 = A1_2
      L8_2 = L3_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRush_atk4
  if L3_2 then
    L4_2 = L3_2.reflected_damage
    if L4_2 then
      L4_2 = pairs
      L5_2 = L3_2.reflected_damage
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L7_2
          L9_2 = L7_2.take_damage
          L11_2 = {}
          L11_2.amount = L8_2
          L12_2 = Constants
          L12_2 = L12_2.damage_type
          L12_2 = L12_2.magic
          L11_2.damage_type = L12_2
          L11_2.field = "hp"
          L11_2.source = A1_2
          L9_2(L10_2, L11_2)
        end
      end
      L4_2 = {}
      L3_2.reflected_damage = L4_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroRush_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_buff
  L18_1 = L0_1
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.start
  L18_1 = L2_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.start = L16_1
  L16_1 = override_method
  L17_1 = L15_1.take_effect_at
  L18_1 = L4_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_at = L16_1
  L16_1 = override_method
  L17_1 = L15_1.finish
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.finish = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L7_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
  L16_1 = override_method
  L17_1 = L15_1.gs_by_buff
  L18_1 = L8_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.gs_by_buff = L16_1
  L16_1 = hero
  L16_1 = L16_1.on_change_monsters_packs
  if L16_1 then
    L16_1 = hero
    L17_1 = override_method
    L18_1 = hero
    L18_1 = L18_1.on_change_monsters_packs
    L19_1 = L6_1
    L17_1 = L17_1(L18_1, L19_1)
    L16_1.on_change_monsters_packs = L17_1
    L16_1 = override_method
    L17_1 = L15_1.can_cast_with_target
    L18_1 = L3_1
    L16_1 = L16_1(L17_1, L18_1)
    L15_1.can_cast_with_target = L16_1
  end
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroRush_atk2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.create_projectile
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_projectile = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRush_atk4
if L17_1 then
  L18_1 = {}
  L17_1.reflected_damage = L18_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.take_damage
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_damage = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.update
  L21_1 = L14_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.update = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRush_atk3
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroRush_atk5
if L18_1 and L19_1 then
  L20_1 = override_method
  L21_1 = L18_1.take_effect_on
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L18_1.take_effect_on = L20_1
end
