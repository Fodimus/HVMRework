local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = 1
L1_1 = 2
L2_1 = L0_1 / L1_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 ~= L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
      L3_2 = A2_2.attribs
      L3_2 = L3_2.HP
      L3_2 = L3_2 * 0.01
      L5_2 = A1_2
      L4_2 = A1_2.get_arg0
      L4_2 = L4_2(L5_2)
      L3_2 = L3_2 * L4_2
      L4_2 = L1_1
      L3_2 = L3_2 / L4_2
      A1_2.triggered_value = L3_2
    end
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L2_1
  if L4_2 >= L5_2 then
    A1_2.tick_time = 0
    L5_2 = L3_2
    L4_2 = L3_2.get_affected_camp
    L6_2 = L3_2.self_camp
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = 1
    L6_2 = #L4_2
    L7_2 = 1
    for L8_2 = L5_2, L6_2, L7_2 do
      L9_2 = L4_2[L8_2]
      if L9_2 then
        L11_2 = L9_2
        L10_2 = L9_2.is_alive
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L10_2 = L9_2.attribs
          L10_2 = L10_2.HP
          L11_2 = L9_2.hp
          L10_2 = L10_2 - L11_2
          if 0 < L10_2 then
            L10_2 = A1_2.p_relic
            L11_2 = L10_2
            L10_2 = L10_2.do_heal
            L12_2 = L9_2
            L13_2 = A1_2.triggered_value
            L14_2 = "hp"
            L15_2 = L3_2
            L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
            L10_2 = L9_2.triggered_heal_effect
            if not L10_2 then
              L11_2 = L9_2
              L10_2 = L9_2.add_effect
              L12_2 = {}
              L13_2 = Defs
              L13_2 = L13_2.effects
              L13_2 = L13_2.by_name
              L13_2 = L13_2.HeroTauren_health
              L12_2.def = L13_2
              L10_2 = L10_2(L11_2, L12_2)
              L9_2.triggered_heal_effect = L10_2
            end
          end
        end
      end
    end
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2.triggered_effect_108
  if L3_2 then
    L3_2 = L2_2.triggered_effect_108
    L4_2 = L3_2
    L3_2 = L3_2.destroy
    L3_2(L4_2)
    L2_2.triggered_effect_108 = nil
  end
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.self_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    if L8_2 then
      L9_2 = L8_2.triggered_heal_effect
      if L9_2 then
        L9_2 = L8_2.triggered_heal_effect
        L10_2 = L9_2
        L9_2 = L9_2.destroy
        L9_2(L10_2)
        L8_2.triggered_heal_effect = nil
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = Buff
      L3_2 = L3_2.create
      L4_2 = A0_2.def
      L4_2 = L4_2.skill
      L4_2 = L4_2.buff
      L5_2 = L2_2
      L6_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L3_2.p_relic = A0_2
      L4_2 = A0_2.triggered_value
      L3_2.triggered_value = L4_2
      L3_2.tick_time = 0
      L4_2 = override_method
      L5_2 = L3_2.update
      L6_2 = L4_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.update = L4_2
      L4_2 = override_method
      L5_2 = L3_2.on_removed
      L6_2 = L5_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.on_removed = L4_2
      L4_2 = override_method
      L5_2 = L3_2.is_conflict_invulnerable
      L6_2 = L6_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.is_conflict_invulnerable = L4_2
      L4_2 = override_method
      L5_2 = L3_2.is_conflict_invincible
      L6_2 = L6_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.is_conflict_invincible = L4_2
      L5_2 = L2_2
      L4_2 = L2_2.add_buff
      L6_2 = L3_2
      L7_2 = L2_2
      L4_2(L5_2, L6_2, L7_2)
      L5_2 = L2_2
      L4_2 = L2_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.Leech_aura
      L6_2.def = L7_2
      L4_2 = L4_2(L5_2, L6_2)
      L2_2.triggered_effect_108 = L4_2
    end
  end
end

function L8_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Leech_aura
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroTauren_health
  L3_2(L4_2, L5_2)
end

L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.preload_resources
L12_1 = L8_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.preload_resources = L10_1
L9_1 = relic
L10_1 = override_method
L11_1 = relic
L11_1 = L11_1.on_unit_die
L12_1 = L3_1
L10_1 = L10_1(L11_1, L12_1)
L9_1.on_unit_die = L10_1
L9_1 = relic
L10_1 = {}
L11_1 = {}
L11_1.time = 0.5
L11_1.name = "wait"
L12_1 = {}
L12_1.time = 0
L12_1.name = "activate"
L12_1.on_start = L7_1
L10_1[1] = L11_1
L10_1[2] = L12_1
L9_1.stages = L10_1
