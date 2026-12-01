local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 500
L1_1 = 0.007
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)
L3_1 = 39

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = L1_1
  L2_2 = 300 / L2_2
  L3_2 = A1_2.start_x
  L4_2 = A1_2.position
  L4_2 = L4_2[1]
  L5_2 = L0_1
  L6_2 = A1_2.direction
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 - L5_2
  L5_2 = A1_2.start_x
  L4_2 = L4_2 - L5_2
  L4_2 = L4_2 * L2_2
  L3_2 = L3_2 + L4_2
  L4_2 = {}
  L5_2 = L3_2
  L6_2 = A1_2.position
  L6_2 = L6_2[2]
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = A1_2.unit
  L5_2 = L5_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = A1_2.affect_camp
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L9_2 = L8_2.buff_effects
    L9_2 = L9_2.untargetable
    if L9_2 then
    else
      L9_2 = Engine
      L9_2 = L9_2.calc_distance_linear
      L10_2 = L8_2.position
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 < 50 then
        L10_2 = A1_2.wave_affected_units
        L10_2 = L10_2[L8_2]
        if not L10_2 then
          L10_2 = Buff
          L10_2 = L10_2.create
          L11_2 = Defs
          L11_2 = L11_2.buffs
          L11_2 = L11_2.by_id
          L12_2 = L3_1
          L11_2 = L11_2[L12_2]
          L12_2 = L8_2
          L13_2 = nil
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = L8_2
          L11_2 = L8_2.add_buff
          L13_2 = L10_2
          L14_2 = L8_2
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A1_2.p_relic
          L12_2 = L11_2
          L11_2 = L11_2.do_damage
          L13_2 = L8_2
          L14_2 = A1_2.dmg_data
          L11_2(L12_2, L13_2, L14_2)
          L11_2 = A1_2.wave_affected_units
          L11_2[L8_2] = true
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = -15
  L3_2 = -100
  L4_2 = {}
  L5_2 = L0_1
  L5_2 = L3_2 + L5_2
  L6_2 = L2_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = A1_2.opp_camp
  L5_2.affected_camp = L6_2
  L5_2.effect = "HeroBlue_epic_1#animation_HeroBlue_epic_1_sp1_wave"
  L5_2.interval = 0.1
  L5_2.time = 3
  L5_2.position = L4_2
  L5_2.effect_scale = 0.1
  L5_2.z = 5
  L6_2 = {}
  L7_2 = Constants
  L7_2 = L7_2.damage_type
  L7_2 = L7_2.holy
  L6_2.damage_type = L7_2
  L6_2.field = "hp"
  L7_2 = A1_2.source
  L6_2.source = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.amount = L7_2
  L7_2 = {}
  L7_2.direction = 1
  L8_2 = {}
  L9_2 = L1_1
  L10_2 = 0
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.velocity = L8_2
  L8_2 = {}
  L9_2 = L3_2 + 800
  L10_2 = L2_2
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.end_position = L8_2
  L7_2.start_x = L3_2
  L8_2 = A1_2.source
  L7_2.caster = L8_2
  L7_2.dmg_data = L6_2
  L7_2.p_relic = A1_2
  L8_2 = L2_1.create
  L9_2 = A1_2.source
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = {}
  L8_2.wave_affected_units = L9_2
  L9_2 = override_method
  L10_2 = L8_2.take_effect_at
  L11_2 = L4_1
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.take_effect_at = L9_2
  L9_2 = A1_2.battle
  L10_2 = L9_2
  L9_2 = L9_2.add_area
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = A1_2
    L4_2 = A1_2.activate
    L4_2(L5_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = 4
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroExorcist_smoke
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Ghost_explosion
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroBlue_epic_1_sp1_wave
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
L11_1 = L11_1.on_unit_die
L12_1 = L6_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_unit_die = L10_1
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
