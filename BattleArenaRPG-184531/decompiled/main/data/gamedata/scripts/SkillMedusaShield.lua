local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1

function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = L1_2.buff_effects
  L3_2 = L3_2.enchanted
  L4_2 = L1_2.battle
  L5_2 = L4_2
  L4_2 = L4_2.foreach_alive_unit
  L6_2 = L1_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L7_2.config
    L8_2 = L8_2.relic_untargetable
    if L8_2 then
    else
      L9_2 = L7_2
      L8_2 = L7_2.is_out_of_view
      L8_2 = L8_2(L9_2)
      if L8_2 then
      elseif L3_2 and L7_2 == L1_2 then
      else
        L8_2 = A0_2.affected_units
        L8_2 = L8_2[L7_2]
        if not L8_2 then
          L8_2 = table
          L8_2 = L8_2.insert
          L9_2 = L2_2
          L10_2 = L7_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  return L2_2
end

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = L0_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.get_random_target
  L5_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L3_2 then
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
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    if L6_2 then
      L6_2 = common
      L6_2 = L6_2.wraptable
      L7_2 = assert
      L8_2 = A0_2.def
      L8_2 = L8_2.skill
      L8_2 = L8_2.buff
      L7_2 = L7_2(L8_2)
      L8_2 = {}
      L9_2 = Defs
      L9_2 = L9_2.effects
      L9_2 = L9_2.by_name
      L9_2 = L9_2.Stun_with_stone
      L8_2.effect = L9_2
      L8_2.effect_name = "Stun_with_stone"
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
      L8_2 = A0_2.affected_units
      L8_2[L3_2] = true
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.used_relic_400
  if L3_2 then
    L4_2 = L3_2.need_cast
    if L4_2 then
      L4_2 = L3_2.need_cast
      if 0 < L4_2 then
        L4_2 = A1_2.battle
        L5_2 = L4_2
        L4_2 = L4_2.is_finished
        L4_2 = L4_2(L5_2)
        if not L4_2 then
          L4_2 = L1_1
          L5_2 = L3_2
          L4_2(L5_2)
          L4_2 = L3_2.need_cast
          L4_2 = L4_2 - 1
          L3_2.need_cast = L4_2
        end
      else
        L3_2.need_cast = nil
      end
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 < 0 then
    L4_2 = A1_2.hp
    L5_2 = A1_2.attribs
    L5_2 = L5_2.HP
    L4_2 = L4_2 / L5_2
    L5_2 = relic
    L5_2 = L5_2.hp_crit_coef
    if L5_2 then
      L5_2 = relic
      L5_2 = L5_2.hp_crit_coef
      if L4_2 <= L5_2 then
        L5_2 = relic
        L5_2 = L5_2.hp_crit_coef
        L5_2 = L5_2 - L4_2
        L6_2 = relic
        L6_2 = L6_2.def
        L6_2 = L6_2.skill
        L6_2 = L6_2.script_args
        L6_2 = L6_2[1]
        L6_2 = L5_2 / L6_2
        L7_2 = math
        L7_2 = L7_2.floor
        L8_2 = L6_2
        L7_2 = L7_2(L8_2)
        L7_2 = 1 + L7_2
        L8_2 = relic
        L8_2.need_cast = L7_2
        L8_2 = relic
        L9_2 = relic
        L9_2 = L9_2.hp_crit_coef
        L10_2 = relic
        L10_2 = L10_2.def
        L10_2 = L10_2.skill
        L10_2 = L10_2.script_args
        L10_2 = L10_2[2]
        L10_2 = L10_2 * L7_2
        L9_2 = L9_2 - L10_2
        L8_2.hp_crit_coef = L9_2
        L8_2 = relic
        L8_2 = L8_2.active_in_battle
        if not L8_2 then
          L8_2 = relic
          L8_2.cast_after_death = true
          L8_2 = relic
          L9_2 = L8_2
          L8_2 = L8_2.activate
          L8_2(L9_2)
        end
      end
    end
  end
  return L3_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  if L2_2 then
    L3_2 = A1_2.def
    L3_2 = L3_2.skill
    L3_2 = L3_2.script_args
    L3_2 = L3_2[1]
    A1_2.hp_crit_coef = L3_2
    L3_2 = override_method
    L4_2 = L2_2.set_hp
    L5_2 = L3_1
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.set_hp = L3_2
  end
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.unit
  L3_2 = {}
  A0_2.affected_units = L3_2
  if L2_2 then
    L2_2.used_relic_400 = A0_2
    L3_2 = override_method
    L4_2 = L2_2.do_delay_damage
    L5_2 = L2_1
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
  L5_2 = L5_2.Stun_with_stone
  L3_2(L4_2, L5_2)
end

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
L9_1 = L9_1.apply_start_change
L10_1 = L4_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.apply_start_change = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "apply"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
