local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = relic
  if L2_2 then
    L2_2 = relic
    L2_2 = L2_2.active_in_battle
    if not L2_2 then
      L2_2 = relic
      L3_2 = L2_2
      L2_2 = L2_2.activate
      L2_2(L3_2)
      return
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    L4_2 = override_method
    L5_2 = L2_2.manual_skill
    L5_2 = L5_2.finish
    L6_2 = L0_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.search_camp_targets
  L6_2 = L2_2.opp_camp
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
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.killer
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = nil
  L6_2 = L3_2[1]
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.HeroArchangel_epic_1_sp1
    L8_2.def = L9_2
    L8_2.external = true
    L6_2(L7_2, L8_2)
    L6_2 = {}
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.holy
    L6_2.damage_type = L7_2
    L6_2.field = "hp"
    L6_2.source = L2_2
    L8_2 = A0_2
    L7_2 = A0_2.get_arg0
    L7_2 = L7_2(L8_2)
    L6_2.amount = L7_2
    L8_2 = A0_2
    L7_2 = A0_2.do_damage
    L9_2 = L5_2
    L10_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L9_2 = L5_2
      L8_2 = L5_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = L5_2.hp
        L9_2 = L5_2.attribs
        L9_2 = L9_2.HP
        L8_2 = L8_2 / L9_2
        L9_2 = A0_2.def
        L9_2 = L9_2.skill
        L9_2 = L9_2.script_args
        L9_2 = L9_2[1]
        if L8_2 <= L9_2 then
          L10_2 = L5_2
          L9_2 = L5_2.do_die
          L9_2(L10_2)
          return
        end
        L9_2 = Buff
        L9_2 = L9_2.create
        L10_2 = A0_2.def
        L10_2 = L10_2.skill
        L10_2 = L10_2.buff
        L11_2 = L5_2
        L12_2 = L2_2
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L11_2 = L5_2
        L10_2 = L5_2.add_buff
        L12_2 = L9_2
        L13_2 = L2_2
        L10_2(L11_2, L12_2, L13_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroArchangel_epic_1_sp1
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.apply_start_change
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.apply_start_change = L5_1
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
