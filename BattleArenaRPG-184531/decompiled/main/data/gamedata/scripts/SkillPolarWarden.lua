local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1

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
  L5_2 = L5_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic_damage
  if L3_2 then
    L3_2 = A1_2.relic_damage
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = {}
        L4_2 = Constants
        L4_2 = L4_2.damage_type
        L4_2 = L4_2.holy
        L3_2.damage_type = L4_2
        L3_2.field = "hp"
        L3_2.source = A1_2
        L4_2 = relic
        L5_2 = L4_2
        L4_2 = L4_2.get_arg0
        L4_2 = L4_2(L5_2)
        L3_2.amount = L4_2
        L4_2 = ipairs
        L5_2 = A1_2.relic_damage
        if not L5_2 then
          L5_2 = {}
        end
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L10_2 = L8_2
          L9_2 = L8_2.is_alive
          L9_2 = L9_2(L10_2)
          if L9_2 then
            L9_2 = relic
            L10_2 = L9_2
            L9_2 = L9_2.do_damage
            L11_2 = L8_2
            L12_2 = L3_2
            L9_2(L10_2, L11_2, L12_2)
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic_damage = L3_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.relic_damage
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A1_2.caster
    L3_2 = L3_2.relic_damage
    L4_2 = A1_2.unit
    L2_2(L3_2, L4_2)
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L2_2.relic_damage = L3_2
  L3_2 = override_method
  L4_2 = L2_2.do_delay_damage
  L5_2 = L2_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.do_delay_damage = L3_2
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.script_args
  L6_2 = L6_2[3]
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = L2_2.attribs
  L6_2 = L6_2.PHYSICAL_ARMOR
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2 = L6_2 * L7_2
  L5_2.PHYSICAL_ARMOR = L6_2
  L6_2 = L2_2.attribs
  L6_2 = L6_2.MAGIC_RESISTANCE
  L7_2 = A0_2.def
  L7_2 = L7_2.skill
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2 = L6_2 * L7_2
  L5_2.MAGIC_RESISTANCE = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.search_camp_targets
  L7_2 = L2_2.self_camp
  L7_2 = -L7_2
  L8_2 = {}
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = ipairs
  L7_2 = L5_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = Engine
    L11_2 = L11_2.calc_distance_sq
    L12_2 = L10_2.position
    L13_2 = L2_2.position
    L11_2 = L11_2(L12_2, L13_2)
    L11_2 = L11_2 ^ 0.5
    L12_2 = A0_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.script_args
    L12_2 = L12_2[4]
    if L11_2 < L12_2 then
      L12_2 = Buff
      L12_2 = L12_2.create
      L13_2 = A0_2.def
      L13_2 = L13_2.skill
      L13_2 = L13_2.buff
      L14_2 = L10_2
      L15_2 = L2_2
      L12_2 = L12_2(L13_2, L14_2, L15_2)
      L13_2 = override_method
      L14_2 = L12_2.on_removed_damage
      L15_2 = L3_1
      L13_2 = L13_2(L14_2, L15_2)
      L12_2.on_removed_damage = L13_2
      L14_2 = L10_2
      L13_2 = L10_2.add_buff
      L15_2 = L12_2
      L16_2 = L2_2
      L13_2(L14_2, L15_2, L16_2)
    end
  end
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
  L5_2 = L5_2.HeroHeartbreaker_heart
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BattleMage_aura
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
L9_1 = L1_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.apply_start_change = L7_1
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
