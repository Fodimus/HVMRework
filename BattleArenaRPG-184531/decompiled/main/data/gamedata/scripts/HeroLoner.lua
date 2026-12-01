local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = {}
L1_1 = {}
L1_1.sp1_goal = "HeroLoner_sp1_goal"
L1_1.sp2_goal = "HeroLoner_sp2_goal"
L1_1.sp2_buff = "HeroPunisher_flame"
L1_1.sp3_goal = "HeroLoner_sp3_goal"
L0_1.HeroLoner = L1_1
L1_1 = {}
L1_1.sp1_goal = "HeroLoner_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroLoner_epic_1_sp2_goal"
L1_1.sp2_buff = "HeroEvilHarbinger_epic2_flame"
L1_1.sp3_goal = "HeroLoner_epic_1_sp3_goal"
L0_1.HeroLoner_epic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroLoner_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroLoner_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroLoner_atk3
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
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.buff_def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_buff
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_buff
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.buff_def = L6_2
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
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2 = L3_2[L4_2]
  L4_2 = A1_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.add_buff
  L6_2 = L3_2
  L7_2 = A1_2.unit
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  A1_2.has_dead_enemy = false
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroLoner_pasv
  if L2_2 then
    L3_2 = L2_2.current_stacks
    L3_2 = L3_2 + 1
    L2_2.current_stacks = L3_2
  end
  A1_2.buff_do_added = true
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.skills
  L2_2 = L2_2.HeroLoner_pasv
  if L2_2 then
    L3_2 = A1_2.buff_do_added
    if L3_2 then
      L3_2 = L2_2.current_stacks
      L3_2 = L3_2 - 1
      L2_2.current_stacks = L3_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = A1_2.need_pasv_cast
    if 0 < L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L4_2 = A1_2
        L3_2 = A1_2.is_alive
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L3_2 = A1_2.skills
          L3_2 = L3_2.HeroLoner_pasv
          if L3_2 then
            L4_2 = L3_2.current_stacks
            L5_2 = L3_2.def
            L5_2 = L5_2.script_args
            L5_2 = L5_2[3]
            if L4_2 < L5_2 then
              L4_2 = Defs
              L4_2 = L4_2.buffs
              L4_2 = L4_2.by_id
              L5_2 = L3_2.def
              L5_2 = L5_2.script_args
              L5_2 = L5_2[1]
              L4_2 = L4_2[L5_2]
              L5_2 = common
              L5_2 = L5_2.wraptable
              L6_2 = L4_2
              L7_2 = {}
              L8_2 = L3_2.def
              L8_2 = L8_2.script_args
              L8_2 = L8_2[2]
              L7_2.PHYSICAL_DAMAGE = L8_2
              L5_2 = L5_2(L6_2, L7_2)
              L4_2 = L5_2
              L5_2 = Buff
              L5_2 = L5_2.create
              L6_2 = L4_2
              L7_2 = A1_2
              L8_2 = A1_2
              L5_2 = L5_2(L6_2, L7_2, L8_2)
              L6_2 = override_method
              L7_2 = L5_2.on_removed
              L8_2 = L4_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.on_removed = L6_2
              L6_2 = override_method
              L7_2 = L5_2.on_added
              L8_2 = L3_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.on_added = L6_2
              L6_2 = override_method
              L7_2 = L5_2.is_conflict_invincible
              L8_2 = L5_1
              L6_2 = L6_2(L7_2, L8_2)
              L5_2.is_conflict_invincible = L6_2
              L7_2 = A1_2
              L6_2 = A1_2.add_buff
              L8_2 = L5_2
              L9_2 = A1_2
              L6_2(L7_2, L8_2, L9_2)
            end
          end
          L4_2 = A1_2.need_pasv_cast
          L4_2 = L4_2 - 1
          A1_2.need_pasv_cast = L4_2
        end
      end
    end
  end
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  if A2_2 ~= A1_2 then
    L4_2 = A2_2.self_camp
    L5_2 = A1_2.self_camp
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L4_2 = A1_2.need_pasv_cast
        L4_2 = L4_2 + 1
        A1_2.need_pasv_cast = L4_2
      end
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.pasv_timer
  L4_2 = L4_2 + A2_2
  A1_2.pasv_timer = L4_2
  L4_2 = A1_2.pasv_timer
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[4]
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

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.current_stacks
  if L6_2 then
    L6_2 = math
    L6_2 = L6_2.min
    L7_2 = A1_2.current_stacks
    L8_2 = A1_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[3]
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[5]
    L7_2 = L6_2 * L7_2
    L4_2 = L4_2 + L7_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroLoner_pasv2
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

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L7_2 = A2_2
    L6_2 = A2_2.is_alive
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L6_2 = A1_2.has_dead_enemy
      if not L6_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroLoner_pasv2
        if L6_2 then
          L7_2 = A1_2.unit
          L8_2 = L7_2
          L7_2 = L7_2.take_heal
          L9_2 = L6_2.def
          L9_2 = L9_2.script_args
          L9_2 = L9_2[1]
          L10_2 = "mp"
          L11_2 = A1_2.unit
          L7_2(L8_2, L9_2, L10_2, L11_2)
          A1_2.has_dead_enemy = true
        end
      end
    end
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L12_1 = hero
L13_1 = override_method
L14_1 = hero
L14_1 = L14_1.reset
L15_1 = L1_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.reset = L13_1
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroLoner_pasv
if L12_1 then
  L12_1.pasv_timer = 0
  L12_1.current_stacks = 0
  L13_1 = hero
  L13_1.need_pasv_cast = 0
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.do_delay_damage
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_delay_damage = L14_1
  L13_1 = hero
  L14_1 = override_method
  L15_1 = hero
  L15_1 = L15_1.handle_unit_die_event
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.handle_unit_die_event = L14_1
  L13_1 = override_method
  L14_1 = L12_1.power
  L15_1 = L9_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.power = L13_1
  L13_1 = override_method
  L14_1 = L12_1.update
  L15_1 = L8_1
  L13_1 = L13_1(L14_1, L15_1)
  L12_1.update = L13_1
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroLoner_ult
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroLoner_pasv2
if L13_1 then
  L16_1 = L13_1
  L15_1 = L13_1.register_additional_effect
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
  L16_1 = L13_1
  L15_1 = L13_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.Shield_universal
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L13_1.start
  L17_1 = L2_1
  L15_1 = L15_1(L16_1, L17_1)
  L13_1.start = L15_1
  if L14_1 then
    L15_1 = override_method
    L16_1 = L13_1.power
    L17_1 = L10_1
    L15_1 = L15_1(L16_1, L17_1)
    L13_1.power = L15_1
    L15_1 = override_method
    L16_1 = L13_1.take_effect_on
    L17_1 = L11_1
    L15_1 = L15_1(L16_1, L17_1)
    L13_1.take_effect_on = L15_1
  end
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroLoner_atk2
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
  L19_1 = L19_1.sp2_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L17_1 = L13_1
  L16_1 = L13_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp2_buff
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroLoner_atk3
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
end
