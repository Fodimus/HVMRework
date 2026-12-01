local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  L4_2 = A2_2.def
  L4_2 = L4_2.unit_type
  L5_2 = Constants
  L5_2 = L5_2.unit_type
  L5_2 = L5_2.hero
  L4_2 = A2_2.config
  L4_2 = L4_2.is_summoned
  L4_2 = L4_2 == L5_2 and L4_2
  if L4_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.SkeletBowman_flame
  L5_2.def = L6_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L2_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    if L9_2 < L10_2 then
      L10_2 = {}
      L11_2 = Constants
      L11_2 = L11_2.damage_type
      L11_2 = L11_2.holy
      L10_2.damage_type = L11_2
      L10_2.field = "hp"
      L10_2.source = L2_2
      L11_2 = L8_2.attribs
      L11_2 = L11_2.HP
      L12_2 = A0_2.def
      L12_2 = L12_2.skill
      L12_2 = L12_2.script_args
      L12_2 = L12_2[2]
      L11_2 = L11_2 * L12_2
      L11_2 = L11_2 * 0.01
      L10_2.amount = L11_2
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L8_2
      L14_2 = L10_2
      L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        if 0 < L12_2 then
          L14_2 = A0_2
          L13_2 = A0_2.get_arg0
          L13_2 = L13_2(L14_2)
          L13_2 = L12_2 * L13_2
          L13_2 = L13_2 * 0.01
          L15_2 = A0_2
          L14_2 = A0_2.do_heal
          L16_2 = L2_2
          L17_2 = L13_2
          L18_2 = "hp"
          L14_2(L15_2, L16_2, L17_2, L18_2)
          L15_2 = L2_2
          L14_2 = L2_2.add_effect
          L16_2 = {}
          L17_2 = Defs
          L17_2 = L17_2.effects
          L17_2 = L17_2.by_name
          L17_2 = L17_2.heal_plus
          L16_2.def = L17_2
          L16_2.external = true
          L14_2(L15_2, L16_2)
        end
        L13_2 = common
        L13_2 = L13_2.wraptable
        L14_2 = assert
        L15_2 = A0_2.def
        L15_2 = L15_2.skill
        L15_2 = L15_2.buff
        L14_2 = L14_2(L15_2)
        L15_2 = {}
        L16_2 = L8_2.attribs
        L16_2 = L16_2.HP
        L16_2 = -L16_2
        L17_2 = A0_2.def
        L17_2 = L17_2.skill
        L17_2 = L17_2.script_args
        L17_2 = L17_2[3]
        L16_2 = L16_2 * L17_2
        L16_2 = L16_2 * 0.01
        L15_2.HEALTH_SUPPLY = L16_2
        L13_2 = L13_2(L14_2, L15_2)
        L14_2 = Buff
        L14_2 = L14_2.create
        L15_2 = L13_2
        L16_2 = L8_2
        L17_2 = L2_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = L8_2
        L15_2 = L8_2.add_buff
        L17_2 = L14_2
        L18_2 = L2_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.SkeletBowman_flame
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroPunisher_flame
  L3_2(L4_2, L5_2)
end

L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.preload_resources
L6_1 = L2_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.preload_resources = L4_1
L3_1 = relic
L4_1 = override_method
L5_1 = relic
L5_1 = L5_1.on_unit_die
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.on_unit_die = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "activate"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
