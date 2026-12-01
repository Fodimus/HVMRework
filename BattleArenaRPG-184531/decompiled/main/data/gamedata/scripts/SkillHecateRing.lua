local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
  L5_2 = L0_1
  if L4_2 <= L5_2 and 0 < L4_2 then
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
end

function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = A1_2.HecateRing_buff
  if L5_2 and A3_2 == "hp" then
    L5_2 = A1_2.HecateRing_buff
    L6_2 = A1_2.HecateRing_buff
    L6_2 = L6_2.need_heal
    L6_2 = L6_2 + 1
    L5_2.need_heal = L6_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L4_2 = A1_2.HecateRing_buff
    if L4_2 then
      L4_2 = A2_2.HEALTH_SUPPLY
      if not L4_2 then
        L4_2 = A2_2.def
        L4_2 = L4_2.HEALTH_SUPPLY
      end
      if L4_2 and 0 < L4_2 then
        L5_2 = A1_2.HecateRing_buff
        L6_2 = A1_2.HecateRing_buff
        L6_2 = L6_2.need_heal
        L6_2 = L6_2 + 1
        L5_2.need_heal = L6_2
      end
    end
    L4_2 = true
    return L4_2
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.source_relic
  while L4_2 do
    L5_2 = A1_2.need_heal
    if not (0 < L5_2) then
      break
    end
    L6_2 = L4_2
    L5_2 = L4_2.do_heal
    L7_2 = L3_2
    L9_2 = L4_2
    L8_2 = L4_2.get_arg0
    L8_2 = L8_2(L9_2)
    L9_2 = "hp"
    L10_2 = L3_2
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.heal_plus
    L5_2.def = L6_2
    L5_2.external = true
    L7_2 = L3_2
    L6_2 = L3_2.add_effect
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A1_2.need_heal
    L6_2 = L6_2 - 1
    A1_2.need_heal = L6_2
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L5_2(L6_2, L7_2)
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.HecateRing_buff = A1_2
  A1_2.need_heal = 0
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.unit
  L2_2.HecateRing_buff = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.def
    L10_2 = L10_2.role
    L11_2 = Constants
    L11_2 = L11_2.unit_role
    L11_2 = L11_2.doctor
    if L10_2 == L11_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = nil
  L6_2 = #L3_2
  if 0 < L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  else
    L7_2 = A0_2
    L6_2 = A0_2.get_random_target
    L8_2 = L4_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L6_2
  end
  if L5_2 then
    L6_2 = {}
    L8_2 = A0_2
    L7_2 = A0_2.get_arg0
    L7_2 = L7_2(L8_2)
    L6_2.amount = L7_2
    L7_2 = Constants
    L7_2 = L7_2.damage_type
    L7_2 = L7_2.holy
    L6_2.damage_type = L7_2
    L6_2.field = "hp"
    L6_2.source = L2_2
    L8_2 = L5_2
    L7_2 = L5_2.take_damage
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.HeroLordDemon_epic_6_Sp1_Meteor
      L8_2.def = L9_2
      L8_2.external = true
      L10_2 = L5_2
      L9_2 = L5_2.add_effect
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
      L9_2 = override_method
      L10_2 = L5_2.add_buff
      L11_2 = L4_1
      L9_2 = L9_2(L10_2, L11_2)
      L5_2.add_buff = L9_2
      L9_2 = override_method
      L10_2 = L5_2.take_heal
      L11_2 = L3_1
      L9_2 = L9_2(L10_2, L11_2)
      L5_2.take_heal = L9_2
      L9_2 = Buff
      L9_2 = L9_2.create
      L10_2 = A0_2.def
      L10_2 = L10_2.skill
      L10_2 = L10_2.buff
      L11_2 = L5_2
      L12_2 = L2_2
      L9_2 = L9_2(L10_2, L11_2, L12_2)
      L9_2.source_relic = A0_2
      L10_2 = override_method
      L11_2 = L9_2.on_added
      L12_2 = L6_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_added = L10_2
      L10_2 = override_method
      L11_2 = L9_2.on_removed
      L12_2 = L7_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.on_removed = L10_2
      L10_2 = override_method
      L11_2 = L9_2.update
      L12_2 = L5_1
      L10_2 = L10_2(L11_2, L12_2)
      L9_2.update = L10_2
      L11_2 = L5_2
      L10_2 = L5_2.add_buff
      L12_2 = L9_2
      L13_2 = L2_2
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroLordDemon_epic_6_Sp1_Meteor
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMoonWitch_ring
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
end

L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.preload_resources
L13_1 = L9_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.preload_resources = L11_1
L10_1 = relic
L11_1 = override_method
L12_1 = relic
L12_1 = L12_1.apply_start_change
L13_1 = L2_1
L11_1 = L11_1(L12_1, L13_1)
L10_1.apply_start_change = L11_1
L10_1 = relic
L11_1 = {}
L12_1 = {}
L12_1.time = 0.5
L12_1.name = "wait"
L13_1 = {}
L13_1.time = 0
L13_1.name = "activate"
L13_1.on_start = L8_1
L11_1[1] = L12_1
L11_1[2] = L13_1
L10_1.stages = L11_1
