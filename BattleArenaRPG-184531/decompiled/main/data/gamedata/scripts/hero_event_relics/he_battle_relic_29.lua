local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = 10

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2.applied_buff
  if L2_2 then
    L2_2 = A1_2.applied_buff
    L2_2 = L2_2.unit
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.is_alive
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L4_2 = L2_2
        L3_2 = L2_2.remove_buff
        L5_2 = A1_2.applied_buff
        L3_2(L4_2, L5_2)
      end
    end
  end
  L2_2 = {}
  L3_2 = Constants
  L3_2 = L3_2.damage_type
  L3_2 = L3_2.holy
  L2_2.damage_type = L3_2
  L2_2.field = "hp"
  L3_2 = A1_2.source
  L2_2.source = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.amount = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.get_affected_camp
  L5_2 = A1_2.opp_camp
  L6_2 = {}
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A1_2
  L4_2 = A1_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L7_2 = A1_2
    L6_2 = A1_2.do_damage
    L8_2 = L4_2
    L9_2 = L2_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = L4_2
    L6_2 = L4_2.add_effect
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L9_2 = L9_2.HeroKerrigan_epic_2_Sp2_Explosion
    L8_2.def = L9_2
    L8_2.external = true
    L6_2(L7_2, L8_2)
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = A1_2.relic_def
    L7_2 = L7_2.skill
    L7_2 = L7_2.buff
    L8_2 = {}
    L9_2 = L4_2.attribs
    L9_2 = L9_2.PHYSICAL_DAMAGE
    L9_2 = -L9_2
    L9_2 = L9_2 * 0.5
    L8_2.PHYSICAL_DAMAGE = L9_2
    L9_2 = L4_2.attribs
    L9_2 = L9_2.MAGIC_STRENGTH
    L9_2 = -L9_2
    L9_2 = L9_2 * 0.5
    L8_2.MAGIC_STRENGTH = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Buff
    L7_2 = L7_2.create
    L8_2 = L6_2
    L9_2 = L4_2
    L10_2 = A1_2.source
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L9_2 = L4_2
    L8_2 = L4_2.add_buff
    L10_2 = L7_2
    L11_2 = A1_2.source
    L8_2(L9_2, L10_2, L11_2)
    A1_2.applied_buff = L7_2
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
  L5_2 = L5_2.HeroKerrigan_epic_2_Sp2_Explosion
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
