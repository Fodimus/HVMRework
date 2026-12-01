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
  L5_2 = L5_2.active_in_battle
  if not L5_2 then
    L5_2 = relic
    L5_2 = L5_2.def
    L5_2 = L5_2.skill
    L5_2 = L5_2.script_args
    L5_2 = L5_2[1]
    if L4_2 <= L5_2 then
      L5_2 = relic
      L5_2.cast_after_death = true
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_cast
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.add_effect
      L5_2 = {}
      L6_2 = Defs
      L6_2 = L6_2.effects
      L6_2 = L6_2.by_name
      L6_2 = L6_2.Demoness_explosion
      L5_2.def = L6_2
      L3_2(L4_2, L5_2)
      L3_2 = relic
      L4_2 = L3_2
      L3_2 = L3_2.search_all_targets
      L5_2 = A1_2.opp_camp
      L6_2 = {}
      L6_2.enchanted = true
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      L4_2 = ipairs
      L5_2 = L3_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = Engine
        L9_2 = L9_2.calc_distance_sq
        L10_2 = L8_2.position
        L11_2 = A1_2.position
        L9_2 = L9_2(L10_2, L11_2)
        L9_2 = L9_2 ^ 0.5
        L10_2 = relic
        L10_2 = L10_2.def
        L10_2 = L10_2.skill
        L10_2 = L10_2.script_args
        L10_2 = L10_2[3]
        if L9_2 < L10_2 then
          L11_2 = L8_2
          L10_2 = L8_2.remove_invincibility_buff
          L10_2(L11_2)
          L10_2 = Defs
          L10_2 = L10_2.buffs
          L10_2 = L10_2.by_id
          L11_2 = relic
          L11_2 = L11_2.def
          L11_2 = L11_2.skill
          L11_2 = L11_2.script_args
          L11_2 = L11_2[2]
          L10_2 = L10_2[L11_2]
          L11_2 = common
          L11_2 = L11_2.wraptable
          L12_2 = assert
          L13_2 = L10_2
          L12_2 = L12_2(L13_2)
          L13_2 = {}
          L14_2 = relic
          L15_2 = L14_2
          L14_2 = L14_2.get_arg0
          L14_2 = L14_2(L15_2)
          L14_2 = -L14_2
          L15_2 = L10_2.time
          L14_2 = L14_2 / L15_2
          L13_2.HEALTH_SUPPLY = L14_2
          L11_2 = L11_2(L12_2, L13_2)
          L10_2 = L11_2
          L11_2 = Buff
          L11_2 = L11_2.create
          L12_2 = L10_2
          L13_2 = L8_2
          L14_2 = A1_2
          L11_2 = L11_2(L12_2, L13_2, L14_2)
          L13_2 = L8_2
          L12_2 = L8_2.add_buff
          L14_2 = L11_2
          L15_2 = A1_2
          L12_2(L13_2, L14_2, L15_2)
        end
      end
      L4_2 = relic
      L4_2.need_cast = nil
    end
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = relic
  L2_2.need_cast = true
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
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
  if L2_2 then
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L2_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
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
  L5_2.shield_value = L6_2
  L5_2.not_need_mod = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Buff
  L4_2 = L4_2.create
  L5_2 = L3_2
  L6_2 = L2_2
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = override_method
  L6_2 = L4_2.on_removed
  L7_2 = L3_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_removed = L5_2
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
  L5_2 = L5_2.HeroGinger_heroic_2_sp1_shield
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroArcher_epic_3_sp3_fire
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.Demoness_explosion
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
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
