local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = 30
L1_1 = 0.5
L2_1 = 5
L3_1 = 0.5
L4_1 = 300
L5_1 = 100

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.battle
  L4_2 = L3_2.tick
  L5_2 = L3_2.tick_interval
  L4_2 = L4_2 * L5_2
  L5_2 = L0_1
  if L4_2 > L5_2 then
    L5_2 = A1_2.active_in_battle
    if not L5_2 then
      L6_2 = A1_2
      L5_2 = A1_2.activate
      L5_2(L6_2)
    end
  end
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
  L5_2 = L5_2.Karma_rare_2_field
  L3_2(L4_2, L5_2)
end

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.unit
  L3_2 = L1_2
  L2_2 = L1_2.get_affected_camp
  L4_2 = L1_2.opp_camp
  L5_2 = true
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L1_2.position
    L5_2 = L5_2[1]
    L6_2 = L3_2.position
    L6_2 = L6_2[1]
    if L5_2 >= L6_2 then
      L5_2 = -1
      if L5_2 then
        goto lbl_21
      end
    end
    L5_2 = 1
    ::lbl_21::
    L6_2 = {}
    L7_2 = L3_2.position
    L6_2.origin = L7_2
    L6_2.dir = L5_2
    return L6_2
  end
  L5_2 = nil
  return L5_2
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.rand
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A1_2[1]
  L3_2 = L3_2(L4_2)
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A1_2[2]
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = L4_1
  L6_2 = L3_2 - L6_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_1
  L7_2 = L3_2 + L7_2
  L8_2 = 800
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L2_2
  L7_2 = L2_2.random
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L2_2
  L8_2 = L2_2.random
  L10_2 = L4_2 - 50
  L11_2 = L4_2 + 50
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = {}
  L10_2 = L7_2
  L11_2 = L8_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  return L9_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.caster
  L3_2 = A1_2.origin
  L5_2 = L2_2
  L4_2 = L2_2.get_affected_camp
  L6_2 = L2_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_linear
    L11_2 = L3_2
    L12_2 = L9_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = L5_1
    if L10_2 <= L11_2 then
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L2_2.relic_reflection_damage_85
      L13_2 = {}
      L13_2.target = L9_2
      L14_2 = A1_2.damage
      L13_2.dmg_data = L14_2
      L11_2(L12_2, L13_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2(L6_2)
end

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2.caster
  L4_2 = A0_2.origin_target
  if not L4_2 then
    L4_2 = L8_1
    L5_2 = A0_2.source_relic
    L4_2 = L4_2(L5_2)
    A0_2.origin_target = L4_2
    L4_2 = A0_2.origin_target
    L1_2 = L4_2 or L1_2
    if L4_2 then
      L4_2 = A0_2.origin_target
      L1_2 = L4_2.dir
    end
    L4_2 = A0_2.origin_target
    L2_2 = L4_2 or L2_2
    if L4_2 then
      L4_2 = A0_2.origin_target
      L2_2 = L4_2.origin
    end
  else
    L4_2 = A0_2.origin_target
    L1_2 = L4_2.dir
    L4_2 = L9_1
    L5_2 = L3_2
    L6_2 = A0_2.origin_target
    L6_2 = L6_2.origin
    L4_2 = L4_2(L5_2, L6_2)
    L2_2 = L4_2
  end
  if L2_2 and L1_2 then
    L4_2 = L3_2.battle
    L4_2 = L4_2.delegate
    if L4_2 then
      L4_2 = L3_2.battle
      L4_2 = L4_2.delegate
      L5_2 = L4_2
      L4_2 = L4_2.add_effect
      L6_2 = {}
      L7_2 = Defs
      L7_2 = L7_2.effects
      L7_2 = L7_2.by_name
      L7_2 = L7_2.Karma_rare_2_field
      L6_2.def = L7_2
      L6_2.origin = L2_2
      L6_2.dir = L1_2
      L4_2(L5_2, L6_2)
    end
    L4_2 = Defs
    L4_2 = L4_2.buffs
    L4_2 = L4_2.by_id
    L5_2 = A0_2.def
    L5_2 = L5_2.id
    L4_2 = L4_2[L5_2]
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = L3_1
    L7_2.time = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = Buff
    L6_2 = L6_2.create
    L7_2 = L5_2
    L8_2 = L3_2
    L9_2 = L3_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L6_2.origin = L2_2
    L7_2 = {}
    L8_2 = Constants
    L8_2 = L8_2.damage_type
    L8_2 = L8_2.magic
    L7_2.damage_type = L8_2
    L7_2.field = "hp"
    L7_2.source = L3_2
    L8_2 = A0_2.source_relic
    L9_2 = L8_2
    L8_2 = L8_2.get_arg0
    L8_2 = L8_2(L9_2)
    L7_2.amount = L8_2
    L6_2.damage = L7_2
    L7_2 = override_method
    L8_2 = L6_2.on_removed_damage
    L9_2 = L10_1
    L7_2 = L7_2(L8_2, L9_2)
    L6_2.on_removed_damage = L7_2
    L8_2 = L3_2
    L7_2 = L3_2.add_buff
    L9_2 = L6_2
    L10_2 = L3_2
    L7_2(L8_2, L9_2, L10_2)
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.sphere_count
  L4_2 = L2_1
  if L3_2 < L4_2 then
    L3_2 = A1_2.attack_timer
    L4_2 = L1_1
    if L3_2 >= L4_2 then
      A1_2.attack_timer = 0
      L3_2 = A1_2.sphere_count
      L3_2 = L3_2 + 1
      A1_2.sphere_count = L3_2
      L3_2 = L11_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.def
  L2_2 = L2_2.skill
  L2_2 = L2_2.buff
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A0_2.unit
  L6_2 = A0_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_1
  L3_2.attack_timer = L4_2
  L3_2.sphere_count = 0
  L3_2.source_relic = A0_2
  L4_2 = override_method
  L5_2 = L3_2.update
  L6_2 = L12_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.update = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invulnerable
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invulnerable = L4_2
  L4_2 = override_method
  L5_2 = L3_2.is_conflict_invincible
  L6_2 = L13_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.is_conflict_invincible = L4_2
  L4_2 = A0_2.unit
  L5_2 = L4_2
  L4_2 = L4_2.add_buff
  L6_2 = L3_2
  L7_2 = A0_2.unit
  L4_2(L5_2, L6_2, L7_2)
end

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.relic_reflection_damage_85
  L3_2 = L3_2[1]
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = ipairs
      L4_2 = A1_2.relic_reflection_damage_85
      if not L4_2 then
        L4_2 = {}
      end
      L3_2, L4_2, L5_2 = L3_2(L4_2)
      for L6_2, L7_2 in L3_2, L4_2, L5_2 do
        L8_2 = L7_2.target
        if L8_2 then
          L8_2 = L7_2.target
          if L8_2 ~= A1_2 then
            L8_2 = L7_2.target
            L9_2 = L8_2
            L8_2 = L8_2.is_alive
            L8_2 = L8_2(L9_2)
            if L8_2 then
              L8_2 = L7_2.target
              L9_2 = L8_2
              L8_2 = L8_2.take_damage
              L10_2 = L7_2.dmg_data
              L8_2(L9_2, L10_2)
            end
          end
        end
      end
    end
  end
  L3_2 = {}
  A1_2.relic_reflection_damage_85 = L3_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = L2_2.manual_skill
    if L3_2 then
      L3_2 = {}
      L2_2.relic_reflection_damage_85 = L3_2
      L3_2 = override_method
      L4_2 = L2_2.do_delay_damage
      L5_2 = L15_1
      L3_2 = L3_2(L4_2, L5_2)
      L2_2.do_delay_damage = L3_2
    end
  end
end

L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.update
L20_1 = L6_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.update = L18_1
L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.preload_resources
L20_1 = L7_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.preload_resources = L18_1
L17_1 = relic
L18_1 = override_method
L19_1 = relic
L19_1 = L19_1.apply_start_change
L20_1 = L16_1
L18_1 = L18_1(L19_1, L20_1)
L17_1.apply_start_change = L18_1
L17_1 = relic
L18_1 = {}
L19_1 = {}
L19_1.time = 0.5
L19_1.name = "wait"
L20_1 = {}
L20_1.time = 0
L20_1.name = "activate"
L20_1.on_start = L14_1
L18_1[1] = L19_1
L18_1[2] = L20_1
L17_1.stages = L18_1
