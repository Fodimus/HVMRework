local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
L0_1 = 0.5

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
  if 0 < L4_2 then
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
  end
  return L3_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = A1_2.caster
  L5_2 = A1_2.unit
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if 0 < L6_2 then
    L8_2 = L5_2
    L7_2 = L5_2.get_affected_camp
    L9_2 = L5_2.opp_camp
    L10_2 = true
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L8_2 = ipairs
    L9_2 = L7_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.config
      L13_2 = L13_2.relic_untargetable
      if not L13_2 then
        L14_2 = L12_2
        L13_2 = L12_2.is_out_of_view
        L13_2 = L13_2(L14_2)
        if L13_2 then
        else
          L13_2 = table
          L13_2 = L13_2.insert
          L14_2 = L4_2.relic_reflected_list
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
      end
    end
    L8_2 = L4_2.relic_reflected_list
    L8_2 = #L8_2
    if L8_2 == 0 then
      return L6_2
    end
    L8_2 = L4_2.relic_reflected_list
    L8_2 = #L8_2
    L8_2 = A2_2 / L8_2
    L9_2 = {}
    L9_2.damage_type = A3_2
    L9_2.field = "hp"
    L9_2.source = L4_2
    L9_2.amount = L8_2
    L4_2.relic_reflected_damage = L9_2
  end
  return L6_2
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.relic_reflected_damage = nil
  L2_2 = A1_2.unit
  L3_2 = {}
  L2_2.relic_reflected_list = L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.relic_reflected_damage
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.relic_reflected_list
    if not L4_2 then
      L4_2 = {}
    end
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L9_2 = L7_2
      L8_2 = L7_2.is_alive
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L9_2 = L7_2
        L8_2 = L7_2.take_damage
        L10_2 = A1_2.relic_reflected_damage
        L8_2(L9_2, L10_2)
      end
    end
    L3_2 = {}
    A1_2.relic_reflected_list = L3_2
    A1_2.relic_reflected_damage = nil
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L2_2 = L2_2.battle
  L3_2 = A0_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = common
  L4_2 = L4_2.wraptable
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = A0_2.def
  L6_2 = L6_2.skill
  L6_2 = L6_2.buff
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = {}
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.shield_value = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = Buff
  L5_2 = L5_2.create
  L6_2 = L4_2
  L7_2 = L3_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = override_method
  L7_2 = L5_2.on_removed
  L8_2 = L3_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_removed = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_damaged
  L8_2 = L2_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_damaged = L6_2
  L6_2 = {}
  L3_2.relic_reflected_list = L6_2
  L6_2 = override_method
  L7_2 = L3_2.update
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.update = L6_2
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
end

function L6_1(A0_2, A1_2)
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
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroVoodoo_Sp3_Explosion
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.BattleMage_aura_shield
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.apply_start_change
L11_1 = L6_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.apply_start_change = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "activate"
L11_1.on_start = L5_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
