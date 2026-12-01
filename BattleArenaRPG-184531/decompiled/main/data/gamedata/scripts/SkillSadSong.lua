local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_boss = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = L1_2
  L3_2 = L1_2.add_effect
  L5_2 = {}
  L6_2 = Defs
  L6_2 = L6_2.effects
  L6_2 = L6_2.by_name
  L6_2 = L6_2.DarknessShine
  L5_2.def = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = A0_2
    L8_2 = A0_2.get_arg0
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2 * 0.01
    L9_2 = common
    L9_2 = L9_2.wraptable
    L10_2 = assert
    L11_2 = A0_2.def
    L11_2 = L11_2.skill
    L11_2 = L11_2.buff
    L10_2 = L10_2(L11_2)
    L11_2 = {}
    L12_2 = L7_2.attribs
    L12_2 = L12_2.PHYSICAL_DAMAGE
    L12_2 = -L12_2
    L12_2 = L12_2 * L8_2
    L11_2.PHYSICAL_DAMAGE = L12_2
    L12_2 = L7_2.attribs
    L12_2 = L12_2.MAGIC_STRENGTH
    L12_2 = -L12_2
    L12_2 = L12_2 * L8_2
    L11_2.MAGIC_STRENGTH = L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = Buff
    L10_2 = L10_2.create
    L11_2 = L9_2
    L12_2 = L7_2
    L13_2 = L1_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L12_2 = A0_2
    L11_2 = A0_2.apply_buff
    L13_2 = L7_2
    L14_2 = L10_2
    L11_2(L12_2, L13_2, L14_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = A2_2.self_camp
  L5_2 = L3_2.self_camp
  if L4_2 == L5_2 then
    L4_2 = A2_2.def
    L4_2 = L4_2.unit_type
    L5_2 = Constants
    L5_2 = L5_2.unit_type
    L5_2 = L5_2.hero
    if L4_2 == L5_2 then
      L4_2 = A2_2.config
      L4_2 = L4_2.is_summoned
      if not L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          L4_2 = A1_2.active_in_battle
          if L4_2 then
            L4_2 = A1_2.dead_units_count
            L5_2 = A1_2.def
            L5_2 = L5_2.skill
            L5_2 = L5_2.script_args
            L5_2 = L5_2[1]
            if L4_2 < L5_2 then
              L4_2 = A1_2.dead_units_count
              L4_2 = L4_2 + 1
              A1_2.dead_units_count = L4_2
              L4_2 = L0_1
              L5_2 = A1_2
              L4_2(L5_2)
          end
          else
            L4_2 = A1_2.active_in_battle
            if not L4_2 then
              L5_2 = A1_2
              L4_2 = A1_2.activate
              L4_2(L5_2)
              L4_2 = A1_2.active_in_battle
              if L4_2 then
                A1_2.dead_units_count = 1
              end
            end
          end
        end
      end
    end
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.DarknessShine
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
L6_1 = L6_1.on_unit_die
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.on_unit_die = L5_1
L4_1 = relic
L4_1.update_all_time = true
L4_1 = relic
L4_1.dead_units_count = 0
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
