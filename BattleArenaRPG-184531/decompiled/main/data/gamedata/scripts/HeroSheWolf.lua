local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = 2
L1_1 = 1400
L2_1 = 5019
L3_1 = require
L4_1 = "model.battle.buffs.defend"
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.sp3_goal = "HeroSheWolf_sp3_goal"
L4_1.HeroSheWolf = L5_1
L5_1 = {}
L5_1.sp3_goal = "HeroSheWolf_epic_1_sp3_goal"
L4_1.HeroSheWolf_epic_1 = L5_1
L5_1 = {}
L5_1.sp3_goal = "HeroSheWolf_epic_2_sp3_goal"
L4_1.HeroSheWolf_epic_2 = L5_1
L5_1 = {}
L5_1.sp3_goal = "HeroSheWolf_epic_3_sp3_goal"
L4_1.HeroSheWolf_epic_3 = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSheWolf_atk3
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L4_1[L2_2]
    L8_2 = L8_2.sp3_goal
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L4_1[L2_2]
    L7_2 = L7_2.sp3_goal
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  return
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
  L6_2 = L6_2.HeroSheWolf_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.base_value
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.skills
    L6_2 = L6_2.HeroSheWolf_pasv2
    L8_2 = L6_2
    L7_2 = L6_2.take_effect_on
    L9_2 = A2_2
    L10_2 = A1_2.unit
    L7_2(L8_2, L9_2, L10_2)
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2.step = 0
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L5_2 = L2_1
  L4_2 = L4_2[L5_2]
  L5_2 = L3_1.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = {}
  L3_2.affected_units = L6_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = A1_2.attack_counter
  if L4_2 == 1 then
    L4_2 = A1_2.unit
    L4_2._ult_casting = true
  else
    L4_2 = A1_2.unit
    L5_2 = L4_2.step
    L6_2 = L1_1
    L5_2 = L5_2 - L6_2
    L4_2.step = L5_2
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unit
  L2_2._ult_casting = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.affected_units = L3_2
  L2_2 = A1_2.unit
  L2_2.step = 0
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSheWolf_ult
  L4_2 = A1_2.current_skill
  if L4_2 then
    L4_2 = A1_2.current_skill
    if L4_2 == L3_2 then
      L4_2 = A1_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.finish
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L4_2 = L4_2._ult_casting
  if L4_2 then
    L4_2 = A1_2.def
    L5_2 = A1_2.unit
    L5_2 = L5_2.direction
    L6_2 = A1_2.unit
    L6_2 = L6_2.position
    L7_2 = A1_2.unit
    L8_2 = A1_2.unit
    L8_2 = L8_2.step
    L8_2 = L8_2 + 50
    L7_2.step = L8_2
    L7_2 = {}
    L8_2 = L6_2[1]
    L9_2 = A1_2.unit
    L9_2 = L9_2.step
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L4_2.x_shift
    L9_2 = L9_2 * L5_2
    L8_2 = L8_2 + L9_2
    L9_2 = L6_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L8_2 = L7_2[1]
    if not (L8_2 < 0) then
      L8_2 = L7_2[1]
      L9_2 = A1_2.unit
      L9_2 = L9_2.battle
      L9_2 = L9_2.stage_rect
      L9_2 = L9_2.maxX
      if not (L8_2 > L9_2) then
        L8_2 = A1_2.unit
        L8_2 = L8_2.battle
        L9_2 = L8_2
        L8_2 = L8_2.foreach_alive_unit
        L11_2 = A1_2
        L10_2 = A1_2.affected_camp
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
        L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
        for L11_2 in L8_2, L9_2, L10_2 do
          L12_2 = L11_2.buff_effects
          L12_2 = L12_2.untargetable
          if L12_2 then
          else
            L12_2 = A1_2.unit
            L12_2 = L12_2.affected_units
            L13_2 = L12_2[L11_2]
            if not L13_2 then
              L13_2 = Engine
              L13_2 = L13_2.calc_distance_linear
              L14_2 = L11_2.position
              L15_2 = L7_2
              L13_2 = L13_2(L14_2, L15_2)
              L14_2 = A1_2.min_range
              if L13_2 >= L14_2 then
                L14_2 = A1_2.def
                L14_2 = L14_2.aoe_radius
                if L13_2 <= L14_2 then
                  L12_2[L11_2] = true
                  L15_2 = A1_2
                  L14_2 = A1_2.take_effect_on
                  L16_2 = L11_2
                  L17_2 = A1_2.unit
                  L14_2(L15_2, L16_2, L17_2)
                end
              end
            end
          end
        end
      end
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L14_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.position
  L6_2 = {}
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L10_2 = A1_2
  L9_2 = A1_2.affected_camp
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L9_2(L10_2)
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    L11_2 = Engine
    L11_2 = L11_2.vec_sub
    L12_2 = L10_2.position
    L13_2 = L5_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2[1]
    L13_2 = L4_2.direction
    L12_2 = L12_2 * L13_2
    L11_2[1] = L12_2
    L12_2 = A1_2.test_point_in_shape
    L13_2 = L11_2
    L14_2 = false
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L10_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = #L6_2
  L7_2 = L7_2 == 1
  A1_2.dmg_improved = L7_2
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A1_2
    L12_2 = A1_2.take_effect_on
    L14_2 = L11_2
    L15_2 = L4_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.dmg_improved
  if L6_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L4_2 = L4_2 * L6_2
  end
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.state
  L4_2 = Constants
  L4_2 = L4_2.unit_state
  L4_2 = L4_2.dying
  if L3_2 == L4_2 then
    L3_2 = A1_2.need_cast_pasv
    if L3_2 then
      L3_2 = A1_2.dying_timer
      if not L3_2 then
        L3_2 = L0_1
        A1_2.dying_timer = L3_2
      end
      L3_2 = A1_2.dying_timer
      L3_2 = L3_2 - A2_2
      A1_2.dying_timer = L3_2
      L3_2 = A1_2.dying_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroSheWolf_pasv
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L6_2 = A1_2.position
        L4_2(L5_2, L6_2)
        L5_2 = A1_2
        L4_2 = A1_2.show_skill
        L6_2 = L3_2.def
        L6_2 = L6_2.id
        L4_2(L5_2, L6_2)
        A1_2.dying_timer = nil
        A1_2.need_cast_pasv = nil
      end
    end
  else
    A1_2.dying_timer = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L18_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A1_2
  L2_2 = A1_2.check_alive_ally
  L2_2 = L2_2(L3_2)
  A1_2.need_cast_pasv = L2_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L5_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroSheWolf_ult
if L19_1 then
  L21_1 = L19_1
  L20_1 = L19_1.register_additional_buff
  L22_1 = L2_1
  L20_1(L21_1, L22_1)
  L20_1 = override_method
  L21_1 = L19_1.start
  L22_1 = L9_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.start = L20_1
  L20_1 = override_method
  L21_1 = L19_1.take_effect_at
  L22_1 = L10_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.take_effect_at = L20_1
  L20_1 = override_method
  L21_1 = L19_1.update
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.update = L20_1
  L20_1 = override_method
  L21_1 = L19_1.finish
  L22_1 = L11_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.finish = L20_1
  L20_1 = override_method
  L21_1 = L19_1.select_target
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.select_target = L20_1
  L20_1 = override_method
  L21_1 = L19_1.calc_events_multiplier
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.calc_events_multiplier = L20_1
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.on_end_battle
  L23_1 = L12_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.on_end_battle = L21_1
end
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroSheWolf_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.take_effect_at
  L23_1 = L15_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_at = L21_1
  L21_1 = override_method
  L22_1 = L20_1.power
  L23_1 = L16_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.power = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroSheWolf_atk3
if L21_1 then
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L4_1[L25_1]
  L25_1 = L25_1.sp3_goal
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroSheWolf_pasv
if L22_1 then
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.set_death_action
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.set_death_action = L24_1
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.update
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.update = L24_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroSheWolf_pasv2
if L23_1 then
  L24_1 = override_method
  L25_1 = L19_1.power
  L26_1 = L7_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.power = L24_1
  L24_1 = override_method
  L25_1 = L19_1.take_effect_on
  L26_1 = L8_1
  L24_1 = L24_1(L25_1, L26_1)
  L19_1.take_effect_on = L24_1
end
