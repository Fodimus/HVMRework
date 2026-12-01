local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1
L0_1 = 661
L1_1 = {}
L2_1 = {}
L2_1.sp1_aura = "HeroFast_sp1_aura"
L2_1.sp2_bullet = "animation_HeroFast_sp2_bullet"
L2_1.sp2_goal = "HeroFast_sp2_goal"
L1_1.HeroFast = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroFast_epic_1_sp1_aura"
L2_1.sp2_bullet = "animation_HeroFast_epic_1_sp2_bullet"
L2_1.sp2_goal = "HeroFast_epic_1_sp2_goal"
L1_1.HeroFast_epic_1 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroFast_epic_2_sp1_aura"
L2_1.sp2_bullet = "animation_HeroFast_epic_2_sp2_bullet"
L2_1.sp2_goal = "HeroFast_epic_2_sp2_goal"
L1_1.HeroFast_epic_2 = L2_1
L2_1 = {}
L2_1.sp1_aura = "HeroFast_epic_2_sp1_aura"
L2_1.sp2_bullet = "animation_HeroFast_epic_2_sp2_bullet"
L2_1.sp2_goal = "HeroFast_epic_2_sp2_goal"
L1_1.HeroFast_epic_3 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroFast_ult
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroFast_atk2
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp2_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.sp2_goal
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
end

function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.caster
  L2_2 = L1_2.position
  L4_2 = L1_2
  L3_2 = L1_2.get_affected_camp
  L5_2 = L1_2.opp_camp
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = L2_2
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A0_2.aoe
    if L9_2 < L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.take_damage
      L12_2 = {}
      L13_2 = A0_2.dmg
      L12_2.amount = L13_2
      L12_2.ult = true
      L13_2 = Constants
      L13_2 = L13_2.damage_type
      L13_2 = L13_2.holy
      L12_2.damage_type = L13_2
      L12_2.field = "hp"
      L12_2.source = L1_2
      L10_2 = L10_2(L11_2, L12_2)
    end
  end
end

function L4_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A1_2.attack_timer
  L3_2 = L3_2 + A2_2
  A1_2.attack_timer = L3_2
  L3_2 = A1_2.attack_timer
  L4_2 = A1_2.interval
  if L3_2 >= L4_2 then
    L3_2 = L3_1
    L4_2 = A1_2
    L3_2(L4_2)
    L3_2 = A1_2.attack_timer
    L4_2 = A1_2.interval
    L3_2 = L3_2 - L4_2
    A1_2.attack_timer = L3_2
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroFast_pasv2
  if L6_2 then
    L7_2 = L6_2.def
    L7_2 = L7_2.script_args
    L7_2 = L7_2[2]
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A0_2
  L3_2 = A0_2.get_affected_camp
  L5_2 = A0_2.opp_camp
  L5_2 = -L5_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = Engine
    L9_2 = L9_2.calc_distance_sq
    L10_2 = L8_2.position
    L11_2 = A0_2.position
    L9_2 = L9_2(L10_2, L11_2)
    L9_2 = L9_2 ^ 0.5
    L10_2 = A1_2.def
    L10_2 = L10_2.aoe_radius
    if L9_2 < L10_2 then
      L11_2 = L8_2
      L10_2 = L8_2.take_heal
      L12_2 = A2_2.def
      L12_2 = L12_2.base_value
      L13_2 = "mp"
      L14_2 = A0_2
      L10_2(L11_2, L12_2, L13_2, L14_2)
    end
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2.unit
  L5_2 = L4_2.def
  L5_2 = L5_2.skelet
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = Defs
  L7_2 = L7_2.buffs
  L7_2 = L7_2.by_id
  L8_2 = L0_1
  L7_2 = L7_2[L8_2]
  L8_2 = {}
  L9_2 = Defs
  L9_2 = L9_2.effects
  L9_2 = L9_2.by_name
  L10_2 = L1_1[L5_2]
  L10_2 = L10_2.sp1_aura
  L9_2 = L9_2[L10_2]
  L8_2.effect = L9_2
  L9_2 = L1_1[L5_2]
  L9_2 = L9_2.sp1_aura
  L8_2.effect_name = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Buff
  L7_2 = L7_2.create
  L8_2 = L6_2
  L9_2 = L4_2
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[1]
  L9_2 = L4_2.skills
  L9_2 = L9_2.HeroFast_pasv2
  if L9_2 then
    L10_2 = L7_1
    L11_2 = L4_2
    L12_2 = A1_2
    L13_2 = L9_2
    L10_2(L11_2, L12_2, L13_2)
    L10_2 = L9_2.def
    L10_2 = L10_2.script_args
    L10_2 = L10_2[1]
    L8_2 = L8_2 + L10_2
  end
  L7_2.dmg = L8_2
  L10_2 = A1_2.def
  L10_2 = L10_2.script_args
  L10_2 = L10_2[2]
  L7_2.aoe = L10_2
  L7_2.attack_timer = 0
  L7_2.interval = 1
  L10_2 = {}
  L7_2.affected_unit = L10_2
  L10_2 = override_method
  L11_2 = L7_2.is_conflict_invulnerable
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.is_conflict_invulnerable = L10_2
  L10_2 = override_method
  L11_2 = L7_2.is_conflict_invincible
  L12_2 = L4_1
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.is_conflict_invincible = L10_2
  L10_2 = override_method
  L11_2 = L7_2.update
  L12_2 = L5_1
  L10_2 = L10_2(L11_2, L12_2)
  L7_2.update = L10_2
  L11_2 = L4_2
  L10_2 = L4_2.add_buff
  L12_2 = L7_2
  L13_2 = A1_2.unit
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2
  L11_2 = A1_2
  L12_2 = A2_2
  L13_2 = A3_2
  L10_2(L11_2, L12_2, L13_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2.dmg_coeff
  L5_2 = L5_2 + 1
  A1_2.dmg_coeff = L5_2
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.dmg_coeff
  L4_2 = L4_2 * L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  A1_2.dmg_coeff = 1
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = 3
  L3_2(L4_2, L5_2)
  
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
    L1_3 = {}
    L2_3 = math
    L2_3 = L2_3.huge
    L3_3 = math
    L3_3 = L3_3.huge
    L1_3[1] = L2_3
    L1_3[2] = L3_3
    L2_3 = nil
    L3_3 = 70
    L4_3 = A0_3.skill
    L4_3 = L4_3.unit
    L4_3 = L4_3.battle
    L5_3 = L4_3
    L4_3 = L4_3.get_heroes_list
    L6_3 = A0_3.skill
    L7_3 = L6_3
    L6_3 = L6_3.target_camp
    L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3 = L6_3(L7_3)
    L4_3 = L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3)
    L5_3 = #L4_3
    if L5_3 == 1 then
      L5_3 = L4_3[1]
      return L5_3
    end
    L5_3 = ipairs
    L6_3 = L4_3
    L5_3, L6_3, L7_3 = L5_3(L6_3)
    for L8_3, L9_3 in L5_3, L6_3, L7_3 do
      L10_3 = A0_3.source
      if L9_3 == L10_3 then
      else
        L10_3 = L9_3.buff_effects
        L10_3 = L10_3.untargetable
        if L10_3 then
        else
          L10_3 = A0_3.affect_times
          L10_3 = L10_3[L9_3]
          if not L10_3 then
            L10_3 = 0
          end
          L11_3 = L1_3[1]
          if L10_3 > L11_3 then
          else
            L11_3 = Engine
            L11_3 = L11_3.calc_distance_linear
            L12_3 = L9_3.position
            L13_3 = A0_3.source
            L13_3 = L13_3.position
            L11_3 = L11_3(L12_3, L13_3)
            L11_3 = L11_3 - L3_3
            L12_3 = L1_3[2]
            if L11_3 > L12_3 then
            else
              L12_3 = A0_3.skill
              L12_3 = L12_3.min_range
              if L11_3 > L12_3 then
                L12_3 = A0_3.skill
                L12_3 = L12_3.max_range
                if L11_3 < L12_3 then
                  L2_3 = L9_3
                  L12_3 = {}
                  L13_3 = L10_3
                  L14_3 = L11_3
                  L12_3[1] = L13_3
                  L12_3[2] = L14_3
                  L1_3 = L12_3
                end
              end
            end
          end
        end
      end
    end
    return L2_3
  end
  
  L2_2.find_next_target = L3_2
  return L2_2
end

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 3
  return L2_2
end

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  A1_2.trigger_passive = true
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.trigger_passive
  if L3_2 then
    L3_2 = A1_2.skills
    L3_2 = L3_2.HeroFast_pasv
    if L3_2 then
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L6_2 = A1_2.position
      L4_2(L5_2, L6_2)
    end
    A1_2.trigger_passive = nil
  end
end

function L15_1(A0_2, A1_2, A2_2)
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
  L6_2 = L1_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L16_1 = hero
L17_1 = override_method
L18_1 = hero
L18_1 = L18_1.reset
L19_1 = L2_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.reset = L17_1
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroFast_ult
L18_1 = L16_1
L17_1 = L16_1.register_additional_buff
L19_1 = L0_1
L17_1(L18_1, L19_1)
L18_1 = L16_1
L17_1 = L16_1.register_additional_effect
L19_1 = Defs
L19_1 = L19_1.effects
L19_1 = L19_1.by_name
L20_1 = hero
L20_1 = L20_1.def
L20_1 = L20_1.skelet
L20_1 = L1_1[L20_1]
L20_1 = L20_1.sp1_aura
L19_1 = L19_1[L20_1]
L17_1(L18_1, L19_1)
L17_1 = override_method
L18_1 = L16_1.take_effect_at
L19_1 = L8_1
L17_1 = L17_1(L18_1, L19_1)
L16_1.take_effect_at = L17_1
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroFast_atk2
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L1_1[L21_1]
  L21_1 = L21_1.sp2_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.preload_resources
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.preload_resources = L18_1
  L18_1 = override_method
  L19_1 = L17_1.power
  L20_1 = L10_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.power = L18_1
  L18_1 = override_method
  L19_1 = L17_1.create_projectile
  L20_1 = L11_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.create_projectile = L18_1
  L18_1 = override_method
  L19_1 = L17_1.take_effect_on
  L20_1 = L9_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.take_effect_on = L18_1
  L18_1 = override_method
  L19_1 = L17_1.calc_track_multiplier
  L20_1 = L12_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.calc_track_multiplier = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroFast_pasv
if L18_1 then
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.do_delay_damage
  L22_1 = L14_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_delay_damage = L20_1
  L19_1 = hero
  L20_1 = override_method
  L21_1 = hero
  L21_1 = L21_1.do_die
  L22_1 = L13_1
  L20_1 = L20_1(L21_1, L22_1)
  L19_1.do_die = L20_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroFast_pasv2
if L19_1 then
  L20_1 = override_method
  L21_1 = L16_1.power
  L22_1 = L6_1
  L20_1 = L20_1(L21_1, L22_1)
  L16_1.power = L20_1
end
