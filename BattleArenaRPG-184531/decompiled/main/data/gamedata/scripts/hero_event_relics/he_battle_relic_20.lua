local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 291
L1_1 = nil

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if A2_2 then
    L3_2 = A2_2.unit
    if L3_2 then
      L3_2 = nil
      L4_2 = ipairs
      L5_2 = A1_2.battle
      L5_2 = L5_2.processed_perks
      L5_2 = L5_2.enemy_manual
      if not L5_2 then
        L5_2 = {}
      end
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L8_2.buff_id
        L10_2 = L1_1
        if L9_2 == L10_2 then
          L3_2 = L8_2
          break
        end
      end
      if L3_2 then
        L5_2 = L3_2
        L4_2 = L3_2.activate
        L4_2(L5_2)
        L4_2 = A1_2.buff_effects
        L4_2 = L4_2.uncontrollable
        if not L4_2 then
          L4_2 = table
          L4_2 = L4_2.insert
          L5_2 = L3_2.triggered_units_list
          L6_2 = A2_2.unit
          L4_2(L5_2, L6_2)
          L4_2 = true
          return L4_2
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  return L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.triggered_units_list
  L2_2 = L2_2[1]
  if L2_2 then
    L3_2 = {}
    L4_2 = Constants
    L4_2 = L4_2.damage_type
    L4_2 = L4_2.holy
    L3_2.damage_type = L4_2
    L3_2.field = "hp"
    L4_2 = A1_2.source
    L3_2.source = L4_2
    L5_2 = A1_2
    L4_2 = A1_2.get_arg0
    L4_2 = L4_2(L5_2)
    L3_2.amount = L4_2
    L5_2 = A1_2
    L4_2 = A1_2.do_damage
    L6_2 = L2_2
    L7_2 = L3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L7_2 = L2_2
      L6_2 = L2_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = Defs
        L6_2 = L6_2.buffs
        L6_2 = L6_2.by_id
        L7_2 = L0_1
        L6_2 = L6_2[L7_2]
        L7_2 = Buff
        L7_2 = L7_2.create
        L8_2 = L6_2
        L9_2 = L2_2
        L10_2 = A1_2.source
        L7_2 = L7_2(L8_2, L9_2, L10_2)
        L9_2 = L2_2
        L8_2 = L2_2.add_buff
        L10_2 = L7_2
        L11_2 = A1_2.source
        L8_2(L9_2, L10_2, L11_2)
        L9_2 = L2_2
        L8_2 = L2_2.add_effect
        L10_2 = {}
        L11_2 = Defs
        L11_2 = L11_2.effects
        L11_2 = L11_2.by_name
        L11_2 = L11_2.AccFang_fire_explosion
        L10_2.def = L11_2
        L10_2.external = true
        L8_2(L9_2, L10_2)
      end
    end
    L6_2 = table
    L6_2 = L6_2.remove
    L7_2 = A1_2.triggered_units_list
    L8_2 = 1
    L6_2(L7_2, L8_2)
  end
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.AccFang_fire_explosion
  L3_2(L4_2, L5_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = A1_2.opp_camp
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.def
    L8_2 = L8_2.unit_type
    L9_2 = Constants
    L9_2 = L9_2.unit_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L8_2 = override_method
      L9_2 = L7_2.is_ult_interrupted
      L10_2 = L2_1
      L8_2 = L8_2(L9_2, L10_2)
      L7_2.is_ult_interrupted = L8_2
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = 5
  L2_2 = A1_2.buff_id
  L1_1 = L2_2
  L2_2 = {}
  A1_2.triggered_units_list = L2_2
end

L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.preload_resources
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.preload_resources = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.put_in_battle
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.put_in_battle = L8_1
L7_1 = he_relic
L8_1 = override_method
L9_1 = he_relic
L9_1 = L9_1.apply_start_changes
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_changes = L8_1
