local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = relic
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.unit
  L5_2 = A1_2.tick_time
  L5_2 = L5_2 + A2_2
  A1_2.tick_time = L5_2
  L5_2 = A1_2.source_relic
  if L5_2 then
    L5_2 = A1_2.tick_time
    L6_2 = A1_2.source_relic
    L6_2 = L6_2.def
    L6_2 = L6_2.skill
    L6_2 = L6_2.script_args
    L6_2 = L6_2[3]
    if L5_2 >= L6_2 then
      L5_2 = A1_2.source_relic
      L6_2 = L5_2
      L5_2 = L5_2.search_camp_targets
      L7_2 = L3_2.opp_camp
      L8_2 = {}
      L8_2.enchanted = true
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      L6_2 = 0
      L7_2 = ipairs
      L8_2 = L5_2
      L7_2, L8_2, L9_2 = L7_2(L8_2)
      for L10_2, L11_2 in L7_2, L8_2, L9_2 do
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = L4_2.position
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = A1_2.source_relic
        L13_2 = L13_2.def
        L13_2 = L13_2.skill
        L13_2 = L13_2.script_args
        L13_2 = L13_2[2]
        if L12_2 <= L13_2 then
          L14_2 = L11_2
          L13_2 = L11_2.take_damage
          L15_2 = {}
          L16_2 = A1_2.triggered_damage
          L15_2.amount = L16_2
          L16_2 = Constants
          L16_2 = L16_2.damage_type
          L16_2 = L16_2.holy
          L15_2.damage_type = L16_2
          L15_2.field = "hp"
          L15_2.source = L3_2
          L13_2 = L13_2(L14_2, L15_2)
          if not L13_2 then
            L13_2 = 0
          end
          L6_2 = L6_2 + L13_2
        end
      end
      L7_2 = A1_2.source_relic
      L8_2 = L7_2
      L7_2 = L7_2.do_heal
      L9_2 = L3_2
      L10_2 = L6_2
      L11_2 = "hp"
      L12_2 = L3_2
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
      L7_2 = A1_2.tick_time
      L8_2 = A1_2.source_relic
      L8_2 = L8_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.script_args
      L8_2 = L8_2[3]
      L7_2 = L7_2 - L8_2
      A1_2.tick_time = L7_2
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L3_2 = assert
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.buff
  L3_2 = L3_2(L4_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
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
  L7_2 = L2_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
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
  L5_2 = L5_2.Leech_aura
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
L7_1 = L7_1.apply_start_change
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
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
