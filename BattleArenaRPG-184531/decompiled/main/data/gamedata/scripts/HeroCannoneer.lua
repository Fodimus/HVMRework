local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroCannoneer_atk_goal"
L1_1.sp1_goal = "HeroCannoneer_sp1_goal"
L1_1.sp2_goal = "HeroCannoneer_sp2_goal"
L1_1.sp3_goal = "HeroCannoneer_sp3_goal"
L0_1.HeroCannoneer = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroCannoneer_epic_1_atk_goal"
L1_1.sp1_goal = "HeroCannoneer_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroCannoneer_epic_1_sp2_goal"
L1_1.sp3_goal = "HeroCannoneer_epic_1_sp3_goal"
L0_1.HeroCannoneer_epic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroCannoneer_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroCannoneer_ult
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroCannoneer_atk2
  L6_2 = A1_2.skills
  L6_2 = L6_2.HeroCannoneer_atk3
  if L3_2 then
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L3_2.def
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
    L11_2 = L11_2.sp1_goal
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp1_goal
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

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroCannoneer_pasv
  if L2_2 then
    L3_2 = A1_2.attribs
    L4_2 = A1_2.attribs
    L4_2 = L4_2.PHYSICAL_ARMOR_PENETRATION
    L5_2 = L2_2.def
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    L4_2 = L4_2 + L5_2
    L3_2.PHYSICAL_ARMOR_PENETRATION = L4_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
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
      L6_2 = A1_2.unit
      L6_2 = L6_2.skills
      L6_2 = L6_2.HeroCannoneer_pasv
      if L4_2 and L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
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
      L6_2 = L6_2.HeroCannoneer_pasv
      if L4_2 and L6_2 then
        L8_2 = L6_2
        L7_2 = L6_2.take_effect_on
        L9_2 = A2_2
        L10_2 = A3_2
        L7_2(L8_2, L9_2, L10_2)
      end
      L7_2 = A1_2.unit
      L7_2 = L7_2.skills
      L7_2 = L7_2.HeroCannoneer_pasv2
      if L7_2 then
        L9_2 = A2_2
        L8_2 = A2_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L9_2 = A2_2
          L8_2 = A2_2.take_damage
          L10_2 = {}
          L11_2 = Constants
          L11_2 = L11_2.damage_type
          L11_2 = L11_2.holy
          L10_2.damage_type = L11_2
          L10_2.field = "hp"
          L11_2 = L7_2.def
          L11_2 = L11_2.script_args
          L11_2 = L11_2[1]
          L10_2.amount = L11_2
          L11_2 = A1_2.unit
          L10_2.source = L11_2
          L8_2, L9_2 = L8_2(L9_2, L10_2)
          if L8_2 then
            L10_2 = A1_2.unit
            L11_2 = L10_2
            L10_2 = L10_2.notify_get_damage
            L12_2 = A2_2
            L13_2 = L8_2
            L10_2(L11_2, L12_2, L13_2)
          end
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroCannoneer_pasv2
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

L6_1 = hero
L7_1 = override_method
L8_1 = hero
L8_1 = L8_1.reset
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.reset = L7_1
L6_1 = hero
L6_1 = L6_1.skills
L6_1 = L6_1.HeroCannoneer_atk
if L6_1 then
  L8_1 = L6_1
  L7_1 = L6_1.register_additional_effect
  L9_1 = Defs
  L9_1 = L9_1.effects
  L9_1 = L9_1.by_name
  L10_1 = hero
  L10_1 = L10_1.def
  L10_1 = L10_1.skelet
  L10_1 = L0_1[L10_1]
  L10_1 = L10_1.atk_goal
  L9_1 = L9_1[L10_1]
  L7_1(L8_1, L9_1)
end
L7_1 = hero
L7_1 = L7_1.skills
L7_1 = L7_1.HeroCannoneer_ult
if L7_1 then
  L9_1 = L7_1
  L8_1 = L7_1.register_additional_effect
  L10_1 = Defs
  L10_1 = L10_1.effects
  L10_1 = L10_1.by_name
  L11_1 = hero
  L11_1 = L11_1.def
  L11_1 = L11_1.skelet
  L11_1 = L0_1[L11_1]
  L11_1 = L11_1.sp1_goal
  L10_1 = L10_1[L11_1]
  L8_1(L9_1, L10_1)
end
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroCannoneer_atk2
if L8_1 then
  L10_1 = L8_1
  L9_1 = L8_1.register_additional_effect
  L11_1 = Defs
  L11_1 = L11_1.effects
  L11_1 = L11_1.by_name
  L12_1 = hero
  L12_1 = L12_1.def
  L12_1 = L12_1.skelet
  L12_1 = L0_1[L12_1]
  L12_1 = L12_1.sp2_goal
  L11_1 = L11_1[L12_1]
  L9_1(L10_1, L11_1)
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroCannoneer_atk3
if L9_1 then
  L11_1 = L9_1
  L10_1 = L9_1.register_additional_effect
  L12_1 = Defs
  L12_1 = L12_1.effects
  L12_1 = L12_1.by_name
  L13_1 = hero
  L13_1 = L13_1.def
  L13_1 = L13_1.skelet
  L13_1 = L0_1[L13_1]
  L13_1 = L13_1.sp3_goal
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroCannoneer_pasv
if L10_1 then
  L11_1 = hero
  L12_1 = override_method
  L13_1 = hero
  L13_1 = L13_1.init_attribs
  L14_1 = L2_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.init_attribs = L12_1
  if L6_1 then
    L11_1 = override_method
    L12_1 = L6_1.take_effect_on
    L13_1 = L3_1
    L11_1 = L11_1(L12_1, L13_1)
    L6_1.take_effect_on = L11_1
  end
  if L8_1 then
    L11_1 = override_method
    L12_1 = L8_1.take_effect_on
    L13_1 = L3_1
    L11_1 = L11_1(L12_1, L13_1)
    L8_1.take_effect_on = L11_1
  end
  if L9_1 then
    L11_1 = override_method
    L12_1 = L9_1.take_effect_on
    L13_1 = L3_1
    L11_1 = L11_1(L12_1, L13_1)
    L9_1.take_effect_on = L11_1
  end
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroCannoneer_pasv2
if L11_1 then
  L12_1 = hero
  L12_1 = L12_1.skills
  L12_1 = L12_1.HeroCannoneer_ult
  if L12_1 then
    L13_1 = override_method
    L14_1 = L12_1.power
    L15_1 = L5_1
    L13_1 = L13_1(L14_1, L15_1)
    L12_1.power = L13_1
  end
end
if L10_1 or L11_1 then
  L12_1 = hero
  L12_1 = L12_1.skills
  L12_1 = L12_1.HeroCannoneer_ult
  if L12_1 then
    L13_1 = override_method
    L14_1 = L12_1.take_effect_on
    L15_1 = L4_1
    L13_1 = L13_1(L14_1, L15_1)
    L12_1.take_effect_on = L13_1
  end
end
