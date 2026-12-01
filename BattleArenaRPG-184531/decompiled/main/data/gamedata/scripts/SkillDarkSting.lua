local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = L1_2.opp_camp
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = false
  L5_2.is_boss = false
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.mp
    L3_3 = A1_3.mp
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L2_2[1]
  if L3_2 then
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
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L8_2 = L3_2
      L7_2 = L3_2.add_effect
      L9_2 = {}
      L10_2 = Defs
      L10_2 = L10_2.effects
      L10_2 = L10_2.by_name
      L10_2 = L10_2.HeroCthulhu_sp1_goal
      L9_2.def = L10_2
      L7_2(L8_2, L9_2)
      L8_2 = L3_2
      L7_2 = L3_2.is_alive
      L7_2 = L7_2(L8_2)
      if L7_2 then
        L7_2 = A0_2.def
        L7_2 = L7_2.skill
        L7_2 = L7_2.buff
        L8_2 = common
        L8_2 = L8_2.wraptable
        L9_2 = A0_2.def
        L9_2 = L9_2.skill
        L9_2 = L9_2.buff
        L10_2 = {}
        L11_2 = L3_2.attribs
        L11_2 = L11_2.HP
        L11_2 = -L11_2
        L12_2 = A0_2.def
        L12_2 = L12_2.skill
        L12_2 = L12_2.script_args
        L12_2 = L12_2[2]
        L11_2 = L11_2 * L12_2
        L12_2 = L7_2.time
        L11_2 = L11_2 / L12_2
        L10_2.HEALTH_SUPPLY = L11_2
        L8_2 = L8_2(L9_2, L10_2)
        L7_2 = L8_2
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = L7_2
        L10_2 = L3_2
        L11_2 = L1_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = L3_2
        L9_2 = L3_2.add_buff
        L11_2 = L8_2
        L12_2 = L1_2
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  if L3_2 > L4_2 then
    L3_2 = A1_2.active_in_battle
    if L3_2 then
      L3_2 = L0_1
      L4_2 = A1_2
      L3_2(L4_2)
    else
      L4_2 = A1_2
      L3_2 = A1_2.activate
      L3_2(L4_2)
    end
    L3_2 = A1_2.tick_time
    L4_2 = A1_2.def
    L4_2 = L4_2.skill
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L3_2 = L3_2 - L4_2
    A1_2.tick_time = L3_2
  end
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2(L3_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCthulhu_sp1_goal
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroCthulhu_sp1_mark
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.preload_resources
L7_1 = L3_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.preload_resources = L5_1
L4_1 = relic
L5_1 = override_method
L6_1 = relic
L6_1 = L6_1.update
L7_1 = L1_1
L5_1 = L5_1(L6_1, L7_1)
L4_1.update = L5_1
L4_1 = relic
L4_1.update_all_time = true
L4_1 = relic
L4_1.tick_time = 0
L4_1 = relic
L5_1 = {}
L6_1 = {}
L6_1.time = 0.5
L6_1.name = "wait"
L7_1 = {}
L7_1.time = 0
L7_1.name = "activate"
L7_1.on_start = L2_1
L5_1[1] = L6_1
L5_1[2] = L7_1
L4_1.stages = L5_1
