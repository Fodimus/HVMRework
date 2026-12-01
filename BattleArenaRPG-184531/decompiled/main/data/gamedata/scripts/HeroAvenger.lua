local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = {}
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_sp3_bullet"
L0_1.HeroAvenger = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_epic_1_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_sp3_bullet"
L0_1.HeroAvenger_epic_1 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_epic_1_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_epic_2_sp3_bullet"
L0_1.HeroAvenger_epic_2 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_epic_3_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_epic_2_sp3_bullet"
L0_1.HeroAvenger_epic_3 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_epic_4_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_epic_3_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_epic_4_sp3_bullet"
L0_1.HeroAvenger_epic_4 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_epic_5_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_epic_5_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_epic_5_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_epic_5_sp3_bullet"
L0_1.HeroAvenger_epic_5 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroAvenger_atk_explosion"
L1_1.sp3_impact = "HeroAvenger_epic_6_sp3_explosion"
L1_1.sp2_impact = "HeroAvenger_epic_6_sp2_explosion"
L1_1.sp1_impact = "HeroAvenger_epic_6_sp1_explosion"
L1_1.sp3_bullet = "animation_HeroAvenger_epic_6_sp3_bullet"
L0_1.HeroAvenger_epic_6 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroAvenger_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroAvenger_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroAvenger_atk3
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroAvenger_ult
  if L6_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L6_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp1_impact
    L10_2 = L10_2[L11_2]
    L9_2.point_effect = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.def = L7_2
  end
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.def
    L9_2 = {}
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.atk_impact
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_impact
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
    L11_2 = L11_2.sp2_impact
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_impact
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L4_2.def = L7_2
  end
  if L5_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2.def
    L9_2 = {}
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_bullet
    L9_2.tile_art = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L0_1[L2_2]
    L11_2 = L11_2.sp3_impact
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_impact
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2.def = L7_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroAvenger_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L3_2 = A0_2
  L2_2 = A0_2.get_affected_camp
  L4_2 = A0_2.opp_camp
  L4_2 = -L4_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    if L7_2 == A0_2 then
      L8_2 = table
      L8_2 = L8_2.remove
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
      break
    end
  end
  L3_2 = #L2_2
  if 0 < L3_2 then
    L3_2 = A0_2.battle
    L3_2 = L3_2.rand
    L5_2 = L3_2
    L4_2 = L3_2.random
    L6_2 = 1
    L7_2 = #L2_2
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L1_2 = L2_2[L4_2]
  end
  return L1_2
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = L3_2.attribs
    L6_2 = L6_2.HP
    L7_2 = L3_2.hp
    if L6_2 == L7_2 then
      L6_2 = L3_1
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_heal
        L9_2 = L5_2
        L10_2 = "hp"
        L11_2 = L3_2
        L7_2(L8_2, L9_2, L10_2, L11_2)
      end
    else
      L7_2 = L3_2
      L6_2 = L3_2.take_heal
      L8_2 = L5_2
      L9_2 = "hp"
      L10_2 = L3_2
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = 1.75
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 * L2_2
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L8_2 = A2_2
    L7_2 = A2_2.take_damage
    L9_2 = {}
    L9_2.amount = L6_2
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.holy
    L9_2.damage_type = L10_2
    L9_2.field = "hp"
    L9_2.source = L3_2
    L7_2(L8_2, L9_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = 0
  L3_2 = 40
  L4_2 = A1_2.def
  L4_2 = L4_2.base_value
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2 = L4_2 + L5_2
  L5_2 = L4_2 * L3_2
  L2_2 = L2_2 + L5_2
  return L2_2
end

function L8_1(A0_2, A1_2)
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
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = A0_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 * L5_2
  L4_2 = L4_2 / 100
  L2_2(L3_2, L4_2)
  A0_2.mp = 0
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
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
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
  L4_2 = A1_2.Avenger_skill_valid
  if L4_2 then
    L4_2 = A1_2.Avenger_skill_valid
    L5_2 = A1_2.Avenger_skill_valid
    L5_2 = #L5_2
    L4_2 = L4_2[L5_2]
    L6_2 = A1_2
    L5_2 = A1_2.get_affected_camp
    L7_2 = A1_2.self_camp
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L4_2.skills
    L6_2 = L6_2.HeroAvenger_pasv2
    L7_2 = L8_1
    L8_2 = A1_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
    L7_2 = ipairs
    L8_2 = L5_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      if L11_2 ~= L4_2 then
        L12_2 = L11_2.Avenger_skill_valid
        if L12_2 then
          L12_2 = ipairs
          L13_2 = L11_2.Avenger_skill_valid
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          for L15_2, L16_2 in L12_2, L13_2, L14_2 do
            if L16_2 == L4_2 then
              L17_2 = table
              L17_2 = L17_2.remove
              L18_2 = L11_2.Avenger_skill_valid
              L19_2 = L15_2
              L17_2(L18_2, L19_2)
              L17_2 = L11_2.Avenger_skill_valid
              L17_2 = #L17_2
              if L17_2 == 0 then
                L11_2.Avenger_skill_valid = nil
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

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.skill_applied
  if L3_2 then
    return
  end
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_affected_camp
  L7_2 = A1_2
  L6_2 = A1_2.affected_camp
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L6_2(L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= L3_2 then
      L10_2 = override_method
      L11_2 = L9_2.do_die
      L12_2 = L9_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.do_die = L10_2
      L10_2 = L9_2.Avenger_skill_valid
      if not L10_2 then
        L10_2 = {}
        L9_2.Avenger_skill_valid = L10_2
      end
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L9_2.Avenger_skill_valid
      L12_2 = L3_2
      L10_2(L11_2, L12_2)
    end
  end
  A1_2.skill_applied = true
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_affected_camp
  L6_2 = A1_2.self_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 ~= A1_2 then
      L10_2 = L9_2.Avenger_skill_valid
      if L10_2 then
        L10_2 = ipairs
        L11_2 = L9_2.Avenger_skill_valid
        L10_2, L11_2, L12_2 = L10_2(L11_2)
        for L13_2, L14_2 in L10_2, L11_2, L12_2 do
          if L14_2 == A1_2 then
            L15_2 = table
            L15_2 = L15_2.remove
            L16_2 = L9_2.Avenger_skill_valid
            L17_2 = L13_2
            L15_2(L16_2, L17_2)
          end
        end
        L10_2 = L9_2.Avenger_skill_valid
        L10_2 = #L10_2
        if L10_2 == 0 then
          L9_2.Avenger_skill_valid = nil
        end
      end
    end
  end
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroAvenger_pasv2
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.take_effect_on
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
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
L14_1 = L14_1.HeroAvenger_ult
L16_1 = L14_1
L15_1 = L14_1.register_additional_effect
L17_1 = Defs
L17_1 = L17_1.effects
L17_1 = L17_1.by_name
L18_1 = hero
L18_1 = L18_1.def
L18_1 = L18_1.skelet
L18_1 = L0_1[L18_1]
L18_1 = L18_1.sp1_impact
L17_1 = L17_1[L18_1]
L15_1(L16_1, L17_1)
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroAvenger_atk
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
  L19_1 = L19_1.atk_impact
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroAvenger_atk2
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.take_effect_on
  L19_1 = L4_1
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
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.sp2_impact
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.calc_gs
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.calc_gs = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroAvenger_atk3
if L17_1 then
  L18_1 = override_method
  L19_1 = L17_1.gs_by_damage_type
  L20_1 = L7_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.gs_by_damage_type = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L6_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L13_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp3_impact
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroAvenger_pasv2
if L18_1 then
  L19_1 = override_method
  L20_1 = L14_1.power
  L21_1 = L2_1
  L19_1 = L19_1(L20_1, L21_1)
  L14_1.power = L19_1
  L19_1 = override_method
  L20_1 = L18_1.take_effect_on
  L21_1 = L10_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.take_effect_on = L19_1
  L20_1 = L18_1
  L19_1 = L18_1.register_additional_buff
  L21_1 = 10030
  L19_1(L20_1, L21_1)
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.do_die
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_die = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.reset
  L22_1 = L12_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.reset = L20_1
end
