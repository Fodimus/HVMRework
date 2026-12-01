local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1
L0_1 = 829
L1_1 = require
L2_1 = "model.battle.buffs.retract"
L1_1 = L1_1(L2_1)
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.attack_counter
  if L2_2 == 1 then
    L2_2 = A1_2.def
    A1_2.originfo = L2_2
    L3_2 = common
    L3_2 = L3_2.wraptable
    L4_2 = L2_2
    L5_2 = {}
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[3]
    L5_2.aoe_radius = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    A1_2.def = L3_2
    L4_2 = A1_2
    L3_2 = A1_2.set_aoe_shape_function
    L3_2(L4_2)
    L3_2 = A0_2
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.originfo
    A1_2.def = L3_2
    L4_2 = A1_2
    L3_2 = A1_2.set_aoe_shape_function
    L3_2(L4_2)
  else
    L2_2 = A1_2.attack_counter
    if L2_2 == 2 then
      L2_2 = A0_2
      L3_2 = A1_2
      L2_2(L3_2)
    end
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.unit
    L5_2 = L5_2.opp_camp
    if L4_2 == L5_2 then
      L5_2 = A2_2
      L4_2 = A2_2.is_alive
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = A2_2.def
        L4_2 = L4_2.no_retraction
        if not L4_2 then
          L5_2 = A2_2
          L4_2 = A2_2.is_invulnerable
          L4_2 = L4_2(L5_2)
          if not L4_2 then
            L4_2 = A1_2.unit
            L5_2 = Defs
            L5_2 = L5_2.buffs
            L5_2 = L5_2.by_id
            L6_2 = L0_1
            L5_2 = L5_2[L6_2]
            L6_2 = Buff
            L6_2 = L6_2.check_add_buff
            L7_2 = L4_2.battle
            L7_2 = L7_2.rand
            L8_2 = L5_2
            L9_2 = A1_2.level
            L10_2 = A2_2
            L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
            if L6_2 then
              L8_2 = L1_1.create
              L9_2 = L5_2
              L10_2 = A2_2
              L11_2 = L4_2
              L12_2 = 100
              L13_2 = L4_2
              L14_2 = 3
              L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
              L10_2 = A2_2
              L9_2 = A2_2.add_buff
              L11_2 = L8_2
              L12_2 = L4_2
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  else
    L4_2 = A1_2.attack_counter
    if L4_2 == 2 then
      L4_2 = A1_2.unit
      L5_2 = A2_2.self_camp
      L6_2 = L4_2.opp_camp
      if L5_2 == L6_2 then
        L5_2 = A0_2
        L6_2 = A1_2
        L7_2 = A2_2
        L5_2(L6_2, L7_2)
      else
        L5_2 = A1_2.unit
        L5_2 = L5_2.skills
        L5_2 = L5_2.HeroDoctor_pasv2
        L7_2 = A1_2
        L6_2 = A1_2.power
        L6_2 = L6_2(L7_2)
        if L5_2 then
          L8_2 = L5_2
          L7_2 = L5_2.power
          L7_2 = L7_2(L8_2)
          L6_2 = L6_2 + L7_2
        end
        L8_2 = A2_2
        L7_2 = A2_2.take_heal
        L9_2 = L6_2
        L10_2 = "hp"
        L11_2 = L4_2
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
        if L7_2 then
          if 0 < L7_2 then
            L9_2 = A2_2
            L8_2 = A2_2.add_effect
            L10_2 = {}
            L11_2 = Defs
            L11_2 = L11_2.effects
            L11_2 = L11_2.by_name
            L11_2 = L11_2.heal_plus
            L10_2.def = L11_2
            L8_2(L9_2, L10_2)
            L8_2 = A1_2.unit
            L8_2 = L8_2.skills
            L8_2 = L8_2.HeroDoctor_pasv
            if L8_2 then
              L9_2 = L4_2.need_pasv_cast
              if not L9_2 then
                L9_2 = {}
                L4_2.need_pasv_cast = L9_2
              end
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L4_2.need_pasv_cast
              L11_2 = A2_2.attribs
              L11_2 = L11_2.HP
              L11_2 = L7_2 / L11_2
              L9_2(L10_2, L11_2)
            end
          end
          if L5_2 then
            L8_2 = L5_2.def
            L8_2 = L8_2.script_args
            L8_2 = L8_2[3]
            L8_2 = L7_2 * L8_2
            if 1 <= L8_2 then
              L9_2 = common
              L9_2 = L9_2.wraptable
              L10_2 = Defs
              L10_2 = L10_2.buffs
              L10_2 = L10_2.by_id
              L11_2 = L5_2.def
              L11_2 = L11_2.script_args
              L11_2 = L11_2[2]
              L10_2 = L10_2[L11_2]
              L11_2 = {}
              L11_2.shield_value = L8_2
              L9_2 = L9_2(L10_2, L11_2)
              L10_2 = Buff
              L10_2 = L10_2.create
              L11_2 = L9_2
              L12_2 = A2_2
              L13_2 = L4_2
              L10_2 = L10_2(L11_2, L12_2, L13_2)
              L12_2 = A2_2
              L11_2 = A2_2.add_buff
              L13_2 = L10_2
              L14_2 = L4_2
              L11_2(L12_2, L13_2, L14_2)
            end
          end
        end
      end
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2.position
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2 = L7_2(L8_2)
  L7_2 = -L7_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    return
  end
  L6_2 = table
  L6_2 = L6_2.sort
  L7_2 = L5_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L8_2 = L6_2
  L7_2 = L6_2.random
  L9_2 = 1
  L10_2 = #L5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L12_2 = L5_2[L11_2]
    L14_2 = L12_2
    L13_2 = L12_2.take_heal
    L15_2 = A1_2.def
    L15_2 = L15_2.script_args
    L15_2 = L15_2[1]
    L16_2 = "hp"
    L17_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    if L13_2 and 0 < L13_2 then
      L15_2 = L12_2
      L14_2 = L12_2.add_effect
      L16_2 = {}
      L17_2 = Defs
      L17_2 = L17_2.effects
      L17_2 = L17_2.by_name
      L17_2 = L17_2.heal_plus
      L16_2.def = L17_2
      L14_2(L15_2, L16_2)
      L14_2 = A1_2.unit
      L14_2 = L14_2.skills
      L14_2 = L14_2.HeroDoctor_pasv
      if L14_2 then
        L15_2 = L4_2.need_pasv_cast
        if not L15_2 then
          L15_2 = {}
          L4_2.need_pasv_cast = L15_2
        end
        L15_2 = table
        L15_2 = L15_2.insert
        L16_2 = L4_2.need_pasv_cast
        L17_2 = L12_2.attribs
        L17_2 = L17_2.HP
        L17_2 = L13_2 / L17_2
        L15_2(L16_2, L17_2)
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  A1_2.attack_counter = 0
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = L3_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  L6_2 = A1_2.attack_counter
  if L6_2 == 1 then
    if L5_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L5_2
      L10_2 = -65
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L6_2 == 2 then
    if L5_2 then
      L8_2 = L5_2
      L7_2 = L5_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L8_2 = L5_2
        L7_2 = L5_2.take_heal
        L10_2 = A1_2
        L9_2 = A1_2.power
        L9_2 = L9_2(L10_2)
        L10_2 = "hp"
        L11_2 = L4_2
        L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
        if L7_2 and 0 < L7_2 then
          L9_2 = L5_2
          L8_2 = L5_2.add_effect
          L10_2 = {}
          L11_2 = Defs
          L11_2 = L11_2.effects
          L11_2 = L11_2.by_name
          L11_2 = L11_2.heal_plus
          L10_2.def = L11_2
          L8_2(L9_2, L10_2)
          L8_2 = A1_2.unit
          L8_2 = L8_2.skills
          L8_2 = L8_2.HeroDoctor_pasv
          if L8_2 then
            L9_2 = L4_2.need_pasv_cast
            if not L9_2 then
              L9_2 = {}
              L4_2.need_pasv_cast = L9_2
            end
            L9_2 = table
            L9_2 = L9_2.insert
            L10_2 = L4_2.need_pasv_cast
            L11_2 = L5_2.attribs
            L11_2 = L11_2.HP
            L11_2 = L7_2 / L11_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    end
    L7_2 = L4_2.battle
    L8_2 = L7_2
    L7_2 = L7_2.foreach_alive_unit
    L10_2 = A1_2
    L9_2 = A1_2.affected_camp
    L9_2, L10_2, L11_2, L12_2, L13_2 = L9_2(L10_2)
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    for L10_2 in L7_2, L8_2, L9_2 do
      L11_2 = Engine
      L11_2 = L11_2.calc_distance_sq
      L12_2 = L10_2.position
      L13_2 = L5_2.position
      L11_2 = L11_2(L12_2, L13_2)
      L11_2 = L11_2 ^ 0.5
      L12_2 = A1_2.def
      L12_2 = L12_2.script_args
      L12_2 = L12_2[1]
      if L11_2 < L12_2 then
        L13_2 = L10_2
        L12_2 = L10_2.remove_negative_buffs
        L12_2(L13_2)
      end
    end
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.attack_counter
  if 1 <= L3_2 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = {}
  L4_2 = A1_2.unit
  L4_2 = L4_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2 = L6_2(L7_2)
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A1_2.unit
    if L7_2 == L8_2 then
    else
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L3_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  L4_2 = L3_2[1]
  if not L4_2 then
    A1_2.target = nil
    return
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = L3_2
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.hp
    L3_3 = A0_3.attribs
    L3_3 = L3_3.HP
    L2_3 = L2_3 / L3_3
    L3_3 = A1_3.hp
    L4_3 = A1_3.attribs
    L4_3 = L4_3.HP
    L3_3 = L3_3 / L4_3
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = L3_2[1]
  A1_2.target = L4_2
  L4_2 = A1_2.target
  return L4_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroDoctor_pasv
    if L3_2 then
      L4_2 = ipairs
      L5_2 = A1_2.need_pasv_cast
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L3_2.dmg_mod = L8_2
        L10_2 = A1_2
        L9_2 = A1_2.get_affected_camp
        L12_2 = L3_2
        L11_2 = L3_2.affected_camp
        L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L11_2(L12_2)
        L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
        L10_2 = A1_2.battle
        L10_2 = L10_2.rand
        L12_2 = L10_2
        L11_2 = L10_2.random
        L13_2 = 1
        L14_2 = #L9_2
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = 1
        L13_2 = L11_2
        L14_2 = 1
        for L15_2 = L12_2, L13_2, L14_2 do
          L17_2 = L10_2
          L16_2 = L10_2.random
          L18_2 = 1
          L19_2 = #L9_2
          L16_2 = L16_2(L17_2, L18_2, L19_2)
          L17_2 = L9_2[L16_2]
          if L17_2 then
            L19_2 = L17_2
            L18_2 = L17_2.is_alive
            L18_2 = L18_2(L19_2)
            if L18_2 then
              L19_2 = L3_2
              L18_2 = L3_2.take_effect_on
              L20_2 = L17_2
              L18_2(L19_2, L20_2)
            end
          end
          L18_2 = table
          L18_2 = L18_2.remove
          L19_2 = L9_2
          L20_2 = L16_2
          L18_2(L19_2, L20_2)
        end
      end
    end
    A1_2.need_pasv_cast = nil
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2.dmg_mod
  L5_2 = L4_2 * L5_2
  return L5_2
end

L14_1 = {}
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_sp2_goal"
L14_1.HeroDoctor = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_epic_1_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_epic_1_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_epic_1_sp2_goal"
L14_1.HeroDoctor_epic_1 = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_epic_2_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_epic_2_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_epic_2_sp2_goal"
L14_1.HeroDoctor_epic_2 = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_heroic_1_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_heroic_1_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_sp2_goal"
L14_1.HeroDoctor_heroic_1 = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_epic_3_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_epic_3_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_epic_2_sp2_goal"
L14_1.HeroDoctor_epic_3 = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_epic_1_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_epic_1_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_epic_4_sp2_goal"
L14_1.HeroDoctor_epic_4 = L15_1
L15_1 = {}
L15_1.atk_goal = "HeroDoctor_heroic_2_atk_goal"
L15_1.atk_bullet = "animation_HeroDoctor_heroic_2_atk_bullet"
L15_1.sp2_goal = "HeroDoctor_heroic_2_sp2_goal"
L14_1.HeroDoctor_heroic_2 = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroDoctor_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDoctor_pasv2
  if L2_2 and L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L2_2.buff_def
    L6_2 = {}
    L7_2 = L2_2.buff_def
    L7_2 = L7_2.HEALTH_SUPPLY
    L8_2 = L3_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2 = L7_2 + L8_2
    L6_2.HEALTH_SUPPLY = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.buff_def = L4_2
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.skelet
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroDoctor_atk
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroDoctor_atk2
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = L14_1[L4_2]
    L10_2 = L10_2.atk_bullet
    L9_2.tile_art = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L14_1[L4_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L14_1[L4_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L14_1[L4_2]
    L11_2 = L11_2.sp2_goal
    L10_2 = L10_2[L11_2]
    L9_2.point_effect = L10_2
    L10_2 = L14_1[L4_2]
    L10_2 = L10_2.sp2_goal
    L9_2.point_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
end

function L16_1(A0_2, A1_2, A2_2)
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
  L6_2 = L14_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

L17_1 = hero
L18_1 = override_method
L19_1 = hero
L19_1 = L19_1.reset
L20_1 = L15_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.reset = L18_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroDoctor_atk
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L14_1[L21_1]
  L21_1 = L21_1.atk_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L16_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroDoctor_ult
if L18_1 then
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.do_attack
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_attack = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L5_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDoctor_atk2
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L14_1[L23_1]
  L23_1 = L23_1.sp2_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDoctor_atk3
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L2_1
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.calc_events_multiplier
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.calc_events_multiplier = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroDoctor_pasv
if L21_1 then
  L22_1 = hero
  L23_1 = override_method
  L24_1 = hero
  L24_1 = L24_1.do_delay_damage
  L25_1 = L12_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.do_delay_damage = L23_1
  L22_1 = override_method
  L23_1 = L21_1.power
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.power = L22_1
end
