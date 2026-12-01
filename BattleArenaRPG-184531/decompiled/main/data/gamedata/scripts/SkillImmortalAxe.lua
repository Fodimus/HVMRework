local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.5
L1_1 = 4144
L2_1 = 3

function L3_1(A0_2, A1_2, A2_2)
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

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L5_2 = L2_2.opp_camp
  L6_2 = false
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_arg0
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 / 100
  L5_2 = 0
  L6_2 = 0
  L7_2 = #L3_2
  if L7_2 == 0 then
    return
  end
  L7_2 = math
  L7_2 = L7_2.min
  L8_2 = L2_1
  L9_2 = #L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = 1
  L9_2 = L7_2
  L10_2 = 1
  for L11_2 = L8_2, L9_2, L10_2 do
    L13_2 = A0_2
    L12_2 = A0_2.get_random_target
    L14_2 = L3_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    L14_2 = math
    L14_2 = L14_2.abs
    L15_2 = L12_2.attribs
    L15_2 = L15_2.PHYSICAL_ARMOR
    L14_2 = L14_2(L15_2)
    L14_2 = L14_2 * L4_2
    L15_2 = math
    L15_2 = L15_2.abs
    L16_2 = L12_2.attribs
    L16_2 = L16_2.MAGIC_RESISTANCE
    L15_2 = L15_2(L16_2)
    L15_2 = L15_2 * L4_2
    L5_2 = L5_2 + L14_2
    L6_2 = L6_2 + L15_2
    L16_2 = common
    L16_2 = L16_2.wraptable
    L17_2 = Defs
    L17_2 = L17_2.buffs
    L17_2 = L17_2.by_id
    L18_2 = L1_1
    L17_2 = L17_2[L18_2]
    L18_2 = {}
    L19_2 = A0_2.buff_time
    L18_2.time = L19_2
    L19_2 = -L14_2
    L18_2.PHYSICAL_ARMOR = L19_2
    L19_2 = -L15_2
    L18_2.MAGIC_RESISTANCE = L19_2
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = Buff
    L17_2 = L17_2.create
    L18_2 = L16_2
    L19_2 = L12_2
    L20_2 = L2_2
    L17_2 = L17_2(L18_2, L19_2, L20_2)
    L19_2 = L12_2
    L18_2 = L12_2.add_buff
    L20_2 = L17_2
    L21_2 = L2_2
    L18_2(L19_2, L20_2, L21_2)
    L19_2 = L12_2
    L18_2 = L12_2.add_effect
    L20_2 = {}
    L21_2 = Defs
    L21_2 = L21_2.effects
    L21_2 = L21_2.by_name
    L21_2 = L21_2.HeroZeus_explosion
    L20_2.def = L21_2
    L18_2(L19_2, L20_2)
    L18_2 = table
    L18_2 = L18_2.remove
    L19_2 = L3_2
    L20_2 = L13_2
    L18_2(L19_2, L20_2)
  end
  if 0 < L5_2 or 0 < L6_2 then
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L10_2.PHYSICAL_ARMOR = L5_2
    L10_2.MAGIC_RESISTANCE = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L2_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L11_2 = L2_2
    L10_2 = L2_2.add_buff
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

function L6_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroZeus_explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroSeaWolf_shield
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.preload_resources
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
