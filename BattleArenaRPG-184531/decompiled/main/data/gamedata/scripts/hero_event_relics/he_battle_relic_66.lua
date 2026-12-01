local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  L2_2 = A0_2.relic_def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  if L1_2 >= L2_2 then
    L2_2 = A0_2
    L1_2 = A0_2.activate
    L1_2(L2_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.self_camp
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.self_camp
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.is_alive
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L7_2 = A1_2
  L6_2 = A1_2.get_affected_camp
  L8_2 = L5_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L9_2.is_boss = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = assert
  L9_2 = A1_2.relic_def
  L9_2 = L9_2.skill
  L9_2 = L9_2.buff
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L11_2 = A1_2
  L10_2 = A1_2.get_arg0
  L10_2 = L10_2(L11_2)
  L9_2.time = L10_2
  L9_2.not_need_mod = true
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.blue_explosion_snd
  L8_2.def = L9_2
  L9_2 = L5_2.position
  L8_2.origin = L9_2
  L9_2 = {}
  L10_2 = 50
  L11_2 = 50
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.scale = L9_2
  L8_2.z = -1
  L9_2 = L5_2.battle
  L9_2 = L9_2.delegate
  if L9_2 then
    L9_2 = L5_2.battle
    L9_2 = L9_2.delegate
    L10_2 = L9_2
    L9_2 = L9_2.add_effect
    L11_2 = L8_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = ipairs
  L10_2 = L6_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = Engine
    L14_2 = L14_2.calc_distance_sq
    L15_2 = L13_2.position
    L16_2 = L5_2.position
    L14_2 = L14_2(L15_2, L16_2)
    L14_2 = L14_2 ^ 0.5
    L15_2 = A1_2.relic_def
    L15_2 = L15_2.skill
    L15_2 = L15_2.script_args
    L15_2 = L15_2[2]
    if L14_2 < L15_2 then
      L16_2 = L13_2
      L15_2 = L13_2.is_invulnerable
      L15_2 = L15_2(L16_2)
      if L15_2 then
        L16_2 = L13_2
        L15_2 = L13_2.add_invulnerable_popup
        L15_2(L16_2)
      else
        L15_2 = Buff
        L15_2 = L15_2.create
        L16_2 = L7_2
        L17_2 = L13_2
        L18_2 = A1_2.unit
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = L7_2.time
        L15_2.timer = L16_2
        L16_2 = L13_2.delegate
        if L16_2 then
          L16_2 = L13_2.delegate
          L17_2 = L16_2
          L16_2 = L16_2.make_visible
          L18_2 = {}
          L18_2.alpha = 0
          L18_2.time = 0.5
          L16_2(L17_2, L18_2)
        end
        L17_2 = L13_2
        L16_2 = L13_2.add_hide_hp
        L16_2(L17_2)
        L16_2 = L13_2.battle
        L16_2 = L16_2.delegate
        if L16_2 then
          L16_2 = L13_2.battle
          L16_2 = L16_2.delegate
          L17_2 = L16_2
          L16_2 = L16_2.add_effect
          L18_2 = {}
          L19_2 = Defs
          L19_2 = L19_2.effects
          L19_2 = L19_2.by_name
          L19_2 = L19_2.HeroGerda_tornado
          L18_2.def = L19_2
          L19_2 = L13_2.position
          L18_2.origin = L19_2
          L19_2 = L13_2.direction
          L18_2.dir = L19_2
          L16_2 = L16_2(L17_2, L18_2)
          L13_2.funnel_effect_474 = L16_2
        end
        L16_2 = override_method
        L17_2 = L15_2.on_removed
        L18_2 = L2_1
        L16_2 = L16_2(L17_2, L18_2)
        L15_2.on_removed = L16_2
        L17_2 = L13_2
        L16_2 = L13_2.add_buff
        L18_2 = L15_2
        L19_2 = L5_2
        L16_2(L17_2, L18_2, L19_2)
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
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGerda_tornado
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.blue_explosion_snd
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
end

L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.preload_resources
L9_1 = L4_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.on_unit_die
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_unit_die = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.put_in_battle
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.put_in_battle = L7_1
L6_1 = he_relic
L7_1 = override_method
L8_1 = he_relic
L8_1 = L8_1.apply
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply = L7_1
