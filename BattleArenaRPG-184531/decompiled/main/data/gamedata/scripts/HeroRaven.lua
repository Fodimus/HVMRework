local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "Raven_sp1_explosion"
L0_1.HeroRaven = L1_1
L1_1 = {}
L1_1.sp1_goal = "Raven_rare_1_sp1_explosion"
L0_1.HeroRaven_rare_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRaven_ult
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L0_1[L2_2]
    L7_2 = L7_2.sp1_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroRaven_pasv2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.check_level
    L7_2 = A2_2
    L8_2 = L4_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[2]
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = L4_2.def
      L6_2 = L6_2.script_args
      L6_2 = L6_2[1]
      if not L6_2 then
        L6_2 = 20
      end
      if A2_2 then
        L8_2 = A2_2
        L7_2 = A2_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A2_2.mp
          L9_2 = A2_2
          L8_2 = A2_2.set_mp
          L10_2 = A2_2.mp
          L10_2 = L10_2 - L6_2
          L8_2(L9_2, L10_2)
          L8_2 = A2_2.mp
          L8_2 = L8_2 - L7_2
          if L8_2 <= -1 then
            L10_2 = A2_2
            L9_2 = A2_2.add_info_popup
            L11_2 = {}
            L11_2.field = "mp"
            L12_2 = math
            L12_2 = L12_2.modf
            L13_2 = L8_2
            L12_2 = L12_2(L13_2)
            L11_2.str = L12_2
            L9_2(L10_2, L11_2)
          end
        end
      end
    elseif A2_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.add_miss_popup
        L6_2(L7_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.unit
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroRaven_pasv2
  if L5_2 then
    L6_2 = L5_2.def
    L6_2 = L6_2.base_value
    L3_2 = L3_2 + L6_2
  end
  return L3_2
end

L4_1 = hero
L5_1 = override_method
L6_1 = hero
L6_1 = L6_1.reset
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.reset = L5_1
L4_1 = hero
L4_1 = L4_1.skills
L4_1 = L4_1.HeroRaven_ult
if L4_1 then
  L6_1 = L4_1
  L5_1 = L4_1.register_additional_effect
  L7_1 = Defs
  L7_1 = L7_1.effects
  L7_1 = L7_1.by_name
  L8_1 = hero
  L8_1 = L8_1.def
  L8_1 = L8_1.skelet
  L8_1 = L0_1[L8_1]
  L8_1 = L8_1.sp1_goal
  L7_1 = L7_1[L8_1]
  L5_1(L6_1, L7_1)
  L5_1 = override_method
  L6_1 = L4_1.take_effect_on
  L7_1 = L2_1
  L5_1 = L5_1(L6_1, L7_1)
  L4_1.take_effect_on = L5_1
  L5_1 = hero
  L5_1 = L5_1.skills
  L5_1 = L5_1.HeroRaven_pasv2
  if L5_1 then
    L6_1 = override_method
    L7_1 = L4_1.power
    L8_1 = L3_1
    L6_1 = L6_1(L7_1, L8_1)
    L4_1.power = L6_1
  end
end
