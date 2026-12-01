local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroSpaceElf_sp1_goal"
L1_1.sp2_goal = "HeroSpaceElf_sp2_goal"
L1_1.sp3_goal = "HeroSpaceElf_sp3_goal"
L0_1.HeroSpaceElf = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSpaceElf_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroSpaceElf_sp2_goal"
L1_1.sp3_goal = "HeroSpaceElf_sp3_goal"
L0_1.HeroSpaceElf_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSpaceElf_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroSpaceElf_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroSpaceElf_epic_2_sp3_goal"
L0_1.HeroSpaceElf_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroSpaceElf_sp1_goal"
L1_1.sp2_goal = "HeroSpaceElf_sp2_goal"
L1_1.sp3_goal = "HeroSpaceElf_epic_3_sp3_goal"
L0_1.HeroSpaceElf_epic_3 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSpaceElf_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroSpaceElf_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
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
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = {}
  L4_2 = #A0_2
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A0_2[L8_2]
    L9_2 = L9_2.def
    L9_2 = L9_2.role
    L10_2 = Constants
    L10_2 = L10_2.unit_role
    L10_2 = L10_2.tank
    if L9_2 == L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = A0_2[L8_2]
      L9_2(L10_2, L11_2)
    else
      L9_2 = A0_2[L8_2]
      L9_2 = L9_2.def
      L9_2 = L9_2.role
      L10_2 = Constants
      L10_2 = L10_2.unit_role
      L10_2 = L10_2.doctor
      if L9_2 == L10_2 then
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L2_2
        L11_2 = A0_2[L8_2]
        L9_2(L10_2, L11_2)
      else
        L9_2 = table
        L9_2 = L9_2.insert
        L10_2 = L3_2
        L11_2 = A0_2[L8_2]
        L9_2(L10_2, L11_2)
      end
    end
  end
  L5_2 = L3_2
  L6_2 = L1_2
  L7_2 = L2_2
  return L5_2, L6_2, L7_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = #A1_2
  L3_2 = 1
  L4_2 = L2_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2
    L9_2 = A1_2[L6_2]
    L7_2(L8_2, L9_2)
  end
  return
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L7_2 = L4_2
  L6_2 = L4_2.get_affected_camp
  L9_2 = A1_2
  L8_2 = A1_2.affected_camp
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  L7_2 = {}
  L8_2 = {}
  L9_2 = L2_1
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  L8_2 = L11_2
  L7_2 = L10_2
  L6_2 = L9_2
  L9_2 = {}
  L10_2 = {}
  L11_2 = #L7_2
  if 0 < L11_2 then
    L11_2 = #L8_2
    if 0 < L11_2 then
      L11_2 = A1_2.def
      L11_2 = L11_2.script_args
      L11_2 = L11_2[1]
      L12_2 = 1
      L13_2 = L11_2
      L14_2 = 2
      for L15_2 = L12_2, L13_2, L14_2 do
        L16_2 = L8_2[1]
        if not L16_2 then
          break
        end
        L16_2 = L7_2[1]
        if L16_2 then
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L9_2
          L18_2 = L8_2[1]
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L9_2
          L18_2 = L7_2[1]
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.insert
          L17_2 = L10_2
          L18_2 = {}
          L19_2 = L8_2[1]
          L18_2.unit_a = L19_2
          L19_2 = L7_2[1]
          L18_2.unit_b = L19_2
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.remove
          L17_2 = L8_2
          L18_2 = 1
          L16_2(L17_2, L18_2)
          L16_2 = table
          L16_2 = L16_2.remove
          L17_2 = L7_2
          L18_2 = 1
          L16_2(L17_2, L18_2)
          L5_2 = L5_2 - 2
        else
          break
        end
      end
    end
  end
  if L5_2 == 0 then
  elseif L5_2 == 1 then
    L11_2 = L8_2[1]
    if not L11_2 then
      L11_2 = L7_2[1]
      if not L11_2 then
        L11_2 = L6_2[1]
      end
    end
    if L11_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L9_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  else
    L11_2 = L7_2[1]
    L11_2 = L7_2 or L11_2
    if not L11_2 or not L7_2 then
      L11_2 = L8_2
    end
    L12_2 = L11_2[1]
    if not L12_2 then
      L12_2 = L6_2[1]
      if not L12_2 then
    end
    else
      L12_2 = L11_2[1]
      if L12_2 then
        L12_2 = L6_2[1]
        if L12_2 then
          L12_2 = L3_1
          L13_2 = L6_2
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L6_2 = L11_2
        end
      end
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L9_2
      L14_2 = L6_2[1]
      L12_2(L13_2, L14_2)
      L5_2 = L5_2 - 1
      L12_2 = #L6_2
      L13_2 = 1
      L14_2 = L12_2 - 1
      L15_2 = 1
      for L16_2 = L13_2, L14_2, L15_2 do
        L17_2 = L6_2[1]
        L18_2 = L6_2[2]
        if not L18_2 then
          break
        end
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L10_2
        L21_2 = {}
        L21_2.unit_a = L17_2
        L21_2.unit_b = L18_2
        L19_2(L20_2, L21_2)
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L9_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
        L19_2 = table
        L19_2 = L19_2.remove
        L20_2 = L6_2
        L21_2 = 1
        L19_2(L20_2, L21_2)
        L5_2 = L5_2 - 1
        if L5_2 == 0 then
          break
        end
      end
    end
  end
  L11_2 = ipairs
  L12_2 = L10_2 or L12_2
  if not L10_2 then
    L12_2 = {}
  end
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = L15_2.unit_a
    L17_2 = L15_2.unit_b
    if L16_2 and L17_2 then
      L19_2 = L16_2
      L18_2 = L16_2.is_stable
      L18_2 = L18_2(L19_2)
      if not L18_2 then
        L19_2 = L17_2
        L18_2 = L17_2.is_stable
        L18_2 = L18_2(L19_2)
        if not L18_2 then
          goto lbl_183
        end
      end
      L19_2 = L16_2
      L18_2 = L16_2.add_info_popup
      L20_2 = {}
      L20_2.field = "damage"
      L20_2.key = "battle.popup.immune"
      L18_2(L19_2, L20_2)
      L19_2 = L17_2
      L18_2 = L17_2.add_info_popup
      L20_2 = {}
      L20_2.field = "damage"
      L20_2.key = "battle.popup.immune"
      L18_2(L19_2, L20_2)
      goto lbl_193
      ::lbl_183::
      L18_2 = common
      L18_2 = L18_2.copy
      L19_2 = L16_2.position
      L18_2 = L18_2(L19_2)
      L19_2 = common
      L19_2 = L19_2.copy
      L20_2 = L17_2.position
      L19_2 = L19_2(L20_2)
      L16_2.position = L19_2
      L17_2.position = L18_2
    end
    ::lbl_193::
  end
  L11_2 = ipairs
  L12_2 = L9_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L17_2 = L15_2
    L16_2 = L15_2.hurt
    L16_2(L17_2)
    L17_2 = A1_2
    L16_2 = A1_2.take_effect_on
    L18_2 = L15_2
    L16_2(L17_2, L18_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.get_affected_camp
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = #L2_2
  if L3_2 == 0 then
    return
  end
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L4_2 = Defs
  L4_2 = L4_2.effects
  L4_2 = L4_2.by_name
  L5_2 = L0_1[L3_2]
  L5_2 = L5_2.sp2_goal
  L4_2 = L4_2[L5_2]
  L5_2 = #L2_2
  if L5_2 == 1 then
    L5_2 = L2_2[1]
    L6_2 = L5_2
    L5_2 = L5_2.add_effect
    L7_2 = {}
    L7_2.def = L4_2
    L8_2 = {}
    L9_2 = 0
    L10_2 = 100
    L8_2[1] = L9_2
    L8_2[2] = L10_2
    L7_2.pos = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A1_2.unit
    L7_2 = L7_2.sp2_delayed_damage
    L8_2 = {}
    L9_2 = L2_2[1]
    L8_2.target = L9_2
    L8_2.effect = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = L2_2[1]
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = {}
    L8_2.def = L4_2
    L9_2 = {}
    L10_2 = 0
    L11_2 = -100
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.pos = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A1_2.unit
    L7_2 = L7_2.sp2_delayed_damage
    L8_2 = {}
    L9_2 = L2_2[1]
    L8_2.target = L9_2
    L8_2.effect = L5_2
    L6_2(L7_2, L8_2)
    A1_2.timer = 1
  else
    L5_2 = table
    L5_2 = L5_2.sort
    L6_2 = L2_2
    
    function L7_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.attribs
      L2_3 = L2_3.INTELLIGENCE
      L3_3 = A1_3.attribs
      L3_3 = L3_3.INTELLIGENCE
      L2_3 = L2_3 > L3_3
      return L2_3
    end
    
    L5_2(L6_2, L7_2)
    L5_2 = 1
    L6_2 = 2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L2_2[L8_2]
      L10_2 = L9_2
      L9_2 = L9_2.add_effect
      L11_2 = {}
      L11_2.def = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A1_2.unit
      L11_2 = L11_2.sp2_delayed_damage
      L12_2 = {}
      L13_2 = L2_2[L8_2]
      L12_2.target = L13_2
      L12_2.effect = L9_2
      L10_2(L11_2, L12_2)
      A1_2.timer = 1
    end
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.sp2_delayed_damage
  if L3_2 then
    L3_2 = A1_2.sp2_delayed_damage
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroSpaceElf_atk2
        L4_2 = L3_2.timer
        L4_2 = L4_2 - A2_2
        L3_2.timer = L4_2
        L4_2 = L3_2.timer
        if L4_2 <= 0 then
          L4_2 = ipairs
          L5_2 = A1_2.sp2_delayed_damage
          if not L5_2 then
            L5_2 = {}
          end
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L10_2 = L3_2
            L9_2 = L3_2.take_effect_at
            L11_2 = L8_2.target
            L11_2 = L11_2.position
            L12_2 = A1_2
            L9_2(L10_2, L11_2, L12_2)
          end
          L4_2 = {}
          A1_2.sp2_delayed_damage = L4_2
        end
      end
    end
  end
  L3_2 = A1_2.need_cast_pasv
  if L3_2 then
    L3_2 = A1_2.state
    L4_2 = Constants
    L4_2 = L4_2.unit_state
    L4_2 = L4_2.dying
    if L3_2 == L4_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroSpaceElf_pasv
        if L3_2 then
          L4_2 = A1_2.pasv_target
          if L4_2 then
            L4_2 = A1_2.pasv_target
            L5_2 = L4_2
            L4_2 = L4_2.is_alive
            L4_2 = L4_2(L5_2)
            if L4_2 then
              L5_2 = L3_2
              L4_2 = L3_2.take_effect_on
              L6_2 = A1_2.pasv_target
              L7_2 = A1_2
              L4_2(L5_2, L6_2, L7_2)
            end
          end
          L5_2 = A1_2
          L4_2 = A1_2.get_affected_camp
          L6_2 = A1_2.opp_camp
          L6_2 = -L6_2
          L4_2 = L4_2(L5_2, L6_2)
          L5_2 = A1_2.battle
          L5_2 = L5_2.rand
          L7_2 = L5_2
          L6_2 = L5_2.random
          L8_2 = 1
          L9_2 = #L4_2
          L6_2 = L6_2(L7_2, L8_2, L9_2)
          L7_2 = L4_2[L6_2]
          if L7_2 then
            L9_2 = L7_2
            L8_2 = L7_2.take_heal
            L10_2 = A1_2.mp
            L11_2 = "mp"
            L12_2 = A1_2
            L8_2(L9_2, L10_2, L11_2, L12_2)
          end
        end
        A1_2.pasv_target = nil
        A1_2.need_cast_pasv = nil
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.sp2_delayed_damage
  if L4_2 then
    L4_2 = A1_2.sp2_delayed_damage
    L4_2 = L4_2[1]
    if L4_2 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.is_finished
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L4_2 = ipairs
        L5_2 = A1_2.sp2_delayed_damage
        if not L5_2 then
          L5_2 = {}
        end
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L9_2 = L8_2.effect
          if L9_2 then
            L9_2 = L8_2.effect
            L10_2 = L9_2
            L9_2 = L9_2.destroy
            L9_2(L10_2)
          end
        end
        L4_2 = {}
        A1_2.sp2_delayed_damage = L4_2
      end
    end
  end
  if A2_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.unit_type
    L5_2 = Constants
    L5_2 = L5_2.unit_type
    L5_2 = L5_2.pet
    if L4_2 ~= L5_2 then
      A1_2.pasv_target = A2_2
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 2
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.get_affected_camp
  L5_2 = A1_2
  L4_2 = A1_2.affected_camp
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = #L2_2
  if L3_2 == 0 then
    return
  else
    L3_2 = #L2_2
    if L3_2 == 1 then
      L3_2 = L2_2[1]
      L5_2 = A1_2
      L4_2 = A1_2.take_effect_at
      L6_2 = L3_2.position
      L7_2 = A1_2.unit
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = A1_2
      L4_2 = A1_2.take_effect_at
      L6_2 = L3_2.position
      L7_2 = A1_2.unit
      L4_2(L5_2, L6_2, L7_2)
    else
      L3_2 = A1_2.unit
      L3_2 = L3_2.battle
      L3_2 = L3_2.rand
      L4_2 = 1
      L5_2 = 2
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L9_2 = L3_2
        L8_2 = L3_2.random
        L10_2 = 1
        L11_2 = #L2_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L9_2 = L2_2[L8_2]
        L11_2 = A1_2
        L10_2 = A1_2.take_effect_at
        L12_2 = L9_2.position
        L13_2 = A1_2.unit
        L10_2(L11_2, L12_2, L13_2)
        L10_2 = table
        L10_2 = L10_2.remove
        L11_2 = L2_2
        L12_2 = L8_2
        L10_2(L11_2, L12_2)
      end
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroSpaceElf_pasv2
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.base_value
    L3_2 = L3_2 + L6_2
  end
  return L3_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.remove_positive_buffs
    L6_2(L7_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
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
L14_1 = L14_1.HeroSpaceElf_ult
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
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L4_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSpaceElf_atk2
if L15_1 then
  L16_1 = hero
  L17_1 = {}
  L16_1.sp2_delayed_damage = L17_1
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp2_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.do_attack
  L18_1 = L6_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_attack = L16_1
  L16_1 = override_method
  L17_1 = L15_1.calc_events_multiplier
  L18_1 = L5_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.calc_events_multiplier = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroSpaceElf_atk3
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
  L20_1 = L20_1.sp3_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.do_attack
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_attack = L17_1
  L17_1 = override_method
  L18_1 = L16_1.calc_events_multiplier
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_events_multiplier = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroSpaceElf_pasv
if L17_1 then
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.set_death_action
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.set_death_action = L19_1
end
if L15_1 or L17_1 then
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_die
  L21_1 = L8_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_die = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_delay_damage
  L21_1 = L7_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_delay_damage = L19_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroSpaceElf_pasv2
if L18_1 then
  L19_1 = override_method
  L20_1 = L14_1.power
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L14_1.power = L19_1
  L19_1 = override_method
  L20_1 = L14_1.take_effect_on
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L14_1.take_effect_on = L19_1
end
