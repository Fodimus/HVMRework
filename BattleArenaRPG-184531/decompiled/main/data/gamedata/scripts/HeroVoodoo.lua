local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1
L0_1 = require
L1_1 = "model.hero"
L0_1 = L0_1(L1_1)
L1_1 = 5019
L2_1 = require
L3_1 = "model.battle.buffs.defend"
L2_1 = L2_1(L3_1)
L3_1 = {}
L4_1 = {}
L4_1.atk2_bullet = "animation_HeroVoodoo_Sp2_Bullet"
L4_1.atk2_explosion = "HeroVoodoo_Sp2_Explosion"
L4_1.atk3_bullet = "animation_HeroVoodoo_Sp3_Bullet"
L4_1.atk3_explosion = "HeroVoodoo_Sp3_Explosion"
L3_1.HeroVoodoo = L4_1
L4_1 = {}
L4_1.atk2_bullet = "animation_HeroVoodoo_rare_1_Sp2_Bullet"
L4_1.atk2_explosion = "HeroVoodoo_Sp2_Explosion"
L4_1.atk3_bullet = "animation_HeroVoodoo_Sp3_Bullet"
L4_1.atk3_explosion = "HeroVoodoo_Sp3_Explosion"
L3_1.HeroVoodoo_rare_1 = L4_1
L4_1 = {}
L4_1.atk2_bullet = "animation_HeroVoodoo_epic_1_Sp2_Bullet"
L4_1.atk2_explosion = "HeroVoodoo_epic_1_Sp2_Explosion"
L4_1.atk3_bullet = "animation_HeroVoodoo_epic_1_Sp3_Bullet"
L4_1.atk3_explosion = "HeroVoodoo_epic_1_Sp3_Explosion"
L3_1.HeroVoodoo_epic_1 = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVoodoo_atk2
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroVoodoo_atk3
  if L3_2 then
    L5_2 = L3_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_1[L2_2]
    L10_2 = L10_2.atk2_explosion
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk2_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L5_2 = L4_2.def
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L3_1[L2_2]
    L10_2 = L10_2.atk3_explosion
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L3_1[L2_2]
    L9_2 = L9_2.atk3_bullet
    L8_2.tile_art = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
end

function L5_1(A0_2, A1_2, A2_2, A3_2)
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
  A1_2.affected_target = nil
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L1_1
  L5_2 = L5_2[L6_2]
  L6_2 = L2_1.create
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

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = A1_2.attack_counter
  if L5_2 == 1 then
    L6_2 = A1_2.orig_target
    if L6_2 then
      L8_2 = L4_2
      L7_2 = L4_2.set_position_near_target
      L9_2 = L6_2
      L10_2 = 70
      L11_2 = 1
      L7_2(L8_2, L9_2, L10_2, L11_2)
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
  elseif L5_2 == 3 then
    L6_2 = A1_2.affected_target
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.is_stable
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        A1_2.teleport_target = L6_2
        L7_2 = L6_2.delegate
        if L7_2 then
          L7_2 = L6_2.delegate
          L8_2 = L7_2
          L7_2 = L7_2.make_visible
          L9_2 = {}
          L9_2.alpha = 0
          L9_2.time = 0.2
          L7_2(L8_2, L9_2)
        end
        L8_2 = L6_2
        L7_2 = L6_2.add_hide_hp
        L7_2(L8_2)
      end
    end
  elseif L5_2 == 4 then
    L6_2 = A1_2.teleport_target
    if L6_2 then
      L7_2 = Defs
      L7_2 = L7_2.buffs
      L7_2 = L7_2.by_id
      L7_2 = L7_2[401]
      L9_2 = L6_2
      L8_2 = L6_2.add_buff
      L10_2 = L7_2
      L11_2 = A1_2.unit
      L8_2(L9_2, L10_2, L11_2)
    end
  else
    L6_2 = L4_2.orig_position
    L4_2.position = L6_2
    L6_2 = A1_2.init_dir
    if not L6_2 then
      L6_2 = L4_2.direction
    end
    L4_2.direction = L6_2
    A1_2.init_dir = nil
    L6_2 = A1_2.teleport_target
    if L6_2 then
      L7_2 = common
      L7_2 = L7_2.copy
      L8_2 = L4_2.orig_position
      L7_2 = L7_2(L8_2)
      L9_2 = L4_2
      L8_2 = L4_2.get_position_near_target
      L10_2 = L7_2
      L11_2 = L4_2.direction
      L12_2 = -70
      L13_2 = 0
      L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      L6_2.position = L8_2
      L6_2.direction = L9_2
    end
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A1_2.orig_target = nil
  A1_2.teleport_target = nil
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L1_1
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.affected_target
  if L2_2 then
    L3_2 = L2_2.delegate
    if L3_2 then
      L3_2 = L2_2.delegate
      L4_2 = L3_2
      L3_2 = L3_2.make_visible
      L5_2 = {}
      L5_2.alpha = 1
      L5_2.time = 0.2
      L3_2(L4_2, L5_2)
    end
    L4_2 = L2_2
    L3_2 = L2_2.remove_hide_hp
    L3_2(L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.remove_buff_by_id
    L5_2 = 401
    L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.remove_buff_by_id
    L5_2 = 402
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = 1
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 then
    L6_2 = A1_2.orig_target
    if A2_2 == L6_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_force_target
      L8_2 = A1_2.unit
      L8_2 = L8_2.position
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A2_2.buff_effects
      L7_2 = L7_2.untargetable
      if not L7_2 and not L6_2 then
        L8_2 = A2_2
        L7_2 = A2_2.is_alive
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = Defs
          L7_2 = L7_2.buffs
          L7_2 = L7_2.by_id
          L7_2 = L7_2[402]
          L9_2 = A2_2
          L8_2 = A2_2.add_buff
          L10_2 = L7_2
          L11_2 = A1_2.unit
          L8_2(L9_2, L10_2, L11_2)
          A1_2.affected_target = A2_2
        end
      end
    end
  end
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.atk2_bullet
  L4_2(L5_2, L6_2)
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.skill
  L3_2 = L3_2.target
  if not L3_2 then
    return
  end
  L4_2 = L2_2.height
  L5_2 = L2_2.z_speed
  L6_2 = A1_2.def
  L6_2 = L6_2.tile_gravity
  L7_2 = 0.5 * L6_2
  L8_2 = L5_2
  L9_2 = L4_2
  L10_2 = L8_2 ^ 2
  L11_2 = 4 * L7_2
  L11_2 = L11_2 * L9_2
  L10_2 = L10_2 - L11_2
  L11_2 = -L8_2
  L12_2 = L10_2 ^ 0.5
  L11_2 = L11_2 - L12_2
  L12_2 = 2 * L7_2
  L11_2 = L11_2 / L12_2
  L12_2 = L3_2.position
  L13_2 = Engine
  L13_2 = L13_2.vec_sub
  L14_2 = L12_2
  L15_2 = A1_2.unit
  L15_2 = L15_2.position
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = Engine
  L14_2 = L14_2.vec_mult
  L15_2 = L13_2
  L16_2 = 1 / L11_2
  L14_2 = L14_2(L15_2, L16_2)
  L2_2.velocity = L14_2
  L14_2 = A1_2.target
  L14_2 = L14_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.add_projectile
  L16_2 = L2_2
  L14_2(L15_2, L16_2)
  L14_2 = nil
  return L14_2
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.def
  L3_2 = L3_2.skelet
  L5_2 = A2_2
  L4_2 = A2_2.load_art
  L6_2 = L3_1[L3_2]
  L6_2 = L6_2.atk3_bullet
  L4_2(L5_2, L6_2)
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.target
  L3_2 = L3_2.battle
  L4_2 = L3_2
  L3_2 = L3_2.add_projectile
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = nil
  return L3_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.self_camp
  if L4_2 == L5_2 then
    L5_2 = A1_2
    L4_2 = A1_2.check_alive_ally
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L6_2 = A1_2
      L5_2 = A1_2.do_die
      L5_2(L6_2)
    end
  end
end

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = {}
  L2_2 = A0_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.foreach_alive_unit
  L4_2 = A0_2.self_camp
  L4_2 = -L4_2
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  for L5_2 in L2_2, L3_2, L4_2 do
    L6_2 = L5_2.def
    L6_2 = L6_2.unit_type
    L7_2 = Constants
    L7_2 = L7_2.unit_type
    L7_2 = L7_2.hero
    if L6_2 == L7_2 then
      L6_2 = L5_2.config
      L6_2 = L6_2.is_boss
      if not L6_2 then
        L6_2 = L5_2.config
        L6_2 = L6_2.is_summoned
        if not L6_2 then
          L6_2 = L5_2.config
          L6_2 = L6_2.relic_untargetable
          if not L6_2 then
            L6_2 = table
            L6_2 = L6_2.insert
            L7_2 = L1_2
            L8_2 = L5_2
            L6_2(L7_2, L8_2)
          end
        end
      end
    end
  end
  L2_2 = A0_2.battle
  L2_2 = L2_2.rand
  L4_2 = L2_2
  L3_2 = L2_2.random
  L5_2 = 1
  L6_2 = #L1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2[L3_2]
  if not L4_2 then
    return
  end
  L5_2 = L0_1.get_ideal_bot
  L6_2 = L4_2.proto
  L6_2 = L6_2.id
  L7_2 = A0_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = {}
  L7_2 = L4_2.proto
  L7_2 = L7_2.id
  L6_2.id = L7_2
  L7_2 = A0_2.level
  L6_2.level = L7_2
  L7_2 = A0_2.stars
  L6_2.stars = L7_2
  L7_2 = A0_2.rank
  L6_2.rank = L7_2
  L7_2 = L5_2.equip
  L6_2.equip = L7_2
  L7_2 = L5_2.skills
  L6_2.skills = L7_2
  L7_2 = A0_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = A0_2.skills
  L7_2 = L7_2.HeroVoodoo_pasv
  L8_2 = L7_2.def
  L8_2 = L8_2.base_value
  L8_2 = L8_2 / 100
  L9_2 = A0_2.config
  L9_2 = L9_2.hp_mod
  if not L9_2 then
    L9_2 = 1
  end
  L9_2 = L9_2 * L8_2
  L10_2 = {}
  L10_2.is_monster = true
  L10_2.hp_mod = L9_2
  L11_2 = A0_2.config
  L11_2 = L11_2.dps_mod
  if not L11_2 then
    L11_2 = 1
  end
  L10_2.dps_mod = L11_2
  L11_2 = Unit
  L12_2 = L11_2
  L11_2 = L11_2.get_position_near_target
  L13_2 = A0_2.position
  L14_2 = A0_2.direction
  L15_2 = 0
  L16_2 = 0
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = {}
  L13_2 = Defs
  L13_2 = L13_2.effects
  L13_2 = L13_2.by_name
  L13_2 = L13_2.shader_light_blue
  L12_2.def = L13_2
  L12_2.unremovable_effect = true
  L12_2.external = true
  L13_2 = Unit
  L13_2 = L13_2.create
  L14_2 = L6_2
  L15_2 = A0_2.self_camp
  L16_2 = L10_2
  L13_2 = L13_2(L14_2, L15_2, L16_2)
  L14_2 = override_method
  L15_2 = L13_2.on_end_battle
  L16_2 = L14_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.on_end_battle = L14_2
  L14_2 = A0_2.direction
  L13_2.direction = L14_2
  L14_2 = override_method
  L15_2 = L13_2.handle_unit_die_event
  L16_2 = L15_1
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.handle_unit_die_event = L14_2
  L14_2 = A0_2.battle
  L15_2 = L14_2
  L14_2 = L14_2.summon_unit
  L16_2 = L13_2
  L17_2 = L11_2
  L18_2 = A0_2
  L19_2 = "Idle"
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L15_2 = L13_2
  L14_2 = L13_2.add_effect
  L16_2 = {}
  L17_2 = Defs
  L17_2 = L17_2.effects
  L17_2 = L17_2.by_name
  L17_2 = L17_2.Biara_pillar
  L16_2.def = L17_2
  L14_2(L15_2, L16_2)
  L15_2 = L13_2
  L14_2 = L13_2.add_effect
  L16_2 = L12_2
  L14_2(L15_2, L16_2)
  L14_2 = L13_2.manual_skill
  L13_2.manual_custom_skill = L14_2
  L13_2.manual_skill = nil
  L15_2 = L13_2
  L14_2 = L13_2.add_must_die
  L16_2 = {}
  L16_2.caster = A0_2
  L14_2(L15_2, L16_2)
end

function L17_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A1_2.config
  L4_2 = L4_2.is_summoned
  if L4_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L5_2 = A1_2
  L4_2 = A1_2.check_alive_ally
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L5_2 = L16_1
    L6_2 = A1_2
    L5_2(L6_2)
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroVoodoo_pasv2
  L4_2 = L3_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L3_2.count = 0
  L5_2 = A1_2.self_camp
  L6_2 = A2_2.self_camp
  if L5_2 == L6_2 then
    L5_2 = L3_2.count
    if L4_2 > L5_2 then
      L6_2 = L3_2
      L5_2 = L3_2.take_effect_on
      L7_2 = A1_2
      L8_2 = A1_2
      L5_2(L6_2, L7_2, L8_2)
      L5_2 = L3_2.count
      L5_2 = L5_2 + 1
      L3_2.count = L5_2
    end
  end
end

L19_1 = hero
L20_1 = override_method
L21_1 = hero
L21_1 = L21_1.reset
L22_1 = L4_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.reset = L20_1
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroVoodoo_ult
L21_1 = L19_1
L20_1 = L19_1.register_additional_buff
L22_1 = L1_1
L20_1(L21_1, L22_1)
L20_1 = override_method
L21_1 = L19_1.start
L22_1 = L5_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.start = L20_1
L20_1 = override_method
L21_1 = L19_1.take_effect_at
L22_1 = L6_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.take_effect_at = L20_1
L20_1 = override_method
L21_1 = L19_1.finish
L22_1 = L7_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.finish = L20_1
L20_1 = override_method
L21_1 = L19_1.calc_events_multiplier
L22_1 = L8_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.calc_events_multiplier = L20_1
L20_1 = override_method
L21_1 = L19_1.take_effect_on
L22_1 = L9_1
L20_1 = L20_1(L21_1, L22_1)
L19_1.take_effect_on = L20_1
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroVoodoo_atk2
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.create_projectile
  L23_1 = L11_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_projectile = L21_1
  L22_1 = L20_1
  L21_1 = L20_1.register_additional_effect
  L23_1 = Defs
  L23_1 = L23_1.effects
  L23_1 = L23_1.by_name
  L24_1 = hero
  L24_1 = L24_1.def
  L24_1 = L24_1.skelet
  L24_1 = L3_1[L24_1]
  L24_1 = L24_1.atk2_explosion
  L23_1 = L23_1[L24_1]
  L21_1(L22_1, L23_1)
  L21_1 = override_method
  L22_1 = L20_1.preload_resources
  L23_1 = L10_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.preload_resources = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroVoodoo_atk3
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.create_projectile
  L24_1 = L13_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.create_projectile = L22_1
  L23_1 = L21_1
  L22_1 = L21_1.register_additional_effect
  L24_1 = Defs
  L24_1 = L24_1.effects
  L24_1 = L24_1.by_name
  L25_1 = hero
  L25_1 = L25_1.def
  L25_1 = L25_1.skelet
  L25_1 = L3_1[L25_1]
  L25_1 = L25_1.atk3_explosion
  L24_1 = L24_1[L25_1]
  L22_1(L23_1, L24_1)
  L22_1 = override_method
  L23_1 = L21_1.preload_resources
  L24_1 = L12_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.preload_resources = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroVoodoo_pasv
if L22_1 then
  L24_1 = L22_1
  L23_1 = L22_1.register_additional_effect
  L25_1 = Defs
  L25_1 = L25_1.effects
  L25_1 = L25_1.by_name
  L25_1 = L25_1.Biara_pillar
  L23_1(L24_1, L25_1)
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_die
  L26_1 = L17_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_die = L24_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroVoodoo_pasv2
if L23_1 then
  L24_1 = hero
  L25_1 = override_method
  L26_1 = hero
  L26_1 = L26_1.handle_summon_unit_event
  L27_1 = L18_1
  L25_1 = L25_1(L26_1, L27_1)
  L24_1.handle_summon_unit_event = L25_1
end
