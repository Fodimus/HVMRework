local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = 15
L1_1 = 0.1
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Engine
  L2_2 = L2_2.calc_distance_linear
  L3_2 = A1_2.triggered_unit
  L3_2 = L3_2.position
  L4_2 = A1_2.position
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.aoe
  if L2_2 <= L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.take_effect_on
    L5_2 = A1_2.triggered_unit
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.terminate
    L3_2(L4_2)
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = Constants
    L5_2 = L5_2.damage_type
    L5_2 = L5_2.holy
    L4_2.damage_type = L5_2
    L4_2.field = "hp"
    L5_2 = A1_2.source_relic
    L5_2 = L5_2.unit
    L4_2.source = L5_2
    L5_2 = A1_2.source_relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2.amount = L5_2
    L5_2 = A1_2.source_relic
    L6_2 = L5_2
    L5_2 = L5_2.do_damage
    L7_2 = A2_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = A1_2.source_relic
    L6_2 = L6_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L2_2.position
  L4_2 = L4_2[2]
  L5_2 = A1_2.position
  L5_2 = L5_2[2]
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = {}
  L6_2 = L2_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2 - 30
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A1_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L2_2.opp_camp
  L7_2.affected_camp = L8_2
  L7_2.position = L5_2
  L7_2.effect = "animation_HeroWanderer_epic_5_sp3_tornado"
  L7_2.effect_scale = 0.1
  L7_2.interval = 0
  L7_2.time = 4
  L7_2.z = 5
  L8_2 = 300
  L9_2 = L2_2.position
  L9_2 = L9_2[1]
  L10_2 = A1_2.position
  L10_2 = L10_2[1]
  if L9_2 > L10_2 then
    L7_2.reflection = false
    L8_2 = -300
  else
    L7_2.reflection = true
  end
  L9_2 = {}
  L10_2 = {}
  L11_2 = L8_2
  L12_2 = 0
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2.velocity = L10_2
  L9_2.start_position = L5_2
  L9_2.end_position = L6_2
  L9_2.aoe = 50
  L9_2.caster = L2_2
  L9_2.source_relic = A0_2
  L10_2 = L2_1.create
  L11_2 = L2_2
  L12_2 = L7_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_at
  L13_2 = L4_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_at = L11_2
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L10_2.triggered_unit = A1_2
  L12_2 = L3_2
  L11_2 = L3_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
end

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.buff_effects
  L3_2 = L3_2.enchanted
  L4_2 = A0_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A0_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.config
    L8_2 = L8_2.relic_untargetable
    if L8_2 then
    else
      L9_2 = L7_2
      L8_2 = L7_2.is_out_of_view
      L8_2 = L8_2(L9_2)
      if L8_2 then
      elseif L3_2 and L7_2 == A0_2 then
      else
        L8_2 = L7_2.config
        L8_2 = L8_2.is_boss
        if L8_2 then
        else
          L8_2 = L7_2.def
          L8_2 = L8_2.unit_type
          L9_2 = Constants
          L9_2 = L9_2.unit_type
          L9_2 = L9_2.hero
          if L8_2 == L9_2 then
            L8_2 = L7_2.config
            L8_2 = L8_2.is_summoned
            if not L8_2 then
              L8_2 = table
              L8_2 = L8_2.insert
              L9_2 = L1_2
              L10_2 = L7_2
              L8_2(L9_2, L10_2)
            else
              L8_2 = table
              L8_2 = L8_2.insert
              L9_2 = L2_2
              L10_2 = L7_2
              L8_2(L9_2, L10_2)
            end
          else
            L8_2 = table
            L8_2 = L8_2.insert
            L9_2 = L2_2
            L10_2 = L7_2
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_cast
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.need_cast
    if 0 < L3_2 then
      L3_2 = relic
      L3_2 = L3_2.timer
      if L3_2 < 0 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = relic
          L4_2 = L3_2
          L3_2 = L3_2.get_random_target
          L5_2 = relic
          L5_2 = L5_2.enemy_heroes
          L3_2, L4_2 = L3_2(L4_2, L5_2)
          if not L3_2 then
            L5_2 = relic
            L6_2 = L5_2
            L5_2 = L5_2.get_random_target
            L7_2 = relic
            L7_2 = L7_2.enemy_monsters
            L5_2, L6_2 = L5_2(L6_2, L7_2)
            L4_2 = L6_2
            L3_2 = L5_2
            if not L3_2 then
              return
            else
              L5_2 = table
              L5_2 = L5_2.remove
              L6_2 = relic
              L6_2 = L6_2.enemy_monsters
              L7_2 = L4_2
              L5_2(L6_2, L7_2)
            end
          else
            L5_2 = table
            L5_2 = L5_2.remove
            L6_2 = relic
            L6_2 = L6_2.enemy_heroes
            L7_2 = L4_2
            L5_2(L6_2, L7_2)
          end
          L5_2 = L6_1
          L6_2 = relic
          L7_2 = L3_2
          L5_2(L6_2, L7_2)
          L5_2 = relic
          L6_2 = relic
          L6_2 = L6_2.need_cast
          L6_2 = L6_2 - 1
          L5_2.need_cast = L6_2
          L5_2 = relic
          L6_2 = L1_1
          L5_2.timer = L6_2
        end
      else
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.timer
        L4_2 = L4_2 - A2_2
        L3_2.timer = L4_2
      end
    else
      L3_2 = relic
      L3_2.need_cast = nil
    end
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L7_1
  L4_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2)
  A0_2.enemy_monsters = L4_2
  A0_2.enemy_heroes = L3_2
  A0_2.timer = 0
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  A0_2.need_cast = L3_2
  L3_2 = override_method
  L4_2 = L2_2.do_delay_damage
  L5_2 = L8_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroWanderer_epic_5_sp3_tornado"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroNightKing_sp3_explosion
  L3_2(L4_2, L5_2)
end

L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.preload_resources
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.preload_resources = L12_1
L11_1 = relic
L12_1 = override_method
L13_1 = relic
L13_1 = L13_1.update
L14_1 = L3_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.update = L12_1
L11_1 = relic
L12_1 = {}
L13_1 = {}
L13_1.time = 0.5
L13_1.name = "wait"
L14_1 = {}
L14_1.time = 0
L14_1.name = "activate"
L14_1.on_start = L9_1
L12_1[1] = L13_1
L12_1[2] = L14_1
L11_1.stages = L12_1
