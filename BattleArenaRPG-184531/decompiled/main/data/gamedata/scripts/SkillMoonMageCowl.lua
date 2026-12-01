local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 3

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_2.attribs
    L2_2 = L2_2.MP
    L4_2 = A0_2
    L3_2 = A0_2.get_arg0
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 * L3_2
    L2_2 = L2_2 / 100
    L4_2 = A0_2
    L3_2 = A0_2.do_heal
    L5_2 = L1_2
    L6_2 = L2_2
    L7_2 = "mp"
    L8_2 = L1_2
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
    L4_2 = L1_2
    L3_2 = L1_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroBeast_ult
    L5_2.def = L6_2
    L5_2.external = true
    L3_2(L4_2, L5_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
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
            L5_2 = L0_1
            if L4_2 < L5_2 then
              L4_2 = A1_2.dead_units_count
              L4_2 = L4_2 + 1
              A1_2.dead_units_count = L4_2
              L4_2 = L1_1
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2(L3_2)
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
  L5_2 = L5_2.HeroBeast_ult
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
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.on_unit_die = L6_1
L5_1 = relic
L5_1.update_all_time = true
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
