local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = 15
L1_1 = 1.3

function L2_1(A0_2, A1_2, A2_2)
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

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_init_dir
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.stage_rect
  L3_2 = L3_2.maxX
  L3_2 = L3_2 * 0.5
  L4_2 = {}
  L5_2 = L3_2 + 100
  L5_2 = L5_2 * L2_2
  L5_2 = L3_2 - L5_2
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.unit
  L2_2 = {}
  L2_2.id = 528
  L2_2.level = 1
  L3_2 = L1_2.stars
  L2_2.stars = L3_2
  L3_2 = L1_2.rank
  L2_2.rank = L3_2
  L2_2.active_skin = 267
  L3_2 = {}
  L3_2.is_monster = true
  L3_2.estimate_rank = true
  L3_2.estimate_skill = true
  L4_2 = L1_2.config
  L4_2 = L4_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.hp_mod = L4_2
  L4_2 = L1_2.config
  L4_2 = L4_2.dps_mod
  if not L4_2 then
    L4_2 = 1
  end
  L3_2.dps_mod = L4_2
  L3_2.script = "Relic_HeroRagnaros"
  L4_2 = Unit
  L4_2 = L4_2.create
  L5_2 = L2_2
  L6_2 = L1_2.self_camp
  L7_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L1_2
  L5_2 = L1_2.get_init_dir
  L5_2 = L5_2(L6_2)
  L4_2.direction = L5_2
  L5_2 = L4_2.skelet_scale
  L6_2 = L1_1
  L5_2 = L5_2 * L6_2
  L4_2.skelet_scale = L5_2
  L5_2 = L1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.summon_unit
  L7_2 = L4_2
  L8_2 = L3_1
  L9_2 = L1_2
  L10_2 = L1_2.battle
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L1_2
  L10_2 = "Idle"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroRagnaros_ult
  L7_2 = A0_2
  L6_2 = A0_2.search_all_targets
  L8_2 = L1_2.opp_camp
  L9_2 = {}
  L9_2.enchanted = true
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = #L6_2
  L7_2 = L6_2[L7_2]
  L8_2 = {}
  L9_2 = Constants
  L9_2 = L9_2.damage_type
  L9_2 = L9_2.holy
  L8_2.damage_type = L9_2
  L8_2.field = "hp"
  L8_2.source = L1_2
  L10_2 = A0_2
  L9_2 = A0_2.get_arg0
  L9_2 = L9_2(L10_2)
  L8_2.amount = L9_2
  L5_2.triggered_dmg_data = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.cast_skill
  L10_2 = L5_2
  L11_2 = L7_2
  L8_2(L9_2, L10_2, L11_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L5_2 = L3_2
  L4_2 = L3_2.foreach_alive_unit
  L6_2 = L2_2.opp_camp
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = L4_1
    L9_2 = A0_2
    L8_2(L9_2)
    break
  end
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_skelet
  L5_2 = "HeroRagnaros_epic_1"
  L6_2 = {}
  L7_2 = "Death"
  L8_2 = "Move"
  L9_2 = "Damaged"
  L10_2 = "Idle"
  L11_2 = "atk"
  L12_2 = "atk2"
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2
  L3_2 = L3_2.register_additional_effect
  L5_2 = Defs
  L5_2 = L5_2.effects
  L5_2 = L5_2.by_name
  L5_2 = L5_2.HeroRagnaros_epic_1_Sp3_Explosion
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
L9_1 = L9_1.update
L10_1 = L2_1
L8_1 = L8_1(L9_1, L10_1)
L7_1.update = L8_1
L7_1 = relic
L8_1 = {}
L9_1 = {}
L9_1.time = 0.5
L9_1.name = "wait"
L10_1 = {}
L10_1.time = 0
L10_1.name = "activate"
L10_1.on_start = L5_1
L8_1[1] = L9_1
L8_1[2] = L10_1
L7_1.stages = L8_1
