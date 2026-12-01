local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1
L0_1 = 5019
L1_1 = 471
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.buffs.retract"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.area"
L4_1 = L4_1(L5_1)
L5_1 = 500
L6_1 = 0.007
L7_1 = 400
L8_1 = {}
L9_1 = {}
L9_1.atk_explosion = "HeroSeaTriton_Atk_Explosion"
L9_1.atk2_heart = "HeroSeaTriton_Sp2_Heart"
L9_1.atk3_bullet = "animation_HeroSeaTriton_Sp3_Bullet"
L9_1.atk3_explosion = "HeroSeaTriton_Sp3_Explosion"
L8_1.HeroSeaTriton = L9_1
L9_1 = {}
L9_1.atk_explosion = "HeroSeaTriton_epic_1_Atk_Explosion"
L9_1.atk2_heart = "HeroSeaTriton_epic_1_Sp2_Heart"
L9_1.atk3_bullet = "animation_HeroSeaTriton_epic_1_Sp3_Bullet"
L9_1.atk3_explosion = "HeroSeaTriton_epic_1_Sp3_Explosion"
L8_1.HeroSeaTriton_epic_1 = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSeaTriton_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSeaTriton_atk3
  if L3_2 then
    L5_2 = L3_2.def
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L7_2 = L8_1[L2_2]
    L7_2 = L7_2.atk_explosion
    L6_2 = L6_2[L7_2]
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L8_1[L2_2]
    L11_2 = L11_2.atk_explosion
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L8_1[L2_2]
    L10_2 = L10_2.atk_explosion
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
  if L4_2 then
    L5_2 = L4_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = L8_1[L2_2]
    L9_2 = L9_2.atk3_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L8_1[L2_2]
    L10_2 = L10_2.atk3_explosion
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L8_1[L2_2]
    L9_2 = L9_2.atk3_explosion
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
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
  L6_2 = L2_1.create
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

function L12_1(A0_2, A1_2)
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

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSeaTriton_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.target
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.set_position_near_target
      L7_2 = A1_2.target
      L8_2 = 65
      L9_2 = 1
      L10_2 = 100
      L11_2 = 1
      L12_2 = L4_2.direction
      L12_2 = -L12_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  else
    L5_2 = nil
    L6_2 = A1_2.target
    if L6_2 then
      L6_2 = A1_2.target
      L5_2 = L6_2.position
    end
    L6_2 = A0_2
    L7_2 = A1_2
    L8_2 = L5_2
    L9_2 = A3_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L8_2 = A1_2
    L7_2 = A1_2.check_level
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.hurt
      L7_2(L8_2)
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[3]
      L8_2 = A1_2.def
      L8_2 = L8_2.script_args
      L8_2 = L8_2[2]
      L9_2 = {}
      L10_2 = 1
      L11_2 = 0
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L10_2 = A2_2.position
      L10_2 = L10_2[1]
      L11_2 = L3_2.position
      L11_2 = L11_2[1]
      if L10_2 == L11_2 then
        L10_2 = Engine
        L10_2 = L10_2.vec_normalize
        L11_2 = {}
        L12_2 = L3_2.direction
        L13_2 = 0
        L11_2[1] = L12_2
        L11_2[2] = L13_2
        L10_2 = L10_2(L11_2)
        L9_2 = L10_2
      else
        L10_2 = Engine
        L10_2 = L10_2.vec_normalize
        L11_2 = Engine
        L11_2 = L11_2.vec_comp_mult
        L12_2 = {}
        L13_2 = 1
        L14_2 = 0
        L12_2[1] = L13_2
        L12_2[2] = L14_2
        L13_2 = Engine
        L13_2 = L13_2.vec_sub
        L14_2 = A2_2.position
        L15_2 = L3_2.position
        L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
        L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
        L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L9_2 = L10_2
      end
      L11_2 = A2_2
      L10_2 = A2_2.knock_up
      L12_2 = L7_2
      L13_2 = Engine
      L13_2 = L13_2.vec_mult
      L14_2 = L9_2
      L15_2 = L8_2
      L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    end
    L7_2 = L3_2.skills
    L7_2 = L7_2.HeroSeaTriton_pasv2
    if L7_2 then
      L8_2 = Buff
      L8_2 = L8_2.check_add_buff
      L9_2 = L3_2.battle
      L9_2 = L9_2.rand
      L10_2 = L7_2.buff_def
      L11_2 = L7_2.level
      L12_2 = A2_2
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
      if L8_2 then
        L10_2 = Buff
        L10_2 = L10_2.create
        L11_2 = L7_2.buff_def
        L12_2 = A2_2
        L13_2 = L3_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = A2_2
        L11_2 = A2_2.add_buff
        L13_2 = L10_2
        L14_2 = L3_2
        L11_2(L12_2, L13_2, L14_2)
      end
    end
  end
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 - A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  if L3_2 <= 0 then
    A1_2.attack_timer = 1
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.take_damage
    L5_2 = {}
    L6_2 = A1_2.power
    L5_2.amount = L6_2
    L6_2 = Constants
    L6_2 = L6_2.damage_type
    L6_2 = L6_2.magic
    L5_2.damage_type = L6_2
    L5_2.field = "hp"
    L6_2 = A1_2.caster
    L5_2.source = L6_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.def
  L5_2 = L5_2.no_retraction
  L5_2 = L5_2 == true
  L7_2 = A2_2
  L6_2 = A2_2.is_invulnerable
  L6_2 = L6_2(L7_2)
  if not L5_2 and not L6_2 then
    L7_2 = L4_2.def
    L7_2 = L7_2.skelet
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = Defs
    L9_2 = L9_2.buffs
    L9_2 = L9_2.by_id
    L10_2 = L1_1
    L9_2 = L9_2[L10_2]
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L12_2 = L8_1[L7_2]
    L12_2 = L12_2.atk2_heart
    L11_2 = L11_2[L12_2]
    L10_2.effect = L11_2
    L11_2 = L8_1[L7_2]
    L11_2 = L11_2.atk2_heart
    L10_2.effect_name = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.check_add_buff
    L10_2 = L4_2.battle
    L10_2 = L10_2.rand
    L11_2 = L8_2
    L12_2 = A1_2.level
    L13_2 = A2_2
    L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
    if L9_2 then
      L11_2 = L3_1.create
      L12_2 = L8_2
      L13_2 = A2_2
      L14_2 = L4_2
      L15_2 = 70
      L16_2 = L4_2
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
      L13_2 = A1_2
      L12_2 = A1_2.power
      L14_2 = L4_2
      L15_2 = A2_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L11_2.power = L12_2
      L11_2.attack_timer = 0
      L12_2 = override_method
      L13_2 = L11_2.update
      L14_2 = L17_1
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.update = L12_2
      L13_2 = A2_2
      L12_2 = A2_2.add_buff
      L14_2 = L11_2
      L15_2 = L4_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = Constants
  L3_2 = L3_2.camp
  L3_2 = L3_2.both
  L2_2.affect_camp = L3_2
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L3_3 = A1_3.def
    L4_3 = {}
    L5_3 = L3_3.tile_speed_xy
    L6_3 = L3_3.tile_speed_z
    L4_3[1] = L5_3
    L4_3[2] = L6_3
    L5_3 = L3_3.aim_target
    if L5_3 then
      L5_3 = L3_3.tile_speed_z
      if L5_3 == 0 then
        L5_3 = L3_3.tile_gravity
        if L5_3 == 0 then
          L5_3 = Constants
          L5_3 = L5_3.reference_unit_hight
          L6_3 = A2_3.def
          L6_3 = L6_3.height
          if not L6_3 then
            L6_3 = 1
          end
          L5_3 = L5_3 * L6_3
          L5_3 = L5_3 * 0.6
          L6_3 = A0_3.height
          L6_3 = L5_3 - L6_3
          L7_3 = Engine
          L7_3 = L7_3.calc_distance_sq
          L8_3 = A0_3.position
          L9_3 = A2_3.position
          L7_3 = L7_3(L8_3, L9_3)
          L7_3 = L7_3 ^ 0.5
          L8_3 = L6_3 * L6_3
          L9_3 = L7_3 * L7_3
          L8_3 = L8_3 + L9_3
          L8_3 = L8_3 ^ 0.5
          L9_3 = L6_3 / L8_3
          L10_3 = L4_3[1]
          L10_3 = L10_3 * L9_3
          A0_3.z_speed = L10_3
      end
    end
    else
      L5_3 = L4_3[2]
      A0_3.z_speed = L5_3
    end
  end
  
  L2_2.calc_z_speed = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.calc_z_speed
  L5_2 = A1_2
  L6_2 = A1_2.target
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = {}
  L4_2 = L2_2.position
  L4_2 = L4_2[1]
  L5_2 = L2_2.position
  L5_2 = L5_2[2]
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L2_2.prev_position = L3_2
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L1_3 = A0_3.skill
    L1_3 = L1_3.def
    L1_3 = L1_3.script_args
    L1_3 = L1_3[3]
    L2_3 = {}
    L3_3 = A0_3.skill
    L3_3 = L3_3.unit
    L3_3 = L3_3.battle
    L4_3 = L3_3
    L3_3 = L3_3.get_heroes_list
    L3_3 = L3_3(L4_3)
    L4_3 = ipairs
    L5_3 = L3_3
    L4_3, L5_3, L6_3 = L4_3(L5_3)
    for L7_3, L8_3 in L4_3, L5_3, L6_3 do
      L9_3 = A0_3.skill
      L9_3 = L9_3.unit
      if L8_3 ~= L9_3 then
        L9_3 = A0_3.source
        if L8_3 ~= L9_3 then
          L9_3 = L8_3.buff_effects
          L9_3 = L9_3.untargetable
          if not L9_3 then
            L9_3 = Engine
            L9_3 = L9_3.calc_distance_linear
            L10_3 = L8_3.position
            L11_3 = A0_3.source
            L11_3 = L11_3.position
            L9_3 = L9_3(L10_3, L11_3)
            if L1_3 >= L9_3 then
              L10_3 = A0_3.skill
              L10_3 = L10_3.affected_units
              L10_3 = L10_3[L8_3]
              if not L10_3 then
                L10_3 = 0
              end
              L11_3 = table
              L11_3 = L11_3.insert
              L12_3 = L2_3
              L13_3 = {}
              L13_3.time = L10_3
              L13_3.distance = L9_3
              L13_3.unit = L8_3
              L11_3(L12_3, L13_3)
            end
          end
        end
      end
    end
    L4_3 = table
    L4_3 = L4_3.sort
    L5_3 = L2_3
    
    function L6_3(A0_4, A1_4)
      local L2_4, L3_4
      L2_4 = A0_4.time
      L3_4 = A1_4.time
      if L2_4 == L3_4 then
        L2_4 = A0_4.distance
        L3_4 = A1_4.distance
        L2_4 = L2_4 < L3_4
        return L2_4
      end
      L2_4 = A0_4.time
      L3_4 = A1_4.time
      L2_4 = L2_4 < L3_4
      return L2_4
    end
    
    L4_3(L5_3, L6_3)
    L4_3 = L2_3[1]
    if L4_3 then
      L5_3 = A0_3.skill
      L5_3 = L5_3.affected_units
      L6_3 = L4_3.unit
      L7_3 = A0_3.skill
      L7_3 = L7_3.affected_units
      L8_3 = L4_3.unit
      L7_3 = L7_3[L8_3]
      if not L7_3 then
        L7_3 = 0
      end
      L7_3 = L7_3 + 1
      L5_3[L6_3] = L7_3
      L5_3 = L4_3.unit
      return L5_3
    end
    L5_3 = nil
    return L5_3
  end
  
  L2_2.find_next_target = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A1_2.unit
  L5_2 = A2_2.self_camp
  L6_2 = L4_2.opp_camp
  if L5_2 == L6_2 then
    L5_2 = A0_2
    L6_2 = A1_2
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  else
    L5_2 = L4_2.def
    L5_2 = L5_2.skelet
    L7_2 = A2_2
    L6_2 = A2_2.take_heal
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L9_2 = "hp"
    L10_2 = L4_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L8_1[L5_2]
    L10_2 = L10_2.atk3_explosion
    L9_2 = L9_2[L10_2]
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.heal_plus
    L8_2.def = L9_2
    L6_2(L7_2, L8_2)
  end
end

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L7_1
  L3_2 = L6_1
  L2_2 = L2_2 / L3_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L5_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 < 50 then
        L10_2 = A1_2.wave_affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = A1_2.wave_affected_units
          L10_2[L8_2] = true
          L11_2 = L8_2
          L10_2 = L8_2.take_damage
          L12_2 = A1_2.damage
          L10_2(L11_2, L12_2)
          L11_2 = L8_2
          L10_2 = L8_2.add_effect
          L12_2 = {}
          L13_2 = Defs
          L13_2 = L13_2.effects
          L13_2 = L13_2.by_name
          L13_2 = L13_2.HeroSeaTriton_Atk_Explosion_Wave
          L12_2.def = L13_2
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
end

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSeaTriton_pasv
  if L4_2 then
    L6_2 = A1_2
    L5_2 = A1_2.check_alive_ally
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.self_camp
      L6_2 = -15
      if L5_2 == 1 then
        L7_2 = -100
        if L7_2 then
          goto lbl_22
        end
      end
      L7_2 = 900
      ::lbl_22::
      L8_2 = {}
      L9_2 = L5_1
      L9_2 = L9_2 * L5_2
      L9_2 = L7_2 + L9_2
      L10_2 = L6_2
      L8_2[1] = L9_2
      L8_2[2] = L10_2
      L9_2 = {}
      L10_2 = A1_2.opp_camp
      L9_2.affected_camp = L10_2
      L9_2.effect = "HeroSeaTriton#animation_HeroSeaTriton_Wave"
      L9_2.interval = 0.1
      L9_2.time = 3
      L9_2.position = L8_2
      L9_2.effect_scale = 0.1
      L9_2.z = 5
      L10_2 = L5_2 == -1
      L9_2.reflection = L10_2
      L10_2 = {}
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.magic
      L10_2.damage_type = L11_2
      L10_2.field = "hp"
      L10_2.source = A1_2
      L12_2 = L4_2
      L11_2 = L4_2.power
      L11_2 = L11_2(L12_2)
      L10_2.amount = L11_2
      L11_2 = {}
      L11_2.direction = L5_2
      L12_2 = {}
      L13_2 = L6_1
      L13_2 = L5_2 * L13_2
      L14_2 = 0
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.velocity = L12_2
      L12_2 = {}
      L13_2 = 800 * L5_2
      L13_2 = L7_2 + L13_2
      L14_2 = L6_2
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.end_position = L12_2
      L11_2.damage = L10_2
      L11_2.start_x = L7_2
      L12_2 = L4_1.create
      L13_2 = A1_2
      L14_2 = L9_2
      L15_2 = L11_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = {}
      L12_2.wave_affected_units = L13_2
      L13_2 = override_method
      L14_2 = L12_2.take_effect_at
      L15_2 = L22_1
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.take_effect_at = L13_2
      L13_2 = A1_2.battle
      L14_2 = L13_2
      L13_2 = L13_2.add_area
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
    end
  end
end

function L24_1(A0_2, A1_2, A2_2)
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
  L6_2 = L8_1[L3_2]
  L6_2 = L6_2.atk3_bullet
  L4_2(L5_2, L6_2)
end

L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.do_die
L28_1 = L23_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.do_die = L26_1
L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.reset
L28_1 = L9_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.reset = L26_1
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroSeaTriton_atk
if L25_1 then
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L29_1 = hero
  L29_1 = L29_1.def
  L29_1 = L29_1.skelet
  L29_1 = L8_1[L29_1]
  L29_1 = L29_1.atk_explosion
  L28_1 = L28_1[L29_1]
  L26_1(L27_1, L28_1)
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroSeaTriton_ult
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_buff
  L29_1 = L0_1
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.start
  L29_1 = L11_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.start = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_at
  L29_1 = L15_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_at = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_on
  L29_1 = L16_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_on = L27_1
  L27_1 = override_method
  L28_1 = L26_1.calc_events_multiplier
  L29_1 = L10_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.calc_events_multiplier = L27_1
  L27_1 = override_method
  L28_1 = L26_1.finish
  L29_1 = L12_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.finish = L27_1
  L27_1 = override_method
  L28_1 = L26_1.power
  L29_1 = L13_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.power = L27_1
  L27_1 = override_method
  L28_1 = L26_1.select_target
  L29_1 = L14_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.select_target = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroSeaTriton_atk2
if L27_1 then
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_buff
  L30_1 = 471
  L28_1(L29_1, L30_1)
  L28_1 = override_method
  L29_1 = L27_1.take_effect_on
  L30_1 = L18_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_on = L28_1
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_effect
  L30_1 = Defs
  L30_1 = L30_1.effects
  L30_1 = L30_1.by_name
  L31_1 = hero
  L31_1 = L31_1.def
  L31_1 = L31_1.skelet
  L31_1 = L8_1[L31_1]
  L31_1 = L31_1.atk2_heart
  L30_1 = L30_1[L31_1]
  L28_1(L29_1, L30_1)
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroSeaTriton_atk3
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L31_1 = L31_1.heal_plus
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.start
  L31_1 = L19_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.start = L29_1
  L29_1 = override_method
  L30_1 = L28_1.create_projectile
  L31_1 = L20_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.create_projectile = L29_1
  L29_1 = override_method
  L30_1 = L28_1.take_effect_on
  L31_1 = L21_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_on = L29_1
  L29_1 = override_method
  L30_1 = L28_1.preload_resources
  L31_1 = L24_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.preload_resources = L29_1
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L32_1 = hero
  L32_1 = L32_1.def
  L32_1 = L32_1.skelet
  L32_1 = L8_1[L32_1]
  L32_1 = L32_1.atk3_explosion
  L31_1 = L31_1[L32_1]
  L29_1(L30_1, L31_1)
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroSeaTriton_pasv
if L29_1 then
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_effect
  L32_1 = Defs
  L32_1 = L32_1.effects
  L32_1 = L32_1.by_name
  L32_1 = L32_1.HeroSeaTriton_Wave
  L30_1(L31_1, L32_1)
  L31_1 = L29_1
  L30_1 = L29_1.register_additional_effect
  L32_1 = Defs
  L32_1 = L32_1.effects
  L32_1 = L32_1.by_name
  L32_1 = L32_1.HeroSeaTriton_Atk_Explosion_Wave
  L30_1(L31_1, L32_1)
end
