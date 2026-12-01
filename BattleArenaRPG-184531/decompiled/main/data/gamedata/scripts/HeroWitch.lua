local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)
L1_1 = 3001
L2_1 = require
L3_1 = "model.battle.buffs.retract"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.clone_skelet = "HeroWitch_clone"
L4_1.sp1_goal = "HeroWitch_sp1_goal"
L4_1.sp3_goal = "HeroWitch_sp3_goal"
L3_1.HeroWitch = L4_1
L4_1 = {}
L4_1.clone_skelet = "HeroWitch_clone_epic_1"
L4_1.sp1_goal = "HeroWitch_epic_1_sp1_goal"
L4_1.sp3_goal = "HeroWitch_epic_1_sp3_goal"
L3_1.HeroWitch_epic_1 = L4_1
L4_1 = {}
L4_1.clone_skelet = "HeroWitch_clone_epic_2"
L4_1.sp1_goal = "HeroWitch_e_2_sp1_goal"
L4_1.sp3_goal = "HeroWitch_e_2_sp3_goal"
L3_1.HeroWitch_epic_2 = L4_1
L4_1 = {}
L4_1.clone_skelet = "HeroWitch_clone_epic_3"
L4_1.sp1_goal = "HeroWitch_epic_1_sp1_goal"
L4_1.sp3_goal = "HeroWitch_e_2_sp3_goal"
L3_1.HeroWitch_epic_3 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroWitch_atk3
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroWitch_ult
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2 = L8_2[L9_2]
    L7_2.point_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2.point_effect_name = L8_2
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
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.sp1_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L3_1[L2_2]
    L8_2 = L8_2.sp1_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = A1_2.unit
      L5_2 = L5_2.skills
      L5_2 = L5_2.HeroWitch_pasv2
      if L5_2 then
        L6_2 = A2_2.attribs
        L6_2 = L6_2.HP
        L7_2 = L5_2.def
        L7_2 = L7_2.script_args
        L7_2 = L7_2[2]
        L6_2 = L6_2 * L7_2
        L6_2 = L6_2 * 0.01
        L7_2 = A2_2.hp
        if L6_2 > L7_2 then
          L8_2 = L5_2
          L7_2 = L5_2.take_effect_on
          L9_2 = A2_2
          L7_2(L8_2, L9_2)
        end
      end
    end
    L6_2 = A2_2
    L5_2 = A2_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      A1_2.need_fear = true
    end
  end
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.need_fear
  if L4_2 then
    L4_2 = A1_2.unit
    L4_2 = L4_2.battle
    L5_2 = L4_2
    L4_2 = L4_2.foreach_alive_unit
    L7_2 = A1_2
    L6_2 = A1_2.affected_camp
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L6_2(L7_2)
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    for L7_2 in L4_2, L5_2, L6_2 do
      L8_2 = A1_2.unit
      if L7_2 == L8_2 then
      else
        L8_2 = Defs
        L8_2 = L8_2.buffs
        L8_2 = L8_2.by_id
        L9_2 = A1_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[1]
        L8_2 = L8_2[L9_2]
        L9_2 = Buff
        L9_2 = L9_2.check_add_buff
        L10_2 = A1_2.unit
        L10_2 = L10_2.battle
        L10_2 = L10_2.rand
        L11_2 = L8_2
        L12_2 = A1_2.level
        L13_2 = L7_2
        L9_2, L10_2 = L9_2(L10_2, L11_2, L12_2, L13_2)
        if L9_2 then
          L11_2 = L0_1.create
          L12_2 = L8_2
          L13_2 = L7_2
          L14_2 = A1_2.unit
          L15_2 = L7_2.direction
          L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
          L13_2 = L7_2
          L12_2 = L7_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2.unit
          L12_2(L13_2, L14_2, L15_2)
        end
      end
    end
    A1_2.need_fear = nil
  end
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.atk2_trigger
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.check_alive_ally
      L5_2 = true
      L3_2 = L3_2(L4_2, L5_2)
      if L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroWitch_atk2
        L4_2 = ipairs
        L5_2 = A1_2.atk2_trigger
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L10_2 = L3_2
          L9_2 = L3_2.take_effect_at
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      end
      A1_2.atk2_trigger = nil
    end
  end
end

L8_1 = 1539

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.summon_mobs
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.summon_mobs
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.is_alive
      L10_2 = L10_2(L11_2)
      if L10_2 then
        L11_2 = L9_2
        L10_2 = L9_2.do_die
        L10_2(L11_2)
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L5_2 = ipairs
  L6_2 = L4_2.summon_mobs
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2.summon_mobs
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = L4_2.atk2_trigger
  if not L5_2 then
    L5_2 = {}
    L4_2.atk2_trigger = L5_2
  end
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = L4_2.atk2_trigger
  L7_2 = A1_2.position
  L5_2(L6_2, L7_2)
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.tick_time = nil
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A1_2.tick_time
    if L3_2 then
      L3_2 = A1_2.tick_time
      L3_2 = L3_2 + A2_2
      A1_2.tick_time = L3_2
      L3_2 = A1_2.tick_time
      L4_2 = A1_2.life_time
      if L3_2 >= L4_2 then
        L4_2 = A1_2
        L3_2 = A1_2.do_die
        L3_2(L4_2)
        A1_2.tick_time = nil
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2, ...)
  local L2_2
  L2_2 = true
  return L2_2
end

function L14_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L15_1(A0_2, A1_2)
  return
end

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A0_2.unit
  L4_2 = L3_2.def
  L4_2 = L4_2.skelet
  L4_2 = L3_1[L4_2]
  L4_2 = L4_2.clone_skelet
  L5_2 = {}
  L6_2 = L8_1
  L5_2.id = L6_2
  L6_2 = A0_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.level = L6_2
  L6_2 = L3_2.stars
  L5_2.stars = L6_2
  L6_2 = L3_2.rank
  L5_2.rank = L6_2
  L6_2 = L3_2.proto
  L6_2 = L6_2.selected_at
  L5_2.selected_at = L6_2
  L6_2 = {}
  L6_2.is_monster = true
  L6_2.estimate_skill = true
  L7_2 = L3_2.config
  L7_2 = L7_2.hp_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.hp_mod = L7_2
  L7_2 = L3_2.config
  L7_2 = L7_2.dps_mod
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.dps_mod = L7_2
  L7_2 = Unit
  L7_2 = L7_2.create
  L8_2 = L5_2
  L9_2 = L3_2.self_camp
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A0_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  if not L8_2 then
    L8_2 = 3
  end
  L7_2.life_time = L8_2
  L7_2.tick_time = 0
  L8_2 = L3_2.direction
  L7_2.direction = L8_2
  L8_2 = override_method
  L9_2 = L7_2.update
  L10_2 = L12_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.update = L8_2
  L8_2 = override_method
  L9_2 = L7_2.on_end_battle
  L10_2 = L11_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_end_battle = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_force_target
  L10_2 = L13_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_force_target = L8_2
  L8_2 = override_method
  L9_2 = L7_2.do_die
  L10_2 = L10_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.do_die = L8_2
  L8_2 = override_method
  L9_2 = L7_2.hurt
  L10_2 = L15_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.hurt = L8_2
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L7_2.def
  L10_2 = {}
  L10_2.skelet = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.def = L8_2
  L9_2 = L7_2
  L8_2 = L7_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L4_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = {}
  L9_2 = A1_2.position
  L9_2 = L9_2[1]
  L10_2 = L7_2.direction
  L10_2 = L10_2 * A2_2
  L10_2 = L10_2 * 50
  L9_2 = L9_2 + L10_2
  L10_2 = A1_2.position
  L10_2 = L10_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = L3_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L7_2
  L12_2 = L8_2
  L13_2 = L3_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L7_2
  L9_2 = L7_2.hide_hp_at_start
  L9_2(L10_2)
  L9_2 = override_method
  L10_2 = L7_2.get_hp_bar_visible
  L11_2 = L14_1
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.get_hp_bar_visible = L9_2
  L10_2 = L7_2
  L9_2 = L7_2.add_hide_hp
  L9_2(L10_2)
  L9_2 = Defs
  L9_2 = L9_2.buffs
  L9_2 = L9_2.by_id
  L10_2 = A0_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[3]
  L9_2 = L9_2[L10_2]
  L10_2 = Buff
  L10_2 = L10_2.create
  L11_2 = L9_2
  L12_2 = L7_2
  L13_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L12_2 = L7_2
  L11_2 = L7_2.add_buff
  L13_2 = L10_2
  L14_2 = L3_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = table
  L11_2 = L11_2.insert
  L12_2 = L3_2.summon_mobs
  L13_2 = L7_2
  L11_2(L12_2, L13_2)
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L5_2 = -L5_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = #L3_2
    if 0 < L4_2 then
      L4_2 = #L3_2
      if 1 < L4_2 then
        L4_2 = L2_2.battle
        L4_2 = L4_2.rand
        L6_2 = L4_2
        L5_2 = L4_2.random
        L7_2 = 1
        L8_2 = #L3_2
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L6_2 = L3_2[L5_2]
        L7_2 = L16_1
        L8_2 = A1_2
        L9_2 = L6_2
        L10_2 = 1
        L7_2(L8_2, L9_2, L10_2)
        L7_2 = table
        L7_2 = L7_2.remove
        L8_2 = L3_2
        L9_2 = L5_2
        L7_2(L8_2, L9_2)
        L8_2 = L4_2
        L7_2 = L4_2.random
        L9_2 = 1
        L10_2 = #L3_2
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L5_2 = L7_2
        L6_2 = L3_2[L5_2]
        L7_2 = L16_1
        L8_2 = A1_2
        L9_2 = L6_2
        L10_2 = 1
        L7_2(L8_2, L9_2, L10_2)
      else
        L4_2 = L3_2[1]
        L5_2 = L16_1
        L6_2 = A1_2
        L7_2 = L4_2
        L8_2 = 1
        L5_2(L6_2, L7_2, L8_2)
        L5_2 = L16_1
        L6_2 = A1_2
        L7_2 = L4_2
        L8_2 = -1
        L5_2(L6_2, L7_2, L8_2)
      end
    end
  end
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A2_2
    L4_2 = A2_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.target
      if A2_2 ~= L4_2 then
        L4_2 = A2_2.def
        L4_2 = L4_2.no_retraction
        if not L4_2 then
          L5_2 = A2_2
          L4_2 = A2_2.is_invulnerable
          L4_2 = L4_2(L5_2)
          if not L4_2 then
            L4_2 = A1_2.unit
            L5_2 = Defs
            L5_2 = L5_2.buffs
            L5_2 = L5_2.by_id
            L6_2 = L1_1
            L5_2 = L5_2[L6_2]
            L6_2 = Buff
            L6_2 = L6_2.check_add_buff
            L7_2 = L4_2.battle
            L7_2 = L7_2.rand
            L8_2 = L5_2
            L9_2 = A1_2.level
            L10_2 = A2_2
            L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
            if L6_2 then
              L8_2 = L2_1.create
              L9_2 = L5_2
              L10_2 = A2_2
              L11_2 = A1_2.target
              L12_2 = 70
              L13_2 = A1_2.target
              L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
              L10_2 = A2_2
              L9_2 = A2_2.add_buff
              L11_2 = L8_2
              L12_2 = L4_2
              L9_2(L10_2, L11_2, L12_2)
            end
          end
        end
      end
    end
  end
end

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.is_finished
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroWitch_pasv
    L4_2 = L3_2.timer
    L4_2 = L4_2 - A2_2
    L3_2.timer = L4_2
    L4_2 = L3_2.timer
    if L4_2 <= 0 then
      L4_2 = A1_2.battle
      L5_2 = L4_2
      L4_2 = L4_2.foreach_alive_unit
      L7_2 = L3_2
      L6_2 = L3_2.affected_camp
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
      L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
      for L7_2 in L4_2, L5_2, L6_2 do
        if L7_2 == A1_2 then
        else
          L8_2 = L7_2.buff_effects
          L8_2 = L8_2.fear
          if L8_2 then
            L9_2 = L3_2
            L8_2 = L3_2.take_effect_on
            L10_2 = L7_2
            L11_2 = A1_2
            L8_2(L9_2, L10_2, L11_2)
          end
        end
      end
      L4_2 = L3_2.timer
      L5_2 = L3_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[1]
      L4_2 = L4_2 + L5_2
      L3_2.timer = L4_2
    end
  end
end

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroWitch_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L21_1 = hero
L22_1 = override_method
L23_1 = hero
L23_1 = L23_1.reset
L24_1 = L4_1
L22_1 = L22_1(L23_1, L24_1)
L21_1.reset = L22_1
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroWitch_ult
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_buff
  L24_1 = L21_1.def
  L24_1 = L24_1.script_args
  L24_1 = L24_1[1]
  L22_1(L23_1, L24_1)
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L3_1[L25_1]
  L25_1 = L25_1.sp1_goal
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.take_effect_at
  L24_1 = L6_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_at = L22_1
  L22_1 = override_method
  L23_1 = L21_1.take_effect_on
  L24_1 = L5_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.take_effect_on = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroWitch_atk2
if L22_1 then
  L23_1 = hero
  L24_1 = L23_1
  L23_1 = L23_1.register_additional_skelet
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L3_1[L25_1]
  L25_1 = L25_1.clone_skelet
  L26_1 = {}
  L27_1 = "Death"
  L28_1 = "Birth"
  L29_1 = "Idle"
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L26_1[3] = L29_1
  L23_1(L24_1, L25_1, L26_1)
  L23_1 = hero
  L24_1 = {}
  L23_1.summon_mobs = L24_1
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_die
  L26_1 = L9_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_die = L24_1
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_delay_damage
  L26_1 = L7_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_delay_damage = L24_1
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_buff
  L25_1 = L22_1.def
  L25_1 = L25_1.script_args
  L25_1 = L25_1[3]
  L23_1(L24_1, L25_1)
  L23_1 = override_method
  L24_1 = L22_1.do_attack
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.do_attack = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroWitch_atk3
if L23_1 then
  L25_1 = L23_1
  L24_1 = L23_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L3_1[L27_1]
  L27_1 = L27_1.sp3_goal
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
  L24_1 = override_method
  L25_1 = L23_1.take_effect_on
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.take_effect_on = L24_1
end
L24_1 = hero
L24_1 = L24_1.skills
L24_1 = L24_1.HeroWitch_pasv
if L24_1 then
  L24_1.timer = 0
  L25_1 = hero
  L26_1 = override_method
  L27_1 = hero
  L27_1 = L27_1.update
  L28_1 = L19_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.update = L26_1
end
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroWitch_pasv2
if L25_1 then
  L26_1 = override_method
  L27_1 = L21_1.power
  L28_1 = L20_1
  L26_1 = L26_1(L27_1, L28_1)
  L21_1.power = L26_1
end
