local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_sp3_bullet"
L0_1.HeroPlagueDoctor = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_epic_2_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_epic_2_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_epic_2_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_epic_2_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_heroic_1_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_heroic_1_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_heroic_1_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_heroic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_heroic_1_sp3_bullet"
L0_1.HeroPlagueDoctor_heroic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_heroic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_epic_2_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_epic_2_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_epic_4_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_heroic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_heroic_1_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_heroic_1_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_heroic_1_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_heroic_1_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_5 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_epic_2_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_heroic_2_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_sp3_bullet"
L0_1.HeroPlagueDoctor_heroic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroPlagueDoctor_heroic_2_sp1_goal"
L1_1.atk_goal = "HeroPlagueDoctor_atk_goal"
L1_1.sp2_goal = "HeroPlagueDoctor_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroPlagueDoctor_epic_6_sp3_goal"
L1_1.sp3_bullet = "animation_HeroPlagueDoctor_epic_6_sp3_bullet"
L0_1.HeroPlagueDoctor_epic_6 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPlagueDoctor_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroPlagueDoctor_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroPlagueDoctor_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroPlagueDoctor_atk3
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp1_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L3_2.def = L7_2
  end
  if L4_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L4_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp2_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_bullet
    L9_2.tile_art = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp3_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_atk2_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_atk2_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.remove_positive_buffs
      L8_2(L9_2)
    end
    A1_2.need_atk2_cast = nil
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.need_atk2_cast
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.need_atk2_cast = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_atk2_cast
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.need_atk2_cast
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.need_atk2_cast = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_atk2_cast
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L3_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.unit
  L4_2 = nil
  L5_2 = L3_2.position
  L6_2 = L3_2.buff_effects
  L6_2 = L6_2.enchanted
  L7_2 = {}
  L8_2 = {}
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.foreach_alive_unit
  L12_2 = A1_2
  L11_2 = A1_2.affected_camp
  L11_2, L12_2, L13_2, L14_2, L15_2, L16_2 = L11_2(L12_2)
  L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  for L12_2 in L9_2, L10_2, L11_2 do
    L13_2 = L12_2.buff_effects
    L13_2 = L13_2.untargetable
    if L13_2 or L6_2 and L12_2 == L3_2 then
    else
      L13_2 = Engine
      L13_2 = L13_2.calc_distance_linear
      L14_2 = L12_2.position
      L15_2 = L5_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = A1_2.min_range
      if L13_2 >= L14_2 then
        L14_2 = A1_2.max_range
        if L13_2 <= L14_2 then
          L14_2 = L12_2.def
          L14_2 = L14_2.role
          L15_2 = Constants
          L15_2 = L15_2.unit_role
          L15_2 = L15_2.doctor
          if L14_2 ~= L15_2 then
            L14_2 = L12_2.def
            L14_2 = L14_2.role
            L15_2 = Constants
            L15_2 = L15_2.unit_role
            L15_2 = L15_2.killer
            if L14_2 ~= L15_2 then
              goto lbl_54
            end
          end
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L8_2
          L16_2 = L12_2
          L14_2(L15_2, L16_2)
          goto lbl_59
          ::lbl_54::
          L14_2 = table
          L14_2 = L14_2.insert
          L15_2 = L7_2
          L16_2 = L12_2
          L14_2(L15_2, L16_2)
        end
      end
    end
    ::lbl_59::
  end
  L9_2 = A1_2.unit
  L9_2 = L9_2.battle
  L9_2 = L9_2.rand
  L10_2 = L8_2[1]
  if L10_2 then
    L11_2 = L9_2
    L10_2 = L9_2.random
    L12_2 = 1
    L13_2 = #L8_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L4_2 = L8_2[L10_2]
  else
    L10_2 = L7_2[1]
    if L10_2 then
      L11_2 = L9_2
      L10_2 = L9_2.random
      L12_2 = 1
      L13_2 = #L7_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L4_2 = L7_2[L10_2]
    end
  end
  A1_2.target = L4_2
  L10_2 = A1_2.target
  return L10_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A1_2.target
  L6_2 = L6_2.position
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A1_2
  L4_2 = A1_2.select_target
  L6_2 = nil
  L4_2(L5_2, L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.pasv_triggered = nil
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_triggered
  if not L3_2 then
    L3_2 = A1_2.negative_aura_skill_list
    L3_2 = L3_2[1]
    if L3_2 then
      L4_2 = common
      L4_2 = L4_2.wraptable
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L6_2 = L3_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      L5_2 = L5_2[L6_2]
      L6_2 = {}
      L7_2 = L3_2.def
      L7_2 = L7_2.script_args
      L7_2 = L7_2[2]
      L6_2.VAMPIREV = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = A1_2.battle
      L6_2 = L5_2
      L5_2 = L5_2.foreach_alive_unit
      L7_2 = A1_2.self_camp
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      for L8_2 in L5_2, L6_2, L7_2 do
        L9_2 = common
        L9_2 = L9_2.is_element_in_table
        L10_2 = L8_2.def
        L10_2 = L10_2.tags
        L11_2 = "light"
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = L4_2
          L11_2 = L8_2
          L12_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L11_2 = L8_2
          L10_2 = L8_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
        end
      end
    end
    A1_2.pasv_triggered = true
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroPlagueDoctor_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.plus_mul
    L8_2 = A1_2.unit
    L8_2 = L8_2.attribs
    L9_2 = L6_2.def
    L9_2 = L9_2.plus_attr
    L8_2 = L8_2[L9_2]
    if not L8_2 then
      L8_2 = 0
    end
    L9_2 = L7_2 * L8_2
    L10_2 = L6_2.def
    L10_2 = L10_2.base_value
    L9_2 = L9_2 + L10_2
    L4_2 = L4_2 + L9_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L6_2 = L5_2.skills
      L6_2 = L6_2.HeroPlagueDoctor_pasv2
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.create_buff
        L9_2 = A2_2
        L7_2 = L7_2(L8_2, L9_2)
        L9_2 = A2_2
        L8_2 = A2_2.add_buff
        L10_2 = L7_2
        L11_2 = L5_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroPlagueDoctor_pasv2
  L4_2 = A1_2.buff_def
  L5_2 = L3_2.def
  L5_2 = L5_2.plus_mul
  L5_2 = -L5_2
  L6_2 = A1_2.unit
  L6_2 = L6_2.attribs
  L7_2 = L3_2.def
  L7_2 = L7_2.plus_attr
  L6_2 = L6_2[L7_2]
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L3_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L8_2 = L6_2 * L5_2
  L7_2 = L7_2 + L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L4_2
  L10_2 = {}
  L11_2 = A1_2.buff_def
  L11_2 = L11_2.HEALTH_SUPPLY
  L11_2 = L11_2 + L7_2
  L10_2.HEALTH_SUPPLY = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  A1_2.buff_def = L8_2
  L8_2 = A0_2
  L9_2 = A1_2
  L10_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2)
  A1_2.buff_def = L4_2
  return L8_2
end

function L13_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp3_bullet
  L4_2(L5_2, L6_2)
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L1_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroPlagueDoctor_ult
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.sp1_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroPlagueDoctor_atk
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.atk_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroPlagueDoctor_atk2
if L16_1 then
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.do_delay_damage
  L20_1 = L2_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_delay_damage = L18_1
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.sp2_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
  L17_1 = override_method
  L18_1 = L16_1.select_target
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.select_target = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroPlagueDoctor_atk3
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp3_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
end
L18_1 = hero
L18_1 = L18_1.negative_aura_skill_list
L18_1 = L18_1[1]
if L18_1 then
  L19_1 = hero
  L20_1 = L19_1
  L19_1 = L19_1.register_additional_effect
  L21_1 = Defs
  L21_1 = L21_1.effects
  L21_1 = L21_1.by_name
  L21_1 = L21_1.HeroPlagueDoctor_vampirism
  L19_1(L20_1, L21_1)
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.update
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.reset
  L22_1 = L8_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.reset = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroPlagueDoctor_ult
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroPlagueDoctor_pasv2
if L19_1 and L20_1 then
  L21_1 = override_method
  L22_1 = L19_1.take_effect_on
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L19_1.create_buff
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.create_buff = L21_1
  L21_1 = override_method
  L22_1 = L19_1.power
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.power = L21_1
end
