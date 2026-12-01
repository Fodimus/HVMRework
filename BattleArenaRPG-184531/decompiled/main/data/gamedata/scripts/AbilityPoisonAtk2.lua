local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = 1532
L1_1 = 165
L2_1 = 465

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = {}
  L3_2.stars = 1
  L3_2.rank = 1
  L3_2.level = 1
  L4_2 = A1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = A1_2.self_camp
  L6_2 = -L6_2
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.level
    L9_2 = L3_2.level
    if L8_2 > L9_2 then
      L8_2 = L7_2.level
      L3_2.level = L8_2
    end
    L8_2 = L7_2.rank
    L9_2 = L3_2.rank
    if L8_2 > L9_2 then
      L8_2 = L7_2.rank
      L3_2.rank = L8_2
    end
    L8_2 = L7_2.stars
    L9_2 = L3_2.stars
    if L8_2 > L9_2 then
      L8_2 = L7_2.stars
      L3_2.stars = L8_2
    end
  end
  L4_2 = {}
  L4_2.id = A0_2
  L5_2 = L3_2.level
  L4_2.level = L5_2
  L5_2 = L3_2.stars
  L4_2.stars = L5_2
  L5_2 = L3_2.rank
  L4_2.rank = L5_2
  L5_2 = A1_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.relic_untargetable = true
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L6_2 = A1_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A1_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A1_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.passive_skill_list = L7_2
  L7_2 = {}
  L6_2.aura_skill_list = L7_2
  L7_2 = {}
  L6_2.negative_aura_skill_list = L7_2
  L7_2 = A2_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.mDuration = L7_2
  L7_2 = A2_2.def
  L7_2 = L7_2.base_value
  L6_2.power = L7_2
  L7_2 = A2_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.range = L7_2
  L7_2 = A2_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.mp_power = L7_2
  L7_2 = L3_2.level
  L6_2.skill_level = L7_2
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L1_1
  L7_2 = L7_2[L8_2]
  L9_2 = L6_2
  L8_2 = L6_2.add_buff
  L10_2 = L7_2
  L11_2 = A1_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A1_2.direction
  L6_2.direction = L8_2
  return L6_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.get_affected_camp
  L3_2 = A0_2.opp_camp
  L4_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_invulnerable
    L7_2 = L7_2(L8_2)
    if not L7_2 then
      L7_2 = Engine
      L7_2 = L7_2.calc_distance_linear
      L8_2 = A0_2.position
      L9_2 = L6_2.position
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = A0_2.range
      if L7_2 <= L8_2 then
        L9_2 = L6_2
        L8_2 = L6_2.take_damage
        L10_2 = {}
        L11_2 = A0_2.power
        L10_2.amount = L11_2
        L11_2 = Constants
        L11_2 = L11_2.damage_type
        L11_2 = L11_2.magic
        L10_2.damage_type = L11_2
        L10_2.field = "hp"
        L11_2 = A0_2.config
        L11_2 = L11_2.summoner
        L10_2.source = L11_2
        L8_2(L9_2, L10_2)
        L8_2 = Buff
        L8_2 = L8_2.create
        L9_2 = Defs
        L9_2 = L9_2.buffs
        L9_2 = L9_2.by_id
        L10_2 = L2_1
        L9_2 = L9_2[L10_2]
        L10_2 = L6_2
        L11_2 = A0_2.config
        L11_2 = L11_2.summoner
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = L6_2
        L9_2 = L6_2.add_buff
        L11_2 = L8_2
        L12_2 = A0_2.config
        L12_2 = L12_2.summoner
        L9_2(L10_2, L11_2, L12_2)
      end
    end
  end
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L7_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.last_cast = true
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A1_2.mDuration
    if L3_2 <= 0 then
      L3_2 = A1_2.last_cast
      if not L3_2 then
        L3_2 = L4_1
        L4_2 = A1_2
        L3_2(L4_2)
        A1_2.last_cast = true
        L4_2 = A1_2
        L3_2 = A1_2.do_die
        L3_2(L4_2)
    end
    else
      L3_2 = A0_2
      L4_2 = A1_2
      L5_2 = A2_2
      L3_2(L4_2, L5_2)
    end
  end
end

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = L3_1
  L6_2 = L0_1
  L7_2 = A0_2
  L8_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2
  L5_2.direction = A3_2
  if A4_2 then
    L7_2 = {}
    L8_2 = A2_2[1]
    L9_2 = L5_2.direction
    L9_2 = 50 * L9_2
    L8_2 = L8_2 - L9_2
    L9_2 = A2_2[2]
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L6_2 = L7_2
    L7_2 = L6_2[1]
    if not (799 < L7_2) then
      L7_2 = L6_2[1]
      if not (L7_2 < 1) then
        goto lbl_32
      end
    end
    L7_2 = A2_2[1]
    L8_2 = L5_2.direction
    L8_2 = 50 * L8_2
    L7_2 = L7_2 + L8_2
    L6_2[1] = L7_2
    L7_2 = L5_2.direction
    L7_2 = L7_2 * -1
    L5_2.direction = L7_2
  end
  ::lbl_32::
  L7_2 = A0_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.summon_unit
  L9_2 = L5_2
  L10_2 = L6_2
  L11_2 = A0_2
  L12_2 = "Birth"
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  L8_2 = L5_2
  L7_2 = L5_2.hide_hp_at_start
  L7_2(L8_2)
  L7_2 = override_method
  L8_2 = L5_2.get_hp_bar_visible
  L9_2 = L7_1
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.get_hp_bar_visible = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.add_hide_hp
  L7_2(L8_2)
  L7_2 = override_method
  L8_2 = L5_2.process_ai
  L9_2 = L6_1
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.process_ai = L7_2
  L7_2 = override_method
  L8_2 = L5_2.update
  L9_2 = L8_1
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.update = L7_2
  L7_2 = override_method
  L8_2 = L5_2.on_end_battle
  L9_2 = L5_1
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.on_end_battle = L7_2
  return L5_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_affected_camp
  L6_2 = L3_2.opp_camp
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = #L4_2
    if 0 < L5_2 then
      L5_2 = #L4_2
      if 1 < L5_2 then
        L5_2 = L3_2.battle
        L5_2 = L5_2.rand
        L7_2 = L5_2
        L6_2 = L5_2.random
        L8_2 = 1
        L9_2 = #L4_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = L4_2[L6_2]
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L3_2.mobs
        L10_2 = L9_1
        L11_2 = L3_2
        L12_2 = A1_2
        L13_2 = L7_2.position
        L14_2 = L3_2.direction
        L15_2 = true
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = L4_2
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L5_2
        L8_2 = L5_2.random
        L10_2 = 1
        L11_2 = #L4_2
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L6_2 = L8_2
        L7_2 = L4_2[L6_2]
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L3_2.mobs
        L10_2 = L9_1
        L11_2 = L3_2
        L12_2 = A1_2
        L13_2 = L7_2.position
        L14_2 = L3_2.direction
        L15_2 = true
        L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
      else
        L5_2 = L4_2[1]
        L6_2 = L9_1
        L7_2 = L3_2
        L8_2 = A1_2
        L9_2 = L5_2.position
        L10_2 = L3_2.direction
        L11_2 = true
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L3_2.mobs
        L9_2 = L6_2
        L7_2(L8_2, L9_2)
        L7_2 = {}
        L8_2 = L5_2.position
        L8_2 = L8_2[1]
        L9_2 = L3_2.direction
        L9_2 = 50 * L9_2
        L8_2 = L8_2 + L9_2
        L9_2 = L5_2.position
        L9_2 = L9_2[2]
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L8_2 = L7_2[1]
        L9_2 = L6_2.position
        L9_2 = L9_2[1]
        if L8_2 ~= L9_2 then
          L8_2 = L7_2[1]
          if 0 < L8_2 then
            L8_2 = L7_2[1]
            if L8_2 < 800 then
              L8_2 = table
              L8_2 = L8_2.insert
              L9_2 = L3_2.mobs
              L10_2 = L9_1
              L11_2 = L3_2
              L12_2 = A1_2
              L13_2 = L7_2
              L14_2 = L3_2.direction
              L14_2 = L14_2 * -1
              L15_2 = false
              L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
              L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
            end
          end
        end
      end
    end
  end
end

L11_1 = ability
L12_1 = override_method
L13_1 = ability
L13_1 = L13_1.take_effect_on
L14_1 = L10_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.take_effect_on = L12_1
L11_1 = ability
L11_1 = L11_1.unit
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_unit
  L14_1 = L0_1
  L15_1 = {}
  L16_1 = "Death"
  L17_1 = "Damaged"
  L18_1 = "Birth"
  L19_1 = "atk"
  L15_1[1] = L16_1
  L15_1[2] = L17_1
  L15_1[3] = L18_1
  L15_1[4] = L19_1
  L12_1(L13_1, L14_1, L15_1)
end
L12_1 = ability
L13_1 = L12_1
L12_1 = L12_1.register_additional_effect
L14_1 = Defs
L14_1 = L14_1.effects
L14_1 = L14_1.by_name
L14_1 = L14_1.shader_green
L12_1(L13_1, L14_1)
