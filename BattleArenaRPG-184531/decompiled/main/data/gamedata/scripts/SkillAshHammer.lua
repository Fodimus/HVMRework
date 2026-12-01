local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 0.8

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L3_2 = Constants
  L3_2 = L3_2.damage_type
  L3_2 = L3_2.holy
  L2_2.damage_type = L3_2
  L2_2.field = "hp"
  L2_2.source = L1_2
  L4_2 = A0_2
  L3_2 = A0_2.get_arg0
  L3_2 = L3_2(L4_2)
  L2_2.amount = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.search_all_targets
  L5_2 = L1_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.def
  L4_2 = L4_2.skill
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = ipairs
  L6_2 = L3_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = Engine
    L10_2 = L10_2.calc_distance_sq
    L11_2 = L9_2.position
    L12_2 = L1_2.position
    L10_2 = L10_2(L11_2, L12_2)
    L10_2 = L10_2 ^ 0.5
    if L4_2 > L10_2 then
      L12_2 = A0_2
      L11_2 = A0_2.do_damage
      L13_2 = L9_2
      L14_2 = L2_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      if L11_2 then
        L11_2 = common
        L11_2 = L11_2.wraptable
        L12_2 = assert
        L13_2 = A0_2.def
        L13_2 = L13_2.skill
        L13_2 = L13_2.buff
        L12_2 = L12_2(L13_2)
        L13_2 = {}
        L14_2 = L9_2.attribs
        L14_2 = L14_2.HP
        L14_2 = -L14_2
        L15_2 = A0_2.def
        L15_2 = L15_2.skill
        L15_2 = L15_2.script_args
        L15_2 = L15_2[3]
        L14_2 = L14_2 * L15_2
        L13_2.HEALTH_SUPPLY = L14_2
        L11_2 = L11_2(L12_2, L13_2)
        L12_2 = Buff
        L12_2 = L12_2.create
        L13_2 = L11_2
        L14_2 = L9_2
        L15_2 = L1_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = L9_2
        L13_2 = L9_2.add_buff
        L15_2 = L12_2
        L16_2 = L1_2
        L13_2(L14_2, L15_2, L16_2)
      end
    end
  end
  L6_2 = L1_2
  L5_2 = L1_2.add_effect
  L7_2 = {}
  L8_2 = Defs
  L8_2 = L8_2.effects
  L8_2 = L8_2.by_name
  L8_2 = L8_2.TitanPanda_exp
  L7_2.def = L8_2
  L7_2.external = true
  L5_2(L6_2, L7_2)
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = relic
  L3_2 = L3_2.need_cast
  if L3_2 then
    L3_2 = relic
    L3_2 = L3_2.need_cast
    if 0 < L3_2 then
      L3_2 = A1_2.battle
      L4_2 = L3_2
      L3_2 = L3_2.is_finished
      L3_2 = L3_2(L4_2)
      if not L3_2 then
        L3_2 = L1_1
        L4_2 = relic
        L3_2(L4_2)
        L3_2 = relic
        L4_2 = relic
        L4_2 = L4_2.need_cast
        L4_2 = L4_2 - 1
        L3_2.need_cast = L4_2
      end
  end
  else
    L3_2 = relic
    L3_2.need_cast = nil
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
        L10_2 = L10_2[1]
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
    L3_2 = L0_1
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
  if L2_2 then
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
  L5_2 = L5_2.TitanPanda_exp
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroPunisher_flame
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
