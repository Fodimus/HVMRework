local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = 0.75
L1_1 = 10
L2_1 = 1
L3_1 = 150

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    return L3_2
  end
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

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L4_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L2_1
  if L4_2 >= L5_2 then
    L4_2 = A1_2.source_relic
    if L4_2 then
      L4_2 = A1_2.source_relic
      L5_2 = L4_2
      L4_2 = L4_2.search_camp_targets
      L6_2 = L3_2.self_camp
      L7_2 = {}
      L7_2.enchanted = true
      L7_2.is_summoned = true
      L7_2.is_boss = true
      L8_2 = Constants
      L8_2 = L8_2.unit_type
      L8_2 = L8_2.hero
      L7_2.unit_type = L8_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L5_2 = ipairs
      L6_2 = L4_2
      L5_2, L6_2, L7_2 = L5_2(L6_2)
      for L8_2, L9_2 in L5_2, L6_2, L7_2 do
        L10_2 = Engine
        L10_2 = L10_2.calc_distance_linear
        L11_2 = L9_2.position
        L12_2 = L3_2.position
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L3_1
        if L10_2 <= L11_2 then
          L11_2 = L9_2.hp
          L12_2 = A1_2.source_relic
          L13_2 = L12_2
          L12_2 = L12_2.get_arg0
          L12_2 = L12_2(L13_2)
          L13_2 = A1_2.source_relic
          L14_2 = L13_2
          L13_2 = L13_2.do_heal
          L15_2 = L9_2
          L16_2 = L12_2
          L17_2 = "hp"
          L18_2 = L3_2
          L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
          L13_2 = L9_2.hp
          if L11_2 < L13_2 then
            L14_2 = L9_2
            L13_2 = L9_2.add_effect
            L15_2 = {}
            L16_2 = Defs
            L16_2 = L16_2.effects
            L16_2 = L16_2.by_name
            L16_2 = L16_2.heal_plus
            L15_2.def = L16_2
            L15_2.external = true
            L13_2(L14_2, L15_2)
          end
        end
      end
      L5_2 = A1_2.tick_time
      L6_2 = L2_1
      L5_2 = L5_2 - L6_2
      A1_2.tick_time = L5_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L1_1
  L5_2.time = L6_2
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.HeroNightKing_sp3_explosion_loop
  L5_2.effect = L6_2
  L5_2.effect_name = "HeroNightKing_sp3_explosion_loop"
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L6_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invulnerable
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invulnerable = L5_2
  L5_2 = override_method
  L6_2 = L4_2.is_conflict_invincible
  L7_2 = L7_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.is_conflict_invincible = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroNightKing_sp3_explosion_loop
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L5_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "apply"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
