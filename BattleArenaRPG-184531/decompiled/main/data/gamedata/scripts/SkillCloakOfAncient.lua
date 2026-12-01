local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 100
L1_1 = 1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L4_2 = L3_2.buff_list
        L4_2 = #L4_2
        L5_2 = L4_2
        L6_2 = 1
        L7_2 = -1
        for L8_2 = L5_2, L6_2, L7_2 do
          L9_2 = L3_2.buff_list
          L9_2 = L9_2[L8_2]
          L10_2 = ipairs
          L11_2 = L9_2.def
          L11_2 = L11_2.control_effects
          L10_2, L11_2, L12_2 = L10_2(L11_2)
          for L13_2, L14_2 in L10_2, L11_2, L12_2 do
            if L14_2 == "stun" then
              L15_2 = L9_2.caster
              A1_2.triggered_unit = L15_2
              break
            end
          end
        end
        L6_2 = A1_2
        L5_2 = A1_2.activate
        L5_2(L6_2)
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L5_2 = A1_2.tick_time
  L5_2 = L5_2 + A2_2
  A1_2.tick_time = L5_2
  L5_2 = A1_2.tick_time
  L6_2 = L1_1
  if L5_2 >= L6_2 then
    L5_2 = A1_2.source_relic
    if L5_2 then
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.search_camp_targets
      L7_2 = L3_2.opp_camp
      L8_2 = {}
      L8_2.enchanted = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = ipairs
      L7_2 = L5_2
      L6_2, L7_2, L8_2 = L6_2(L7_2)
      for L9_2, L10_2 in L6_2, L7_2, L8_2 do
        L11_2 = Engine
        L11_2 = L11_2.calc_distance_linear
        L12_2 = L10_2.position
        L13_2 = L4_2.position
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = L0_1
        if L11_2 <= L12_2 then
          L13_2 = L10_2
          L12_2 = L10_2.take_damage
          L14_2 = {}
          L15_2 = A1_2.triggered_damage
          L14_2.amount = L15_2
          L15_2 = Constants
          L15_2 = L15_2.damage_type
          L15_2 = L15_2.holy
          L14_2.damage_type = L15_2
          L14_2.field = "hp"
          L14_2.source = L3_2
          L12_2(L13_2, L14_2)
        end
      end
      L6_2 = A1_2.tick_time
      L7_2 = L1_1
      L6_2 = L6_2 - L7_2
      A1_2.tick_time = L6_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = A0_2.triggered_unit
  if not L3_2 then
    return
  end
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2 = L3_2(L4_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = A0_2.triggered_unit
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L6_2 = A0_2
  L5_2 = A0_2.get_arg0
  L5_2 = L5_2(L6_2)
  L4_2.triggered_damage = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L5_2 = A0_2.triggered_unit
  L6_2 = L5_2
  L5_2 = L5_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.Beetles
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "apply"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
