local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_sp3_goal"
L2_1.HeroDarkCrusader = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_1_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_1_sp3_goal"
L2_1.HeroDarkCrusader_epic_1 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_2_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_2_sp3_goal"
L2_1.HeroDarkCrusader_epic_2 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_3_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_3_sp3_goal"
L2_1.HeroDarkCrusader_epic_3 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_4_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_4_sp3_goal"
L2_1.HeroDarkCrusader_epic_4 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_4_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_4_sp3_goal"
L2_1.HeroDarkCrusader_epic_5 = L3_1
L3_1 = {}
L3_1.sp1_goal = "HeroDarkCrusader_epic_1_sp1_goal"
L3_1.sp3_goal = "HeroDarkCrusader_epic_3_sp3_goal"
L2_1.HeroDarkCrusader_epic_6 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDarkCrusader_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDarkCrusader_pasv2
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A1_2.target = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  A1_2.attack_counter = 0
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
  L7_2 = common
  L7_2 = L7_2.copy
  L8_2 = L4_2.position
  L7_2 = L7_2(L8_2)
  L4_2.orig_position = L7_2
  L7_2 = L4_2.direction
  A1_2.init_dir = L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A2_2.hp
      L7_2 = A2_2.attribs
      L7_2 = L7_2.HP
      L6_2 = L6_2 / L7_2
      L7_2 = A1_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      if L6_2 <= L7_2 then
        L8_2 = A2_2
        L7_2 = A2_2.take_damage
        L9_2 = {}
        L10_2 = A1_2.def
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        L9_2.amount = L10_2
        L10_2 = Constants
        L10_2 = L10_2.damage_type
        L10_2 = L10_2.holy
        L9_2.damage_type = L10_2
        L9_2.field = "hp"
        L10_2 = A1_2.unit
        L9_2.source = L10_2
        L7_2 = L7_2(L8_2, L9_2)
        if not L7_2 then
          L7_2 = 0
        end
        L5_2 = L5_2 + L7_2
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  elseif L6_2 == 3 then
    L7_2 = A1_2.init_dir
    if not L7_2 then
      L7_2 = L4_2.direction
    end
    L4_2.direction = L7_2
    L7_2 = L4_2.orig_position
    L4_2.position = L7_2
    A1_2.init_dir = nil
  else
    L7_2 = nil
    if L5_2 then
      L7_2 = L5_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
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

function L8_1(A0_2, A1_2, A2_2)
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = L4_2.battle
  L7_2 = L7_2.rand
  L9_2 = L7_2
  L8_2 = L7_2.random
  L10_2 = 1
  L11_2 = #L5_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = 1
  L10_2 = L8_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L14_2 = L7_2
    L13_2 = L7_2.random
    L15_2 = 1
    L16_2 = #L5_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
    if L15_2 then
      L17_2 = A1_2.unit
      L17_2 = L17_2.battle
      L17_2 = L17_2.delegate
      if L17_2 then
        L17_2 = A1_2.unit
        L17_2 = L17_2.def
        L17_2 = L17_2.skelet
        L18_2 = A1_2.unit
        L18_2 = L18_2.battle
        L18_2 = L18_2.delegate
        L19_2 = L18_2
        L18_2 = L18_2.add_effect
        L20_2 = {}
        L21_2 = Defs
        L21_2 = L21_2.effects
        L21_2 = L21_2.by_name
        L22_2 = L2_1[L17_2]
        L22_2 = L22_2.sp3_goal
        L21_2 = L21_2[L22_2]
        L20_2.def = L21_2
        L21_2 = L14_2.position
        L20_2.origin = L21_2
        L21_2 = A1_2.unit
        L21_2 = L21_2.direction
        L20_2.dir = L21_2
        L18_2(L19_2, L20_2)
      end
    end
    L17_2 = table
    L17_2 = L17_2.remove
    L18_2 = L5_2
    L19_2 = L13_2
    L17_2(L18_2, L19_2)
  end
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.aura_skill_list
  L2_2 = L2_2[1]
  if L2_2 then
    L3_2 = L2_2.current_stacks
    L3_2 = L3_2 + 1
    L2_2.current_stacks = L3_2
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.aura_skill_list
  L2_2 = L2_2[1]
  if L2_2 then
    L3_2 = L2_2.current_stacks
    L3_2 = L3_2 - 1
    L2_2.current_stacks = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = A1_2.need_pasv_cast
    if 0 < L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.is_alive
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = A1_2.aura_skill_list
          L3_2 = L3_2[1]
          if L3_2 then
            L4_2 = L3_2.current_stacks
            L5_2 = L3_2.def
            L5_2 = L5_2.script_args
            L5_2 = L5_2[3]
            if L4_2 < L5_2 then
              L4_2 = Defs
              L4_2 = L4_2.buffs
              L4_2 = L4_2.by_id
              L5_2 = L3_2.def
              L5_2 = L5_2.script_args
              L5_2 = L5_2[1]
              L4_2 = L4_2[L5_2]
              L5_2 = common
              L5_2 = L5_2.wraptable
              L6_2 = L4_2
              L7_2 = {}
              L8_2 = L3_2.def
              L8_2 = L8_2.script_args
              L8_2 = L8_2[2]
              L7_2.PHYSICAL_DAMAGE = L8_2
              L5_2 = L5_2(L6_2, L7_2)
              L4_2 = L5_2
              L5_2 = Buff
              L5_2 = L5_2.create
              L6_2 = L4_2
              L7_2 = A1_2
              L8_2 = A1_2
              L5_2 = L5_2(L6_2, L7_2, L8_2)
              L6_2 = override_method
              L7_2 = L5_2.on_removed
              L8_2 = L11_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.on_removed = L6_2
              L6_2 = override_method
              L7_2 = L5_2.on_added
              L8_2 = L10_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.on_added = L6_2
              L6_2 = override_method
              L7_2 = L5_2.is_conflict_invincible
              L8_2 = L12_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.is_conflict_invincible = L6_2
              L7_2 = A1_2
              L6_2 = A1_2.add_buff
              L8_2 = L5_2
              L9_2 = A1_2
              L6_2(L7_2, L8_2, L9_2)
            end
          end
          L4_2 = A1_2.need_pasv_cast
          L4_2 = L4_2 - 1
          A1_2.need_pasv_cast = L4_2
        end
      end
    end
  end
  L3_2 = A1_2.need_pasv2_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv2_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroDarkCrusader_pasv2
      if L8_2 then
        L10_2 = L8_2
        L9_2 = L8_2.take_effect_at
        L11_2 = L7_2.position
        L9_2(L10_2, L11_2)
      end
    end
    A1_2.need_pasv2_cast = nil
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 ~= L5_2 then
      L4_2 = A1_2.need_pasv_cast
      L4_2 = L4_2 + 1
      A1_2.need_pasv_cast = L4_2
    end
  end
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroDarkCrusader_ult
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.create_buff
        L9_2 = A2_2
        L7_2 = L7_2(L8_2, L9_2)
        L9_2 = A2_2
        L8_2 = A2_2.add_buff
        L10_2 = L7_2
        L11_2 = A1_2.unit
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = A1_2.caster
    L2_2 = L2_2.skills
    L2_2 = L2_2.HeroDarkCrusader_pasv2
    if L2_2 then
      L3_2 = A1_2.caster
      L3_2 = L3_2.need_pasv2_cast
      if not L3_2 then
        L3_2 = A1_2.caster
        L4_2 = {}
        L3_2.need_pasv2_cast = L4_2
      end
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A1_2.caster
      L4_2 = L4_2.need_pasv2_cast
      L5_2 = A1_2.unit
      L3_2(L4_2, L5_2)
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroDarkCrusader_pasv2
  L4_2 = A1_2.buff_def
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = A1_2.buff_def
  L8_2 = L8_2.HEALTH_SUPPLY
  L9_2 = L3_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L8_2 = L8_2 + L9_2
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L5_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.buff_def = L4_2
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L16_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  return L5_2
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDarkCrusader_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L3_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDarkCrusader_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_effect
  L22_1 = Defs
  L22_1 = L22_1.effects
  L22_1 = L22_1.by_name
  L23_1 = hero
  L23_1 = L23_1.def
  L23_1 = L23_1.skelet
  L23_1 = L2_1[L23_1]
  L23_1 = L23_1.sp1_goal
  L22_1 = L22_1[L23_1]
  L20_1(L21_1, L22_1)
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDarkCrusader_atk2
if L20_1 then
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_buff
  L23_1 = L0_1
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.start
  L23_1 = L4_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.start = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.finish
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.finish = L21_1
  L21_1 = override_method
  L22_1 = L20_1.select_target
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.select_target = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroDarkCrusader_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L2_1[L25_1]
  L25_1 = L25_1.sp3_goal
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L9_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
end
L22_1 = hero
L22_1 = L22_1.aura_skill_list
L22_1 = L22_1[1]
if L22_1 then
  L22_1.current_stacks = 0
  L23_1 = hero
  L23_1.need_pasv_cast = 0
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_delay_damage
  L26_1 = L13_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_delay_damage = L24_1
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.handle_unit_die_event
  L26_1 = L14_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.handle_unit_die_event = L24_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroDarkCrusader_pasv2
if L19_1 and L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L15_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
  L24_1 = override_method
  L25_1 = L19_1.create_buff
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.create_buff = L24_1
  L24_1 = override_method
  L25_1 = L19_1.power
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.power = L24_1
  if not L22_1 then
    L24_1 = hero
    L25_1 = override_method
    L26_1 = hero
    L26_1 = L26_1.do_delay_damage
    L27_1 = L13_1
    L25_1 = L25_1(L26_1, L27_1)
    L24_1.do_delay_damage = L25_1
  end
end
