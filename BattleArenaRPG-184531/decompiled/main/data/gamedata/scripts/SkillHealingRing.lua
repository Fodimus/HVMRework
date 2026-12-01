local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A1_2.active_in_battle
  if not L4_2 then
    L4_2 = L3_2.relic_ban
    if not L4_2 then
      L4_2 = ipairs
      L6_2 = L3_2
      L5_2 = L3_2.get_affected_camp
      L7_2 = L3_2.self_camp
      L5_2 = L5_2(L6_2, L7_2)
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.hp
        L10_2 = L8_2.attribs
        L10_2 = L10_2.HP
        L9_2 = L9_2 / L10_2
        L10_2 = A1_2.def
        L10_2 = L10_2.skill
        L10_2 = L10_2.script_args
        L10_2 = L10_2[1]
        if L9_2 <= L10_2 and L8_2 ~= L3_2 then
          L11_2 = A1_2
          L10_2 = A1_2.activate
          L10_2(L11_2)
          L10_2 = A1_2.active_in_battle
          if L10_2 then
            A1_2.triggered_unit = L8_2
          end
          break
        end
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  L5_2 = -L5_2
  L3_2 = L3_2(L4_2, L5_2)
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
  L6_2.shield_value = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.hp
    L11_2 = L9_2.attribs
    L11_2 = L11_2.HP
    if L10_2 == L11_2 then
      L11_2 = A0_2
      L10_2 = A0_2.do_heal
      L12_2 = L2_2
      L13_2 = L2_2.attribs
      L13_2 = L13_2.MP
      L14_2 = A0_2.def
      L14_2 = L14_2.skill
      L14_2 = L14_2.script_args
      L14_2 = L14_2[3]
      L13_2 = L13_2 * L14_2
      L14_2 = "mp"
      L15_2 = L2_2
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
    else
      L11_2 = A0_2
      L10_2 = A0_2.do_heal
      L12_2 = L9_2
      L13_2 = L9_2.attribs
      L13_2 = L13_2.HP
      L14_2 = A0_2.def
      L14_2 = L14_2.skill
      L14_2 = L14_2.script_args
      L14_2 = L14_2[2]
      L13_2 = L13_2 * L14_2
      L14_2 = "hp"
      L15_2 = L2_2
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
      L11_2 = L9_2
      L10_2 = L9_2.add_effect
      L12_2 = {}
      L13_2 = Defs
      L13_2 = L13_2.effects
      L13_2 = L13_2.by_name
      L13_2 = L13_2.heal_plus
      L12_2.def = L13_2
      L12_2.external = true
      L10_2(L11_2, L12_2)
    end
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L4_2
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.apply_buff
    L13_2 = L9_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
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
  L5_2 = L5_2.HeroGinger_sp1_shield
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
L5_1 = L5_1.update
L6_1 = L0_1
L4_1 = L4_1(L5_1, L6_1)
L3_1.update = L4_1
L3_1 = relic
L4_1 = {}
L5_1 = {}
L5_1.time = 0.5
L5_1.name = "wait"
L6_1 = {}
L6_1.time = 0
L6_1.name = "apply"
L6_1.on_start = L1_1
L4_1[1] = L5_1
L4_1[2] = L6_1
L3_1.stages = L4_1
