local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = 140
L1_1 = {}
L2_1 = {}
L2_1.spider_mob_skelet = "MonsTitanSpider"
L2_1.atk_goal = "TitanSpider_atk_goal"
L1_1.TitanSpider = L2_1
L2_1 = {}
L2_1.spider_mob_skelet = "MonsTitanSpider_epic_1"
L2_1.atk_goal = "TitanSpider_epic_1_atk_goal"
L1_1.TitanSpider_epic_1 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanSpider_atk
  L4_2 = L1_1[L2_2]
  if not L4_2 then
    return
  end
  if L3_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L3_2.def
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L4_2.atk_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L4_2.atk_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A1_2.summon_mobs
  L4_2 = #L4_2
  L5_2 = L4_2
  L6_2 = 1
  L7_2 = -1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2.summon_mobs
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L11_2 = L9_2
      L10_2 = L9_2.do_die
      L10_2(L11_2)
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L5_2 = ipairs
  L6_2 = L4_2.summon_mobs
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2.summon_mobs
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L4_2.skills
  L5_2 = L5_2.TitanSpider_ult_support
  if L5_2 then
    L7_2 = L5_2
    L6_2 = L5_2.take_effect_at
    L8_2 = A1_2.position
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.unit
  L2_2 = L1_2.summon_mobs
  L2_2 = #L2_2
  L3_2 = A0_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  if L2_2 >= L3_2 then
    L3_2 = L1_2.summon_mobs
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.do_die
      L4_2(L5_2)
    end
  end
  L3_2 = {}
  L4_2 = L0_1
  L3_2.id = L4_2
  L4_2 = A0_2.level
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.level = L4_2
  L4_2 = L1_2.stars
  L3_2.stars = L4_2
  L4_2 = L1_2.rank
  L3_2.rank = L4_2
  L4_2 = L1_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L4_2.estimate_skill = true
  L5_2 = L1_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = L1_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = Unit
  L5_2 = L5_2.create
  L6_2 = L3_2
  L7_2 = L1_2.self_camp
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = L1_2.direction
  L5_2.direction = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L6_2 = override_method
  L7_2 = L5_2.do_die
  L8_2 = L5_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.do_die = L6_2
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2.def
  L8_2 = {}
  L9_2 = L1_2.def
  L9_2 = L9_2.skelet
  L9_2 = L1_1[L9_2]
  L9_2 = L9_2.spider_mob_skelet
  L8_2.skelet = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.def = L6_2
  L7_2 = L5_2
  L6_2 = L5_2.change_unit_skeleton
  L8_2 = 1
  L9_2 = L1_2.def
  L9_2 = L9_2.skelet
  L9_2 = L1_1[L9_2]
  L9_2 = L9_2.spider_mob_skelet
  L6_2(L7_2, L8_2, L9_2)
  return L5_2
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.battle
  L6_2 = L6_2.rand
  L7_2 = 1
  L8_2 = 2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L6_2
    L11_2 = L6_2.random
    L13_2 = 1
    L14_2 = #L5_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = L5_2[L11_2]
    if L12_2 then
      L14_2 = L12_2
      L13_2 = L12_2.is_alive
      L13_2 = L13_2(L14_2)
      if L13_2 then
        L13_2 = L6_1
        L14_2 = A1_2
        L13_2 = L13_2(L14_2)
        if L10_2 == 1 then
          L14_2 = 1
          if L14_2 then
            goto lbl_31
          end
        end
        L14_2 = -1
        ::lbl_31::
        L15_2 = {}
        L16_2 = L12_2.position
        L16_2 = L16_2[1]
        L17_2 = L12_2.position
        L17_2 = L17_2[2]
        L18_2 = L13_2.direction
        L18_2 = L14_2 * L18_2
        L18_2 = L18_2 * 30
        L17_2 = L17_2 - L18_2
        L15_2[1] = L16_2
        L15_2[2] = L17_2
        L16_2 = L4_2.battle
        L17_2 = L16_2
        L16_2 = L16_2.summon_unit
        L18_2 = L13_2
        L19_2 = L15_2
        L20_2 = L4_2
        L21_2 = "Birth"
        L16_2(L17_2, L18_2, L19_2, L20_2, L21_2)
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L4_2.summon_mobs
        L18_2 = L13_2
        L16_2(L17_2, L18_2)
        L16_2 = A0_2
        L17_2 = A1_2
        L18_2 = L15_2
        L19_2 = L4_2
        L16_2(L17_2, L18_2, L19_2)
      end
    end
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 1.5
  L3_2 = 0.5
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2 + L3_2
  L5_2 = L4_2 * L5_2
  L6_2 = A1_2.def
  L6_2 = L6_2.script_args
  L6_2 = L6_2[1]
  L4_2 = L5_2 * L6_2
  return L4_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = 1
  L4_2 = A2_2.buff_list
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = L9_2
    L10_2 = L9_2.is_conflict_with_unctontrolable
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L10_2 = A1_2.def
      L10_2 = L10_2.script_args
      L3_2 = L10_2[1]
      break
    end
  end
  L5_2 = common
  L5_2 = L5_2.wraptable
  L6_2 = assert
  L7_2 = A1_2.buff_def
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = A1_2.def
  L8_2 = L8_2.base_value
  L8_2 = L8_2 * L3_2
  L7_2.HEALTH_SUPPLY = L8_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = Buff
  L6_2 = L6_2.create
  L7_2 = L5_2
  L8_2 = A2_2
  L9_2 = A1_2.unit
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  return L6_2
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_cast_pasv
  if L3_2 then
    L3_2 = A1_2.battle
    L4_2 = L3_2
    L3_2 = L3_2.is_finished
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.TitanSpider_pasv1
      if L3_2 then
        L4_2 = {}
        L5_2 = A1_2.battle
        L5_2 = L5_2.stage_rect
        L5_2 = L5_2.maxX
        L5_2 = L5_2 * 0.5
        L6_2 = 0
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        L6_2 = L3_2
        L5_2 = L3_2.take_effect_at
        L7_2 = L4_2
        L5_2(L6_2, L7_2)
      end
      A1_2.need_cast_pasv = nil
    end
  end
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  A1_2.need_cast_pasv = true
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanSpider_ult_support
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[1]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L13_1 = titan
L14_1 = override_method
L15_1 = titan
L15_1 = L15_1.reset
L16_1 = L2_1
L14_1 = L14_1(L15_1, L16_1)
L13_1.reset = L14_1
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanSpider_atk
if L13_1 then
  L14_1 = titan
  L14_1 = L14_1.def
  L14_1 = L14_1.skelet
  L14_1 = L1_1[L14_1]
  if L14_1 then
    L15_1 = L13_1
    L14_1 = L13_1.register_additional_effect
    L16_1 = Defs
    L16_1 = L16_1.effects
    L16_1 = L16_1.by_name
    L17_1 = titan
    L17_1 = L17_1.def
    L17_1 = L17_1.skelet
    L17_1 = L1_1[L17_1]
    L17_1 = L17_1.atk_goal
    L16_1 = L16_1[L17_1]
    L14_1(L15_1, L16_1)
  end
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanSpider_ult
if L14_1 then
  L15_1 = titan
  L16_1 = {}
  L15_1.summon_mobs = L16_1
  L15_1 = titan
  L16_1 = L15_1
  L15_1 = L15_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L17_1 = L17_1.Spider_small_explosion
  L15_1(L16_1, L17_1)
  L15_1 = titan
  L16_1 = L15_1
  L15_1 = L15_1.register_additional_unit
  L17_1 = L0_1
  L18_1 = {}
  L19_1 = "Death"
  L20_1 = "Damaged"
  L21_1 = "atk"
  L22_1 = "Move"
  L23_1 = "Idle"
  L24_1 = "Birth"
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L18_1[3] = L21_1
  L18_1[4] = L22_1
  L18_1[5] = L23_1
  L18_1[6] = L24_1
  L15_1(L16_1, L17_1, L18_1)
  L15_1 = titan
  L16_1 = L15_1
  L15_1 = L15_1.register_additional_skelet
  L17_1 = titan
  L17_1 = L17_1.def
  L17_1 = L17_1.skelet
  L17_1 = L1_1[L17_1]
  L17_1 = L17_1.spider_mob_skelet
  L18_1 = {}
  L19_1 = "Death"
  L20_1 = "Damaged"
  L21_1 = "atk"
  L22_1 = "Move"
  L23_1 = "Idle"
  L24_1 = "Birth"
  L18_1[1] = L19_1
  L18_1[2] = L20_1
  L18_1[3] = L21_1
  L18_1[4] = L22_1
  L18_1[5] = L23_1
  L18_1[6] = L24_1
  L15_1(L16_1, L17_1, L18_1)
  L15_1 = titan
  L16_1 = override_method
  L17_1 = titan
  L17_1 = L17_1.do_die
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.do_die = L16_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_gs
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_gs = L15_1
  L15_1 = override_method
  L16_1 = L14_1.power
  L17_1 = L12_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.power = L15_1
end
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanSpider_pasv1
if L15_1 then
  L16_1 = {}
  L15_1.affected_unit = L16_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.reset
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.reset = L17_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.do_delay_damage
  L19_1 = L10_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.do_delay_damage = L17_1
end
L16_1 = titan
L16_1 = L16_1.support_skills
L16_1 = L16_1.TitanSpider_atk_support
if L16_1 then
  L17_1 = override_method
  L18_1 = L16_1.create_buff
  L19_1 = L9_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_buff = L17_1
end
L17_1 = titan
L17_1 = L17_1.skills
L17_1 = L17_1.TitanSpider_ult_support
if L14_1 and L17_1 then
  L18_1 = override_method
  L19_1 = L14_1.power
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L14_1.power = L18_1
end
