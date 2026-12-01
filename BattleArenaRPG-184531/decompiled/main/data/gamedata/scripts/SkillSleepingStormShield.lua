local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

function L0_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.dead_units_count
  L1_2 = L1_2 + 1
  A0_2.dead_units_count = L1_2
  L1_2 = A0_2.dead_units_count
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  if L1_2 >= L2_2 then
    L1_2 = A0_2.active_in_battle
    if not L1_2 then
      L1_2 = A0_2.unit
      L2_2 = L1_2
      L1_2 = L1_2.is_alive
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L2_2 = A0_2
        L1_2 = A0_2.activate
        L1_2(L2_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A1_2.unit
    if A2_2 ~= L3_2 then
      L3_2 = A2_2.config
      L3_2 = L3_2.is_summoned
      if not L3_2 then
        L3_2 = L0_1
        L4_2 = A1_2
        L3_2(L4_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic_stun
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.relic_stun
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L9_2 = L7_2
        L8_2 = L7_2.is_alive
        L8_2 = L8_2(L9_2)
        if L8_2 then
          L8_2 = common
          L8_2 = L8_2.wraptable
          L9_2 = assert
          L10_2 = Defs
          L10_2 = L10_2.buffs
          L10_2 = L10_2.by_id
          L11_2 = relic
          L11_2 = L11_2.def
          L11_2 = L11_2.skill
          L11_2 = L11_2.script_args
          L11_2 = L11_2[2]
          L10_2 = L10_2[L11_2]
          L9_2 = L9_2(L10_2)
          L10_2 = {}
          L11_2 = relic
          L11_2 = L11_2.def
          L11_2 = L11_2.skill
          L11_2 = L11_2.script_args
          L11_2 = L11_2[3]
          L10_2.time = L11_2
          L8_2 = L8_2(L9_2, L10_2)
          L9_2 = Buff
          L9_2 = L9_2.create
          L10_2 = L8_2
          L11_2 = L7_2
          L12_2 = A1_2
          L9_2 = L9_2(L10_2, L11_2, L12_2)
          L11_2 = L7_2
          L10_2 = L7_2.add_buff
          L12_2 = L9_2
          L13_2 = A1_2
          L10_2(L11_2, L12_2, L13_2)
          L11_2 = L7_2
          L10_2 = L7_2.add_effect
          L12_2 = {}
          L13_2 = Defs
          L13_2 = L13_2.effects
          L13_2 = L13_2.by_name
          L13_2 = L13_2.HeroGerda_tornado
          L12_2.def = L13_2
          L12_2.external = true
          L12_2.loop_off = true
          L10_2(L11_2, L12_2)
        end
      end
    end
  end
  A1_2.relic_stun = nil
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.shield
  if L2_2 then
    L2_2 = A1_2.shield
    if 0 < L2_2 then
      L2_2 = A1_2.source_relic
      if L2_2 then
        L2_2 = A1_2.caster
        L3_2 = L2_2.position
        L4_2 = {}
        L2_2.relic_stun = L4_2
        L5_2 = L2_2
        L4_2 = L2_2.get_affected_camp
        L6_2 = L2_2.opp_camp
        L4_2 = L4_2(L5_2, L6_2)
        L5_2 = A1_2.source_relic
        L5_2 = L5_2.def
        L5_2 = L5_2.skill
        L5_2 = L5_2.script_args
        L5_2 = L5_2[4]
        L6_2 = ipairs
        L7_2 = L4_2
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = Engine
          L11_2 = L11_2.calc_distance_linear
          L12_2 = L3_2
          L13_2 = L10_2.position
          L11_2 = L11_2(L12_2, L13_2)
          if L5_2 >= L11_2 then
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = L2_2.relic_stun
            L14_2 = L10_2
            L12_2(L13_2, L14_2)
          end
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = override_method
  L4_2 = L2_2.do_delay_damage
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.shield_value = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.source_relic = A0_2
  L5_2 = override_method
  L6_2 = L4_2.on_removed_damage
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed_damage = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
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
  L5_2 = L5_2.HeroStarLord_sp3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroGerda_tornado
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
L8_1 = L8_1.on_unit_die
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_unit_die = L7_1
L6_1 = relic
L6_1.dead_units_count = 0
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
