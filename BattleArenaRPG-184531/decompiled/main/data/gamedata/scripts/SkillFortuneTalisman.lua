local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 250
L1_1 = 0.75

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L1_1
  if L4_2 <= L5_2 and 0 < L4_2 then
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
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
  L5_2 = L5_2.ShamanBear_aura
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

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = A0_2.opp_camp
  L5_2 = -L5_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    if L6_2 ~= A0_2 then
      L7_2 = L6_2.buff_effects
      L7_2 = L7_2.untargetable
      if not L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_invulnerable
        L7_2 = L7_2(L8_2)
        if not L7_2 then
          L7_2 = Engine
          L7_2 = L7_2.calc_distance_linear
          L8_2 = L6_2.position
          L9_2 = A0_2.position
          L7_2 = L7_2(L8_2, L9_2)
          L8_2 = L0_1
          if L7_2 <= L8_2 then
            L9_2 = A2_2
            L8_2 = A2_2.do_heal
            L10_2 = L6_2
            L11_2 = A1_2
            L12_2 = "hp"
            L13_2 = A0_2
            L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
            L9_2 = L6_2
            L8_2 = L6_2.add_effect
            L10_2 = {}
            L11_2 = Defs
            L11_2 = L11_2.effects
            L11_2 = L11_2.by_name
            L11_2 = L11_2.heal_plus
            L10_2.def = L11_2
            L8_2(L9_2, L10_2)
          end
        end
      end
    end
  end
  L4_2 = A2_2
  L3_2 = A2_2.do_heal
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = "hp"
  L8_2 = A0_2
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L4_2 = A0_2
  L3_2 = A0_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.ShamanBear_aura
  L5_2.def = L6_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.heal_timer
  L3_2 = L3_2 + A2_2
  A1_2.heal_timer = L3_2
  L3_2 = A1_2.heal_timer
  if 1 <= L3_2 then
    L3_2 = L5_1
    L4_2 = A1_2.caster
    L5_2 = A1_2.power
    L6_2 = A1_2.p_relic
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = A1_2.heal_timer
    L3_2 = L3_2 - 1
    A1_2.heal_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L5_2 = L2_2
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L3_2.p_relic = A0_2
  L3_2.heal_timer = 0
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.power = L4_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L6_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L4_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L3_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L7_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
