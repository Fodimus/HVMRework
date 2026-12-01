local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 0.4

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.hp
  L5_2 = A1_2.attribs
  L5_2 = L5_2.HP
  L4_2 = L4_2 / L5_2
  L5_2 = L0_1
  if L4_2 <= L5_2 then
    L5_2 = relic
    L5_2 = L5_2.active_in_battle
    if not L5_2 then
      L5_2 = relic
      L6_2 = L5_2
      L5_2 = L5_2.activate
      L5_2(L6_2)
    end
  end
  return L3_2
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L1_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
  L3_2 = A1_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  L3_2 = L3_2 * 0.01
  L0_1 = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.def
  L3_2 = L3_2.skill
  L3_2 = L3_2.script_args
  L4_2 = L3_2[4]
  if not L4_2 then
    L4_2 = 4193
  end
  L5_2 = L3_2[5]
  if not L5_2 then
    L5_2 = 4227
  end
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L7_2 = L7_2[L4_2]
  L8_2 = {}
  L9_2 = A0_2.def
  L9_2 = L9_2.skill
  L9_2 = L9_2.script_args
  L9_2 = L9_2[2]
  L8_2.time = L9_2
  L8_2.effect_name = "Panda_cocoon"
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L9_2 = L9_2.Panda_cocoon
  L8_2.effect = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L5_2]
  L9_2 = {}
  L10_2 = A0_2.def
  L10_2 = L10_2.skill
  L10_2 = L10_2.script_args
  L10_2 = L10_2[3]
  L9_2.time = L10_2
  L9_2.effect_name = "Shield_universal"
  L10_2 = Defs
  L10_2 = L10_2.effects
  L10_2 = L10_2.by_name
  L10_2 = L10_2.Shield_universal
  L9_2.effect = L10_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Buff
  L8_2 = L8_2.create
  L9_2 = L6_2
  L10_2 = L2_2
  L11_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = Buff
  L9_2 = L9_2.create
  L10_2 = L7_2
  L11_2 = L2_2
  L12_2 = L2_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L11_2 = L2_2
  L10_2 = L2_2.add_buff
  L12_2 = L8_2
  L13_2 = L2_2
  L10_2(L11_2, L12_2, L13_2)
  L11_2 = L2_2
  L10_2 = L2_2.add_buff
  L12_2 = L9_2
  L13_2 = L2_2
  L10_2(L11_2, L12_2, L13_2)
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
  L5_2 = L5_2.Panda_cocoon
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Shield_universal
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
L8_1.time = 0.55
L8_1.name = "activate"
L8_1.on_start = L3_1
L6_1[1] = L7_1
L6_1[2] = L8_1
L5_1.stages = L6_1
