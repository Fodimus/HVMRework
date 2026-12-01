local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2)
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

function L2_1(A0_2, A1_2, A2_2)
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
    L5_2 = A1_2.caster
    L4_2.source = L5_2
    L5_2 = A1_2.p_relic
    L6_2 = L5_2
    L5_2 = L5_2.get_arg0
    L5_2 = L5_2(L6_2)
    L4_2.amount = L5_2
    L5_2 = A1_2.p_relic
    L6_2 = L5_2
    L5_2 = L5_2.do_damage
    L7_2 = A2_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
    L5_2 = Buff
    L5_2 = L5_2.create
    L6_2 = A1_2.p_relic
    L6_2 = L6_2.relic_def
    L6_2 = L6_2.skill
    L6_2 = L6_2.buff
    L7_2 = A2_2
    L8_2 = A1_2.caster
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L7_2 = A2_2
    L6_2 = A2_2.add_buff
    L8_2 = L5_2
    L9_2 = A1_2.caster
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle
  L3_2 = A1_2.position
  L3_2 = L3_2[2]
  L3_2 = 40 + L3_2
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = 0
  L6_2 = L3_2 - 30
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = A1_2.position
  L6_2 = L6_2[1]
  L7_2 = L3_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = A0_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L4_2
  L6_2.effect = "animation_HeroWanderer_epic_5_sp3_tornado"
  L6_2.effect_scale = 0.1
  L6_2.interval = 0
  L6_2.time = 4
  L6_2.z = 5
  L6_2.reflection = true
  L7_2 = {}
  L8_2 = {}
  L9_2 = 300
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.velocity = L8_2
  L7_2.start_position = L4_2
  L7_2.end_position = L5_2
  L7_2.aoe = 50
  L8_2 = A0_2.source
  L7_2.caster = L8_2
  L7_2.p_relic = A0_2
  L8_2 = L0_1.create
  L9_2 = A0_2.source
  L10_2 = L6_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = override_method
  L10_2 = L8_2.take_effect_at
  L11_2 = L1_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_at = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_on
  L11_2 = L2_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_on = L9_2
  L8_2.triggered_unit = A1_2
  L10_2 = L2_2
  L9_2 = L2_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.opp_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = L6_2.config
    L7_2 = L7_2.relic_untargetable
    if L7_2 then
    else
      L8_2 = L6_2
      L7_2 = L6_2.is_out_of_view
      L7_2 = L7_2(L8_2)
      if L7_2 then
      else
        L7_2 = L6_2.def
        L7_2 = L7_2.unit_type
        L8_2 = Constants
        L8_2 = L8_2.unit_type
        L8_2 = L8_2.hero
        if L7_2 == L8_2 then
          L7_2 = L6_2.config
          L7_2 = L7_2.is_summoned
          if not L7_2 then
            L7_2 = table
            L7_2 = L7_2.insert
            L8_2 = L1_2
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
          else
            L7_2 = table
            L7_2 = L7_2.insert
            L8_2 = L2_2
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
          end
        else
          L7_2 = table
          L7_2 = L7_2.insert
          L8_2 = L2_2
          L9_2 = L6_2
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  L3_2 = L1_2
  L4_2 = L2_2
  return L3_2, L4_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A1_2.relic_tick_time = 0.1
  L2_2 = A1_2.enemy_heroes
  if L2_2 then
    L2_2 = A1_2.enemy_monsters
    if L2_2 then
      goto lbl_13
    end
  end
  L2_2 = L4_1
  L3_2 = A1_2
  L2_2, L3_2 = L2_2(L3_2)
  A1_2.enemy_monsters = L3_2
  A1_2.enemy_heroes = L2_2
  ::lbl_13::
  L3_2 = A1_2
  L2_2 = A1_2.get_random_target
  L4_2 = A1_2.enemy_heroes
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L5_2 = A1_2
    L4_2 = A1_2.get_random_target
    L6_2 = A1_2.enemy_monsters
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L3_2 = L5_2
    L2_2 = L4_2
    if not L2_2 then
      return
    else
      L4_2 = table
      L4_2 = L4_2.remove
      L5_2 = A1_2.enemy_monsters
      L6_2 = L3_2
      L4_2(L5_2, L6_2)
    end
  else
    L4_2 = table
    L4_2 = L4_2.remove
    L5_2 = A1_2.enemy_heroes
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
  L4_2 = L3_1
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.relic_tick_time
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.relic_def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  A1_2._limit = L2_2
  A1_2.relic_tick_time = 15
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroNightKing_sp3_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroWanderer_epic_5_sp3_tornado"
  L3_2(L4_2, L5_2)
end

L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.update
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.update = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.apply
L12_1 = L5_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.apply = L10_1
L9_1 = he_relic
L10_1 = override_method
L11_1 = he_relic
L11_1 = L11_1.put_in_battle
L12_1 = L7_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.put_in_battle = L10_1
