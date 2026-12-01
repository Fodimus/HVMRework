local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.spider_small = "HeroSpider_spider_small"
L2_1.spider_big = "HeroSpider_spider_big"
L2_1.spider_atk_web = "HeroSpider_attack_exp"
L1_1.HeroSpider = L2_1
L2_1 = {}
L2_1.spider_small = "HeroSpider_epic_1_spider_small"
L2_1.spider_big = "HeroSpider_epic_1_spider_big"
L2_1.spider_atk_web = "HeroSpider_attack_exp"
L1_1.HeroSpider_epic_1 = L2_1
L2_1 = {}
L2_1.spider_small = "HeroSpider_epic_2_spider_small"
L2_1.spider_big = "HeroSpider_epic_2_spider_big"
L2_1.spider_atk_web = "HeroSpider_epic_2_attack_exp"
L1_1.HeroSpider_epic_2 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroSpider_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.spider_atk_web
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.spider_atk_web
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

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
  L2_2 = A1_2.unit
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.heal_effect
    if L2_2 then
      L2_2 = A1_2.unit
      L2_2.heal_effect = nil
    end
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
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "HeroSpider ult: stan buf "
      L6_2 = A2_2.def
      L6_2 = L6_2.id
      L4_2(L5_2, L6_2)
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
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "HeroSpider ult: damage"
      L4_2(L5_2)
      A1_2.interval = 6
      L4_2 = A1_2.heal
      L5_2 = A1_2.damage_count
      L6_2 = 1
      L7_2 = L5_2
      L8_2 = 1
      for L9_2 = L6_2, L7_2, L8_2 do
        if A2_2 then
          L11_2 = A2_2
          L10_2 = A2_2.is_alive
          L10_2 = L10_2(L11_2)
          if L10_2 then
            goto lbl_75
          end
        end
        do return end
        ::lbl_75::
        L11_2 = A2_2
        L10_2 = A2_2.is_invulnerable
        L10_2 = L10_2(L11_2)
        if L10_2 then
          L11_2 = A2_2
          L10_2 = A2_2.add_invulnerable_popup
          L10_2(L11_2)
          return
        end
        L11_2 = A2_2
        L10_2 = A2_2.take_damage
        L12_2 = {}
        L13_2 = A1_2.damage
        L12_2.amount = L13_2
        L13_2 = Constants
        L13_2 = L13_2.damage_type
        L13_2 = L13_2.magic
        L12_2.damage_type = L13_2
        L12_2.field = "hp"
        L13_2 = A1_2.unit
        L12_2.source = L13_2
        L10_2 = L10_2(L11_2, L12_2)
        if L10_2 and 0 < L10_2 then
          L11_2 = A2_2.effect_dmg
          if not L11_2 then
            L12_2 = A2_2
            L11_2 = A2_2.add_effect
            L13_2 = {}
            L14_2 = Defs
            L14_2 = L14_2.effects
            L14_2 = L14_2.by_name
            L14_2 = L14_2.hit_snd_voron_attack_2
            L13_2.def = L14_2
            L11_2(L12_2, L13_2)
            A2_2.effect_dmg = true
          end
          if 0 < L4_2 then
            L11_2 = A1_2.unit
            L12_2 = L11_2
            L11_2 = L11_2.take_heal
            L13_2 = L4_2 * L10_2
            L14_2 = "hp"
            L15_2 = A1_2.unit
            L11_2(L12_2, L13_2, L14_2, L15_2)
            L11_2 = A1_2.unit
            L11_2 = L11_2.heal_effect
            if not L11_2 then
              L11_2 = A1_2.unit
              L12_2 = L11_2
              L11_2 = L11_2.add_effect
              L13_2 = {}
              L14_2 = Defs
              L14_2 = L14_2.effects
              L14_2 = L14_2.by_name
              L14_2 = L14_2.heal_plus
              L13_2.def = L14_2
              L11_2(L12_2, L13_2)
              L11_2 = A1_2.unit
              L11_2.heal_effect = true
            end
          end
        end
      end
      if A2_2 then
        L7_2 = A2_2
        L6_2 = A2_2.is_alive
        L6_2 = L6_2(L7_2)
        if L6_2 then
          goto lbl_141
        end
      end
      do return end
      ::lbl_141::
      L6_2 = log
      L6_2 = L6_2.info
      L7_2 = "HeroSpider ult: extra_health_supply"
      L6_2(L7_2)
      L6_2 = 436
      L7_2 = A1_2.extra_health_supply
      L8_2 = A1_2.hp_value
      L8_2 = L8_2 + L7_2
      L9_2 = common
      L9_2 = L9_2.wraptable
      L10_2 = Defs
      L10_2 = L10_2.buffs
      L10_2 = L10_2.by_id
      L10_2 = L10_2[L6_2]
      L11_2 = {}
      L11_2.HEALTH_SUPPLY = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = A2_2
      L10_2 = A2_2.add_buff
      L12_2 = L9_2
      L13_2 = A1_2.unit
      L10_2(L11_2, L12_2, L13_2)
      L10_2 = A1_2.poison_effect
      if L10_2 then
        L10_2 = A1_2.poison_effect
        L11_2 = L10_2
        L10_2 = L10_2.destroy
        L10_2(L11_2)
      end
      L10_2 = A1_2.unit
      L10_2.heal_effect = nil
      A2_2.effect_dmg = nil
    end
  end
  return L3_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L6_2 = 0
  L7_2 = 0
  L8_2 = A1_2.unit
  L8_2 = L8_2.skills
  L8_2 = L8_2.HeroSpider_atk5
  if L8_2 then
    L9_2 = L8_2.def
    L9_2 = L9_2.script_args
    L9_2 = L9_2[1]
    L7_2 = L9_2 / 100
    L9_2 = L8_2.def
    L6_2 = L9_2.base_value
  end
  L9_2 = A1_2.unit
  L10_2 = L9_2.def
  L10_2 = L10_2.skelet
  L11_2 = L10_2
  L12_2 = "#animation_"
  L13_2 = L1_1[L10_2]
  L13_2 = L13_2.spider_big
  L11_2 = L11_2 .. L12_2 .. L13_2
  L12_2 = {}
  L13_2 = L9_2.opp_camp
  L12_2.affected_camp = L13_2
  L12_2.position = L5_2
  L12_2.effect = L11_2
  L12_2.interval = 0.7
  L12_2.time = 3.333333
  L12_2.effect_scale = 0.12
  L13_2 = A1_2.target
  L13_2 = L13_2.direction
  if L13_2 == 1 then
    L12_2.reflection = true
  else
    L12_2.reflection = false
  end
  L13_2 = {}
  L14_2 = A1_2.def
  L14_2 = L14_2.base_value
  L13_2.damage = L14_2
  L14_2 = A1_2.def
  L14_2 = L14_2.script_args
  L14_2 = L14_2[1]
  L13_2.damage_count = L14_2
  L14_2 = A1_2.target
  L13_2.target = L14_2
  L13_2.extra_health_supply = L6_2
  L14_2 = A1_2.def
  L14_2 = L14_2.script_args
  L14_2 = L14_2[2]
  L13_2.hp_value = L14_2
  L13_2.heal = L7_2
  L14_2 = A1_2.def
  L14_2 = L14_2.script_args
  L14_2 = L14_2[3]
  L13_2.distance = L14_2
  L14_2 = L0_1.create
  L15_2 = L9_2
  L16_2 = L12_2
  L17_2 = L13_2
  L14_2 = L14_2(L15_2, L16_2, L17_2)
  L15_2 = override_method
  L16_2 = L14_2.take_effect_on
  L17_2 = L5_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.take_effect_on = L15_2
  L15_2 = override_method
  L16_2 = L14_2.select_target
  L17_2 = L3_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.select_target = L15_2
  L15_2 = override_method
  L16_2 = L14_2.terminate
  L17_2 = L4_1
  L15_2 = L15_2(L16_2, L17_2)
  L14_2.terminate = L15_2
  L15_2 = L9_2.battle
  L16_2 = L15_2
  L15_2 = L15_2.add_area
  L17_2 = L14_2
  L15_2(L16_2, L17_2)
  A1_2.def = L4_2
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  return L2_2
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = 0
  L3_2 = 435
  L4_2 = Defs
  L4_2 = L4_2.buffs
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L3_2]
  L5_2 = 100
  L6_2 = L4_2.time
  L7_2 = 10 * L6_2
  L7_2 = L7_2 - 1
  L7_2 = L7_2 * 0.04
  L6_2 = 1 + L7_2
  L7_2 = A1_2.level
  L7_2 = L7_2 * L5_2
  L7_2 = L7_2 * L6_2
  L2_2 = L2_2 + L7_2
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroSpider_atk4
  if L4_2 then
    L5_2 = A1_2.extra_dmg
    if not L5_2 then
      L5_2 = A1_2.def
      L6_2 = L4_2.def
      L6_2 = L6_2.base_value
      L7_2 = A1_2.def
      L7_2 = L7_2.base_value
      L6_2 = L6_2 + L7_2
      L7_2 = common
      L7_2 = L7_2.wraptable
      L8_2 = L5_2
      L9_2 = {}
      L9_2.base_value = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      A1_2.def = L7_2
      A1_2.extra_dmg = true
    end
  end
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L5_2 = A1_2.def
    L6_2 = A1_2.unit
    L6_2 = L6_2.def
    L6_2 = L6_2.skelet
    L7_2 = common
    L7_2 = L7_2.wraptable
    L8_2 = L5_2
    L9_2 = {}
    L10_2 = Constants
    L10_2 = L10_2.damage_type
    L10_2 = L10_2.unknown
    L9_2.damage_type = L10_2
    L10_2 = Defs
    L10_2 = L10_2.effects
    L10_2 = L10_2.by_name
    L11_2 = L1_1[L6_2]
    L11_2 = L11_2.spider_small
    L10_2 = L10_2[L11_2]
    L9_2.impact_effect = L10_2
    L10_2 = L1_1[L6_2]
    L10_2 = L10_2.spider_small
    L9_2.impact_effect_name = L10_2
    L7_2 = L7_2(L8_2, L9_2)
    A1_2.def = L7_2
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.alive_camps
    L9_2 = A1_2
    L8_2 = A1_2.affected_camp
    L8_2 = L8_2(L9_2)
    L7_2 = L7_2[L8_2]
    L8_2 = {}
    L9_2 = 1
    L10_2 = 3
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = L7_2[L12_2]
      if L13_2 then
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L8_2
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      else
        L14_2 = A1_2.unit
        L14_2 = L14_2.battle
        L14_2 = L14_2.rand
        L16_2 = L14_2
        L15_2 = L14_2.random
        L17_2 = 1
        L18_2 = #L7_2
        L15_2 = L15_2(L16_2, L17_2, L18_2)
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L8_2
        L18_2 = L7_2[L15_2]
        L16_2(L17_2, L18_2)
      end
    end
    L9_2 = pairs
    L10_2 = L8_2
    L9_2, L10_2, L11_2 = L9_2(L10_2)
    for L12_2, L13_2 in L9_2, L10_2, L11_2 do
      L15_2 = A1_2
      L14_2 = A1_2.take_effect_on
      L16_2 = L13_2
      L17_2 = A1_2.unit
      L14_2(L15_2, L16_2, L17_2)
    end
    A1_2.affected_list = L8_2
    A1_2.def = L5_2
  else
    L5_2 = pairs
    L6_2 = A1_2.affected_list
    if not L6_2 then
      L6_2 = {}
    end
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2
      L11_2 = A1_2
      L12_2 = L9_2.position
      L13_2 = A1_2.unit
      L10_2(L11_2, L12_2, L13_2)
    end
  end
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 ~= L5_2 and A3_2 == A1_2 then
    L5_2 = A1_2
    L4_2 = A1_2.hurt
    L4_2(L5_2)
    L4_2 = A1_2.skills
    L4_2 = L4_2.HeroSpider_atk3
    L6_2 = A1_2
    L5_2 = A1_2.cast_skill
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L11_1 = hero
L12_1 = override_method
L13_1 = hero
L13_1 = L13_1.reset
L14_1 = L2_1
L12_1 = L12_1(L13_1, L14_1)
L11_1.reset = L12_1
L11_1 = hero
L11_1 = L11_1.skills
L11_1 = L11_1.HeroSpider_ult
if L11_1 then
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 435
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_buff
  L14_1 = 436
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.HeroButcher_Sp1_pool
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L15_1 = hero
  L15_1 = L15_1.def
  L15_1 = L15_1.skelet
  L15_1 = L1_1[L15_1]
  L15_1 = L15_1.spider_big
  L14_1 = L14_1[L15_1]
  L12_1(L13_1, L14_1)
  L13_1 = L11_1
  L12_1 = L11_1.register_additional_effect
  L14_1 = Defs
  L14_1 = L14_1.effects
  L14_1 = L14_1.by_name
  L14_1 = L14_1.hit_snd_voron_attack_2
  L12_1(L13_1, L14_1)
  L12_1 = override_method
  L13_1 = L11_1.take_effect_at
  L14_1 = L6_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.take_effect_at = L12_1
  L12_1 = override_method
  L13_1 = L11_1.calc_events_multiplier
  L14_1 = L7_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.calc_events_multiplier = L12_1
  L12_1 = override_method
  L13_1 = L11_1.gs_by_buff
  L14_1 = L8_1
  L12_1 = L12_1(L13_1, L14_1)
  L11_1.gs_by_buff = L12_1
end
L12_1 = hero
L12_1 = L12_1.skills
L12_1 = L12_1.HeroSpider_atk
if L12_1 then
  L14_1 = L12_1
  L13_1 = L12_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L16_1 = hero
  L16_1 = L16_1.def
  L16_1 = L16_1.skelet
  L16_1 = L1_1[L16_1]
  L16_1 = L16_1.spider_atk_web
  L15_1 = L15_1[L16_1]
  L13_1(L14_1, L15_1)
end
L13_1 = hero
L13_1 = L13_1.skills
L13_1 = L13_1.HeroSpider_atk3
if L13_1 then
  L15_1 = L13_1
  L14_1 = L13_1.register_additional_effect
  L16_1 = Defs
  L16_1 = L16_1.effects
  L16_1 = L16_1.by_name
  L17_1 = hero
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.spider_small
  L16_1 = L16_1[L17_1]
  L14_1(L15_1, L16_1)
  L14_1 = override_method
  L15_1 = L13_1.take_effect_at
  L16_1 = L9_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.take_effect_at = L14_1
end
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroSpider_atk4
if L14_1 then
  L15_1 = hero
  L16_1 = override_method
  L17_1 = hero
  L17_1 = L17_1.handle_unit_die_event
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.handle_unit_die_event = L16_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroSpider_atk5
if L15_1 then
  L17_1 = L11_1
  L16_1 = L11_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L18_1 = L18_1.heal_plus
  L16_1(L17_1, L18_1)
end
