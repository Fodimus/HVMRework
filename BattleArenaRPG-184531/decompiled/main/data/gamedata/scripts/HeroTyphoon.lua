local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 675
L1_1 = {}
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_epic_1_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_1 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.HeroTyphoon_epic_2 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_3 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_19_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_4 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_5 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_6 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.HeroTyphoon_epic_7 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_epic_8_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.HeroTyphoon_epic_8 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.HeroTyphoon_epic_9 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_10 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_sp2_goal"
L1_1.HeroTyphoon_epic_11 = L2_1
L2_1 = {}
L2_1.sp1_goal = "HeroTyphoon_epic_12_sp1_goal"
L2_1.atk_goal = "HeroBlue_epic_1_atk_goal"
L2_1.sp3_goal = "HeroWilder_epic_2_sp2_goal"
L1_1.HeroTyphoon_epic_12 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroTyphoon_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroTyphoon_atk
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroTyphoon_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp1_goal
    L9_2 = L9_2[L10_2]
    L8_2.point_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2.point_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroTyphoon_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  A1_2.silence_affected = L4_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.unit
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L6_2 = A1_2.silence_affected
    if L6_2 then
      L6_2 = A1_2.silence_affected
      L6_2 = L6_2[A2_2]
      if not L6_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroTyphoon_pasv2
        if L6_2 then
          L7_2 = Defs
          L7_2 = L7_2.buffs
          L7_2 = L7_2.by_id
          L8_2 = L0_1
          L7_2 = L7_2[L8_2]
          L8_2 = Buff
          L8_2 = L8_2.check_add_buff
          L9_2 = L3_2.battle
          L9_2 = L9_2.rand
          L10_2 = L7_2
          L11_2 = L6_2.level
          L12_2 = A2_2
          L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
          if L8_2 then
            L10_2 = A1_2.silence_affected
            L10_2[A2_2] = true
            L10_2 = Buff
            L10_2 = L10_2.create
            L11_2 = L7_2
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
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = {}
  A1_2.silence_affected = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.need_pasv_shield = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_shield
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroTyphoon_pasv
        if L3_2 then
          L5_2 = L3_2
          L4_2 = L3_2.create_buff
          L6_2 = A1_2
          L4_2 = L4_2(L5_2, L6_2)
          L6_2 = A1_2
          L5_2 = A1_2.add_buff
          L7_2 = L4_2
          L8_2 = A1_2
          L5_2(L6_2, L7_2, L8_2)
        end
      end
    end
  end
  A1_2.need_pasv_shield = nil
end

L9_1 = hero
L10_1 = override_method
L11_1 = hero
L11_1 = L11_1.reset
L12_1 = L2_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.reset = L10_1
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroTyphoon_ult
L11_1 = L9_1
L10_1 = L9_1.register_additional_effect
L12_1 = Defs
L12_1 = L12_1.effects
L12_1 = L12_1.by_name
L13_1 = hero
L13_1 = L13_1.def
L13_1 = L13_1.skelet
L13_1 = L1_1[L13_1]
L13_1 = L13_1.sp1_goal
L12_1 = L12_1[L13_1]
L10_1(L11_1, L12_1)
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroTyphoon_pasv
if L10_1 then
  L11_1 = hero
  L12_1 = override_method
  L13_1 = hero
  L13_1 = L13_1.do_delay_damage
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.do_delay_damage = L12_1
  L11_1 = override_method
  L12_1 = L9_1.finish
  L13_1 = L7_1
  L11_1 = L11_1(L12_1, L13_1)
  L9_1.finish = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroTyphoon_atk
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L1_1[L15_1]
  L15_1 = L15_1.atk_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroTyphoon_atk3
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L1_1[L16_1]
  L16_1 = L16_1.sp3_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroTyphoon_pasv2
if L13_1 then
  L14_1 = {}
  L9_1.silence_affected = L14_1
  L15_1 = L9_1
  L14_1 = L9_1.register_additional_buff
  L16_1 = L0_1
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L9_1.start
  L16_1 = L4_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.start = L14_1
  L14_1 = override_method
  L15_1 = L9_1.take_effect_on
  L16_1 = L5_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.take_effect_on = L14_1
  L14_1 = override_method
  L15_1 = L9_1.power
  L16_1 = L3_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.power = L14_1
  L14_1 = override_method
  L15_1 = L9_1.finish
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L9_1.finish = L14_1
end
