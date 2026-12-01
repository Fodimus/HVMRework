local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 30

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.self_camp
  L4_2 = A2_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A1_2.indomitability_buffs
    if L3_2 then
      L3_2 = A1_2.indomitability_buffs
      if 4 < L3_2 then
    end
    else
      L3_2 = common
      L3_2 = L3_2.wraptable
      L4_2 = Defs
      L4_2 = L4_2.buffs
      L4_2 = L4_2.by_id
      L5_2 = relic
      L5_2 = L5_2.def
      L5_2 = L5_2.skill
      L5_2 = L5_2.buff
      L5_2 = L5_2.id
      L4_2 = L4_2[L5_2]
      L5_2 = {}
      L6_2 = A1_2.need_shield_value
      L5_2.shield_value = L6_2
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = Buff
      L4_2 = L4_2.create
      L5_2 = L3_2
      L6_2 = A1_2
      L7_2 = A1_2
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L6_2 = A1_2
      L5_2 = A1_2.add_buff
      L7_2 = L4_2
      L8_2 = A1_2
      L5_2(L6_2, L7_2, L8_2)
      L6_2 = A1_2
      L5_2 = A1_2.add_effect
      L7_2 = {}
      L8_2 = Defs
      L8_2 = L8_2.effects
      L8_2 = L8_2.by_name
      L8_2 = L8_2.HeroRogue_Sp3_explosion
      L7_2.def = L8_2
      L5_2(L6_2, L7_2)
      L5_2 = A1_2.indomitability_buffs
      if not L5_2 then
        L5_2 = 0
      end
      L5_2 = L5_2 + 1
      A1_2.indomitability_buffs = L5_2
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.need_shield_value = L3_2
  L3_2 = override_method
  L4_2 = L2_2.handle_unit_ult_casting_event
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.handle_unit_ult_casting_event = L3_2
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
  L5_2 = L5_2.Druid_shield
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroRogue_Sp3_explosion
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
L7_1 = L7_1.update
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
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
