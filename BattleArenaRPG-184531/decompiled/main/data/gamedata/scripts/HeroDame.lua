local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_sp1_goal"
L2_1.HeroDame = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDame_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_1_sp1_goal"
L2_1.HeroDame_epic_1 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_2_sp1_goal"
L2_1.HeroDame_epic_2 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_1_sp1_goal"
L2_1.HeroDame_epic_3 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_1_sp1_goal"
L2_1.HeroDame_epic_4 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDame_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_5_sp1_goal"
L2_1.HeroDame_epic_5 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_2_sp1_goal"
L2_1.HeroDame_epic_6 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_1_sp1_goal"
L2_1.HeroDame_heroic_1 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_1_sp1_goal"
L2_1.HeroDame_epic_7 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_heroic_2_sp1_goal"
L2_1.HeroDame_heroic_2 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDame_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_8_sp1_goal"
L2_1.HeroDame_epic_8 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_epic_1_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_5_sp1_goal"
L2_1.HeroDame_heroic_3 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_heroic_4_sp1_goal"
L2_1.HeroDame_heroic_4 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_5_sp1_goal"
L2_1.HeroDame_heroic_5 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_8_sp1_goal"
L2_1.HeroDame_heroic_6 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_9_sp1_goal"
L2_1.HeroDame_epic_9 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_heroic_2_sp1_goal"
L2_1.HeroDame_heroic_7 = L3_1
L3_1 = {}
L3_1.atk_goal = "HeroDarkDwarf_atk_goal"
L3_1.sp1_goal = "HeroDame_epic_10_sp1_goal"
L2_1.HeroDame_epic_10 = L3_1

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroDame_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroDame_ult
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L2_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L2_1[L2_2]
    L8_2 = L8_2.atk_goal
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
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.unit
  L6_2 = A1_2
  L5_2 = A1_2.take_effect_on
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
  else
    L4_2 = {}
    L5_2 = A1_2.def
    L5_2 = L5_2.impact_effect
    L4_2.def = L5_2
    L4_2.external = true
    L4_2.shader_finish = true
    L4_2.reflection = false
    L6_2 = A2_2
    L5_2 = A2_2.add_effect
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L5_2 = L5_2[L6_2]
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = A2_2
    L9_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = A2_2
    L7_2 = A2_2.add_buff
    L9_2 = L6_2
    L10_2 = L3_2
    L7_2(L8_2, L9_2, L10_2)
    L7_2 = L3_2.skills
    L7_2 = L7_2.HeroDame_pasv2
    if L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.take_heal
      L10_2 = L7_2.def
      L10_2 = L10_2.script_args
      L10_2 = L10_2[1]
      L11_2 = "mp"
      L12_2 = L3_2
      L8_2(L9_2, L10_2, L11_2, L12_2)
    end
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L6_2 = A2_2
      L5_2 = A2_2.hurt
      L5_2(L6_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = {}
  A1_2.affected_units = L4_2
  L4_2 = {}
  A1_2.target_list = L4_2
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

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  A1_2.attack_counter = 0
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2.attack_counter
  if L3_2 == 0 then
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    return L3_2(L4_2, L5_2)
  end
  L3_2 = A1_2.attack_counter
  L3_2 = L3_2 % 2
  if L3_2 == 0 then
    L3_2 = A1_2.target
    return L3_2
  end
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.unit
    if L8_2 ~= L9_2 then
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_linear
        L10_2 = L8_2.position
        L11_2 = A1_2.unit
        L11_2 = L11_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A1_2.affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = 0
        end
        L11_2 = table
        L11_2 = L11_2.insert
        L12_2 = A1_2.target_list
        L13_2 = {}
        L13_2.time = L10_2
        L13_2.distance = L9_2
        L13_2.unit = L8_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A1_2.target_list
  
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    if L2_3 == L3_3 then
      L2_3 = A0_3.distance
      L3_3 = A1_3.distance
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.time
    L3_3 = A1_3.time
    L2_3 = L2_3 < L3_3
    return L2_3
  end
  
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.target_list
  L4_2 = L4_2[1]
  if L4_2 then
    L5_2 = A1_2.affected_units
    L6_2 = L4_2.unit
    L7_2 = A1_2.affected_units
    L8_2 = L4_2.unit
    L7_2 = L7_2[L8_2]
    if not L7_2 then
      L7_2 = 0
    end
    L7_2 = L7_2 + 1
    L5_2[L6_2] = L7_2
    L5_2 = L4_2.unit
    A1_2.target = L5_2
    L5_2 = A1_2.target
    return L5_2
  end
  L5_2 = A1_2.target
  return L5_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.target
  if L5_2 then
    L5_2 = A1_2.attack_counter
    L5_2 = L5_2 % 2
    if L5_2 == 1 then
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
    else
      L5_2 = A0_2
      L6_2 = A1_2
      L7_2 = A1_2.target
      L7_2 = L7_2.position
      L8_2 = A3_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = A1_2.affected_units
      L6_2 = A1_2.target
      L7_2 = A1_2.affected_units
      L8_2 = A1_2.target
      L7_2 = L7_2[L8_2]
      if not L7_2 then
        L7_2 = 0
      end
      L7_2 = L7_2 + 1
      L5_2[L6_2] = L7_2
      A1_2.target = nil
      L5_2 = {}
      A1_2.target_list = L5_2
    end
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroDame_pasv
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.take_effect_on
          L11_2 = L7_2
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.need_pasv_cast = nil
  end
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    if A3_2 then
      L4_2 = A2_2
      L5_2 = A2_2.is_a
      if L5_2 then
        L5_2 = A2_2.is_a
        L6_2 = Buff
        L5_2 = L5_2[L6_2]
        if L5_2 then
          goto lbl_25
        end
      end
      L5_2 = Buff
      L6_2 = A2_2
      L7_2 = A1_2
      L8_2 = A3_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L4_2 = L5_2
      ::lbl_25::
      L5_2 = L4_2.caster
      if L5_2 then
        L6_2 = L4_2
        L5_2 = L4_2.has_negative_controll_effect
        L5_2 = L5_2(L6_2)
        if L5_2 then
          L5_2 = A1_2.need_pasv_cast
          if not L5_2 then
            L5_2 = {}
            A1_2.need_pasv_cast = L5_2
          end
          L5_2 = table
          L5_2 = L5_2.insert
          L6_2 = A1_2.need_pasv_cast
          L7_2 = L4_2.caster
          L5_2(L6_2, L7_2)
        end
      end
    end
    L4_2 = true
    return L4_2
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroDame_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L15_1 = hero
L16_1 = override_method
L17_1 = hero
L17_1 = L17_1.reset
L18_1 = L3_1
L16_1 = L16_1(L17_1, L18_1)
L15_1.reset = L16_1
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroDame_atk
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L2_1[L19_1]
  L19_1 = L19_1.atk_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroDame_ult
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_buff
  L19_1 = L16_1.def
  L19_1 = L19_1.script_args
  L19_1 = L19_1[1]
  L17_1(L18_1, L19_1)
  L16_1.need_effect_reflection = true
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_on = L17_1
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L2_1[L20_1]
  L20_1 = L20_1.sp1_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroDame_atk2
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroDame_atk3
if L18_1 then
  L19_1 = {}
  L18_1.target_list = L19_1
  L19_1 = {}
  L18_1.affected_units = L19_1
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = L0_1
  L19_1(L20_1, L21_1)
  L19_1 = override_method
  L20_1 = L18_1.start
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.start = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_at
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_at = L19_1
  L19_1 = override_method
  L20_1 = L18_1.select_target
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.select_target = L19_1
  L19_1 = override_method
  L20_1 = L18_1.calc_events_multiplier
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.calc_events_multiplier = L19_1
  L19_1 = override_method
  L20_1 = L18_1.finish
  L21_1 = L9_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.finish = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroDame_pasv
if L19_1 then
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.add_buff
  L23_1 = L13_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.add_buff = L21_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_delay_damage
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_delay_damage = L21_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroDame_pasv2
if L20_1 then
  L21_1 = override_method
  L22_1 = L16_1.power
  L23_1 = L14_1
  L21_1 = L21_1(L22_1, L23_1)
  L16_1.power = L21_1
end
