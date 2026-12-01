local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.active_in_battle
  if not L3_2 then
    L3_2 = A2_2.self_camp
    L4_2 = A1_2.unit
    L4_2 = L4_2.self_camp
    if L3_2 ~= L4_2 then
      L3_2 = A2_2.config
      L3_2 = L3_2.is_summoned
      if not L3_2 then
        L3_2 = A1_2.dead_units_count
        L3_2 = L3_2 + 1
        A1_2.dead_units_count = L3_2
        L3_2 = A1_2.dead_units_count
        if 2 <= L3_2 then
          L4_2 = A1_2
          L3_2 = A1_2.activate
          L3_2(L4_2)
        end
      end
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L2_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.foreach_alive_unit
  L5_2 = L2_2.opp_camp
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  for L6_2 in L3_2, L4_2, L5_2 do
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = assert
    L9_2 = A0_2.def
    L9_2 = L9_2.skill
    L9_2 = L9_2.buff
    L8_2 = L8_2(L9_2)
    L9_2 = {}
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2.time = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = Buff
    L8_2 = L8_2.create
    L9_2 = L7_2
    L10_2 = L6_2
    L11_2 = L2_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    L10_2 = L6_2
    L9_2 = L6_2.add_buff
    L11_2 = L8_2
    L12_2 = L2_2
    L9_2(L10_2, L11_2, L12_2)
    L10_2 = L6_2
    L9_2 = L6_2.add_effect
    L11_2 = {}
    L12_2 = Defs
    L12_2 = L12_2.effects
    L12_2 = L12_2.by_name
    L12_2 = L12_2.HeroBabyDragon_transform_ult
    L11_2.def = L12_2
    L11_2.external = true
    L9_2(L10_2, L11_2)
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
  L5_2 = L5_2.HeroBabyDragon_transform_ult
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
L3_1.dead_units_count = 0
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
