local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 15

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = L1_2.opp_camp
  L4_2 = -L4_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_2
    L6_2 = L5_2.remove_negative_buffs
    L6_2(L7_2)
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = assert
    L8_2 = A0_2.def
    L8_2 = L8_2.skill
    L8_2 = L8_2.buff
    L7_2 = L7_2(L8_2)
    L8_2 = {}
    L9_2 = L5_2.attribs
    L9_2 = L9_2.PHYSICAL_DAMAGE
    L11_2 = A0_2
    L10_2 = A0_2.get_arg0
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 * L10_2
    L9_2 = L9_2 * 0.01
    L8_2.PHYSICAL_DAMAGE = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = L5_2
    L10_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L5_2
    L8_2 = L5_2.add_buff
    L10_2 = L7_2
    L11_2 = L1_2
    L8_2(L9_2, L10_2, L11_2)
    L9_2 = L5_2
    L8_2 = L5_2.add_effect
    L10_2 = {}
    L11_2 = Defs
    L11_2 = L11_2.effects
    L11_2 = L11_2.by_name
    L11_2 = L11_2.AccFang_hit
    L10_2.def = L11_2
    L10_2.external = true
    L8_2(L9_2, L10_2)
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.tick_time = 0
  A1_2.update_all_time = true
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = L0_1
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = L1_1
  L4_2 = A0_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.AccFang_hit
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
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
L8_1 = L8_1.apply_start_change
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.update
L9_1 = L3_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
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
