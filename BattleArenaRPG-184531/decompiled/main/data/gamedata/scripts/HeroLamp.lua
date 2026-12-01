local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_sp1_goal"
L1_1.sp2_goal = "HeroLamp_sp2_goal"
L1_1.sp3_goal = "HeroLamp_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame"
L0_1.HeroLamp = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroLamp_epic_1_sp2_goal"
L1_1.sp3_goal = "HeroLamp_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame"
L0_1.HeroLamp_epic_1 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroLamp_epic_1_sp2_goal"
L1_1.sp3_goal = "HeroLamp_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame"
L0_1.HeroLamp_epic_2 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_sp1_goal"
L1_1.sp2_goal = "HeroLamp_sp2_goal"
L1_1.sp3_goal = "HeroLamp_epic_3_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame_skin_206"
L0_1.HeroLamp_epic_3 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_sp1_goal"
L1_1.sp2_goal = "HeroLamp_sp2_goal"
L1_1.sp3_goal = "HeroLamp_epic_3_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame_skin_206"
L0_1.HeroLamp_epic_4 = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLamp_sp1_goal"
L1_1.sp2_goal = "HeroLamp_epic_5_sp2_goal"
L1_1.sp3_goal = "HeroLamp_epic_3_sp3_goal"
L1_1.sp3_fire = "HeroPunisher_flame_skin_206"
L0_1.HeroLamp_epic_5 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroLamp_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLamp_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroLamp_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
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
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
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
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.buff_def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_fire
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_fire
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.buff_def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.sp3_need_trigger
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroLamp_atk3
      L4_2 = L3_2.timer
      L4_2 = L4_2 - A2_2
      L3_2.timer = L4_2
      L4_2 = L3_2.timer
      if L4_2 <= 0 then
        L5_2 = L3_2
        L4_2 = L3_2.select_target
        L4_2 = L4_2(L5_2)
        L3_2.target = L4_2
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L4_2(L5_2)
        L4_2 = L3_2.timer
        L5_2 = L3_2.def
        L5_2 = L5_2.script_args
        L5_2 = L5_2[3]
        L4_2 = L4_2 + L5_2
        L3_2.timer = L4_2
        L4_2 = A1_2.sp3_need_trigger
        L4_2 = L4_2 - 1
        A1_2.sp3_need_trigger = L4_2
        L4_2 = A1_2.sp3_need_trigger
        if L4_2 <= 0 then
          A1_2.sp3_need_trigger = nil
        end
      end
    end
  end
  L3_2 = A1_2.pasv_delayed_damage
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroLamp_pasv
      L4_2 = A1_2.pasv_delayed_damage
      L4_2 = #L4_2
      L5_2 = L4_2
      L6_2 = 1
      L7_2 = -1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = A1_2.pasv_delayed_damage
        L9_2 = L9_2[L8_2]
        L11_2 = L3_2
        L10_2 = L3_2.take_effect_at
        L12_2 = L9_2.position
        L10_2(L11_2, L12_2)
        L10_2 = A1_2.pasv_delayed_damage
        L10_2[L8_2] = nil
      end
      A1_2.pasv_delayed_damage = nil
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.pasv_delayed_damage
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.pasv_delayed_damage = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.pasv_delayed_damage
  L4_2 = 1
  L5_2 = A1_2.unit
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroLamp_pasv
  if L4_2 then
    L5_2 = override_method
    L6_2 = L3_2.on_removed_damage
    L7_2 = L3_1
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.on_removed_damage = L5_2
  end
  return L3_2
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.unit
  A1_2.timer = 0
  L3_2 = L2_2.battle
  L3_2 = L3_2.rand
  L5_2 = L3_2
  L4_2 = L3_2.random
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L2_2.sp3_need_trigger = L4_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L6_2 = A2_2
    L5_2 = A2_2.remove_positive_buffs
    L5_2(L6_2)
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLamp_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroLamp_pasv2
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L9_2 = L6_2
    L8_2 = L6_2.check_level
    L10_2 = A2_2
    L11_2 = L7_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L9_2 = A2_2
      L8_2 = A2_2.add_must_die
      L10_2 = {}
      L10_2.caster = A1_2
      L8_2(L9_2, L10_2)
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L1_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroLamp_atk2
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
  L15_1 = L15_1.sp2_goal
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.Owl_funnel
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.create_buff
  L14_1 = L5_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.create_buff = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLamp_atk3
if L12_1 then
  L12_1.timer = 0
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp3_fire
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L0_1[L16_1]
  L16_1 = L16_1.sp3_goal
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
  L13_1 = override_method
  L14_1 = L12_1.calc_events_multiplier
  L15_1 = L6_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.calc_events_multiplier = L13_1
  L13_1 = override_method
  L14_1 = L12_1.take_effect_on
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.take_effect_on = L13_1
  L13_1 = override_method
  L14_1 = L12_1.do_attack
  L15_1 = L7_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.do_attack = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLamp_pasv
if L13_1 then
  L14_1 = hero
  L15_1 = override_method
  L16_1 = hero
  L16_1 = L16_1.do_delay_damage
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.do_delay_damage = L15_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLamp_ult
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroLamp_pasv2
if L14_1 then
  L17_1 = L14_1
  L16_1 = L14_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp1_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  if L15_1 then
    L17_1 = L14_1
    L16_1 = L14_1.register_additional_effect
    L18_1 = Defs
    L18_1 = L18_1.effects
    L18_1 = L18_1.by_name
    L18_1 = L18_1.Mark_death
    L16_1(L17_1, L18_1)
    L16_1 = override_method
    L17_1 = L14_1.take_effect_on
    L18_1 = L10_1
    L16_1 = L16_1(L17_1, L18_1)
    L14_1.take_effect_on = L16_1
    L16_1 = override_method
    L17_1 = L14_1.power
    L18_1 = L9_1
    L16_1 = L16_1(L17_1, L18_1)
    L14_1.power = L16_1
  end
end
