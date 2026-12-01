local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1
L0_1 = {}
L1_1 = {}
L1_1.atk_impact = "HeroPoison_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_Sp3_flower"
L0_1.HeroPoison = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_rare_1_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_rare_1_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_rare_1_Sp3_flower"
L0_1.HeroPoison_rare_1 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_Sp3_flower"
L0_1.HeroPoison_epic_1 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_2_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_2_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_2_Sp3_flower"
L0_1.HeroPoison_epic_2 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_3_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_3_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_3_Sp3_flower"
L0_1.HeroPoison_epic_3 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_4_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_4_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_4_Sp3_flower"
L0_1.HeroPoison_epic_4 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_5_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_5_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_5_Sp3_flower"
L0_1.HeroPoison_epic_5 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_6_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_6_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_6_Sp3_flower"
L0_1.HeroPoison_epic_6 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_7_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_7_Sp3_flower"
L0_1.HeroPoison_epic_7 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_4_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_8_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_8_Sp3_flower"
L0_1.HeroPoison_epic_8 = L1_1
L1_1 = {}
L1_1.atk_impact = "HeroPoison_epic_4_Sp1_cloud"
L1_1.atk2_flower_skelet = "HeroPoison_epic_9_Sp2_flower"
L1_1.atk3_flower_skelet = "HeroPoison_epic_9_Sp3_flower"
L0_1.HeroPoison_epic_9 = L1_1
L1_1 = 1532
L2_1 = 1533
L3_1 = 464
L4_1 = 465
L5_1 = 165
L6_1 = hero
L7_1 = {}
L6_1.flowers = L7_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroPoison_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L0_1[L2_2]
    L8_2 = L8_2.atk_impact
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
end

function L7_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = {}
  L4_2.id = A0_2
  L5_2 = A1_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.level = L5_2
  L5_2 = A2_2.stars
  L4_2.stars = L5_2
  L5_2 = A2_2.rank
  L4_2.rank = L5_2
  L5_2 = A2_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.relic_untargetable = true
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L6_2 = A2_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A2_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L5_2.stable_place = true
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A2_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.passive_skill_list = L7_2
  L7_2 = {}
  L6_2.aura_skill_list = L7_2
  L7_2 = {}
  L6_2.negative_aura_skill_list = L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  L6_2.mDuration = L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.base_value
  L6_2.power = L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.range = L7_2
  L7_2 = A1_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[2]
  L6_2.mp_power = L7_2
  L7_2 = A1_2.level
  L6_2.skill_level = L7_2
  L7_2 = override_method
  L8_2 = L6_2.is_invulnerable
  L9_2 = L7_1
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.is_invulnerable = L7_2
  L7_2 = common
  L7_2 = L7_2.wraptable
  L8_2 = L6_2.def
  L9_2 = {}
  L9_2.skelet = A3_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.def = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.change_unit_skeleton
  L9_2 = 1
  L10_2 = A3_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L5_1
  L7_2 = L7_2[L8_2]
  L9_2 = L6_2
  L8_2 = L6_2.add_buff
  L10_2 = L7_2
  L11_2 = A2_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A2_2.direction
  L6_2.direction = L8_2
  return L6_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L11_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroPoison_pasv2
  if L3_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.base_value
    L2_2 = L2_2 + L4_2
  end
  return L2_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.script_args
  L2_2 = L2_2[1]
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroPoison_pasv2
  if L3_2 then
    L4_2 = L3_2.def
    L4_2 = L4_2.script_args
    L4_2 = L4_2[1]
    L2_2 = L2_2 + L4_2
  end
  L4_2 = A1_2.unit
  L6_2 = L4_2
  L5_2 = L4_2.get_affected_camp
  L7_2 = L4_2.opp_camp
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.def
  L6_2 = L6_2.skelet
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L11_2
    L12_2 = L11_2.is_invulnerable
    L12_2 = L12_2(L13_2)
    if not L12_2 then
      L12_2 = Engine
      L12_2 = L12_2.vec_sub
      L13_2 = L11_2.position
      L14_2 = L4_2.position
      L12_2 = L12_2(L13_2, L14_2)
      L13_2 = L12_2[1]
      L14_2 = L4_2.direction
      L13_2 = L13_2 * L14_2
      L12_2[1] = L13_2
      L13_2 = A1_2.test_point_in_shape
      L14_2 = L12_2
      L13_2 = L13_2(L14_2)
      if L13_2 then
        L14_2 = L11_2
        L13_2 = L11_2.add_effect
        L15_2 = {}
        L16_2 = Defs
        L16_2 = L16_2.effects
        L16_2 = L16_2.by_name
        L17_2 = L0_1[L6_2]
        L17_2 = L17_2.atk_impact
        L16_2 = L16_2[L17_2]
        L15_2.def = L16_2
        L13_2(L14_2, L15_2)
        L13_2 = Defs
        L13_2 = L13_2.buffs
        L13_2 = L13_2.by_id
        L14_2 = L3_1
        L13_2 = L13_2[L14_2]
        L14_2 = common
        L14_2 = L14_2.wraptable
        L15_2 = L13_2
        L16_2 = {}
        L16_2.HEALTH_SUPPLY = L2_2
        L14_2 = L14_2(L15_2, L16_2)
        L13_2 = L14_2
        L14_2 = Buff
        L14_2 = L14_2.create
        L15_2 = L13_2
        L16_2 = L11_2
        L17_2 = L4_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        L16_2 = L11_2
        L15_2 = L11_2.add_buff
        L17_2 = L14_2
        L18_2 = L4_2
        L15_2(L16_2, L17_2, L18_2)
      end
    end
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  if A2_2 then
    L4_2 = A2_2.config
    L4_2 = L4_2.is_summoned
    if not L4_2 then
      L4_2 = A0_2
      L5_2 = A1_2
      L6_2 = A2_2
      L7_2 = A3_2
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

function L15_1(A0_2)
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
        L10_2 = L4_1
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

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L3_2 = A1_2.last_cast
    if not L3_2 then
      L3_2 = L15_1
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

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = L8_1
  L5_2 = L1_1
  L6_2 = A0_2.skills
  L6_2 = L6_2.HeroPoison_atk2
  L7_2 = A0_2
  L8_2 = A0_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.atk2_flower_skelet
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2.direction = A2_2
  if A3_2 then
    L6_2 = {}
    L7_2 = A1_2[1]
    L8_2 = L4_2.direction
    L8_2 = 50 * L8_2
    L7_2 = L7_2 - L8_2
    L8_2 = A1_2[2]
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L5_2 = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_battle_borders
    L6_2 = L6_2(L7_2)
    L7_2 = L5_2[1]
    L8_2 = L6_2.maxX
    if not (L7_2 > L8_2) then
      L7_2 = L5_2[1]
      L8_2 = L6_2.minX
      if not (L7_2 < L8_2) then
        goto lbl_41
      end
    end
    L7_2 = A1_2[1]
    L8_2 = L4_2.direction
    L8_2 = 50 * L8_2
    L7_2 = L7_2 + L8_2
    L5_2[1] = L7_2
    L7_2 = L4_2.direction
    L7_2 = L7_2 * -1
    L4_2.direction = L7_2
  end
  ::lbl_41::
  L6_2 = A0_2.battle
  L7_2 = L6_2
  L6_2 = L6_2.summon_unit
  L8_2 = L4_2
  L9_2 = L5_2
  L10_2 = A0_2
  L11_2 = "Birth"
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L7_2 = L4_2
  L6_2 = L4_2.hide_hp_at_start
  L6_2(L7_2)
  L6_2 = override_method
  L7_2 = L4_2.get_hp_bar_visible
  L8_2 = L11_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.get_hp_bar_visible = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.add_hide_hp
  L6_2(L7_2)
  L6_2 = override_method
  L7_2 = L4_2.process_ai
  L8_2 = L10_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.process_ai = L6_2
  L6_2 = override_method
  L7_2 = L4_2.update
  L8_2 = L16_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.update = L6_2
  L6_2 = override_method
  L7_2 = L4_2.on_end_battle
  L8_2 = L9_1
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.on_end_battle = L6_2
  return L4_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
        L5_2 = A1_2.unit
        L5_2 = L5_2.battle
        L5_2 = L5_2.rand
        L7_2 = L5_2
        L6_2 = L5_2.random
        L8_2 = 1
        L9_2 = #L4_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = L4_2[L6_2]
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L3_2.flowers
        L10_2 = L17_1
        L11_2 = A1_2.unit
        L12_2 = L7_2.position
        L13_2 = L3_2.direction
        L14_2 = true
        L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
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
        L9_2 = L3_2.flowers
        L10_2 = L17_1
        L11_2 = A1_2.unit
        L12_2 = L7_2.position
        L13_2 = L3_2.direction
        L14_2 = true
        L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      else
        L5_2 = L4_2[1]
        L6_2 = L17_1
        L7_2 = A1_2.unit
        L8_2 = L5_2.position
        L9_2 = L3_2.direction
        L10_2 = true
        L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
        L7_2 = table
        L7_2 = L7_2.insert
        L8_2 = L3_2.flowers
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
              L9_2 = L3_2.flowers
              L10_2 = L17_1
              L11_2 = A1_2.unit
              L12_2 = L7_2
              L13_2 = L3_2.direction
              L13_2 = L13_2 * -1
              L14_2 = false
              L10_2, L11_2, L12_2, L13_2, L14_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
              L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
            end
          end
        end
      end
    end
  end
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.summon_target
  if L5_2 then
    L6_2 = Engine
    L6_2 = L6_2.calc_distance_linear
    L7_2 = L4_2.position
    L8_2 = L5_2.position
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 <= 50 then
      L8_2 = L5_2
      L7_2 = L5_2.take_damage
      L9_2 = {}
      L10_2 = L4_2.power
      L9_2.amount = L10_2
      L10_2 = Constants
      L10_2 = L10_2.damage_type
      L10_2 = L10_2.magic
      L9_2.damage_type = L10_2
      L9_2.field = "hp"
      L10_2 = L4_2.config
      L10_2 = L10_2.summoner
      L9_2.source = L10_2
      L7_2(L8_2, L9_2)
      L7_2 = L5_2.mp
      L9_2 = L5_2
      L8_2 = L5_2.set_mp
      L10_2 = L5_2.mp
      L11_2 = L4_2.mp_power
      L10_2 = L10_2 - L11_2
      L8_2(L9_2, L10_2)
      L8_2 = L5_2.mp
      L8_2 = L8_2 - L7_2
      if L8_2 <= -1 then
        L9_2 = L5_2.delegate
        if L9_2 then
          L10_2 = L5_2
          L9_2 = L5_2.add_info_popup
          L11_2 = {}
          L11_2.field = "mp"
          L12_2 = math
          L12_2 = L12_2.modf
          L13_2 = L8_2
          L12_2 = L12_2(L13_2)
          L11_2.str = L12_2
          L9_2(L10_2, L11_2)
        end
      end
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.do_die
  L6_2(L7_2)
end

function L20_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.summon_target
  A1_2.target = L2_2
  L2_2 = A1_2.target
  return L2_2
end

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = L8_1
  L5_2 = L2_1
  L6_2 = A0_2.skills
  L6_2 = L6_2.HeroPoison_atk3
  L7_2 = A0_2
  L8_2 = A0_2.def
  L8_2 = L8_2.skelet
  L8_2 = L0_1[L8_2]
  L8_2 = L8_2.atk3_flower_skelet
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L4_2
  L8_2 = A2_2
  L9_2 = A0_2
  L10_2 = "Birth"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2.summon_target = A1_2
  L4_2.direction = A3_2
  L6_2 = L4_2
  L5_2 = L4_2.hide_hp_at_start
  L5_2(L6_2)
  L5_2 = override_method
  L6_2 = L4_2.get_hp_bar_visible
  L7_2 = L11_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.get_hp_bar_visible = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.add_hide_hp
  L5_2(L6_2)
  L5_2 = override_method
  L6_2 = L4_2.on_end_battle
  L7_2 = L9_1
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.on_end_battle = L5_2
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroPoison_Sp3_flower_atk
  L6_2 = override_method
  L7_2 = L5_2.select_target
  L8_2 = L20_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.select_target = L6_2
  L6_2 = override_method
  L7_2 = L5_2.take_effect_at
  L8_2 = L19_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.take_effect_at = L6_2
  return L4_2
end

function L22_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A1_2.unit
  L5_2 = L3_2
  L4_2 = L3_2.get_affected_camp
  L6_2 = L3_2.opp_camp
  L7_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = #L4_2
  if 0 < L5_2 then
    L5_2 = #L4_2
    if 1 < L5_2 then
      L5_2 = 3
      if L5_2 then
        goto lbl_16
      end
    end
    L5_2 = 2
    ::lbl_16::
    L6_2 = 0
    L7_2 = A1_2.unit
    L7_2 = L7_2.battle
    L7_2 = L7_2.rand
    L9_2 = L3_2
    L8_2 = L3_2.get_battle_borders
    L8_2 = L8_2(L9_2)
    L9_2 = 1
    L10_2 = L5_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = L7_2
      L13_2 = L7_2.random
      L15_2 = 1
      L16_2 = #L4_2
      L13_2 = L13_2(L14_2, L15_2, L16_2)
      L14_2 = L4_2[L13_2]
      L15_2 = L3_2.direction
      L16_2 = {}
      L17_2 = L14_2.position
      L17_2 = L17_2[1]
      L18_2 = 50 * L15_2
      L17_2 = L17_2 - L18_2
      L18_2 = L14_2.position
      L18_2 = L18_2[2]
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L17_2 = L16_2[1]
      L18_2 = L8_2.maxX
      if not (L17_2 > L18_2) then
        L17_2 = L16_2[1]
        L18_2 = L8_2.minX
        if not (L17_2 < L18_2) then
          goto lbl_54
        end
      end
      L17_2 = L14_2.position
      L17_2 = L17_2[1]
      L18_2 = 50 * L15_2
      L17_2 = L17_2 + L18_2
      L16_2[1] = L17_2
      L15_2 = L15_2 * -1
      ::lbl_54::
      L17_2 = L21_1
      L18_2 = A1_2.unit
      L19_2 = L14_2
      L20_2 = L16_2
      L21_2 = L15_2
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L3_2.flowers
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
      L6_2 = L6_2 + 1
      L18_2 = table
      L18_2 = L18_2.remove
      L19_2 = L4_2
      L20_2 = L13_2
      L18_2(L19_2, L20_2)
      L18_2 = #L4_2
      if L18_2 == 0 then
        if L5_2 > L6_2 then
          L18_2 = {}
          L19_2 = L14_2.position
          L19_2 = L19_2[1]
          L20_2 = L3_2.direction
          L20_2 = 50 * L20_2
          L19_2 = L19_2 + L20_2
          L20_2 = L14_2.position
          L20_2 = L20_2[2]
          L18_2[1] = L19_2
          L18_2[2] = L20_2
          L16_2 = L18_2
          L18_2 = L16_2[1]
          L19_2 = L17_2.position
          L19_2 = L19_2[1]
          if L18_2 ~= L19_2 then
            L18_2 = L16_2[1]
            if 0 < L18_2 then
              L18_2 = L16_2[1]
              if L18_2 < 800 then
                L18_2 = table
                L18_2 = L18_2.insert
                L19_2 = L3_2.flowers
                L20_2 = L21_1
                L21_2 = A1_2.unit
                L22_2 = L14_2
                L23_2 = L16_2
                L24_2 = L3_2.direction
                L24_2 = L24_2 * -1
                L20_2, L21_2, L22_2, L23_2, L24_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
                L18_2(L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
              end
            end
          end
        end
        break
      end
    end
  end
end

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = ipairs
  L5_2 = A1_2.flowers
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.is_alive
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L10_2 = L8_2
      L9_2 = L8_2.do_die
      L9_2(L10_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A1_2.flowers
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
  L2_2 = {}
  A1_2.flowers = L2_2
end

function L25_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = pairs
  L3_2 = A1_2.flowers
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.is_alive
    L7_2 = L7_2(L8_2)
    if L7_2 then
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
  L2_2 = {}
  A1_2.flowers = L2_2
end

L26_1 = hero
L27_1 = override_method
L28_1 = hero
L28_1 = L28_1.reset
L29_1 = L6_1
L27_1 = L27_1(L28_1, L29_1)
L26_1.reset = L27_1
L26_1 = hero
L27_1 = override_method
L28_1 = hero
L28_1 = L28_1.do_die
L29_1 = L23_1
L27_1 = L27_1(L28_1, L29_1)
L26_1.do_die = L27_1
L26_1 = hero
L27_1 = L26_1
L26_1 = L26_1.register_additional_skelet
L28_1 = hero
L28_1 = L28_1.def
L28_1 = L28_1.skelet
L28_1 = L0_1[L28_1]
L28_1 = L28_1.atk2_flower_skelet
L29_1 = {}
L30_1 = "Disappear"
L31_1 = "Appear"
L32_1 = "Move"
L33_1 = "Damaged"
L34_1 = "Idle"
L35_1 = "atk"
L29_1[1] = L30_1
L29_1[2] = L31_1
L29_1[3] = L32_1
L29_1[4] = L33_1
L29_1[5] = L34_1
L29_1[6] = L35_1
L26_1(L27_1, L28_1, L29_1)
L26_1 = hero
L27_1 = L26_1
L26_1 = L26_1.register_additional_skelet
L28_1 = hero
L28_1 = L28_1.def
L28_1 = L28_1.skelet
L28_1 = L0_1[L28_1]
L28_1 = L28_1.atk3_flower_skelet
L29_1 = {}
L30_1 = "Disappear"
L31_1 = "Appear"
L32_1 = "Move"
L33_1 = "Damaged"
L34_1 = "Idle"
L35_1 = "atk"
L29_1[1] = L30_1
L29_1[2] = L31_1
L29_1[3] = L32_1
L29_1[4] = L33_1
L29_1[5] = L34_1
L29_1[6] = L35_1
L26_1(L27_1, L28_1, L29_1)
L26_1 = hero
L26_1 = L26_1.on_monsters_pack_clear
if L26_1 then
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.on_monsters_pack_clear
  L29_1 = L24_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.on_monsters_pack_clear = L27_1
  L26_1 = hero
  L27_1 = override_method
  L28_1 = hero
  L28_1 = L28_1.on_change_monsters_packs
  L29_1 = L25_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.on_change_monsters_packs = L27_1
end
L26_1 = hero
L26_1 = L26_1.skills
L26_1 = L26_1.HeroPoison_ult
if L26_1 then
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.heal_plus
  L27_1(L28_1, L29_1)
  L28_1 = L26_1
  L27_1 = L26_1.register_additional_effect
  L29_1 = Defs
  L29_1 = L29_1.effects
  L29_1 = L29_1.by_name
  L29_1 = L29_1.HeroKerrigan_Sp1_Smoke
  L27_1(L28_1, L29_1)
  L27_1 = override_method
  L28_1 = L26_1.power
  L29_1 = L12_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.power = L27_1
  L27_1 = override_method
  L28_1 = L26_1.on_attack_frame
  L29_1 = L13_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.on_attack_frame = L27_1
  L27_1 = override_method
  L28_1 = L26_1.take_effect_on
  L29_1 = L14_1
  L27_1 = L27_1(L28_1, L29_1)
  L26_1.take_effect_on = L27_1
end
L27_1 = hero
L27_1 = L27_1.skills
L27_1 = L27_1.HeroPoison_atk
if L27_1 then
  L29_1 = L27_1
  L28_1 = L27_1.register_additional_effect
  L30_1 = Defs
  L30_1 = L30_1.effects
  L30_1 = L30_1.by_name
  L31_1 = hero
  L31_1 = L31_1.def
  L31_1 = L31_1.skelet
  L31_1 = L0_1[L31_1]
  L31_1 = L31_1.atk_impact
  L30_1 = L30_1[L31_1]
  L28_1(L29_1, L30_1)
end
L28_1 = hero
L28_1 = L28_1.skills
L28_1 = L28_1.HeroPoison_atk2
if L28_1 then
  L30_1 = L28_1
  L29_1 = L28_1.register_additional_effect
  L31_1 = Defs
  L31_1 = L31_1.effects
  L31_1 = L31_1.by_name
  L31_1 = L31_1.shader_green
  L29_1(L30_1, L31_1)
  L29_1 = hero
  L30_1 = L29_1
  L29_1 = L29_1.register_additional_unit
  L31_1 = L1_1
  L32_1 = {}
  L33_1 = "Death"
  L34_1 = "Damaged"
  L35_1 = "Birth"
  L36_1 = "atk"
  L32_1[1] = L33_1
  L32_1[2] = L34_1
  L32_1[3] = L35_1
  L32_1[4] = L36_1
  L29_1(L30_1, L31_1, L32_1)
  L29_1 = override_method
  L30_1 = L28_1.take_effect_on
  L31_1 = L18_1
  L29_1 = L29_1(L30_1, L31_1)
  L28_1.take_effect_on = L29_1
end
L29_1 = hero
L29_1 = L29_1.skills
L29_1 = L29_1.HeroPoison_atk3
if L29_1 then
  L30_1 = hero
  L31_1 = L30_1
  L30_1 = L30_1.register_additional_unit
  L32_1 = L2_1
  L33_1 = {}
  L34_1 = "Death"
  L35_1 = "Damaged"
  L36_1 = "Birth"
  L37_1 = "atk"
  L33_1[1] = L34_1
  L33_1[2] = L35_1
  L33_1[3] = L36_1
  L33_1[4] = L37_1
  L30_1(L31_1, L32_1, L33_1)
  L30_1 = override_method
  L31_1 = L29_1.take_effect_on
  L32_1 = L22_1
  L30_1 = L30_1(L31_1, L32_1)
  L29_1.take_effect_on = L30_1
end
