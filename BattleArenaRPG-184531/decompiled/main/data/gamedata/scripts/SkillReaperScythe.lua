local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.25

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.unit
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_alive
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.search_camp_targets
      L4_2 = L1_2.opp_camp
      L5_2 = {}
      L5_2.enchanted = true
      L2_2 = L2_2(L3_2, L4_2, L5_2)
      L3_2 = table
      L3_2 = L3_2.sort
      L4_2 = L2_2
      
      function L5_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = A0_3.hp
        L3_3 = A0_3.attribs
        L3_3 = L3_3.HP
        L2_3 = L2_3 / L3_3
        L3_3 = A1_3.hp
        L4_3 = A1_3.attribs
        L4_3 = L4_3.HP
        L3_3 = L3_3 / L4_3
        L2_3 = L2_3 < L3_3
        return L2_3
      end
      
      L3_2(L4_2, L5_2)
      L3_2 = #L2_2
      if L3_2 == 0 then
        return
      end
      L3_2 = L2_2[1]
      L4_2 = {}
      L5_2 = Constants
      L5_2 = L5_2.damage_type
      L5_2 = L5_2.holy
      L4_2.damage_type = L5_2
      L4_2.field = "hp"
      L4_2.source = L1_2
      L6_2 = A0_2
      L5_2 = A0_2.get_arg0
      L5_2 = L5_2(L6_2)
      L4_2.amount = L5_2
      L6_2 = A0_2
      L5_2 = A0_2.do_damage
      L7_2 = L3_2
      L8_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2, L8_2)
      if L5_2 then
        L6_2 = L3_2
        L5_2 = L3_2.add_effect
        L7_2 = {}
        L8_2 = Defs
        L8_2 = L8_2.effects
        L8_2 = L8_2.by_name
        L8_2 = L8_2.HeroMech_green_fx
        L7_2.def = L8_2
        L7_2.external = true
        L5_2(L6_2, L7_2)
      end
      L6_2 = L3_2
      L5_2 = L3_2.is_alive
      L5_2 = L5_2(L6_2)
      L5_2 = not L5_2
      return L5_2
    end
  end
  return
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.do_it_again
  if L3_2 then
    L3_2 = A1_2.timer
    L3_2 = L3_2 - A2_2
    A1_2.timer = L3_2
    L3_2 = A1_2.timer
    if L3_2 < 0 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2 = L3_2(L4_2)
      A1_2.do_it_again = L3_2
      A1_2.timer = 0.7
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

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
  local L2_2, L3_2
  L2_2 = L1_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  A0_2.do_it_again = L2_2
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
  L5_2 = L5_2.HeroMech_green_fx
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
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.update
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L7_1.update_all_time = true
L7_1 = relic
L7_1.timer = 0.7
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
