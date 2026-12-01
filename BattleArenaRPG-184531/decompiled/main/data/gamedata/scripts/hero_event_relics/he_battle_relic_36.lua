local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 5

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A1_2
  L2_2 = A1_2.get_affected_camp
  L4_2 = Constants
  L4_2 = L4_2.camp
  L4_2 = L4_2.both
  L5_2 = {}
  L5_2.summoned_check = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2.self_camp
    L6_2 = A1_2.self_camp
    if L5_2 == L6_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_heal
      L7_2 = L3_2
      L9_2 = A1_2
      L8_2 = A1_2.get_arg0
      L8_2 = L8_2(L9_2)
      L9_2 = "hp"
      L10_2 = A1_2.source
      L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
      L5_2 = common
      L5_2 = L5_2.wraptable
      L6_2 = assert
      L7_2 = A1_2.relic_def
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
      L9_2 = A1_2.source
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L8_2 = L3_2
      L7_2 = L3_2.add_buff
      L9_2 = L6_2
      L10_2 = A1_2.source
      L7_2(L8_2, L9_2, L10_2)
    else
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L6_2 = A1_2.source
      L5_2.source = L6_2
      L7_2 = A1_2
      L6_2 = A1_2.get_arg0
      L6_2 = L6_2(L7_2)
      L5_2.amount = L6_2
      L7_2 = A1_2
      L6_2 = A1_2.do_damage
      L8_2 = L3_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = assert
      L8_2 = A1_2.relic_def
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
      L10_2 = A1_2.source
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L3_2
      L8_2 = L3_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.source
      L8_2(L9_2, L10_2, L11_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.tick_time
  L4_2 = L0_1
  if L3_2 > L4_2 then
    L4_2 = A1_2
    L3_2 = A1_2.activate
    L3_2(L4_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2._limit = nil
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A2_2
  L3_2 = A2_2.load_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroMaltael_Sp2_Ring
  L3_2(L4_2, L5_2)
end

L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.preload_resources
L8_1 = L4_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.preload_resources = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.update
L8_1 = L2_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.update = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.apply
L8_1 = L1_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.apply = L6_1
L5_1 = he_relic
L6_1 = override_method
L7_1 = he_relic
L7_1 = L7_1.put_in_battle
L8_1 = L3_1
L6_1 = L6_1(L7_1, L8_1)
L5_1.put_in_battle = L6_1
