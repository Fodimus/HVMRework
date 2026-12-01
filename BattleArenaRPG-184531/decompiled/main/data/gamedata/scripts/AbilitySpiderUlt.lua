local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = "HeroSpider_spider_big"
L2_1 = "HeroSpider"

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.target
  L3_2 = A1_2.distance
  L4_2 = A1_2.unit
  L4_2 = L4_2.buff_effects
  L4_2 = L4_2.enchanted
  if L2_2 then
    L6_2 = L2_2
    L5_2 = L2_2.is_alive
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_49
    end
  end
  L5_2 = L3_2
  L6_2 = nil
  L7_2 = A1_2.unit
  L7_2 = L7_2.battle
  L8_2 = L7_2
  L7_2 = L7_2.foreach_alive_unit
  L9_2 = A1_2.unit
  L9_2 = L9_2.opp_camp
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  for L10_2 in L7_2, L8_2, L9_2 do
    if L10_2 == L2_2 then
    else
      if L4_2 then
        L11_2 = A1_2.unit
        if L10_2 == L11_2 then
      end
      else
        L11_2 = Engine
        L11_2 = L11_2.calc_distance_linear
        L12_2 = L10_2.position
        L13_2 = A1_2.position
        L11_2 = L11_2(L12_2, L13_2)
        if L5_2 > L11_2 then
          L5_2 = L11_2
          L6_2 = L10_2
        end
      end
    end
  end
  if L6_2 then
    L2_2 = L6_2
  else
    L2_2 = nil
  end
  ::lbl_49::
  A1_2.target = L2_2
  L5_2 = A1_2.target
  return L5_2
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.poison_effect
  if L2_2 then
    L2_2 = A1_2.poison_effect
    L3_2 = L2_2
    L2_2 = L2_2.destroy
    L2_2(L3_2)
  end
  L2_2 = A1_2.target
  if L2_2 then
    L2_2 = A1_2.target
    L2_2 = L2_2.effect_dmg
    if L2_2 then
      L2_2 = A1_2.target
      L2_2.effect_dmg = nil
    end
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.dmg
    if not L4_2 then
      A1_2.dmg = true
      A1_2.interval = 1
      L4_2 = A1_2.unit
      L4_2 = L4_2.battle
      L4_2 = L4_2.delegate
      if L4_2 then
        L4_2 = A1_2.unit
        L4_2 = L4_2.battle
        L4_2 = L4_2.delegate
        L5_2 = L4_2
        L4_2 = L4_2.add_effect
        L6_2 = {}
        L7_2 = Defs
        L7_2 = L7_2.effects
        L7_2 = L7_2.by_name
        L7_2 = L7_2.HeroButcher_Sp1_pool
        L6_2.def = L7_2
        L7_2 = A1_2.position
        L6_2.origin = L7_2
        L4_2 = L4_2(L5_2, L6_2)
        A1_2.poison_effect = L4_2
      end
      L5_2 = A1_2
      L4_2 = A1_2.select_target
      L4_2 = L4_2(L5_2)
      A2_2 = L4_2
      if A2_2 then
        L5_2 = A2_2
        L4_2 = A2_2.is_alive
        L4_2 = L4_2(L5_2)
        if L4_2 then
          goto lbl_41
        end
      end
      do return end
      ::lbl_41::
      L4_2 = 435
      L5_2 = Defs
      L5_2 = L5_2.buffs
      L5_2 = L5_2.by_id
      L5_2 = L5_2[L4_2]
      L7_2 = A2_2
      L6_2 = A2_2.add_buff
      L8_2 = L5_2
      L9_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2)
    else
      A1_2.interval = 6
      L4_2 = A1_2.damage_count
      L5_2 = 1
      L6_2 = L4_2
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        if A2_2 then
          L10_2 = A2_2
          L9_2 = A2_2.is_alive
          L9_2 = L9_2(L10_2)
          if L9_2 then
            goto lbl_64
          end
        end
        do return end
        ::lbl_64::
        L10_2 = A2_2
        L9_2 = A2_2.take_damage
        L11_2 = {}
        L12_2 = A1_2.damage
        L11_2.amount = L12_2
        L12_2 = Constants
        L12_2 = L12_2.damage_type
        L12_2 = L12_2.magic
        L11_2.damage_type = L12_2
        L11_2.field = "hp"
        L12_2 = A1_2.unit
        L11_2.source = L12_2
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 and 0 < L9_2 then
          L10_2 = A2_2.effect_dmg
          if not L10_2 then
            L11_2 = A2_2
            L10_2 = A2_2.add_effect
            L12_2 = {}
            L13_2 = Defs
            L13_2 = L13_2.effects
            L13_2 = L13_2.by_name
            L13_2 = L13_2.hit_snd_voron_attack_2
            L12_2.def = L13_2
            L10_2(L11_2, L12_2)
            A2_2.effect_dmg = true
          end
        end
      end
      if A2_2 then
        L6_2 = A2_2
        L5_2 = A2_2.is_alive
        L5_2 = L5_2(L6_2)
        if L5_2 then
          goto lbl_100
        end
      end
      do return end
      ::lbl_100::
      L5_2 = 436
      L6_2 = A1_2.hp_value
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = Defs
      L8_2 = L8_2.buffs
      L8_2 = L8_2.by_id
      L8_2 = L8_2[L5_2]
      L9_2 = {}
      L9_2.HEALTH_SUPPLY = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      L9_2 = A2_2
      L8_2 = A2_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.poison_effect
      if L8_2 then
        L8_2 = A1_2.poison_effect
        L9_2 = L8_2
        L8_2 = L8_2.destroy
        L8_2(L9_2)
      end
      A2_2.effect_dmg = nil
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.def
  L5_2 = A1_2.target
  if not L5_2 then
    return
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = L4_2
  L7_2 = {}
  L8_2 = Constants
  L8_2 = L8_2.damage_type
  L8_2 = L8_2.unknown
  L7_2.damage_type = L8_2
  L7_2.buff_id = 0
  L5_2 = L5_2(L6_2, L7_2)
  A1_2.def = L5_2
  L5_2 = Unit
  L6_2 = L5_2
  L5_2 = L5_2.get_position_near_target
  L7_2 = A1_2.target
  L7_2 = L7_2.position
  L8_2 = A1_2.target
  L8_2 = L8_2.direction
  L9_2 = 70
  L10_2 = 0
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L6_2 = A1_2.unit
  L7_2 = L2_1
  L8_2 = "#animation_"
  L9_2 = L1_1
  L7_2 = L7_2 .. L8_2 .. L9_2
  L8_2 = {}
  L9_2 = L6_2.opp_camp
  L8_2.affected_camp = L9_2
  L8_2.position = L5_2
  L8_2.effect = L7_2
  L8_2.interval = 0.7
  L8_2.time = 3.333333
  L8_2.effect_scale = 0.12
  L9_2 = A1_2.target
  L9_2 = L9_2.direction
  if L9_2 == 1 then
    L8_2.reflection = true
  else
    L8_2.reflection = false
  end
  L9_2 = {}
  L10_2 = A1_2.def
  L10_2 = L10_2.base_value
  L9_2.damage = L10_2
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[1]
  L9_2.damage_count = L10_2
  L10_2 = A1_2.target
  L9_2.target = L10_2
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[2]
  L9_2.hp_value = L10_2
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[3]
  L9_2.distance = L10_2
  L10_2 = L0_1.create
  L11_2 = L6_2
  L12_2 = L8_2
  L13_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = override_method
  L12_2 = L10_2.take_effect_on
  L13_2 = L5_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.take_effect_on = L11_2
  L11_2 = override_method
  L12_2 = L10_2.select_target
  L13_2 = L3_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.select_target = L11_2
  L11_2 = override_method
  L12_2 = L10_2.terminate
  L13_2 = L4_1
  L11_2 = L11_2(L12_2, L13_2)
  L10_2.terminate = L11_2
  L11_2 = L6_2.battle
  L12_2 = L11_2
  L11_2 = L11_2.add_area
  L13_2 = L10_2
  L11_2(L12_2, L13_2)
  A1_2.def = L4_2
end

L7_1 = ability
L8_1 = override_method
L9_1 = ability
L9_1 = L9_1.take_effect_at
L10_1 = L6_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.take_effect_at = L8_1
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1.HeroButcher_Sp1_pool
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1[L1_1]
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_effect
L9_1 = Defs
L9_1 = L9_1.effects
L9_1 = L9_1.by_name
L9_1 = L9_1.hit_snd_voron_attack_2
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_buff
L9_1 = 435
L7_1(L8_1, L9_1)
L7_1 = ability
L8_1 = L7_1
L7_1 = L7_1.register_additional_buff
L9_1 = 436
L7_1(L8_1, L9_1)
