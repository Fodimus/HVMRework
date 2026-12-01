local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic552_need_debuff
  if L3_2 then
    L3_2 = A1_2.relic552_need_debuff
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = ipairs
        L4_2 = A1_2.relic552_need_debuff
        if not L4_2 then
          L4_2 = {}
        end
        L3_2, L4_2, L5_2 = L3_2(L4_2)
        for L6_2, L7_2 in L3_2, L4_2, L5_2 do
          if L7_2 then
            L9_2 = L7_2
            L8_2 = L7_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = common
              L8_2 = L8_2.wraptable
              L9_2 = assert
              L10_2 = Defs
              L10_2 = L10_2.buffs
              L10_2 = L10_2.by_id
              L11_2 = relic
              L11_2 = L11_2.def
              L11_2 = L11_2.skill
              L11_2 = L11_2.script_args
              L11_2 = L11_2[3]
              L10_2 = L10_2[L11_2]
              L9_2 = L9_2(L10_2)
              L10_2 = {}
              L10_2.name = "SkillUnholyAdvantage_uninv"
              L11_2 = relic
              L12_2 = L11_2
              L11_2 = L11_2.get_arg0
              L11_2 = L11_2(L12_2)
              L10_2.time = L11_2
              L8_2 = L8_2(L9_2, L10_2)
              L9_2 = Buff
              L9_2 = L9_2.create
              L10_2 = L8_2
              L11_2 = L7_2
              L12_2 = relic
              L12_2 = L12_2.unit
              L9_2 = L9_2(L10_2, L11_2, L12_2)
              L11_2 = L7_2
              L10_2 = L7_2.add_buff
              L12_2 = L9_2
              L13_2 = A1_2
              L10_2(L11_2, L12_2, L13_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic552_need_debuff = L3_2
end

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A1_2.need_on_removed = true
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 0
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.add_hide_hp
  L3_2(L4_2)
  L3_2 = L2_2.battle
  L3_2 = L3_2.delegate
  if L3_2 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.add_effect
    L5_2 = {}
    L6_2 = Defs
    L6_2 = L6_2.effects
    L6_2 = L6_2.by_name
    L6_2 = L6_2.HeroAngel_aura_atk3
    L5_2.def = L6_2
    L6_2 = L2_2.position
    L5_2.origin = L6_2
    L6_2 = L2_2.direction
    L5_2.dir = L6_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.funnel_effect_552 = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.need_on_removed
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    if L2_2 then
      L2_2 = A1_2.unit
      L2_2 = L2_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.make_visible
      L4_2 = {}
      L4_2.alpha = 1
      L4_2.time = 0.5
      L2_2(L3_2, L4_2)
    end
    L2_2 = A1_2.unit
    L3_2 = L2_2
    L2_2 = L2_2.remove_hide_hp
    L2_2(L3_2)
    L2_2 = A1_2.unit
    L2_2 = L2_2.funnel_effect_552
    if L2_2 then
      L2_2 = A1_2.unit
      L2_2 = L2_2.funnel_effect_552
      L3_2 = L2_2
      L2_2 = L2_2.destroy
      L2_2(L3_2)
    end
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A1_2.caster
    L3_2 = L3_2.relic552_need_debuff
    L4_2 = A1_2.unit
    L2_2(L3_2, L4_2)
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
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
  L5_2 = A1_2.def
  L5_2 = L5_2.skill
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = true
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L10_2 = A0_2
    L9_2 = A0_2.get_random_target
    L11_2 = L3_2
    L9_2, L10_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      break
    end
    L11_2 = table
    L11_2 = L11_2.remove
    L12_2 = L3_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
    L11_2 = Buff
    L11_2 = L11_2.create
    L12_2 = A0_2.def
    L12_2 = L12_2.skill
    L12_2 = L12_2.buff
    L13_2 = L9_2
    L14_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = override_method
    L13_2 = L11_2.on_removed
    L14_2 = L2_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_removed = L12_2
    L12_2 = override_method
    L13_2 = L11_2.on_added
    L14_2 = L1_1
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.on_added = L12_2
    L13_2 = A0_2
    L12_2 = A0_2.apply_buff
    L14_2 = L9_2
    L15_2 = L11_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = {}
    L2_2.relic552_need_debuff = L3_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L0_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.do_delay_damage = L3_2
  end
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
  L5_2 = L5_2.HeroAngel_aura_atk3
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.green_magic_aura
  L3_2(L4_2, L5_2)
end

L7_1 = relic
L8_1 = override_method
L9_1 = relic
L9_1 = L9_1.apply_start_change
L10_1 = L5_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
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
L9_1 = L9_1.update
L10_1 = L3_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L4_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
