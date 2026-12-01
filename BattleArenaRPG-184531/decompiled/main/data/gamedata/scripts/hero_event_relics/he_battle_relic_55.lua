local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.self_camp
  L4_2 = {}
  L4_2.summoned_check = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_random_target
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  if L4_2 then
    L6_2 = L4_2
    L5_2 = L4_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L6_2 = A0_2
  L5_2 = A0_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L8_2 = {}
  L8_2.enchanted = true
  L8_2.is_boss = true
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.add_effect
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.DarknessShine
  L8_2.def = L9_2
  L6_2(L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2 * 0.01
    L12_2 = common
    L12_2 = L12_2.wraptable
    L13_2 = assert
    L14_2 = A0_2.relic_def
    L14_2 = L14_2.skill
    L14_2 = L14_2.buff
    L13_2 = L13_2(L14_2)
    L14_2 = {}
    L15_2 = L10_2.attribs
    L15_2 = L15_2.PHYSICAL_DAMAGE
    L15_2 = -L15_2
    L15_2 = L15_2 * L11_2
    L14_2.PHYSICAL_DAMAGE = L15_2
    L15_2 = L10_2.attribs
    L15_2 = L15_2.MAGIC_STRENGTH
    L15_2 = -L15_2
    L15_2 = L15_2 * L11_2
    L14_2.MAGIC_STRENGTH = L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = Buff
    L13_2 = L13_2.create
    L14_2 = L12_2
    L15_2 = L10_2
    L16_2 = L4_2
    L13_2 = L13_2(L14_2, L15_2, L16_2)
    L15_2 = L10_2
    L14_2 = L10_2.add_buff
    L16_2 = L13_2
    L17_2 = L4_2
    L14_2(L15_2, L16_2, L17_2)
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.self_camp
  L6_2 = {}
  L6_2.summoned_check = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  if not L6_2 then
    return
  end
  L7_2 = A2_2.self_camp
  L8_2 = L6_2.self_camp
  if L7_2 == L8_2 then
    L7_2 = A2_2.def
    L7_2 = L7_2.unit_type
    L8_2 = Constants
    L8_2 = L8_2.unit_type
    L8_2 = L8_2.hero
    if L7_2 == L8_2 then
      L7_2 = A2_2.config
      L7_2 = L7_2.is_summoned
      if not L7_2 then
        L8_2 = L6_2
        L7_2 = L6_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = A1_2.dead_units_count
          L8_2 = A1_2.relic_def
          L8_2 = L8_2.skill
          L8_2 = L8_2.script_args
          L8_2 = L8_2[1]
          if L7_2 < L8_2 then
            L7_2 = A1_2.dead_units_count
            L7_2 = L7_2 + 1
            A1_2.dead_units_count = L7_2
            L7_2 = L0_1
            L8_2 = A1_2
            L7_2(L8_2)
          else
            L7_2 = A1_2.active_in_battle
            if not L7_2 then
              L8_2 = A1_2
              L7_2 = A1_2.activate
              L7_2(L8_2)
              L7_2 = A1_2.active_in_battle
              if L7_2 then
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
  L3_2 = A1_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.DarknessShine
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.dead_units_count = 0
  L3_2 = A1_2
  L2_2 = A1_2.get_arg0
  L2_2 = L2_2(L3_2)
  A1_2.limit = L2_2
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.on_unit_die
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = he_relic
L5_1.update_all_time = true
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
