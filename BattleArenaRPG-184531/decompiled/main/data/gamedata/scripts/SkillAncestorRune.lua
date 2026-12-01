local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = 10
L1_1 = 1

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = A1_2.battle_initial_time
  if not L4_2 then
    L4_2 = L3_2.time
    L4_2 = L4_2 + A2_2
    A1_2.battle_initial_time = L4_2
  end
  L4_2 = A1_2.battle_initial_time
  L5_2 = L3_2.time
  L4_2 = L4_2 - L5_2
  L5_2 = L0_1
  L5_2 = L4_2 >= L5_2
  if L5_2 then
    L6_2 = A1_2.active_in_battle
    L5_2 = not L6_2
  end
  if L5_2 then
    L6_2 = A1_2.unit
    L6_2 = L6_2.config
    L6_2 = L6_2.is_summoned
    L5_2 = not L6_2
  end
  if L5_2 then
    L7_2 = A1_2
    L6_2 = A1_2.activate
    L6_2(L7_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.caster
  L4_2 = A1_2.tick_time
  L4_2 = L4_2 + A2_2
  A1_2.tick_time = L4_2
  L4_2 = A1_2.tick_time
  L5_2 = L1_1
  if L4_2 >= L5_2 then
    L4_2 = L3_2.hp
    L5_2 = L3_2.attribs
    L5_2 = L5_2.HP
    L5_2 = L5_2 * 0.05
    L6_2 = A1_2.p_relic
    L7_2 = L6_2
    L6_2 = L6_2.do_heal
    L8_2 = L3_2
    L9_2 = L5_2
    L10_2 = "hp"
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = L3_2.hp
    if L4_2 < L6_2 then
      L7_2 = L3_2
      L6_2 = L3_2.add_effect
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.heal_plus
      L8_2.def = L9_2
      L8_2.external = true
      L6_2(L7_2, L8_2)
    end
    L6_2 = A1_2.tick_time
    L7_2 = L1_1
    L6_2 = L6_2 - L7_2
    A1_2.tick_time = L6_2
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = common
  L3_2 = L3_2.wraptable
  L4_2 = assert
  L5_2 = A0_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.buff
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L7_2 = A0_2
  L6_2 = A0_2.get_arg0
  L6_2 = L6_2(L7_2)
  L5_2.time = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L4_2.p_relic = A0_2
  L5_2 = L3_2.time
  L4_2.timer = L5_2
  L4_2.tick_time = 0
  L5_2 = override_method
  L6_2 = L4_2.update
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.update = L5_2
  L6_2 = L2_2
  L5_2 = L2_2.add_buff
  L7_2 = L4_2
  L8_2 = L2_2
  L5_2(L6_2, L7_2, L8_2)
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
  L5_2 = L5_2.heal_plus
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroDevastator_epic_1_Sp2_Rune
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
L8_1 = L8_1.update
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.update = L7_1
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
