local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.def
  L1_2 = L1_2.skill
  L1_2 = L1_2.script_args
  L1_2 = L1_2[1]
  L2_2 = A0_2.dead_units_count
  L2_2 = L2_2 + 1
  A0_2.dead_units_count = L2_2
  L2_2 = A0_2.dead_units_count
  if L2_2 == L1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.activate
    L2_2(L3_2)
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.self_camp
  L4_2 = A1_2.unit
  L4_2 = L4_2.self_camp
  if L3_2 == L4_2 then
    L3_2 = A2_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = L1_1
      L4_2 = A1_2
      L3_2(L4_2)
    end
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A2_2.config
  L3_2 = L3_2.is_boss
  if not L3_2 then
    L3_2 = A2_2.sentinel_island_boss
    if not L3_2 then
      L3_2 = A2_2.company_boss
      if not L3_2 then
        goto lbl_12
      end
    end
  end
  do return end
  ::lbl_12::
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A1_2.p_relic
    L5_2 = L4_2
    L4_2 = L4_2.get_arg0
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2 * 0.01
    L5_2 = A2_2.attribs
    L5_2 = L5_2.HP
    L5_2 = L5_2 * L4_2
    L6_2 = A1_2.unit
    L6_2 = L6_2.self_camp
    L7_2 = A2_2.self_camp
    if L6_2 == L7_2 then
      L6_2 = A1_2.p_relic
      L7_2 = L6_2
      L6_2 = L6_2.do_heal
      L8_2 = A2_2
      L9_2 = L5_2
      L10_2 = "hp"
      L11_2 = A1_2.unit
      L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
    else
      L6_2 = {}
      L7_2 = Constants
      L7_2 = L7_2.damage_type
      L7_2 = L7_2.holy
      L6_2.damage_type = L7_2
      L6_2.field = "hp"
      L7_2 = A1_2.unit
      L6_2.source = L7_2
      L6_2.amount = L5_2
      L7_2 = A1_2.p_relic
      L8_2 = L7_2
      L7_2 = L7_2.do_damage
      L9_2 = A2_2
      L10_2 = L6_2
      L7_2(L8_2, L9_2, L10_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.unit
  L3_2 = L2_2.battle
  L4_2 = L3_2.stage_rect
  L4_2 = L4_2.maxX
  L4_2 = L4_2 * 0.5
  L5_2 = {}
  L6_2 = Constants
  L6_2 = L6_2.camp
  L6_2 = L6_2.both
  L5_2.affected_camp = L6_2
  L6_2 = {}
  L7_2 = L4_2
  L8_2 = L3_2.stage_rect
  L8_2 = L8_2.minY
  L8_2 = L8_2 + 10
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L5_2.effect = "HeroAnubis_epic_2#animation_HeroAnubis_epic2_Sp1_MagicSphere"
  L5_2.interval = 3.3
  L5_2.time = 5
  L6_2 = {}
  L6_2.p_relic = A0_2
  L6_2.aoe = 800
  L7_2 = L0_1.create
  L8_2 = L2_2
  L9_2 = L5_2
  L10_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = override_method
  L9_2 = L7_2.take_effect_on
  L10_2 = L3_1
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.take_effect_on = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.add_area
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
end

function L5_1(A0_2, A1_2, A2_2)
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
  L5_2 = L5_2.HeroAnubis_epic2_Sp1_MagicSphere
  L3_2(L4_2, L5_2)
end

L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.preload_resources
L9_1 = L5_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.preload_resources = L7_1
L6_1 = relic
L7_1 = override_method
L8_1 = relic
L8_1 = L8_1.on_unit_die
L9_1 = L2_1
L7_1 = L7_1(L8_1, L9_1)
L6_1.on_unit_die = L7_1
L6_1 = relic
L6_1.dead_units_count = 0
L6_1 = relic
L7_1 = {}
L8_1 = {}
L8_1.time = 0.5
L8_1.name = "wait"
L9_1 = {}
L9_1.time = 0
L9_1.name = "activate"
L9_1.on_start = L4_1
L7_1[1] = L8_1
L7_1[2] = L9_1
L6_1.stages = L7_1
