local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = 0.25
L1_1 = 1
L2_1 = require
L3_1 = "model.battle.area"
L2_1 = L2_1(L3_1)

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A2_2.unit
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 + L5_2
  L4_2 = L4_2 * 0.5
  L5_2 = {}
  L6_2 = A0_2[1]
  L7_2 = L4_2 - 30
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = L3_2.opp_camp
  L6_2.affected_camp = L7_2
  L6_2.position = L5_2
  L6_2.effect = "HeroNightKnight#animation_HeroNightKnight_sp1_bullet"
  L6_2.interval = 0
  L6_2.time = 4
  L6_2.z = 5
  L7_2 = 600
  L8_2 = A0_2[1]
  L9_2 = A1_2[1]
  if L8_2 > L9_2 then
    L6_2.reflection = false
    L7_2 = -600
  else
    L6_2.reflection = true
  end
  L8_2 = {}
  L9_2 = {}
  L10_2 = L7_2
  L11_2 = 0
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.velocity = L9_2
  L8_2.aoe = 75
  L8_2.start_damage = 0
  L8_2.damage = nil
  L8_2.source_relic = A2_2
  L9_2 = L2_1.create
  L10_2 = L3_2
  L11_2 = L6_2
  L12_2 = L8_2
  return L9_2(L10_2, L11_2, L12_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L1_1
  if L3_2 >= L4_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A1_2.caster
    L3_2.source = L4_2
    L4_2 = A1_2.triggered_damage
    L3_2.amount = L4_2
    L4_2 = A1_2.unit
    L5_2 = L4_2
    L4_2 = L4_2.take_damage
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    A1_2.tick_time = 0
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.source_relic
  L4_2 = A1_2.unit
  if L3_2 and L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.search_camp_targets
      L7_2 = L2_2.opp_camp
      L8_2 = {}
      L8_2.enchanted = true
      L8_2.is_summoned = true
      L8_2.is_boss = true
      L9_2 = Constants
      L9_2 = L9_2.unit_type
      L9_2 = L9_2.hero
      L8_2.unit_type = L9_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = math
      L6_2 = L6_2.huge
      L7_2 = nil
      L8_2 = ipairs
      L9_2 = L5_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = Engine
        L13_2 = L13_2.calc_distance_linear
        L14_2 = L12_2.position
        L15_2 = L2_2.position
        L13_2 = L13_2(L14_2, L15_2)
        if L6_2 >= L13_2 then
          L15_2 = L12_2
          L14_2 = L12_2.is_invulnerable
          L14_2 = L14_2(L15_2)
          if not L14_2 and L12_2 ~= L4_2 then
            L7_2 = L12_2
            L6_2 = L13_2
          end
        end
      end
      if L7_2 then
        L8_2 = {}
        L3_2.spawn_area = L8_2
        L8_2 = L3_2.spawn_area
        L8_2.new_target = L7_2
        L8_2 = L3_2.spawn_area
        L8_2.old_target = L4_2
      end
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A1_2.triggered_unit
  L3_2 = Engine
  L3_2 = L3_2.calc_distance_linear
  L4_2 = L2_2.position
  L5_2 = A1_2.position
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L5_2 = A1_2.source_relic
  if L5_2 then
    L6_2 = A1_2.aoe
    if L3_2 <= L6_2 then
      L7_2 = L2_2
      L6_2 = L2_2.is_invulnerable
      L6_2 = L6_2(L7_2)
      if not L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.take_effect_on
        L8_2 = L2_2
        L6_2(L7_2, L8_2)
      else
        L7_2 = L5_2
        L6_2 = L5_2.search_camp_targets
        L8_2 = L4_2.opp_camp
        L9_2 = {}
        L9_2.enchanted = true
        L9_2.is_summoned = true
        L9_2.is_boss = true
        L10_2 = Constants
        L10_2 = L10_2.unit_type
        L10_2 = L10_2.hero
        L9_2.unit_type = L10_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = ipairs
        L8_2 = L6_2
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = Engine
          L12_2 = L12_2.calc_distance_linear
          L13_2 = L11_2.position
          L14_2 = A1_2.triggered_unit
          L14_2 = L14_2.position
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = A1_2.aoe
          if L12_2 <= L13_2 then
            L14_2 = L11_2
            L13_2 = L11_2.is_invulnerable
            L13_2 = L13_2(L14_2)
            if not L13_2 then
              L14_2 = A1_2
              L13_2 = A1_2.take_effect_on
              L15_2 = L11_2
              L13_2(L14_2, L15_2)
              break
            end
          end
        end
      end
      L7_2 = A1_2
      L6_2 = A1_2.terminate
      L6_2(L7_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L4_2.triggered_unit = A2_2
    end
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.source_relic
  if L4_2 then
    L5_2 = L4_2.triggered_unit
    if L5_2 then
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = assert
      L7_2 = L4_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L6_2 = L6_2(L7_2)
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.shader_green
      L7_2.effect = L8_2
      L7_2.effect_name = "shader_green"
      L7_2.not_need_mod = true
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2
      L8_2 = L4_2.triggered_unit
      L9_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L5_2.time
      L6_2.timer = L7_2
      L6_2.tick_time = 0
      L8_2 = L4_2
      L7_2 = L4_2.get_arg0
      L7_2 = L7_2(L8_2)
      L6_2.triggered_damage = L7_2
      L6_2.source_relic = L4_2
      L7_2 = override_method
      L8_2 = L6_2.update
      L9_2 = L6_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.update = L7_2
      L7_2 = override_method
      L8_2 = L6_2.on_removed_damage
      L9_2 = L7_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.on_removed_damage = L7_2
      L7_2 = L4_2.triggered_unit
      L8_2 = L7_2
      L7_2 = L7_2.add_buff
      L9_2 = L6_2
      L10_2 = L3_2
      L7_2(L8_2, L9_2, L10_2)
      L4_2.triggered_unit = nil
    end
  end
  if L4_2 then
    L5_2 = L4_2.spawn_area
    if L5_2 then
      L5_2 = L4_2.spawn_area
      L5_2 = L5_2.new_target
      L6_2 = L4_2.spawn_area
      L6_2 = L6_2.old_target
      L7_2 = L5_1
      L8_2 = L6_2.position
      L9_2 = L5_2.position
      L10_2 = L4_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L8_2 = override_method
      L9_2 = L7_2.take_effect_at
      L10_2 = L8_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.take_effect_at = L8_2
      L8_2 = override_method
      L9_2 = L7_2.take_effect_on
      L10_2 = L9_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.take_effect_on = L8_2
      L7_2.triggered_unit = L5_2
      L8_2 = L3_2.battle
      L9_2 = L8_2
      L8_2 = L8_2.add_area
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      L4_2.spawn_area = nil
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L2_2
  L4_2 = L2_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = math
  L4_2 = L4_2.huge
  L5_2 = nil
  L7_2 = A0_2
  L6_2 = A0_2.search_camp_targets
  L8_2 = L2_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_summoned = true
  L9_2.is_boss = true
  L10_2 = Constants
  L10_2 = L10_2.unit_type
  L10_2 = L10_2.hero
  L9_2.unit_type = L10_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = Engine
    L12_2 = L12_2.calc_distance_linear
    L13_2 = L11_2.position
    L14_2 = L2_2.position
    L12_2 = L12_2(L13_2, L14_2)
    if L4_2 >= L12_2 then
      L14_2 = L11_2
      L13_2 = L11_2.is_invulnerable
      L13_2 = L13_2(L14_2)
      if not L13_2 then
        L5_2 = L11_2
        L4_2 = L12_2
      end
    end
  end
  if L5_2 then
    L7_2 = L5_1
    L8_2 = L2_2.position
    L9_2 = L5_2.position
    L10_2 = A0_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = override_method
    L9_2 = L7_2.take_effect_at
    L10_2 = L8_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.take_effect_at = L8_2
    L8_2 = override_method
    L9_2 = L7_2.take_effect_on
    L10_2 = L9_1
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.take_effect_on = L8_2
    L7_2.triggered_unit = L5_2
    L9_2 = L3_2
    L8_2 = L3_2.add_area
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    L8_2 = {}
    L9_2 = L2_2.opp_camp
    L8_2.affected_camp = L9_2
    L9_2 = {}
    L10_2 = -1000
    L11_2 = 0
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L8_2.position = L9_2
    L8_2.interval = 999
    L8_2.time = 999
    L8_2.effect_scale = 0
    L8_2.z = -300
    L9_2 = {}
    L9_2.aoe = 0
    L9_2.start_damage = 0
    L9_2.damage = nil
    L9_2.source_relic = A0_2
    L10_2 = L2_1.create
    L11_2 = L2_2
    L12_2 = L8_2
    L13_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = override_method
    L12_2 = L10_2.update
    L13_2 = L10_1
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.update = L11_2
    L11_2 = L2_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = "animation_HeroNightKnight_sp1_bullet"
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.small_hit
  L3_2(L4_2, L5_2)
end

L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.preload_resources
L16_1 = L12_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.preload_resources = L14_1
L13_1 = relic
L14_1 = override_method
L15_1 = relic
L15_1 = L15_1.apply_start_change
L16_1 = L4_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.apply_start_change = L14_1
L13_1 = relic
L14_1 = {}
L15_1 = {}
L15_1.time = 0.5
L15_1.name = "wait"
L16_1 = {}
L16_1.time = 0
L16_1.name = "activate"
L16_1.on_start = L11_1
L14_1[1] = L15_1
L14_1[2] = L16_1
L13_1.stages = L14_1
