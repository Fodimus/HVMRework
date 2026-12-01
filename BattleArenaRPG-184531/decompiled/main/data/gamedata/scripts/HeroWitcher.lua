local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
L0_1 = 5019
L1_1 = require
L2_1 = "model.battle.buffs.defend"
L1_1 = L1_1(L2_1)
L2_1 = {}
L3_1 = {}
L3_1.sp1_lightening = "animation_HeroWitcher_Sp1_Lightening"
L3_1.sp1_explosion = "HeroWitcher_Sp1_Explosion"
L3_1.sp3_fx = "HeroWitcher_Sp3_FX"
L2_1.HeroWitcher = L3_1
L3_1 = {}
L3_1.sp1_lightening = "animation_HeroWitcher_Sp1_Lightening"
L3_1.sp1_explosion = "HeroWitcher_Sp1_Explosion"
L3_1.sp3_fx = "HeroWitcher_Sp3_FX"
L2_1.HeroWitcher_rare_1 = L3_1
L3_1 = {}
L3_1.sp1_lightening = "animation_HeroWitcher_epic_1_Sp1_Lightening"
L3_1.sp1_explosion = "HeroWitcher_epic_1_Sp1_Explosion"
L3_1.sp3_fx = "HeroWitcher_epic_1_Sp3_FX"
L2_1.HeroWitcher_epic_1 = L3_1

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L4_2 = A2_2
  L3_2 = A2_2.load_art
  L5_2 = A1_2.unit
  L5_2 = L5_2.def
  L5_2 = L5_2.skelet
  L5_2 = L2_1[L5_2]
  L5_2 = L5_2.sp1_lightening
  L3_2(L4_2, L5_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.HeroWitcher_ult
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroWitcher_atk3
  if L2_2 then
    L4_2 = L2_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = A1_2.def
    L8_2 = L8_2.skelet
    L8_2 = L2_1[L8_2]
    L8_2 = L8_2.sp1_lightening
    L7_2.chain_effect = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = A1_2.def
    L9_2 = L9_2.skelet
    L9_2 = L2_1[L9_2]
    L9_2 = L9_2.sp1_explosion
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L2_2.def = L5_2
  end
  if L3_2 then
    L4_2 = L3_2.def
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = A1_2.def
    L9_2 = L9_2.skelet
    L9_2 = L2_1[L9_2]
    L9_2 = L9_2.sp3_fx
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.def = L5_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroWitcher_atk4
  L7_2 = L6_2.def
  L7_2 = L7_2.base_value
  L4_2 = L4_2 + L7_2
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = L4_2.position
  L6_2 = L6_2[1]
  L7_2 = L4_2.position
  L7_2 = L7_2[2]
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.orig_position = L5_2
  L5_2 = L4_2.direction
  A1_2.init_dir = L5_2
  L5_2 = A1_2.manual_target
  if not L5_2 then
    L5_2 = A1_2.target
  end
  A1_2.orig_target = L5_2
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L0_1
  L5_2 = L5_2[L6_2]
  L6_2 = L1_1.create
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = L4_2
  L7_2 = L4_2.add_buff
  L9_2 = L6_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
end

function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = -75
      L11_2 = 1
      L12_2 = 100
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    end
  elseif L5_2 == 2 then
    L6_2 = A1_2.orig_target
    L7_2 = nil
    if L6_2 then
      L7_2 = L6_2.position
    end
    L8_2 = A0_2
    L9_2 = A1_2
    L10_2 = L7_2
    L11_2 = A3_2
    L8_2(L9_2, L10_2, L11_2)
  else
    L6_2 = L4_2.orig_position
    L4_2.position = L6_2
    L6_2 = A1_2.init_dir
    if not L6_2 then
      L6_2 = L4_2.direction
    end
    L4_2.direction = L6_2
    A1_2.init_dir = nil
  end
end

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A1_2.orig_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L0_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L3_2 = L2_2
  L2_2 = L2_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = table
    L2_2 = L2_2.insert
    L3_2 = A1_2.caster
    L3_2 = L3_2.unheal_remove_enemies
    L4_2 = A1_2.unit
    L2_2(L3_2, L4_2)
  end
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Defs
  L2_2 = L2_2.buffs
  L2_2 = L2_2.by_id
  L2_2 = L2_2[387]
  L3_2 = Buff
  L3_2 = L3_2.create
  L4_2 = L2_2
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = override_method
  L5_2 = L3_2.on_removed
  L6_2 = L10_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_removed = L4_2
  L5_2 = A1_2
  L4_2 = A1_2.add_buff
  L6_2 = L3_2
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroWitcher_atk5
  L4_2 = A1_2.unheal_remove_enemies
  if not L4_2 then
    L4_2 = {}
    A1_2.unheal_remove_enemies = L4_2
    L4_2 = {}
    L5_2 = A1_2.battle
    L6_2 = L5_2
    L5_2 = L5_2.foreach_alive_unit
    L8_2 = L3_2
    L7_2 = L3_2.affected_camp
    L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L7_2(L8_2)
    L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    for L8_2 in L5_2, L6_2, L7_2 do
      L9_2 = L8_2.sentinel_island_boss
      if not L9_2 then
        L9_2 = L8_2.company_boss
        if not L9_2 then
          L9_2 = L8_2.def
          L9_2 = L9_2.id
          if L9_2 ~= 1531 then
            L9_2 = L8_2.def
            L9_2 = L9_2.id
            if L9_2 ~= 131 then
              L9_2 = table
              L9_2 = L9_2.insert
              L10_2 = L4_2
              L11_2 = L8_2
              L9_2(L10_2, L11_2)
            end
          end
        end
      end
    end
    L5_2 = A1_2.battle
    L5_2 = L5_2.rand
    L6_2 = L3_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    if not L6_2 then
      L6_2 = 1
    end
    L7_2 = #L4_2
    if L6_2 > L7_2 then
      L6_2 = #L4_2
    end
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L5_2
      L11_2 = L5_2.random
      L13_2 = 1
      L14_2 = #L4_2
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L12_2 = L4_2[L11_2]
      L13_2 = L11_1
      L14_2 = A1_2
      L15_2 = L12_2
      L13_2(L14_2, L15_2)
      L13_2 = table
      L13_2 = L13_2.remove
      L14_2 = L4_2
      L15_2 = L11_2
      L13_2(L14_2, L15_2)
    end
  else
    L4_2 = A1_2.unheal_remove_enemies
    L4_2 = #L4_2
    if 0 < L4_2 then
      L4_2 = 1
      L5_2 = A1_2.unheal_remove_enemies
      L5_2 = #L5_2
      L6_2 = 1
      for L7_2 = L4_2, L5_2, L6_2 do
        L8_2 = A1_2.unheal_remove_enemies
        L8_2 = L8_2[L7_2]
        L10_2 = L8_2
        L9_2 = L8_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L9_2 = L11_1
          L10_2 = A1_2
          L11_2 = L8_2
          L9_2(L10_2, L11_2)
        end
      end
      L4_2 = {}
      A1_2.unheal_remove_enemies = L4_2
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.self_camp
  L4_2 = -L4_2
  L5_2 = A1_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L7_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    L10_2 = L8_2
    L9_2 = L8_2.remove_buff_by_id
    L11_2 = 387
    L9_2(L10_2, L11_2)
  end
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L4_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L15_1 = L14_1
L14_1 = L14_1.register_additional_effect
L16_1 = Defs
L16_1 = L16_1.effects
L16_1 = L16_1.by_name
L16_1 = L16_1.HeroWitcher_epic_1_Sp1_Explosion
L14_1(L15_1, L16_1)
L14_1 = hero
L15_1 = L14_1
L14_1 = L14_1.register_additional_effect
L16_1 = Defs
L16_1 = L16_1.effects
L16_1 = L16_1.by_name
L16_1 = L16_1.HeroWitcher_epic_1_Sp3_FX
L14_1(L15_1, L16_1)
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroWitcher_atk2
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_buff
  L17_1 = L0_1
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.start
  L17_1 = L6_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.start = L15_1
  L15_1 = override_method
  L16_1 = L14_1.take_effect_at
  L17_1 = L7_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.take_effect_at = L15_1
  L15_1 = override_method
  L16_1 = L14_1.finish
  L17_1 = L8_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.finish = L15_1
  L15_1 = override_method
  L16_1 = L14_1.calc_events_multiplier
  L17_1 = L9_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.calc_events_multiplier = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroWitcher_ult
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroWitcher_atk4
if L16_1 then
  L17_1 = override_method
  L18_1 = L15_1.power
  L19_1 = L5_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.power = L17_1
end
if L15_1 then
  L17_1 = override_method
  L18_1 = L15_1.preload_resources
  L19_1 = L3_1
  L17_1 = L17_1(L18_1, L19_1)
  L15_1.preload_resources = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroWitcher_atk5
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = 387
  L18_1(L19_1, L20_1)
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.update
  L21_1 = L12_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.update = L19_1
  L18_1 = hero
  L19_1 = override_method
  L20_1 = hero
  L20_1 = L20_1.do_die
  L21_1 = L13_1
  L19_1 = L19_1(L20_1, L21_1)
  L18_1.do_die = L19_1
end
