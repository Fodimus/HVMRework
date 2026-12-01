local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = {}
L1_1 = {}
L1_1.atk_goal = "HeroGold_atk_goal"
L1_1.atk_bullet = "animation_HeroGold_atk_bullet"
L1_1.sp1_goal = "HeroGold_sp1_goal"
L1_1.sp2_goal = "HeroGold_sp2_goal"
L1_1.sp2_bullet = "animation_HeroGold_sp2_bullet"
L1_1.sp3_goal = "HeroGold_sp3_goal"
L0_1.HeroGold = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGold_epic_1_atk_goal"
L1_1.atk_bullet = "animation_HeroGold_epic_1_atk_bullet"
L1_1.sp1_goal = "HeroGold_epic_1_sp1_goal"
L1_1.sp2_goal = "HeroGold_sp2_goal"
L1_1.sp2_bullet = "animation_HeroGold_sp2_bullet"
L1_1.sp3_goal = "HeroGold_epic_1_sp3_goal"
L0_1.HeroGold_epic_1 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGold_epic_2_atk_goal"
L1_1.atk_bullet = "animation_HeroGold_epic_2_atk_bullet"
L1_1.sp1_goal = "HeroGold_epic_2_sp1_goal"
L1_1.sp2_goal = "HeroGold_epic_2_sp2_goal"
L1_1.sp2_bullet = "animation_HeroGold_epic_2_sp2_bullet"
L1_1.sp3_goal = "HeroGold_epic_2_sp3_goal"
L0_1.HeroGold_epic_2 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGold_epic_3_atk_goal"
L1_1.atk_bullet = "animation_HeroGold_epic_3_atk_bullet"
L1_1.sp1_goal = "HeroGold_epic_3_sp1_goal"
L1_1.sp2_goal = "HeroGold_epic_3_sp2_goal"
L1_1.sp2_bullet = "animation_HeroGold_epic_3_sp2_bullet"
L1_1.sp3_goal = "HeroGold_epic_3_sp3_goal"
L0_1.HeroGold_epic_3 = L1_1
L1_1 = {}
L1_1.atk_goal = "HeroGold_atk_goal"
L1_1.atk_bullet = "animation_HeroGold_atk_bullet"
L1_1.sp1_goal = "HeroGold_sp1_goal"
L1_1.sp2_goal = "HeroGold_sp2_goal"
L1_1.sp2_bullet = "animation_HeroGold_sp2_bullet"
L1_1.sp3_goal = "HeroGold_heroic_1_sp3_goal"
L0_1.HeroGold_heroic_1 = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroGold_atk
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroGold_atk2
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroGold_atk3
  if L3_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L3_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.atk_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.atk_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L3_2.def = L6_2
  end
  if L4_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L4_2.def
    L8_2 = {}
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_bullet
    L8_2.tile_art = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp2_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp2_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.def = L6_2
  end
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.def
    L8_2 = {}
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L0_1[L2_2]
    L10_2 = L10_2.sp3_goal
    L9_2 = L9_2[L10_2]
    L8_2.impact_effect = L9_2
    L9_2 = L0_1[L2_2]
    L9_2 = L9_2.sp3_goal
    L8_2.impact_effect_name = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.def = L6_2
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A2_2.self_camp
  L5_2 = A1_2.unit
  L5_2 = L5_2.opp_camp
  if L4_2 == L5_2 then
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = A3_2
    L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
    if L4_2 then
      L7_2 = A2_2
      L6_2 = A2_2.is_alive
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = A1_2.unit
        L6_2 = L6_2.skills
        L6_2 = L6_2.HeroGold_pasv2
        if L6_2 then
          L8_2 = L6_2
          L7_2 = L6_2.take_effect_on
          L9_2 = A2_2
          L10_2 = A3_2
          L7_2(L8_2, L9_2, L10_2)
        end
      end
    end
    L6_2 = L4_2
    L7_2 = L5_2
    return L6_2, L7_2
  else
    L4_2 = Buff
    L4_2 = L4_2.create
    L5_2 = Defs
    L5_2 = L5_2.buffs
    L5_2 = L5_2.by_id
    L6_2 = A1_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L5_2 = L5_2[L6_2]
    L6_2 = A2_2
    L7_2 = A1_2.unit
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L6_2 = A2_2
    L5_2 = A2_2.add_buff
    L7_2 = L4_2
    L8_2 = A1_2.unit
    L5_2(L6_2, L7_2, L8_2)
  end
end

function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.attack_counter
  L2_2 = L2_2 + 1
  A1_2.attack_counter = L2_2
  L2_2 = A1_2.unit
  L3_2 = A1_2.attack_counter
  if L3_2 == 1 then
    L3_2 = L2_2.battle
    L3_2 = L3_2.delegate
    if L3_2 then
      L3_2 = L2_2.def
      L3_2 = L3_2.skelet
      L4_2 = {}
      L5_2 = Defs
      L5_2 = L5_2.effects
      L5_2 = L5_2.by_name
      L6_2 = L0_1[L3_2]
      L6_2 = L6_2.sp1_goal
      L5_2 = L5_2[L6_2]
      L4_2.def = L5_2
      L6_2 = L2_2
      L5_2 = L2_2.get_battle_centre_pos
      L5_2 = L5_2(L6_2)
      L4_2.origin = L5_2
      L5_2 = L2_2.battle
      L5_2 = L5_2.delegate
      L6_2 = L5_2
      L5_2 = L5_2.add_effect
      L7_2 = L4_2
      L5_2(L6_2, L7_2)
      return
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[2]
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L6_2 = A2_2.jumps
  L5_2 = L5_2 - L6_2
  L4_2 = L4_2 * L5_2
  L5_2 = 1 + L4_2
  L3_2 = L3_2 * L5_2
  return L3_2
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.terminated
  if L2_2 then
    L2_2 = A1_2.track_target
    if L2_2 then
      L2_2 = A1_2.track_target
      L3_2 = L2_2
      L2_2 = L2_2.is_alive
      L2_2 = L2_2(L3_2)
      if L2_2 then
        L2_2 = A1_2.skill
        L3_2 = L2_2
        L2_2 = L2_2.create_buff
        L4_2 = A1_2.track_target
        L2_2 = L2_2(L3_2, L4_2)
        L3_2 = A1_2.track_target
        L4_2 = L3_2
        L3_2 = L3_2.add_buff
        L5_2 = L2_2
        L6_2 = A1_2.skill
        L6_2 = L6_2.unit
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = override_method
  L4_2 = L2_2.terminate
  L5_2 = L5_1
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.terminate = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.enable_track
  L5_2 = A1_2.target
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.enable_jumps
  L5_2 = A1_2.def
  L5_2 = L5_2.script_args
  L5_2 = L5_2[1]
  L3_2(L4_2, L5_2)
  return L2_2
end

function L7_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = false
  return L3_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.need_pasv_cast
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_pasv_cast
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = A1_2.skills
      L8_2 = L8_2.HeroGold_pasv
      if L8_2 then
        L10_2 = L7_2
        L9_2 = L7_2.is_alive
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L10_2 = L8_2
          L9_2 = L8_2.take_effect_at
          L11_2 = L7_2.position
          L9_2(L10_2, L11_2)
        end
      end
    end
    A1_2.need_pasv_cast = nil
  end
end

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.caster
  L2_2 = L2_2.need_pasv_cast
  if not L2_2 then
    L2_2 = A1_2.caster
    L3_2 = {}
    L2_2.need_pasv_cast = L3_2
  end
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A1_2.caster
  L3_2 = L3_2.need_pasv_cast
  L4_2 = A1_2.unit
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = override_method
  L5_2 = L3_2.on_added
  L6_2 = L9_1
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.on_added = L4_2
  return L3_2
end

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.HeroGold_pasv2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.power
    L9_2 = A2_2
    L10_2 = A3_2
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L4_2 = L4_2 + L7_2
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.atk_bullet
  L4_2(L5_2, L6_2)
end

function L13_1(A0_2, A1_2, A2_2)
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
  L6_2 = L0_1[L3_2]
  L6_2 = L6_2.sp2_bullet
  L4_2(L5_2, L6_2)
end

L14_1 = hero
L15_1 = override_method
L16_1 = hero
L16_1 = L16_1.reset
L17_1 = L1_1
L15_1 = L15_1(L16_1, L17_1)
L14_1.reset = L15_1
L14_1 = hero
L14_1 = L14_1.skills
L14_1 = L14_1.HeroGold_atk
if L14_1 then
  L16_1 = L14_1
  L15_1 = L14_1.register_additional_effect
  L17_1 = Defs
  L17_1 = L17_1.effects
  L17_1 = L17_1.by_name
  L18_1 = hero
  L18_1 = L18_1.def
  L18_1 = L18_1.skelet
  L18_1 = L0_1[L18_1]
  L18_1 = L18_1.atk_goal
  L17_1 = L17_1[L18_1]
  L15_1(L16_1, L17_1)
  L15_1 = override_method
  L16_1 = L14_1.preload_resources
  L17_1 = L12_1
  L15_1 = L15_1(L16_1, L17_1)
  L14_1.preload_resources = L15_1
end
L15_1 = hero
L15_1 = L15_1.skills
L15_1 = L15_1.HeroGold_ult
if L15_1 then
  L17_1 = L15_1
  L16_1 = L15_1.register_additional_effect
  L18_1 = Defs
  L18_1 = L18_1.effects
  L18_1 = L18_1.by_name
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L0_1[L19_1]
  L19_1 = L19_1.sp1_goal
  L18_1 = L18_1[L19_1]
  L16_1(L17_1, L18_1)
  L16_1 = override_method
  L17_1 = L15_1.take_effect_on
  L18_1 = L2_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.take_effect_on = L16_1
  L16_1 = override_method
  L17_1 = L15_1.on_attack_frame
  L18_1 = L3_1
  L16_1 = L16_1(L17_1, L18_1)
  L15_1.on_attack_frame = L16_1
end
L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroGold_atk2
if L16_1 then
  L18_1 = L16_1
  L17_1 = L16_1.register_additional_effect
  L19_1 = Defs
  L19_1 = L19_1.effects
  L19_1 = L19_1.by_name
  L20_1 = hero
  L20_1 = L20_1.def
  L20_1 = L20_1.skelet
  L20_1 = L0_1[L20_1]
  L20_1 = L20_1.sp2_goal
  L19_1 = L19_1[L20_1]
  L17_1(L18_1, L19_1)
  L17_1 = override_method
  L18_1 = L16_1.preload_resources
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.preload_resources = L17_1
  L17_1 = override_method
  L18_1 = L16_1.power
  L19_1 = L4_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.power = L17_1
  L17_1 = override_method
  L18_1 = L16_1.try_apply_buff
  L19_1 = L7_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.try_apply_buff = L17_1
  L17_1 = override_method
  L18_1 = L16_1.create_projectile
  L19_1 = L6_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.create_projectile = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroGold_atk3
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_effect
  L20_1 = Defs
  L20_1 = L20_1.effects
  L20_1 = L20_1.by_name
  L21_1 = hero
  L21_1 = L21_1.def
  L21_1 = L21_1.skelet
  L21_1 = L0_1[L21_1]
  L21_1 = L21_1.sp3_goal
  L20_1 = L20_1[L21_1]
  L18_1(L19_1, L20_1)
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroGold_pasv2
if L18_1 then
  L19_1 = override_method
  L20_1 = L15_1.power
  L21_1 = L11_1
  L19_1 = L19_1(L20_1, L21_1)
  L15_1.power = L19_1
end
L19_1 = hero
L19_1 = L19_1.skills
L19_1 = L19_1.HeroGold_pasv
if L19_1 then
  if L16_1 then
    L20_1 = override_method
    L21_1 = L16_1.create_buff
    L22_1 = L10_1
    L20_1 = L20_1(L21_1, L22_1)
    L16_1.create_buff = L20_1
  end
  if L17_1 then
    L20_1 = override_method
    L21_1 = L17_1.create_buff
    L22_1 = L10_1
    L20_1 = L20_1(L21_1, L22_1)
    L17_1.create_buff = L20_1
  end
  if L18_1 then
    L20_1 = override_method
    L21_1 = L18_1.create_buff
    L22_1 = L10_1
    L20_1 = L20_1(L21_1, L22_1)
    L18_1.create_buff = L20_1
  end
  L20_1 = hero
  L21_1 = override_method
  L22_1 = hero
  L22_1 = L22_1.do_delay_damage
  L23_1 = L8_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.do_delay_damage = L21_1
end
