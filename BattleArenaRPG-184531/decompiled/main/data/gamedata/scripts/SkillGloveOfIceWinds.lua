local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = require
L1_1 = "model.battle.area"
L0_1 = L0_1(L1_1)

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L4_2 = L3_2.buff_effects
  L4_2 = L4_2.stun
  if L4_2 then
    L4_2 = A1_2.active_in_battle
    if not L4_2 then
      L4_2 = L3_2.relic_ban
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.activate
        L4_2(L5_2)
      end
    end
  end
end

function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.tick_time
  L3_2 = L3_2 + A2_2
  A1_2.tick_time = L3_2
  L3_2 = A1_2.tick_time
  L4_2 = A1_2.damage_period_time
  if L3_2 >= L4_2 then
    L3_2 = A1_2.source_relic
    if L3_2 then
      L3_2 = A1_2.unit
      L4_2 = A1_2.caster
      L5_2 = {}
      L6_2 = Constants
      L6_2 = L6_2.damage_type
      L6_2 = L6_2.holy
      L5_2.damage_type = L6_2
      L5_2.field = "hp"
      L5_2.source = L4_2
      L5_2.amount = 1000
      L6_2 = A1_2.source_relic
      L7_2 = L6_2
      L6_2 = L6_2.do_damage
      L8_2 = L3_2
      L9_2 = L5_2
      L6_2(L7_2, L8_2, L9_2)
      A1_2.tick_time = 0
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 0
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  return L3_2(L4_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.unit
  L3_2 = L2_2.delegate
  if L3_2 then
    L3_2 = L2_2.delegate
    L4_2 = L3_2
    L3_2 = L3_2.make_visible
    L5_2 = {}
    L5_2.alpha = 1
    L5_2.time = 0.5
    L3_2(L4_2, L5_2)
  end
  L4_2 = L2_2
  L3_2 = L2_2.remove_hide_hp
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.is_alive
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.search_camp_targets
  L5_2 = L2_2.opp_camp
  L6_2 = {}
  L6_2.enchanted = true
  L6_2.is_summoned = false
  L6_2.is_boss = true
  L7_2 = Constants
  L7_2 = L7_2.unit_type
  L7_2 = L7_2.hero
  L6_2.unit_type = L7_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_random_target
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L7_2 = L4_2
  L6_2 = L4_2.is_invulnerable
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.is_stable
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      goto lbl_35
    end
  end
  L7_2 = L4_2
  L6_2 = L4_2.add_invulnerable_popup
  L6_2(L7_2)
  do return end
  ::lbl_35::
  L6_2 = {}
  L7_2 = L2_2.opp_camp
  L6_2.affected_camp = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.interval = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.get_arg0
  L7_2 = L7_2(L8_2)
  L6_2.time = L7_2
  L7_2 = L4_2.position
  L6_2.position = L7_2
  L6_2.effect = "HeroMummySnow#animation_HeroMummy_Sp3_Snow"
  L6_2.effect_scale = 0.15
  L7_2 = {}
  L7_2.name = ""
  L7_2.target = L4_2
  L7_2.caster = L2_2
  if L4_2 then
    L8_2 = common
    L8_2 = L8_2.wraptable
    L9_2 = assert
    L10_2 = A0_2.def
    L10_2 = L10_2.skill
    L10_2 = L10_2.buff
    L9_2 = L9_2(L10_2)
    L10_2 = {}
    L10_2.not_need_mod = true
    L12_2 = A0_2
    L11_2 = A0_2.get_arg0
    L11_2 = L11_2(L12_2)
    L10_2.time = L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L4_2
    L9_2 = L4_2.hurt
    L9_2(L10_2)
    L10_2 = L4_2
    L9_2 = L4_2.add_hide_hp
    L9_2(L10_2)
    L9_2 = Buff
    L9_2 = L9_2.create
    L10_2 = L8_2
    L11_2 = L4_2
    L12_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L9_2.source_relic = A0_2
    L10_2 = override_method
    L11_2 = L9_2.update
    L12_2 = L2_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.update = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_added
    L12_2 = L3_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_added = L10_2
    L10_2 = override_method
    L11_2 = L9_2.on_removed
    L12_2 = L4_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.on_removed = L10_2
    L9_2.damage_period_time = 1
    L9_2.tick_time = 0
    L11_2 = L4_2
    L10_2 = L4_2.add_buff
    L12_2 = L9_2
    L13_2 = L2_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L0_1.create
    L11_2 = L2_2
    L12_2 = L6_2
    L13_2 = L7_2
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L2_2.battle
    L12_2 = L11_2
    L11_2 = L11_2.add_area
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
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
  L5_2 = L5_2.Tornado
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
L10_1 = L1_1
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
