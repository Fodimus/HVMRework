local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_4_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_sp3_goal"
L0_1.HeroSeraph = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_1_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_e_1_sp3_goal"
L0_1.HeroSeraph_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSorceress_heroic_1_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_e_1_sp3_goal"
L0_1.HeroSeraph_heroic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_1_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_heroic_1_sp3_goal"
L0_1.HeroSeraph_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_heroic_2_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_2_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_e_1_sp3_goal"
L0_1.HeroSeraph_heroic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_epic_3_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_epic_3_sp3_goal"
L0_1.HeroSeraph_epic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_1_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_heroic_1_sp3_goal"
L0_1.HeroSeraph_heroic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_1_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_epic_4_sp3_goal"
L0_1.HeroSeraph_epic_4 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_epic_3_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_12_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_sp3_goal"
L0_1.HeroSeraph_heroic_4 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_e_1_atk_goal"
L1_1.sp1_goal = "HeroSeraph_epic_5_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_heroic_1_sp3_goal"
L0_1.HeroSeraph_epic_5 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_epic_3_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_12_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_heroic_5_sp3_goal"
L0_1.HeroSeraph_heroic_5 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_4_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_epic_3_sp3_goal"
L0_1.HeroSeraph_heroic_6 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_atk_goal"
L1_1.sp1_goal = "HeroSorceress_epic_12_sp2_goal"
L1_1.sp3_goal = "HeroSeraph_e_1_sp3_goal"
L0_1.HeroSeraph_epic_6 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroSeraph_atk_goal"
L1_1.sp1_goal = "HeroSeraph_heroic_2_sp1_goal"
L1_1.sp3_goal = "HeroSeraph_epic_7_sp3_goal"
L0_1.HeroSeraph_epic_7 = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.unit
    if A2_2 ~= L4_2 then
      L4_2 = A1_2.unit
      L6_2 = L4_2
      L5_2 = L4_2.add_buff
      L8_2 = A1_2
      L7_2 = A1_2.create_buff
      L9_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L4_2
      L5_2(L6_2, L7_2, L8_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.remove_negative_buffs
    L4_2(L5_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.pasv_trigger
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroSeraph_pasv
    L4_2 = ipairs
    L5_2 = A1_2.pasv_trigger
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = A1_2.battle
      L10_2 = L9_2
      L9_2 = L9_2.foreach_alive_unit
      L12_2 = L3_2
      L11_2 = L3_2.target_camp
      L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2)
      L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      for L12_2 in L9_2, L10_2, L11_2 do
        if L12_2 ~= L8_2 then
          L14_2 = L3_2
          L13_2 = L3_2.take_effect_on
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    A1_2.pasv_trigger = nil
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.walk_velocity = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_hp
  L4_2 = A0_2.attribs
  L4_2 = L4_2.HP
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[2]
  L4_2 = L4_2 * L5_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.attribs
  L2_2 = L2_2.MP
  A0_2.mp = L2_2
  A0_2.can_cast_manual = false
  A0_2.disable_cast_manual_reason = "die"
  L3_2 = A0_2
  L2_2 = A0_2.remove_all_buffs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_revival_defend_buff
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.birth
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.do_summon
  L4_2 = "Idle"
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.add_info_popup
  L4_2 = {}
  L4_2.field = "cure"
  L4_2.key = "battle.popup.resurrection"
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.manual_skill
  if L2_2 then
    L2_2 = A0_2.manual_skill
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = A0_2.manual_skill
    L4_2 = L4_2.cd_remaining
    L5_2 = A1_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[3]
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.cd_remaining = L3_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L5_2 = A1_2
  L4_2 = A1_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.must_unit_die
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = A1_2.Seraph_skill_valid
  if L4_2 then
    L4_2 = A1_2.Seraph_skill_valid
    L5_2 = A1_2.Seraph_skill_valid
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2.skills
    L5_2 = L5_2.HeroSeraph_pasv
    L6_2 = L5_2.ally_affected
    L7_2 = L4_1
    L8_2 = A1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    L7_2 = L4_2.pasv_trigger
    if not L7_2 then
      L7_2 = {}
      L4_2.pasv_trigger = L7_2
    end
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L4_2.pasv_trigger
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
    L7_2 = L4_2.pasv_activation
    L7_2 = L7_2 - 1
    L4_2.pasv_activation = L7_2
    L7_2 = L4_2.pasv_activation
    if L7_2 <= 0 then
      L7_2 = ipairs
      L8_2 = L6_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        if L11_2 ~= L4_2 then
          L12_2 = L11_2.Seraph_skill_valid
          if L12_2 then
            L12_2 = ipairs
            L13_2 = L11_2.Seraph_skill_valid
            L12_2, L13_2, L14_2 = L12_2(L13_2)
            for L15_2, L16_2 in L12_2, L13_2, L14_2 do
              if L16_2 == L4_2 then
                L17_2 = table
                L17_2 = L17_2.remove
                L18_2 = L11_2.Seraph_skill_valid
                L19_2 = L15_2
                L17_2(L18_2, L19_2)
                L17_2 = L11_2.Seraph_skill_valid
                L17_2 = #L17_2
                if L17_2 == 0 then
                  L11_2.Seraph_skill_valid = nil
                end
              end
            end
          end
        end
      end
    end
    return
  else
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSeraph_pasv
  L4_2 = L4_2.ally_affected
  if L4_2 then
    L5_2 = ipairs
    L6_2 = L4_2
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      if L9_2 ~= A1_2 then
        L10_2 = L9_2.Seraph_skill_valid
        if L10_2 then
          L10_2 = ipairs
          L11_2 = L9_2.Seraph_skill_valid
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            if L14_2 == A1_2 then
              L15_2 = table
              L15_2 = L15_2.remove
              L16_2 = L9_2.Seraph_skill_valid
              L17_2 = L13_2
              L15_2(L16_2, L17_2)
            end
          end
          L10_2 = L9_2.Seraph_skill_valid
          L10_2 = #L10_2
          if L10_2 == 0 then
            L9_2.Seraph_skill_valid = nil
          end
        end
      end
    end
  end
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.skill_applied
  if L1_2 then
    return
  end
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.get_affected_camp
  L5_2 = A0_2
  L4_2 = A0_2.affected_camp
  L4_2 = L4_2(L5_2)
  L5_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L1_2.pasv_activation = L3_2
  L3_2 = {}
  A0_2.ally_affected = L3_2
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 ~= L1_2 then
      L8_2 = override_method
      L9_2 = L7_2.do_die
      L10_2 = L5_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.do_die = L8_2
      L8_2 = L7_2.Seraph_skill_valid
      if not L8_2 then
        L8_2 = {}
        L7_2.Seraph_skill_valid = L8_2
      end
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L7_2.Seraph_skill_valid
      L10_2 = L1_2
      L8_2(L9_2, L10_2)
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = A0_2.ally_affected
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  A0_2.skill_applied = true
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSeraph_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSeraph_atk3
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroSeraph_pasv2
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroSeraph_pasv
  if L6_2 then
    L7_2 = L7_1
    L8_2 = L6_2
    L7_2(L8_2)
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroSeraph_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = A3_2.attribs
  L7_2 = L7_2.HP
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L7_2 = L7_2 * L8_2
  L8_2 = A3_2.hp
  if L7_2 > L8_2 then
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L4_2 = L4_2 * L8_2
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroSeraph_pasv2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.take_effect_at
    L7_2 = A2_2
    L8_2 = A3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L8_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroSeraph_atk
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L0_1[L15_1]
  L15_1 = L15_1.atk_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroSeraph_ult
if L12_1 then
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroSeraph_pasv2
if L12_1 and L13_1 then
  L14_1 = override_method
  L15_1 = L12_1.take_effect_at
  L16_1 = L10_1
  L14_1 = L14_1(L15_1, L16_1)
  L12_1.take_effect_at = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroSeraph_atk2
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.take_effect_on
  L17_1 = L1_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_on = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSeraph_atk3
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
  L19_1 = L19_1.sp3_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L2_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroSeraph_pasv
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.sp1_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.do_delay_damage
  L20_1 = L3_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_delay_damage = L18_1
  L17_1 = hero
  L18_1 = override_method
  L19_1 = hero
  L19_1 = L19_1.do_die
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.do_die = L18_1
end
