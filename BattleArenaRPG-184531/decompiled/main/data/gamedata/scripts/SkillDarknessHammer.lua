local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = {}
  L3_2 = Defs
  L3_2 = L3_2.effects
  L3_2 = L3_2.by_name
  L3_2 = L3_2.BossShipGuard_explosion
  L2_2.def = L3_2
  L2_2.external = true
  L4_2 = L1_2
  L3_2 = L1_2.add_effect
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = {}
  L4_2 = Constants
  L4_2 = L4_2.damage_type
  L4_2 = L4_2.holy
  L3_2.damage_type = L4_2
  L3_2.field = "hp"
  L3_2.source = L1_2
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L3_2.amount = L4_2
  L4_2 = L1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = L1_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2
    L8_2 = A0_2.do_damage
    L10_2 = L7_2
    L11_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2)
    if L8_2 then
      L8_2 = Buff
      L8_2 = L8_2.create
      L9_2 = A0_2.def
      L9_2 = L9_2.skill
      L9_2 = L9_2.buff
      L10_2 = L7_2
      L11_2 = L1_2
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L10_2 = L7_2
      L9_2 = L7_2.add_buff
      L11_2 = L8_2
      L12_2 = L1_2
      L9_2(L10_2, L11_2, L12_2)
    end
  end
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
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
      L2_2 = relic
      L2_2.trigger_counter = 1
      return
    end
  end
  L2_2 = relic
  L2_2 = L2_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.script_args
  L2_2 = L2_2[2]
  L3_2 = relic
  L3_2 = L3_2.trigger_counter
  if not (L2_2 <= L3_2) then
    L3_2 = relic
    L3_2 = L3_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_33
    end
  end
  do return end
  ::lbl_33::
  L3_2 = L0_1
  L4_2 = relic
  L3_2(L4_2)
  L3_2 = relic
  L4_2 = relic
  L4_2 = L4_2.trigger_counter
  L4_2 = L4_2 + 1
  L3_2.trigger_counter = L4_2
end

function L2_1(A0_2, A1_2)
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
    L6_2 = L1_1
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.finish = L4_2
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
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
  L5_2 = L5_2.BossShipGuard_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.green_magic_aura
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
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply_start_change = L6_1
L5_1 = relic
L6_1 = {}
L7_1 = {}
L7_1.time = 0.5
L7_1.name = "wait"
L8_1 = {}
L8_1.time = 0
L8_1.name = "apply"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
