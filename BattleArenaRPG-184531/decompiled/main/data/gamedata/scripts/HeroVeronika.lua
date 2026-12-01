local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = {}
L1_1 = {}
L1_1.sp2_goal = "HeroVeronika_sp2_goal"
L1_1.sp3_goal = "HeroVeronika_sp3_goal"
L0_1.HeroVeronika = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroVeronika_epic_1_sp2_goal"
L1_1.sp3_goal = "HeroVeronika_epic_1_sp3_goal"
L0_1.HeroVeronika_epic_1 = L1_1
L1_1 = {}
L1_1.sp2_goal = "HeroVeronika_epic_2_sp2_goal"
L1_1.sp3_goal = "HeroVeronika_epic_2_sp3_goal"
L0_1.HeroVeronika_epic_2 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVeronika_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroVeronika_atk3
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.sp2_goal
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

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = A1_2.dmg_mod
  A2_2 = A2_2 * L4_2
  L4_2 = A2_2
  L5_2 = A3_2
  return L4_2, L5_2
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A2_2.attribs
  L3_2 = L3_2.PHYSICAL_DAMAGE
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2 = L3_2 * L4_2
  L4_2 = A2_2.attribs
  L4_2 = L4_2.MAGIC_STRENGTH
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L4_2 = L4_2 * L5_2
  if L3_2 < 0 then
    L3_2 = 0
  end
  if L4_2 < 0 then
    L4_2 = 0
  end
  L5_2 = A1_2.buff_def
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2
  L8_2 = {}
  L9_2 = -L3_2
  L8_2.PHYSICAL_DAMAGE = L9_2
  L9_2 = -L4_2
  L8_2.MAGIC_STRENGTH = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  A1_2.buff_def = L6_2
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2.unit
  L7_2 = L7_2.skills
  L7_2 = L7_2.HeroVeronika_pasv2
  if L7_2 then
    L8_2 = override_method
    L9_2 = L6_2.on_damaged
    L10_2 = L2_1
    L8_2 = L8_2(L9_2, L10_2)
    L6_2.on_damaged = L8_2
    L8_2 = L7_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L6_2.dmg_mod = L8_2
  end
  A1_2.buff_def = L5_2
  return L6_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.make_visible
    L4_2 = {}
    L4_2.alpha = 1
    L4_2.time = 0.5
    L2_2(L3_2, L4_2)
  end
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_hide_hp
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L2_2 = L2_2.funnel_effect
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.delegate
  if L4_2 then
    L4_2 = A2_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.make_visible
    L6_2 = {}
    L6_2.alpha = 0
    L6_2.time = 0.5
    L4_2(L5_2, L6_2)
  end
  L5_2 = A2_2
  L4_2 = A2_2.add_hide_hp
  L4_2(L5_2)
  L4_2 = A2_2.battle
  L4_2 = L4_2.delegate
  if L4_2 then
    L4_2 = A2_2.battle
    L4_2 = L4_2.delegate
    L5_2 = L4_2
    L4_2 = L4_2.add_effect
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L7_2 = L7_2.Owl_funnel
    L6_2.def = L7_2
    L7_2 = A2_2.position
    L6_2.origin = L7_2
    L7_2 = A2_2.direction
    L6_2.dir = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    A2_2.funnel_effect = L4_2
  end
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L4_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.pasv_timer
  L4_2 = L4_2 + A2_2
  A1_2.pasv_timer = L4_2
  L4_2 = A1_2.pasv_timer
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 >= L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.select_target
    L4_2 = L4_2(L5_2)
    A1_2.target = L4_2
    L5_2 = A1_2
    L4_2 = A1_2.take_effect_at
    L4_2(L5_2)
    A1_2.pasv_timer = 0
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroVeronika_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L8_1 = hero
L9_1 = override_method
L10_1 = hero
L10_1 = L10_1.reset
L11_1 = L1_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.reset = L9_1
L8_1 = hero
L8_1 = L8_1.skills
L8_1 = L8_1.HeroVeronika_ult
if L8_1 then
  L9_1 = override_method
  L10_1 = L8_1.create_buff
  L11_1 = L3_1
  L9_1 = L9_1(L10_1, L11_1)
  L8_1.create_buff = L9_1
end
L9_1 = hero
L9_1 = L9_1.skills
L9_1 = L9_1.HeroVeronika_atk2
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
  L13_1 = L13_1.sp2_goal
  L12_1 = L12_1[L13_1]
  L10_1(L11_1, L12_1)
end
L10_1 = hero
L10_1 = L10_1.skills
L10_1 = L10_1.HeroVeronika_atk3
if L10_1 then
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L13_1 = L13_1.Owl_funnel
  L11_1(L12_1, L13_1)
  L12_1 = L10_1
  L11_1 = L10_1.register_additional_effect
  L13_1 = Defs
  L13_1 = L13_1.effects
  L13_1 = L13_1.by_name
  L14_1 = hero
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L0_1[L14_1]
  L14_1 = L14_1.sp3_goal
  L13_1 = L13_1[L14_1]
  L11_1(L12_1, L13_1)
  L11_1 = override_method
  L12_1 = L10_1.create_buff
  L13_1 = L5_1
  L11_1 = L11_1(L12_1, L13_1)
  L10_1.create_buff = L11_1
end
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroVeronika_pasv
if L11_1 then
  L11_1.pasv_timer = 0
  L12_1 = override_method
  L13_1 = L11_1.update
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.update = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroVeronika_pasv2
if L12_1 then
  L13_1 = override_method
  L14_1 = L8_1.power
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L8_1.power = L13_1
end
