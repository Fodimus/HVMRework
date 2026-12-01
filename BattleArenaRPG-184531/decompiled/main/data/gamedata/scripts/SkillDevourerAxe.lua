local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.5
L1_1 = 1
L2_1 = 120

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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.p_relic
  if L4_2 then
    L5_2 = A1_2.tick_time
    L6_2 = L1_1
    if L5_2 >= L6_2 then
      L6_2 = L4_2
      L5_2 = L4_2.search_camp_targets
      L7_2 = L3_2.opp_camp
      L8_2 = {}
      L8_2.enchanted = true
      L8_2.is_summoned = false
      L8_2.is_boss = false
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = {}
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "hp"
      L6_2.source = L3_2
      L8_2 = L4_2
      L7_2 = L4_2.get_arg0
      L7_2 = L7_2(L8_2)
      L6_2.amount = L7_2
      L7_2 = ipairs
      L8_2 = L5_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = L3_2.position
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = L2_1
        if L12_2 <= L13_2 then
          L14_2 = L4_2
          L13_2 = L4_2.do_damage
          L15_2 = L11_2
          L16_2 = L6_2
          L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2)
          if L14_2 then
            L16_2 = L4_2
            L15_2 = L4_2.do_heal
            L17_2 = L3_2
            L18_2 = L14_2
            L19_2 = "hp"
            L20_2 = L3_2
            L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
            L16_2 = L3_2
            L15_2 = L3_2.add_effect
            L17_2 = {}
            L18_2 = Defs
            L18_2 = L18_2.effects
            L18_2 = L18_2.by_name
            L18_2 = L18_2.heal_plus
            L17_2.def = L18_2
            L17_2.external = true
            L15_2(L16_2, L17_2)
          end
        end
      end
      L7_2 = A1_2.tick_time
      L8_2 = L1_1
      L7_2 = L7_2 - L8_2
      A1_2.tick_time = L7_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L6_1(A0_2, A1_2)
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
  L3_2.tick_time = 0
  L3_2.p_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L5_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.add_buff
  L6_2 = L3_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroMaltael_Sp1_Area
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

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L4_1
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
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
