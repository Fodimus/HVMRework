local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1
L0_1 = 683
L1_1 = 1537
L2_1 = 165
L3_1 = 0.8666
L4_1 = 0.6
L5_1 = {}
L6_1 = {}
L6_1.holo_skelet = "HeroYaga_sp2_holo"
L6_1.atk_goal = "HeroYaga_atk_goal"
L6_1.sp3_impact = "HeroYaga_sp3_goal"
L5_1.HeroYaga = L6_1
L6_1 = {}
L6_1.holo_skelet = "HeroYaga_sp2_holo_epic_1"
L6_1.atk_goal = "HeroYaga_epic_1_atk_goal"
L6_1.sp3_impact = "HeroYaga_epic_1_sp3_goal"
L5_1.HeroYaga_epic_1 = L6_1
L6_1 = {}
L6_1.holo_skelet = "HeroYaga_sp2_holo_epic_2"
L6_1.atk_goal = "HeroYaga_epic_2_atk_goal"
L6_1.sp3_impact = "HeroYaga_sp3_goal"
L5_1.HeroYaga_epic_2 = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroYaga_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L5_1[L2_2]
    L8_2 = L8_2.atk_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L5_1[L2_2]
    L7_2 = L7_2.atk_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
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
  L6_2 = L6_2.HeroYaga_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.buff_effects
  L3_2 = L3_2.ult_interrupt
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.buff_list
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.isHeroYagaCurse
      if L8_2 then
        L9_2 = A1_2
        L8_2 = A1_2.set_mp
        L10_2 = A1_2.mp
        L12_2 = A2_2
        L11_2 = A2_2.get_cost_mp
        L11_2 = L11_2(L12_2)
        L12_2 = A1_2.attribs
        L12_2 = L12_2.REDUCE_ENERGY_CONSUMPTION
        L12_2 = L12_2 / 100
        L12_2 = 1 - L12_2
        L11_2 = L11_2 * L12_2
        L10_2 = L10_2 - L11_2
        L8_2(L9_2, L10_2)
        L9_2 = A1_2
        L8_2 = A1_2.remove_buff
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L9_2 = A1_2
        L8_2 = A1_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.HeroYaga_sp1_goal
        L10_2.def = L11_2
        L8_2(L9_2, L10_2)
        L8_2 = true
        return L8_2
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroYaga_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroYaga_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = A1_2
  L4_2 = A0_2
  L5_2 = A1_2
  return L4_2(L5_2)
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = Defs
  L3_2 = L3_2.buffs
  L3_2 = L3_2.by_id
  L4_2 = L0_1
  L3_2 = L3_2[L4_2]
  L4_2 = A0_2.skills
  L4_2 = L4_2.HeroYaga_pasv2
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2
    L7_2 = {}
    L8_2 = L4_2.def
    L8_2 = L8_2.script_args
    L8_2 = L8_2[1]
    L7_2.MAGIC_RESISTANCE = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2 = L5_2
  end
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = A1_2
  L8_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_added
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_added = L6_2
  L5_2.isHeroYagaCurse = true
  L6_2 = A2_2.target_method_override
  L6_2 = L6_2[A1_2]
  if not L6_2 then
    L6_2 = override_method
    L7_2 = A1_2.is_ult_interrupted
    L8_2 = L8_1
    L6_2 = L6_2(L7_2, L8_2)
    A1_2.is_ult_interrupted = L6_2
    L6_2 = table
    L6_2 = L6_2.insert
    L7_2 = A2_2.target_method_override
    L8_2 = A1_2
    L6_2(L7_2, L8_2)
  end
  L7_2 = A1_2
  L6_2 = A1_2.add_buff
  L8_2 = L5_2
  L9_2 = A0_2
  L6_2(L7_2, L8_2, L9_2)
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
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
      L6_2 = A1_2.affected_unit
      L6_2 = L6_2[A2_2]
      if L6_2 then
        L7_2 = A2_2
        L6_2 = A2_2.remove_buff
        L8_2 = A1_2.affected_unit
        L8_2 = L8_2[A2_2]
        L6_2(L7_2, L8_2)
      end
      L6_2 = L11_1
      L7_2 = L5_2
      L8_2 = A2_2
      L9_2 = A1_2
      L6_2(L7_2, L8_2, L9_2)
    end
  end
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.is_death_with_effect
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.set_action
    L4_2 = A1_2.explosion
    if L4_2 then
      L4_2 = "Death2"
      if L4_2 then
        goto lbl_12
      end
    end
    L4_2 = "Death"
    ::lbl_12::
    L5_2 = false
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L3_2 = A1_2
    L2_2 = A1_2.reset_action
    L2_2(L3_2)
  end
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L16_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2.timer
  L3_2 = L3_2 + A2_2
  A1_2.timer = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.is_alive
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.check_alive_ally
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.do_die
      L3_2(L4_2)
    else
      L3_2 = A1_2.timer
      L4_2 = A1_2.mDuration
      if L3_2 >= L4_2 then
        L3_2 = A1_2.last_cast
        if not L3_2 then
          A1_2.last_cast = true
          L4_2 = A1_2
          L3_2 = A1_2.do_die
          L3_2(L4_2)
      end
      else
        L3_2 = A1_2.timer
        L4_2 = L3_1
        if L3_2 >= L4_2 then
          L3_2 = A1_2.last_cast
          if not L3_2 then
            L3_2 = A1_2.battle
            L4_2 = L3_2
            L3_2 = L3_2.foreach_alive_unit
            L5_2 = A1_2.opp_camp
            L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
            for L6_2 in L3_2, L4_2, L5_2 do
              L7_2 = Engine
              L7_2 = L7_2.calc_distance_sq
              L8_2 = L6_2.position
              L9_2 = A1_2.position
              L7_2 = L7_2(L8_2, L9_2)
              L7_2 = L7_2 ^ 0.5
              L8_2 = A1_2.skills
              L8_2 = L8_2.HeroYaga_sp2_holo_atk
              L9_2 = L8_2.def
              L9_2 = L9_2.aoe_radius
              if L7_2 < L9_2 then
                L10_2 = L8_2
                L9_2 = L8_2.take_effect_at
                L11_2 = A1_2.target_position
                L9_2(L10_2, L11_2)
                A1_2.last_cast = true
                A1_2.explosion = true
                L10_2 = A1_2
                L9_2 = A1_2.do_die
                L9_2(L10_2)
                break
              end
            end
            L3_2 = A0_2
            L4_2 = A1_2
            L5_2 = A2_2
            L3_2(L4_2, L5_2)
        end
        else
          L3_2 = A0_2
          L4_2 = A1_2
          L5_2 = A2_2
          L3_2(L4_2, L5_2)
        end
      end
    end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.power
  return L4_2
end

function L19_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.skills
  L2_2 = L2_2.HeroYaga_atk2
  L3_2 = A0_2.def
  L3_2 = L3_2.skelet
  L3_2 = L5_1[L3_2]
  L3_2 = L3_2.holo_skelet
  L4_2 = {}
  L5_2 = L1_1
  L4_2.id = L5_2
  L5_2 = L2_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.level = L5_2
  L5_2 = A0_2.stars
  L4_2.stars = L5_2
  L5_2 = A0_2.rank
  L4_2.rank = L5_2
  L5_2 = A0_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.relic_untargetable = true
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L6_2 = A0_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A0_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A0_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.passive_skill_list = L7_2
  L7_2 = {}
  L6_2.aura_skill_list = L7_2
  L7_2 = {}
  L6_2.negative_aura_skill_list = L7_2
  L7_2 = L2_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.mDuration = L7_2
  L6_2.timer = 0
  L8_2 = L2_2
  L7_2 = L2_2.power
  L9_2 = A0_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.power = L7_2
  L6_2.target_position = A1_2
  L7_2 = L6_2.skills
  L7_2 = L7_2.HeroYaga_sp2_holo_atk
  if L7_2 then
    L8_2 = override_method
    L9_2 = L7_2.power
    L10_2 = L18_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.power = L8_2
  end
  L8_2 = common
  L8_2 = L8_2.wraptable
  L9_2 = L6_2.def
  L10_2 = {}
  L10_2.skelet = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L6_2.def = L8_2
  L9_2 = L6_2
  L8_2 = L6_2.change_unit_skeleton
  L10_2 = 1
  L11_2 = L3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L9_2 = L2_1
  L8_2 = L8_2[L9_2]
  L10_2 = L6_2
  L9_2 = L6_2.add_buff
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.summon_unit
  L11_2 = L6_2
  L12_2 = A1_2
  L13_2 = A0_2
  L14_2 = "Birth"
  L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
  L10_2 = L6_2
  L9_2 = L6_2.hide_hp_at_start
  L9_2(L10_2)
  L9_2 = override_method
  L10_2 = L6_2.get_hp_bar_visible
  L11_2 = L16_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.get_hp_bar_visible = L9_2
  L10_2 = L6_2
  L9_2 = L6_2.add_hide_hp
  L9_2(L10_2)
  L9_2 = override_method
  L10_2 = L6_2.process_ai
  L11_2 = L15_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.process_ai = L9_2
  L9_2 = override_method
  L10_2 = L6_2.update
  L11_2 = L17_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.update = L9_2
  L9_2 = override_method
  L10_2 = L6_2.on_end_battle
  L11_2 = L14_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.on_end_battle = L9_2
  L9_2 = override_method
  L10_2 = L6_2.set_death_action
  L11_2 = L13_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.set_death_action = L9_2
  L9_2 = override_method
  L10_2 = L6_2.is_invulnerable
  L11_2 = L19_1
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.is_invulnerable = L9_2
  return L6_2
end

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.battle
  L3_2 = L3_2.rand
  L4_2 = L2_2.battle
  L4_2 = L4_2.stage_rect
  L4_2 = L4_2.maxX
  L5_2 = 1
  L6_2 = 3
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    if L2_2 then
      L9_2 = {}
      L11_2 = L3_2
      L10_2 = L3_2.random
      L12_2 = 100
      L13_2 = L4_2 - 100
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L2_2.position
      L11_2 = L11_2[2]
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L10_2 = L20_1
      L11_2 = L2_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L22_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.thrown_units
  L4_2 = #L4_2
  if L4_2 < 1 then
    return
  end
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.thrown_units
    L9_2 = L9_2[L8_2]
    L10_2 = L9_2.knock_up_time
    if L10_2 <= 0 then
      L11_2 = L9_2
      L10_2 = L9_2.take_damage
      L12_2 = {}
      L14_2 = A1_2
      L13_2 = A1_2.power
      L13_2 = L13_2(L14_2)
      L12_2.amount = L13_2
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.magic
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L13_2 = A1_2.unit
      L12_2.source = L13_2
      L10_2(L11_2, L12_2)
      L11_2 = L9_2
      L10_2 = L9_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L14_2 = A1_2.unit
      L14_2 = L14_2.def
      L14_2 = L14_2.skelet
      L14_2 = L5_1[L14_2]
      L14_2 = L14_2.sp3_impact
      L13_2 = L13_2[L14_2]
      L12_2.def = L13_2
      L10_2(L11_2, L12_2)
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = A1_2.thrown_units
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
    end
  end
end

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L8_2 = A1_2
  L7_2 = A1_2.affected_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L7_2(L8_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L6_2 = common
  L6_2 = L6_2.filter
  L7_2 = L5_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L4_2
    L1_3 = A0_3 ~= L1_3
    return L1_3
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = #L5_2
  if L6_2 < 1 then
    return
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L5_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.def
    L2_3 = L2_3.role
    L3_3 = A1_3.def
    L3_3 = L3_3.role
    if L2_3 == L3_3 then
      L2_3 = A0_3.unit_id
      if L2_3 then
        L2_3 = A1_3.unit_id
        if L2_3 then
          L2_3 = A0_3.unit_id
          L3_3 = A1_3.unit_id
          L2_3 = L2_3 < L3_3
          return L2_3
      end
      else
        L2_3 = A0_3.def
        L2_3 = L2_3.id
        L3_3 = A1_3.def
        L3_3 = L3_3.id
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    else
      L2_3 = A0_3.def
      L2_3 = L2_3.role
      L3_3 = Constants
      L3_3 = L3_3.unit_role
      L3_3 = L3_3.tank
      L2_3 = L2_3 == L3_3
      return L2_3
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L4_2.battle
  L8_2 = L8_2.rand
  L9_2 = 1
  L10_2 = L7_2
  L11_2 = 1
  for L12_2 = L9_2, L10_2, L11_2 do
    L13_2 = 1
    L14_2 = L5_2[L13_2]
    L14_2 = L14_2.def
    L14_2 = L14_2.role
    L15_2 = Constants
    L15_2 = L15_2.unit_role
    L15_2 = L15_2.tank
    if L14_2 ~= L15_2 then
      L15_2 = L8_2
      L14_2 = L8_2.random
      L16_2 = 1
      L17_2 = #L5_2
      L14_2 = L14_2(L15_2, L16_2, L17_2)
      L13_2 = L14_2
    end
    L14_2 = L5_2[L13_2]
    L16_2 = A1_2
    L15_2 = A1_2.take_effect_on
    L17_2 = L14_2
    L18_2 = L4_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = table
    L15_2 = L15_2.remove
    L16_2 = L5_2
    L17_2 = L13_2
    L15_2(L16_2, L17_2)
  end
end

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L8_2 = A2_2
    L7_2 = A2_2.is_stable
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L8_2 = A2_2
      L7_2 = A2_2.hurt
      L7_2(L8_2)
      L7_2 = {}
      L8_2 = 1
      L9_2 = 0
      L7_2[1] = L8_2
      L7_2[2] = L9_2
      L8_2 = A2_2.position
      L8_2 = L8_2[1]
      L9_2 = L4_2.position
      L9_2 = L9_2[1]
      if L8_2 == L9_2 then
        L8_2 = Engine
        L8_2 = L8_2.vec_normalize
        L9_2 = {}
        L10_2 = L4_2.direction
        L11_2 = 0
        L9_2[1] = L10_2
        L9_2[2] = L11_2
        L8_2 = L8_2(L9_2)
        L7_2 = L8_2
      else
        L8_2 = Engine
        L8_2 = L8_2.vec_normalize
        L9_2 = Engine
        L9_2 = L9_2.vec_comp_mult
        L10_2 = {}
        L11_2 = 1
        L12_2 = 0
        L10_2[1] = L11_2
        L10_2[2] = L12_2
        L11_2 = Engine
        L11_2 = L11_2.vec_sub
        L12_2 = A2_2.position
        L13_2 = L4_2.position
        L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2, L13_2)
        L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
        L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
        L7_2 = L8_2
      end
      L8_2 = L4_2.battle
      L8_2 = L8_2.stage_rect
      L8_2 = L8_2.maxX
      L9_2 = L7_2[1]
      if L9_2 == 1 then
        L9_2 = A2_2.position
        L9_2 = L9_2[1]
        L9_2 = L8_2 - L9_2
        if L9_2 then
          goto lbl_62
        end
      end
      L9_2 = A2_2.position
      L9_2 = L9_2[1]
      ::lbl_62::
      L9_2 = L9_2 - 75
      L11_2 = A2_2
      L10_2 = A2_2.knock_up
      L12_2 = L4_1
      L13_2 = Engine
      L13_2 = L13_2.vec_mult
      L14_2 = L7_2
      L15_2 = L9_2
      L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A1_2.thrown_units
      L12_2 = A2_2
      L10_2(L11_2, L12_2)
    end
  end
end

L25_1 = hero
L26_1 = override_method
L27_1 = hero
L27_1 = L27_1.reset
L28_1 = L6_1
L26_1 = L26_1(L27_1, L28_1)
L25_1.reset = L26_1
L25_1 = hero
L25_1 = L25_1.skills
L25_1 = L25_1.HeroYaga_ult
if L25_1 then
  L26_1 = {}
  L25_1.affected_unit = L26_1
  L26_1 = {}
  L25_1.target_method_override = L26_1
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_buff
  L28_1 = L0_1
  L26_1(L27_1, L28_1)
  L27_1 = L25_1
  L26_1 = L25_1.register_additional_effect
  L28_1 = Defs
  L28_1 = L28_1.effects
  L28_1 = L28_1.by_name
  L28_1 = L28_1.HeroYaga_sp1_goal
  L26_1(L27_1, L28_1)
  L26_1 = override_method
  L27_1 = L25_1.take_effect_on
  L28_1 = L12_1
  L26_1 = L26_1(L27_1, L28_1)
  L25_1.take_effect_on = L26_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroYaga_atk
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L5_1[L30_1]
  L30_1 = L30_1.atk_goal
  L29_1 = L29_1[L30_1]
  L27_1(L28_1, L29_1)
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroYaga_atk2
if L27_1 then
  L28_1 = hero
  L29_1 = L28_1
  L28_1 = L28_1.register_additional_unit
  L30_1 = L1_1
  L31_1 = {}
  L32_1 = "Death"
  L33_1 = "Damaged"
  L34_1 = "Birth"
  L35_1 = "atk"
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L31_1[3] = L34_1
  L31_1[4] = L35_1
  L28_1(L29_1, L30_1, L31_1)
  L28_1 = hero
  L29_1 = L28_1
  L28_1 = L28_1.register_additional_skelet
  L30_1 = hero
  L30_1 = L30_1.def
  L30_1 = L30_1.skelet
  L30_1 = L5_1[L30_1]
  L30_1 = L30_1.holo_skelet
  L31_1 = {}
  L32_1 = "Appear"
  L33_1 = "End"
  L34_1 = "Idle"
  L31_1[1] = L32_1
  L31_1[2] = L33_1
  L31_1[3] = L34_1
  L28_1(L29_1, L30_1, L31_1)
  L28_1 = override_method
  L29_1 = L27_1.take_effect_at
  L30_1 = L21_1
  L28_1 = L28_1(L29_1, L30_1)
  L27_1.take_effect_at = L28_1
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroYaga_atk3
if L28_1 then
  L29_1 = {}
  L28_1.thrown_units = L29_1
  L30_1 = L25_1
  L29_1 = L25_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L32_1 = hero
  L32_1 = L32_1.def
  L32_1 = L32_1.skelet
  L32_1 = L5_1[L32_1]
  L32_1 = L32_1.sp3_impact
  L31_1 = L31_1[L32_1]
  L29_1(L30_1, L31_1)
  L29_1 = override_method
  L30_1 = L28_1.take_effect_on
  L31_1 = L24_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_on = L29_1
  L29_1 = override_method
  L30_1 = L28_1.take_effect_at
  L31_1 = L23_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_at = L29_1
  L29_1 = override_method
  L30_1 = L28_1.update
  L31_1 = L22_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.update = L29_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroYaga_pasv2
if L29_1 then
  L30_1 = override_method
  L31_1 = L25_1.power
  L32_1 = L7_1
  L30_1 = L30_1(L31_1, L32_1)
  L25_1.power = L30_1
end
