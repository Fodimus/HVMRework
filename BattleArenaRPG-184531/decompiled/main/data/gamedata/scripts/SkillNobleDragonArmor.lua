local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 5

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L3_2 = A0_2
  L2_2 = A0_2.search_camp_targets
  L4_2 = Constants
  L4_2 = L4_2.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L5_2.enchanted = true
  L5_2.is_summoned = true
  L5_2.is_boss = true
  L6_2 = Constants
  L6_2 = L6_2.unit_type
  L6_2 = L6_2.hero
  L5_2.unit_type = L6_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2.self_camp
    L6_2 = L1_2.self_camp
    if L5_2 == L6_2 then
      L6_2 = A0_2
      L5_2 = A0_2.do_heal
      L7_2 = L3_2
      L9_2 = A0_2
      L8_2 = A0_2.get_arg0
      L8_2 = L8_2(L9_2)
      L9_2 = "hp"
      L10_2 = L1_2
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = assert
      L7_2 = A0_2.def
      L7_2 = L7_2.skill
      L7_2 = L7_2.buff
      L6_2 = L6_2(L7_2)
      L7_2 = {}
      L8_2 = L3_2.attribs
      L8_2 = L8_2.MAGIC_RESISTANCE
      L7_2.MAGIC_RESISTANCE = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L5_2
      L8_2 = L3_2
      L9_2 = L1_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = L3_2
      L7_2 = L3_2.add_buff
      L9_2 = L6_2
      L10_2 = L1_2
      L7_2(L8_2, L9_2, L10_2)
    else
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L5_2.source = L1_2
      L7_2 = A0_2
      L6_2 = A0_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L7_2 = A0_2
      L6_2 = A0_2.do_damage
      L8_2 = L3_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = assert
      L8_2 = A0_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.buff
      L7_2 = L7_2(L8_2)
      L8_2 = {}
      L9_2 = L3_2.attribs
      L9_2 = L9_2.MAGIC_RESISTANCE
      L9_2 = -L9_2
      L8_2.MAGIC_RESISTANCE = L9_2
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = Buff
      L7_2 = L7_2.create
      L8_2 = L6_2
      L9_2 = L3_2
      L10_2 = L1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L3_2
      L8_2 = L3_2.add_buff
      L10_2 = L7_2
      L11_2 = L1_2
      L8_2(L9_2, L10_2, L11_2)
    end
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
  L5_2 = L5_2.HeroMaltael_Sp2_Ring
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
