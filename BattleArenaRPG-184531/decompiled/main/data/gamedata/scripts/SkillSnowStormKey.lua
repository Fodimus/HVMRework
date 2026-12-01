local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  if L1_2 >= L2_2 then
    L1_2 = A0_2.unit
    L2_2 = L1_2
    L1_2 = L1_2.is_alive
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.activate
      L1_2(L2_2)
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  L2_2 = L2_2.funnel_effect_474
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_474
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_boss = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L6_2.not_need_mod = true
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.blue_explosion_snd
  L5_2.def = L6_2
  L6_2 = L2_2.position
  L5_2.origin = L6_2
  L6_2 = {}
  L7_2 = 50
  L8_2 = 50
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.scale = L6_2
  L5_2.z = -1
  L6_2 = L2_2.battle
  L6_2 = L6_2.delegate
  if L6_2 then
    L6_2 = L2_2.battle
    L6_2 = L6_2.delegate
    L7_2 = L6_2
    L6_2 = L6_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
  end
  L6_2 = ipairs
  L7_2 = L3_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_sq
    L12_2 = L10_2.position
    L13_2 = L2_2.position
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L11_2 ^ 0.5
    L12_2 = A0_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.script_args
    L12_2 = L12_2[2]
    if L11_2 < L12_2 then
      L13_2 = L10_2
      L12_2 = L10_2.is_invulnerable
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L13_2 = L10_2
        L12_2 = L10_2.add_invulnerable_popup
        L12_2(L13_2)
      else
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L4_2
        L14_2 = L10_2
        L15_2 = A0_2.unit
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L13_2 = L4_2.time
        L12_2.timer = L13_2
        L13_2 = L10_2.delegate
        if L13_2 then
          L13_2 = L10_2.delegate
          L14_2 = L13_2
          L13_2 = L13_2.make_visible
          L15_2 = {}
          L15_2.alpha = 0
          L15_2.time = 0.5
          L13_2(L14_2, L15_2)
        end
        L14_2 = L10_2
        L13_2 = L10_2.add_hide_hp
        L13_2(L14_2)
        L13_2 = L10_2.battle
        L13_2 = L13_2.delegate
        if L13_2 then
          L13_2 = L10_2.battle
          L13_2 = L13_2.delegate
          L14_2 = L13_2
          L13_2 = L13_2.add_effect
          L15_2 = {}
          L16_2 = Defs
          L16_2 = L16_2.effects
          L16_2 = L16_2.by_name
          L16_2 = L16_2.HeroGerda_tornado
          L15_2.def = L16_2
          L16_2 = L10_2.position
          L15_2.origin = L16_2
          L16_2 = L10_2.direction
          L15_2.dir = L16_2
          L13_2 = L13_2(L14_2, L15_2)
          L10_2.funnel_effect_474 = L13_2
        end
        L13_2 = override_method
        L14_2 = L12_2.on_removed
        L15_2 = L2_1
        L13_2 = L13_2(L14_2, L15_2)
        L12_2.on_removed = L13_2
        L14_2 = A0_2
        L13_2 = A0_2.apply_buff
        L15_2 = L10_2
        L16_2 = L12_2
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroGerda_tornado
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.blue_explosion_snd
  L3_2(L4_2, L5_2)
end

L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = relic
L6_1 = override_method
L7_1 = relic
L7_1 = L7_1.on_unit_die
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = relic
L5_1.dead_units_count = 0
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
