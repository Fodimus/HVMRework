local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1
L0_1 = require
L1_1 = "model.battle.buffs.fear"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
L2_1.atk_explosion = "HeroJackVlad_atk_explosion"
L2_1.ult_bullet = "animation_HeroJackVlad_sp1_bullet"
L2_1.ult_impact = "HeroJackVlad_sp1_explosion"
L2_1.atk2_pumpkin = "HeroVladPump"
L2_1.atk3_mark = "HeroJackVlad_sp3"
L1_1.HeroVlad = L2_1
L2_1 = {}
L2_1.atk_explosion = "HeroJackVlad_atk_explosion"
L2_1.ult_bullet = "animation_HeroJackVlad_sp1_bullet"
L2_1.ult_impact = "HeroJackVlad_sp1_explosion"
L2_1.atk2_pumpkin = "HeroJackPump"
L2_1.atk3_mark = "HeroJackVlad_sp3"
L1_1.HeroJack = L2_1
L2_1 = {}
L2_1.atk_explosion = "HeroJackVlad_atk_explosion"
L2_1.ult_bullet = "animation_HeroJackVlad_sp1_bullet"
L2_1.ult_impact = "HeroJackVlad_sp1_explosion"
L2_1.atk2_pumpkin = "HeroVladPump_rare_1"
L2_1.atk3_mark = "HeroJackVlad_rare_1_sp3"
L1_1.HeroVlad_rare_1 = L2_1

function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.def
  L2_2 = L2_2.skelet
  L3_2 = A1_2.skills
  L3_2 = L3_2.HeroJackVlad_atk
  if L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = L3_2.def
    L6_2 = {}
    L7_2 = Defs
    L7_2 = L7_2.effects
    L7_2 = L7_2.by_name
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.atk_explosion
    L7_2 = L7_2[L8_2]
    L6_2.impact_effect = L7_2
    L7_2 = L1_1[L2_2]
    L7_2 = L7_2.atk_explosion
    L6_2.impact_effect_name = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.def = L4_2
  end
  L4_2 = A1_2.skills
  L4_2 = L4_2.HeroJackVlad_ult
  if L4_2 then
    L5_2 = common
    L5_2 = L5_2.wraptable
    L6_2 = L4_2.def
    L7_2 = {}
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.ult_bullet
    L7_2.tile_art = L8_2
    L8_2 = Defs
    L8_2 = L8_2.effects
    L8_2 = L8_2.by_name
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.ult_impact
    L8_2 = L8_2[L9_2]
    L7_2.impact_effect = L8_2
    L8_2 = L1_1[L2_2]
    L8_2 = L8_2.ult_impact
    L7_2.impact_effect_name = L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.def = L5_2
  end
  L5_2 = A1_2.skills
  L5_2 = L5_2.HeroJackVlad_atk3
  if L5_2 then
    L6_2 = common
    L6_2 = L6_2.wraptable
    L7_2 = L5_2.buff_def
    L8_2 = {}
    L9_2 = L1_1[L2_2]
    L9_2 = L9_2.atk3_mark
    L8_2.effect_name = L9_2
    L9_2 = Defs
    L9_2 = L9_2.effects
    L9_2 = L9_2.by_name
    L10_2 = L1_1[L2_2]
    L10_2 = L10_2.atk3_mark
    L9_2 = L9_2[L10_2]
    L8_2.effect = L9_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.buff_def = L6_2
  end
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.unit
  L4_2 = 269
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L7_2 = L3_2
  L6_2 = L3_2.add_buff
  L8_2 = L5_2
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L6_2(L7_2, L8_2)
end

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.remove_buff_by_id
  L5_2 = 269
  L3_2(L4_2, L5_2)
  L3_2 = A0_2
  L4_2 = A1_2
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.target
  if L3_2 then
    L3_2 = A1_2.target
    L4_2 = L3_2
    L3_2 = L3_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.enable_track
      L5_2 = A1_2.target
      L3_2(L4_2, L5_2)
      L3_2 = A1_2.target
      L2_2.my_target = L3_2
    end
  end
  return L2_2
end

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.unit
  L4_2 = L4_2.skills
  L4_2 = L4_2.HeroJackVlad_ult
  if L3_2 then
    L5_2 = A1_2.unit
    L6_2 = L4_2.def
    L6_2 = L6_2.script_args
    L6_2 = L6_2[1]
    L8_2 = L5_2
    L7_2 = L5_2.take_heal
    L9_2 = L6_2
    L10_2 = "hp"
    L11_2 = L5_2
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  return L3_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A1_2.unit
  L3_2 = L3_2.skills
  L3_2 = L3_2.HeroJackVlad_ult
  L4_2 = L3_2.def
  L4_2 = L4_2.script_args
  L4_2 = L4_2[1]
  L5_2 = 40
  L6_2 = L4_2 * L5_2
  L6_2 = L2_2 + L6_2
  return L6_2
end

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L10_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.def
  L3_2 = L3_2.script_args
  L3_2 = L3_2[1]
  if not L3_2 then
    L3_2 = 50
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.check_level
  L7_2 = A2_2
  L8_2 = A1_2.def
  L8_2 = L8_2.script_args
  L8_2 = L8_2[2]
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L4_2 and L5_2 then
    L6_2 = A2_2.mp
    L8_2 = A2_2
    L7_2 = A2_2.set_mp
    L9_2 = A2_2.mp
    L9_2 = L9_2 - L3_2
    L7_2(L8_2, L9_2)
    L7_2 = A2_2.mp
    L7_2 = L7_2 - L6_2
    if L7_2 <= -1 then
      L9_2 = A2_2
      L8_2 = A2_2.add_info_popup
      L10_2 = {}
      L10_2.field = "mp"
      L11_2 = math
      L11_2 = L11_2.modf
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L10_2.str = L11_2
      L8_2(L9_2, L10_2)
    end
  end
end

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L3_2 = A1_2.mDuration
  if L3_2 <= 0 then
    L3_2 = A1_2.last_cast
    if not L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.HeroJackVladPump_atk
      L4_2 = override_method
      L5_2 = L3_2.take_effect_on
      L6_2 = L11_1
      L4_2 = L4_2(L5_2, L6_2)
      L3_2.take_effect_on = L4_2
      L5_2 = L3_2
      L4_2 = L3_2.take_effect_at
      L6_2 = A1_2.position
      L4_2(L5_2, L6_2)
      A1_2.last_cast = true
      L5_2 = A1_2
      L4_2 = A1_2.do_die
      L4_2(L5_2)
  end
  else
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
end

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L3_2 = A0_2.skills
  L3_2 = L3_2.HeroJackVlad_atk2
  L4_2 = {}
  L4_2.id = 1012
  L5_2 = L3_2.level
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.level = L5_2
  L5_2 = A0_2.stars
  L4_2.stars = L5_2
  L5_2 = A0_2.rank
  L4_2.rank = L5_2
  L5_2 = A0_2.proto
  L5_2 = L5_2.selected_at
  L4_2.selected_at = L5_2
  L5_2 = {}
  L5_2.relic_untargetable = true
  L5_2.is_monster = true
  L5_2.estimate_rank = true
  L6_2 = A0_2.config
  L6_2 = L6_2.hp_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.hp_mod = L6_2
  L6_2 = A0_2.config
  L6_2 = L6_2.dps_mod
  if not L6_2 then
    L6_2 = 1
  end
  L5_2.dps_mod = L6_2
  L6_2 = Unit
  L6_2 = L6_2.create
  L7_2 = L4_2
  L8_2 = A0_2.self_camp
  L9_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = {}
  L6_2.passive_skill_list = L7_2
  L7_2 = {}
  L6_2.aura_skill_list = L7_2
  L7_2 = {}
  L6_2.negative_aura_skill_list = L7_2
  L7_2 = A0_2.skills
  L7_2 = L7_2.HeroJackVlad_atk2
  L7_2 = L7_2.def
  L7_2 = L7_2.script_args
  L7_2 = L7_2[1]
  if not L7_2 then
    L7_2 = 5
  end
  L6_2.mDuration = L7_2
  L7_2 = A0_2.skills
  L7_2 = L7_2.HeroJackVlad_atk2
  L7_2 = L7_2.level
  L6_2.skill_level = L7_2
  L7_2 = 165
  L8_2 = Defs
  L8_2 = L8_2.buffs
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L7_2]
  L10_2 = L6_2
  L9_2 = L6_2.add_buff
  L11_2 = L8_2
  L12_2 = A0_2
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = A0_2.direction
  L6_2.direction = L9_2
  L9_2 = {}
  L10_2 = A1_2[1]
  L11_2 = L6_2.direction
  L11_2 = 50 * L11_2
  L10_2 = L10_2 - L11_2
  L11_2 = A1_2[2]
  L11_2 = L11_2 + 1
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = L9_2[1]
  if not (799 < L10_2) then
    L10_2 = L9_2[1]
    if not (L10_2 < 1) then
      goto lbl_88
    end
  end
  L10_2 = A1_2[1]
  L11_2 = L6_2.direction
  L11_2 = 50 * L11_2
  L10_2 = L10_2 + L11_2
  L9_2[1] = L10_2
  ::lbl_88::
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = L6_2.def
  L12_2 = {}
  L12_2.skelet = A2_2
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.def = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.change_unit_skeleton
  L12_2 = 1
  L13_2 = A2_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = A0_2.battle
  L11_2 = L10_2
  L10_2 = L10_2.summon_unit
  L12_2 = L6_2
  L13_2 = L9_2
  L14_2 = A0_2
  L15_2 = "Birth"
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  L11_2 = L6_2
  L10_2 = L6_2.hide_hp_at_start
  L10_2(L11_2)
  L10_2 = override_method
  L11_2 = L6_2.get_hp_bar_visible
  L12_2 = L10_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.get_hp_bar_visible = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.add_hide_hp
  L10_2(L11_2)
  L10_2 = override_method
  L11_2 = L6_2.process_ai
  L12_2 = L9_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.process_ai = L10_2
  L10_2 = override_method
  L11_2 = L6_2.update
  L12_2 = L12_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.update = L10_2
  L10_2 = override_method
  L11_2 = L6_2.on_end_battle
  L12_2 = L8_1
  L10_2 = L10_2(L11_2, L12_2)
  L6_2.on_end_battle = L10_2
  return L6_2
end

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A1_2.target_list
  if L3_2 then
    L4_2 = #L3_2
    if 0 < L4_2 then
      L4_2 = #L3_2
      L5_2 = A1_2.unit
      L5_2 = L5_2.battle
      L5_2 = L5_2.rand
      if 1 < L4_2 then
        L7_2 = L5_2
        L6_2 = L5_2.random
        L8_2 = 1
        L9_2 = L4_2
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L7_2 = L3_2[L6_2]
        L8_2 = A1_2.unit
        L9_2 = L13_1
        L10_2 = A1_2.unit
        L11_2 = L7_2.position
        L12_2 = A1_2.unit
        L12_2 = L12_2.def
        L12_2 = L12_2.skelet
        L12_2 = L1_1[L12_2]
        L12_2 = L12_2.atk2_pumpkin
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2.pumpkin_1 = L9_2
        L8_2 = table
        L8_2 = L8_2.remove
        L9_2 = A1_2.target_list
        L10_2 = L6_2
        L8_2(L9_2, L10_2)
        L9_2 = L5_2
        L8_2 = L5_2.random
        L10_2 = 1
        L11_2 = L4_2 - 1
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L9_2 = L3_2[L8_2]
        L10_2 = A1_2.unit
        L11_2 = L13_1
        L12_2 = A1_2.unit
        L13_2 = L9_2.position
        L14_2 = A1_2.unit
        L14_2 = L14_2.def
        L14_2 = L14_2.skelet
        L14_2 = L1_1[L14_2]
        L14_2 = L14_2.atk2_pumpkin
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L10_2.pumpkin_2 = L11_2
      else
        L6_2 = L3_2[1]
        L6_2 = L6_2.position
        L7_2 = A1_2.unit
        L8_2 = L13_1
        L9_2 = A1_2.unit
        L10_2 = L6_2
        L11_2 = A1_2.unit
        L11_2 = L11_2.def
        L11_2 = L11_2.skelet
        L11_2 = L1_1[L11_2]
        L11_2 = L11_2.atk2_pumpkin
        L8_2 = L8_2(L9_2, L10_2, L11_2)
        L7_2.pumpkin_1 = L8_2
        L7_2 = {}
        L8_2 = L6_2[1]
        L9_2 = L6_2[2]
        L9_2 = L9_2 - 30
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L8_2 = L7_2[2]
        if L8_2 < 0 then
          L8_2 = L6_2[2]
          L8_2 = L8_2 + 30
          L7_2[2] = L8_2
        end
        L8_2 = A1_2.unit
        L9_2 = L13_1
        L10_2 = A1_2.unit
        L11_2 = L7_2
        L12_2 = A1_2.unit
        L12_2 = L12_2.def
        L12_2 = L12_2.skelet
        L12_2 = L1_1[L12_2]
        L12_2 = L12_2.atk2_pumpkin
        L9_2 = L9_2(L10_2, L11_2, L12_2)
        L8_2.pumpkin_2 = L9_2
      end
    end
  end
end

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = A1_2
  L2_2 = A1_2.target_selector
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.select_force_target
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = L3_2
    L4_2[1] = L5_2
    A1_2.target_list = L4_2
    return L3_2
  end
  if L2_2 then
    L4_2 = nil
    L5_2 = A1_2.unit
    L6_2 = L5_2.position
    L7_2 = L5_2.buff_effects
    L7_2 = L7_2.enchanted
    L8_2 = L5_2.battle
    L9_2 = L8_2
    L8_2 = L8_2.foreach_alive_unit
    L11_2 = A1_2
    L10_2 = A1_2.target_camp
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L10_2(L11_2)
    L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    for L11_2 in L8_2, L9_2, L10_2 do
      L12_2 = L11_2.buff_effects
      L12_2 = L12_2.untargetable
      if L12_2 then
      elseif L7_2 and L11_2 == L5_2 then
      else
        L12_2 = Engine
        L12_2 = L12_2.calc_distance_linear
        L13_2 = L11_2.position
        L14_2 = L6_2
        L12_2 = L12_2(L13_2, L14_2)
        L13_2 = false
        L14_2 = A1_2.min_range
        if L12_2 >= L14_2 then
          L14_2 = A1_2.max_range
          if L12_2 <= L14_2 then
            L4_2 = L11_2
            L14_2 = ipairs
            L15_2 = A1_2.target_list
            L14_2, L15_2, L16_2 = L14_2(L15_2)
            for L17_2, L18_2 in L14_2, L15_2, L16_2 do
              if L18_2 == L11_2 then
                L13_2 = true
              end
            end
            if not L13_2 then
              L14_2 = table
              L14_2 = L14_2.insert
              L15_2 = A1_2.target_list
              L16_2 = L11_2
              L14_2(L15_2, L16_2)
            end
          end
        end
      end
    end
    A1_2.target = L4_2
  end
  L4_2 = A1_2.target
  return L4_2
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = {}
  A1_2.target_list = L2_2
end

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = 0.4
  L3_2 = A1_2.unit
  L3_2 = L3_2.level
  if not L3_2 then
    L3_2 = 1
  end
  L4_2 = A1_2.unit
  L4_2 = L4_2.attribs
  L4_2 = L4_2.PHYSICAL_DAMAGE
  L5_2 = A0_2
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2 * L2_2
  L6_2 = L6_2 * L4_2
  L5_2 = L5_2 + L6_2
  return L5_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L0_1.create
  L4_2 = A1_2.buff_def
  L5_2 = A2_2
  L6_2 = A1_2.unit
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  return L3_2
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2.pumpkin_1
  if L4_2 then
    L4_2 = A1_2.pumpkin_1
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.pumpkin_1
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A1_2.pumpkin_2
  if L4_2 then
    L4_2 = A1_2.pumpkin_2
    L5_2 = L4_2
    L4_2 = L4_2.is_alive
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = A1_2.pumpkin_2
      L5_2 = L4_2
      L4_2 = L4_2.do_die
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L20_1 = hero
L21_1 = override_method
L22_1 = hero
L22_1 = L22_1.reset
L23_1 = L2_1
L21_1 = L21_1(L22_1, L23_1)
L20_1.reset = L21_1
L20_1 = hero
L21_1 = L20_1
L20_1 = L20_1.register_additional_skelet
L22_1 = hero
L22_1 = L22_1.def
L22_1 = L22_1.skelet
L22_1 = L1_1[L22_1]
L22_1 = L22_1.atk2_pumpkin
L23_1 = {}
L24_1 = "Death"
L25_1 = "Damaged"
L26_1 = "Birth"
L27_1 = "atk"
L23_1[1] = L24_1
L23_1[2] = L25_1
L23_1[3] = L26_1
L23_1[4] = L27_1
L20_1(L21_1, L22_1, L23_1)
L20_1 = hero
L20_1 = L20_1.skills
L20_1 = L20_1.HeroJackVlad_ult
if L20_1 then
  L21_1 = override_method
  L22_1 = L20_1.create_projectile
  L23_1 = L5_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.create_projectile = L21_1
  L21_1 = override_method
  L22_1 = L20_1.take_effect_on
  L23_1 = L6_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.take_effect_on = L21_1
  L21_1 = override_method
  L22_1 = L20_1.gs_by_damage_type
  L23_1 = L7_1
  L21_1 = L21_1(L22_1, L23_1)
  L20_1.gs_by_damage_type = L21_1
end
L21_1 = hero
L21_1 = L21_1.skills
L21_1 = L21_1.HeroJackVlad_atk
if L21_1 then
  L22_1 = override_method
  L23_1 = L21_1.start
  L24_1 = L3_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.start = L22_1
  L22_1 = override_method
  L23_1 = L21_1.interrupt
  L24_1 = L4_1
  L22_1 = L22_1(L23_1, L24_1)
  L21_1.interrupt = L22_1
end
L22_1 = hero
L22_1 = L22_1.skills
L22_1 = L22_1.HeroJackVlad_atk2
if L22_1 then
  L23_1 = {}
  L22_1.target_list = L23_1
  L23_1 = hero
  L24_1 = L23_1
  L23_1 = L23_1.register_additional_unit
  L25_1 = 1012
  L26_1 = {}
  L27_1 = "Death"
  L28_1 = "Damaged"
  L29_1 = "Birth"
  L30_1 = "atk"
  L26_1[1] = L27_1
  L26_1[2] = L28_1
  L26_1[3] = L29_1
  L26_1[4] = L30_1
  L23_1(L24_1, L25_1, L26_1)
  L23_1 = hero
  L24_1 = override_method
  L25_1 = hero
  L25_1 = L25_1.do_die
  L26_1 = L19_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.do_die = L24_1
  L23_1 = override_method
  L24_1 = L22_1.select_target
  L25_1 = L15_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.select_target = L23_1
  L23_1 = override_method
  L24_1 = L22_1.take_effect_on
  L25_1 = L14_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.take_effect_on = L23_1
  L23_1 = override_method
  L24_1 = L22_1.finish
  L25_1 = L16_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.finish = L23_1
  L23_1 = override_method
  L24_1 = L22_1.calc_gs
  L25_1 = L17_1
  L23_1 = L23_1(L24_1, L25_1)
  L22_1.calc_gs = L23_1
end
L23_1 = hero
L23_1 = L23_1.skills
L23_1 = L23_1.HeroJackVlad_atk3
if L23_1 then
  L24_1 = override_method
  L25_1 = L23_1.create_buff
  L26_1 = L18_1
  L24_1 = L24_1(L25_1, L26_1)
  L23_1.create_buff = L24_1
  L24_1 = hero
  L25_1 = L24_1
  L24_1 = L24_1.register_additional_effect
  L26_1 = Defs
  L26_1 = L26_1.effects
  L26_1 = L26_1.by_name
  L27_1 = hero
  L27_1 = L27_1.def
  L27_1 = L27_1.skelet
  L27_1 = L1_1[L27_1]
  L27_1 = L27_1.atk3_mark
  L26_1 = L26_1[L27_1]
  L24_1(L25_1, L26_1)
end
