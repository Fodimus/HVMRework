local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1

function L0_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = 0
  end
  L4_2 = nil
  L5_2 = relic
  L5_2 = L5_2.mark_buff
  if L5_2 and 0 < L3_2 then
    L6_2 = A2_2.field
    if L6_2 == "hp" then
      L6_2 = {}
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "hp"
      L6_2.source = A1_2
      L6_2.amount = L3_2
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = relic
      L8_2 = L8_2.reflected_damage
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
  L6_2 = L3_2
  L7_2 = L4_2
  return L6_2, L7_2
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = relic
  L4_2 = L4_2.mark_buff
  if L4_2 then
    L5_2 = L4_2.unit
    L6_2 = L5_2
    L5_2 = L5_2.remove_buff
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.mark_buff
  if L3_2 then
    L4_2 = relic
    L4_2 = L4_2.reflected_damage
    if L4_2 then
      L4_2 = relic
      L4_2 = L4_2.reflected_damage
      L4_2 = L4_2[1]
      if L4_2 then
        L4_2 = A1_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.is_finished
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = ipairs
          L5_2 = relic
          L5_2 = L5_2.reflected_damage
          if not L5_2 then
            L5_2 = {}
          end
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L9_2 = relic
            L10_2 = L9_2
            L9_2 = L9_2.do_damage
            L11_2 = L3_2.unit
            L12_2 = L8_2
            L9_2(L10_2, L11_2, L12_2)
          end
          L4_2 = relic
          L5_2 = {}
          L4_2.reflected_damage = L5_2
        end
      end
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.source_relic
  L2_2.mark_buff = nil
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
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
  L4_2 = #L3_2
  if L4_2 < 0 then
    L5_2 = A0_2
    L4_2 = A0_2.search_camp_targets
    L6_2 = L2_2.opp_camp
    L7_2 = {}
    L7_2.enchanted = true
    L7_2.is_boss = true
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2 = L4_2
  end
  L4_2 = #L3_2
  if L4_2 == 0 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = assert
  L8_2 = A0_2.def
  L8_2 = L8_2.skill
  L8_2 = L8_2.buff
  L7_2 = L7_2(L8_2)
  L8_2 = {}
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.time = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L7_2.source_relic = A0_2
  L8_2 = override_method
  L9_2 = L7_2.on_removed
  L10_2 = L4_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.on_removed = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invulnerable
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invulnerable = L8_2
  L8_2 = override_method
  L9_2 = L7_2.is_conflict_invincible
  L10_2 = L5_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.is_conflict_invincible = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.add_buff
  L10_2 = L7_2
  L11_2 = L2_2
  L8_2(L9_2, L10_2, L11_2)
  A0_2.mark_buff = L7_2
  L8_2 = {}
  A0_2.reflected_damage = L8_2
  L8_2 = override_method
  L9_2 = L2_2.do_die
  L10_2 = L2_1
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.do_die = L8_2
  L8_2 = override_method
  L9_2 = L2_2.take_damage
  L10_2 = L1_1
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.take_damage = L8_2
  L8_2 = override_method
  L9_2 = L2_2.do_delay_damage
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L2_2.do_delay_damage = L8_2
end

function L7_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroJackVlad_rare_1_sp3
  L3_2(L4_2, L5_2)
end

L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.preload_resources
L11_1 = L7_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.preload_resources = L9_1
L8_1 = relic
L9_1 = override_method
L10_1 = relic
L10_1 = L10_1.update
L11_1 = L0_1
L9_1 = L9_1(L10_1, L11_1)
L8_1.update = L9_1
L8_1 = relic
L9_1 = {}
L10_1 = {}
L10_1.time = 0.5
L10_1.name = "wait"
L11_1 = {}
L11_1.time = 0
L11_1.name = "apply"
L11_1.on_start = L6_1
L9_1[1] = L10_1
L9_1[2] = L11_1
L8_1.stages = L9_1
