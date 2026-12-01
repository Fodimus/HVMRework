local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = {}
L1_1 = {}
L1_1.atk_bullet = "animation_HeroHighlander_bullet"
L1_1.atk2_bullet = "animation_HeroRuneSmith_bullet"
L1_1.atk2_goal = "HeroRuneSmith_goal"
L0_1.HeroRuneSmith = L1_1
L1_1 = {}
L1_1.atk_bullet = "animation_HeroRuneSmith_epic_1_atk_bullet"
L1_1.atk2_bullet = "animation_HeroRuneSmith_epic_1_bullet"
L1_1.atk2_goal = "HeroRuneSmith_epic_1_goal"
L0_1.HeroRuneSmith_epic_1 = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = A1_2.buff_def
  L5_2 = {}
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L5_2.time = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A1_2.buff_def = L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRuneSmith_pasv2
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L4_2 = L4_2 + L7_2
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroRuneSmith_pasv2
  L7_2 = L6_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  if L4_2 then
    L9_2 = A2_2
    L8_2 = A2_2.is_alive
    L8_2 = L8_2(L9_2)
    if L8_2 and 0 < L7_2 then
      L9_2 = A2_2
      L8_2 = A2_2.take_damage
      L10_2 = {}
      L10_2.amount = L7_2
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.holy
      L10_2.damage_type = L11_2
      L10_2.field = "hp"
      L11_2 = A1_2.unit
      L10_2.source = L11_2
      L11_2 = A1_2.def
      L11_2 = L11_2.manual
      L10_2.ult = L11_2
      L11_2 = A1_2.def
      L11_2 = L11_2.aoe_form
      L10_2.aoe = L11_2
      L8_2 = L8_2(L9_2, L10_2)
      if L8_2 then
        L9_2 = A1_2.unit
        L10_2 = L9_2
        L9_2 = L9_2.notify_get_damage
        L11_2 = A2_2
        L12_2 = L8_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2.def
  L4_2 = L4_2.knock_up
  L5_2 = A1_2.def
  L5_2 = L5_2.knock_back
  if A3_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_stable
      L6_2 = L6_2(L7_2)
      if not (L6_2 or L4_2 <= 0) then
        goto lbl_18
      end
    end
  end
  do return end
  ::lbl_18::
  L7_2 = A2_2
  L6_2 = A2_2.hurt
  L6_2(L7_2)
  L7_2 = A2_2
  L6_2 = A2_2.is_alive
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    return
  end
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  if L6_2 == 1 then
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.rand
    L8_2 = L7_2
    L7_2 = L7_2.rand
    L7_2 = L7_2(L8_2)
    L8_2 = math
    L8_2 = L8_2.pi
    L7_2 = L7_2 * L8_2
    L7_2 = L7_2 * 2
    L9_2 = A2_2
    L8_2 = A2_2.knock_up
    L10_2 = L4_2
    L11_2 = {}
    L12_2 = math
    L12_2 = L12_2.cos
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    L12_2 = L12_2 * L5_2
    L13_2 = math
    L13_2 = L13_2.sin
    L14_2 = L7_2
    L13_2 = L13_2(L14_2)
    L13_2 = L13_2 * L5_2
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.unit
  L5_2 = L5_2.self_camp
  L5_2 = A2_2
  L4_2 = A2_2.have_negative_buff
  L4_2 = L4_2 ~= L5_2 and L4_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 and L4_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = A1_2.unit
      L7_2 = L7_2.skills
      L7_2 = L7_2.HeroRuneSmith_pasv
      L9_2 = L7_2
      L8_2 = L7_2.take_effect_on
      L10_2 = A2_2
      L8_2(L9_2, L10_2)
    end
  end
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    L6_2 = A3_2.damage_type
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.phisical
    if L6_2 == L7_2 then
      goto lbl_22
    end
    L6_2 = A3_2.damage_type
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.magic
    if L6_2 == L7_2 then
      goto lbl_22
    end
  end
  do return L5_2 end
  ::lbl_22::
  L6_2 = A3_2.skill
  if L6_2 then
    L6_2 = A3_2.skill
    L7_2 = A1_2.skills
    L7_2 = L7_2.HeroRuneSmith_atk2
    if L6_2 == L7_2 then
      L6_2 = true
      return L6_2
    end
  end
  L6_2 = A2_2.self_camp
  L7_2 = A1_2.self_camp
  if L6_2 == L7_2 then
    return L5_2
  end
  L6_2 = false
  L7_2 = pairs
  L8_2 = A1_2.rune_smith_critical_casters
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L12_2 = L10_2
    L11_2 = L10_2.is_alive
    L11_2 = L11_2(L12_2)
    if L11_2 then
      L11_2 = L10_2.battle
      L12_2 = A1_2.battle
      if L11_2 == L12_2 then
        L11_2 = L10_2.self_camp
        L12_2 = A1_2.self_camp
        if L11_2 == L12_2 then
          L11_2 = L10_2.skills
          L11_2 = L11_2.HeroRuneSmith_pasv
          if L11_2 then
            L6_2 = true
            break
          end
        end
      end
    end
  end
  if L6_2 then
    L8_2 = A2_2
    L7_2 = A2_2.have_negative_buff
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L7_2 = true
      return L7_2
    end
  end
  return L5_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.rune_smith_critical_casters
  if not L2_2 then
    L2_2 = {}
    A0_2.rune_smith_critical_casters = L2_2
    L2_2 = override_method
    L3_2 = A0_2.calculate_critical_hit
    L4_2 = L6_1
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.calculate_critical_hit = L2_2
  end
  if A1_2 then
    L2_2 = A0_2.rune_smith_critical_casters
    L2_2[A1_2] = true
  end
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.battle
  L2_2 = L1_2
  L1_2 = L1_2.foreach_alive_unit
  L3_2 = A0_2.self_camp
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L5_2 = L7_1
    L6_2 = L4_2
    L7_2 = A0_2
    L5_2(L6_2, L7_2)
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  if A2_2 == A1_2 then
    L3_2 = L8_1
    L4_2 = A1_2
    L3_2(L4_2)
  else
    L3_2 = A2_2.self_camp
    L4_2 = A1_2.self_camp
    if L3_2 == L4_2 then
      L3_2 = L7_1
      L4_2 = A2_2
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L10_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroRuneSmith_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroRuneSmith_atk
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk2_bullet
    L7_2.tile_art = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroRuneSmith_pasv
  if L5_2 then
    L6_2 = L8_1
    L7_2 = A1_2
    L6_2(L7_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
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
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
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
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L11_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroRuneSmith_atk
if L14_1 then
  L15_1 = override_method
  L16_1 = L14_1.preload_resources
  L17_1 = L12_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.preload_resources = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroRuneSmith_ult
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroRuneSmith_pasv2
if L15_1 then
  L17_1 = override_method
  L18_1 = L15_1.attach
  L19_1 = L1_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.attach = L17_1
  L18_1 = L15_1
  L17_1 = L15_1.attach
  L19_1 = hero
  L17_1(L18_1, L19_1)
  if L16_1 then
    L17_1 = override_method
    L18_1 = L15_1.power
    L19_1 = L2_1
    L17_1 = L17_1(L18_1, L19_1)
    L15_1.power = L17_1
    L17_1 = override_method
    L18_1 = L15_1.take_effect_on
    L19_1 = L3_1
    L17_1 = L17_1(L18_1, L19_1)
    L15_1.take_effect_on = L17_1
  end
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroRuneSmith_atk2
if L17_1 then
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
  L21_1 = L21_1.atk2_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = L7_1
  L19_1 = hero
  L18_1(L19_1)
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroRuneSmith_atk3
if L18_1 then
  L19_1 = override_method
  L20_1 = L18_1.try_apply_knock
  L21_1 = L4_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.try_apply_knock = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroRuneSmith_pasv
if L19_1 then
  L20_1 = L7_1
  L21_1 = hero
  L22_1 = hero
  L20_1(L21_1, L22_1)
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.handle_summon_unit_event
  L23_1 = L9_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.handle_summon_unit_event = L21_1
  L20_1 = hero
  L20_1 = L20_1.skills
  L20_1 = L20_1.HeroRuneSmith_atk
  if L20_1 then
    L21_1 = override_method
    L22_1 = L20_1.take_effect_on
    L23_1 = L5_1
    L21_1 = L21_1(L22_1, L23_1)
    L20_1.take_effect_on = L21_1
  end
  L21_1 = override_method
  L22_1 = L19_1.calc_events_multiplier
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L19_1.calc_events_multiplier = L21_1
end
if L16_1 then
  L20_1 = override_method
  L21_1 = L16_1.calc_events_multiplier
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L16_1.calc_events_multiplier = L20_1
end
