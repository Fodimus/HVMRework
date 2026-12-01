local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1
L0_1 = 1535
L1_1 = 165
L2_1 = 608
L3_1 = {}
L4_1 = {}
L4_1.ult_holo_skelet = "HeroAres_ult_holo"
L3_1.HeroAres = L4_1
L4_1 = {}
L4_1.ult_holo_skelet = "HeroAres_ult_holo_epic_1"
L3_1.HeroAres_epic_1 = L4_1
L4_1 = {}
L4_1.ult_holo_skelet = "HeroAres_ult_holo_epic_2"
L3_1.HeroAres_epic_2 = L4_1
L4_1 = {}
L4_1.ult_holo_skelet = "HeroAres_ult_holo_epic_3"
L3_1.HeroAres_epic_3 = L4_1
L4_1 = {}
L4_1.ult_holo_skelet = "HeroAres_ult_holo_epic_4"
L3_1.HeroAres_epic_4 = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_idle
  L3_2(L4_2)
end

function L6_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.caster
  L3_2 = L2_2.skills
  L3_2 = L3_2.HeroAres_ult
  L4_2 = L3_2.affected_unit
  L5_2 = A1_2.unit
  L4_2[L5_2] = nil
  L4_2 = A0_2
  L5_2 = A1_2
  L4_2(L5_2)
end

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.config
  L4_2 = L4_2.summoner
  L5_2 = L4_2.skills
  L5_2 = L5_2.HeroAres_ult
  L6_2 = L4_2.skills
  L6_2 = L6_2.HeroAres_pasv2
  if A2_2 then
    L7_2 = L4_2.opp_camp
    L8_2 = A2_2.self_camp
    if L7_2 == L8_2 then
      L7_2 = A0_2
      L8_2 = A1_2
      L9_2 = A2_2
      L10_2 = A3_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L6_2 and L7_2 then
        L8_2 = L6_2.def
        L8_2 = L8_2.base_value
        L10_2 = A2_2
        L9_2 = A2_2.take_damage
        L11_2 = {}
        L11_2.amount = L8_2
        L12_2 = Constants
        L12_2 = L12_2.damage_type
        L12_2 = L12_2.holy
        L11_2.damage_type = L12_2
        L11_2.field = "hp"
        L11_2.source = L4_2
        L9_2(L10_2, L11_2)
      end
    elseif L6_2 then
      L8_2 = A2_2
      L7_2 = A2_2.is_invulnerable
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = L5_2.affected_unit
        L7_2 = L7_2[A2_2]
        if L7_2 then
          L8_2 = A2_2
          L7_2 = A2_2.remove_buff
          L9_2 = L5_2.affected_unit
          L9_2 = L9_2[A2_2]
          L7_2(L8_2, L9_2)
        end
        L8_2 = L6_2
        L7_2 = L6_2.create_buff
        L9_2 = A2_2
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = override_method
        L9_2 = L7_2.on_removed
        L10_2 = L7_1
        L8_2 = L8_2(L9_2, L10_2)
        L7_2.on_removed = L8_2
        L8_2 = L5_2.affected_unit
        L8_2[A2_2] = L7_2
        L9_2 = A2_2
        L8_2 = A2_2.add_buff
        L10_2 = L7_2
        L11_2 = L4_2
        L8_2(L9_2, L10_2, L11_2)
      end
    end
  end
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.mDuration
  L3_2 = L3_2 - A2_2
  A1_2.mDuration = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.check_alive_ally
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    A1_2.last_cast = true
    L4_2 = A1_2
    L3_2 = A1_2.do_die
    L3_2(L4_2)
  else
    L3_2 = A1_2.mDuration
    if L3_2 <= 0 then
      L3_2 = A1_2.last_cast
      if not L3_2 then
        L3_2 = A1_2.skills
        L3_2 = L3_2.HeroAres_ult_holo_atk
        L5_2 = L3_2
        L4_2 = L3_2.take_effect_at
        L6_2 = A1_2.target_position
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
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2
  L4_2 = A1_2.unit
  L4_2 = L4_2.power
  return L4_2
end

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = true
  return L2_2
end

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A0_2.skills
  L4_2 = L4_2.HeroAres_ult
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L5_2 = L3_1[L5_2]
  L5_2 = L5_2.ult_holo_skelet
  L6_2 = {}
  L7_2 = L0_1
  L6_2.id = L7_2
  L7_2 = L4_2.level
  if not L7_2 then
    L7_2 = 1
  end
  L6_2.level = L7_2
  L7_2 = A0_2.stars
  L6_2.stars = L7_2
  L7_2 = A0_2.rank
  L6_2.rank = L7_2
  L7_2 = A0_2.proto
  L7_2 = L7_2.selected_at
  L6_2.selected_at = L7_2
  L7_2 = {}
  L7_2.relic_untargetable = true
  L7_2.is_monster = true
  L7_2.estimate_rank = true
  L8_2 = A0_2.config
  L8_2 = L8_2.hp_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.hp_mod = L8_2
  L8_2 = A0_2.config
  L8_2 = L8_2.dps_mod
  if not L8_2 then
    L8_2 = 1
  end
  L7_2.dps_mod = L8_2
  L8_2 = Unit
  L8_2 = L8_2.create
  L9_2 = L6_2
  L10_2 = A0_2.self_camp
  L11_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L9_2 = {}
  L8_2.passive_skill_list = L9_2
  L9_2 = {}
  L8_2.aura_skill_list = L9_2
  L9_2 = {}
  L8_2.negative_aura_skill_list = L9_2
  L9_2 = L4_2.def
  L9_2 = L9_2.script_args
  L9_2 = L9_2[1]
  L8_2.mDuration = L9_2
  L8_2.power = A2_2
  L8_2.target_position = A1_2
  L9_2 = L8_2.skills
  L9_2 = L9_2.HeroAres_ult_holo_atk
  if L9_2 then
    L10_2 = override_method
    L11_2 = L9_2.take_effect_on
    L12_2 = L8_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.take_effect_on = L10_2
    L10_2 = override_method
    L11_2 = L9_2.power
    L12_2 = L10_1
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.power = L10_2
  end
  L10_2 = common
  L10_2 = L10_2.wraptable
  L11_2 = L8_2.def
  L12_2 = {}
  L12_2.skelet = L5_2
  L10_2 = L10_2(L11_2, L12_2)
  L8_2.def = L10_2
  L11_2 = L8_2
  L10_2 = L8_2.change_unit_skeleton
  L12_2 = 1
  L13_2 = L5_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = Defs
  L10_2 = L10_2.buffs
  L10_2 = L10_2.by_id
  L11_2 = L1_1
  L10_2 = L10_2[L11_2]
  L12_2 = L8_2
  L11_2 = L8_2.add_buff
  L13_2 = L10_2
  L14_2 = A0_2
  L11_2(L12_2, L13_2, L14_2)
  L11_2 = A1_2
  L12_2 = A0_2.direction
  L8_2.direction = L12_2
  if A3_2 then
    L12_2 = {}
    L13_2 = A1_2[1]
    L14_2 = L8_2.direction
    L14_2 = 50 * L14_2
    L13_2 = L13_2 - L14_2
    L14_2 = A1_2[2]
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L11_2 = L12_2
    L12_2 = L11_2[1]
    if not (799 < L12_2) then
      L12_2 = L11_2[1]
      if not (L12_2 < 1) then
        goto lbl_117
      end
    end
    L12_2 = A1_2[1]
    L13_2 = L8_2.direction
    L13_2 = 50 * L13_2
    L12_2 = L12_2 + L13_2
    L11_2[1] = L12_2
    L12_2 = L8_2.direction
    L12_2 = L12_2 * -1
    L8_2.direction = L12_2
  end
  ::lbl_117::
  L12_2 = A0_2.battle
  L13_2 = L12_2
  L12_2 = L12_2.summon_unit
  L14_2 = L8_2
  L15_2 = L11_2
  L16_2 = A0_2
  L17_2 = "Birth"
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = L8_2
  L12_2 = L8_2.hide_hp_at_start
  L12_2(L13_2)
  L12_2 = override_method
  L13_2 = L8_2.get_hp_bar_visible
  L14_2 = L6_1
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.get_hp_bar_visible = L12_2
  L13_2 = L8_2
  L12_2 = L8_2.add_hide_hp
  L12_2(L13_2)
  L12_2 = override_method
  L13_2 = L8_2.process_ai
  L14_2 = L5_1
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.process_ai = L12_2
  L12_2 = override_method
  L13_2 = L8_2.update
  L14_2 = L9_1
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.update = L12_2
  L12_2 = override_method
  L13_2 = L8_2.on_end_battle
  L14_2 = L4_1
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.on_end_battle = L12_2
  L12_2 = override_method
  L13_2 = L8_2.is_invulnerable
  L14_2 = L11_1
  L12_2 = L12_2(L13_2, L14_2)
  L8_2.is_invulnerable = L12_2
  return L8_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A1_2.unit
  L4_2 = L2_2
  L3_2 = L2_2.get_affected_camp
  L6_2 = A1_2
  L5_2 = A1_2.affected_camp
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = A1_2
    L9_2 = A1_2.power
    L11_2 = L2_2
    L12_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    L10_2 = L12_1
    L11_2 = L2_2
    L12_2 = L8_2.position
    L13_2 = L9_2
    L14_2 = true
    L10_2(L11_2, L12_2, L13_2, L14_2)
  end
end

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2.unit
  L5_2 = Defs
  L5_2 = L5_2.buffs
  L5_2 = L5_2.by_id
  L6_2 = L2_1
  L5_2 = L5_2[L6_2]
  L6_2 = Buff
  L6_2 = L6_2.create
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

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2.unit
  L3_2 = L2_2
  L2_2 = L2_2.remove_buff_by_id
  L4_2 = L2_1
  L2_2(L3_2, L4_2)
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
end

L16_1 = hero
L16_1 = L16_1.skills
L16_1 = L16_1.HeroAres_ult
if L16_1 then
  L17_1 = hero
  L18_1 = L17_1
  L17_1 = L17_1.register_additional_unit
  L19_1 = L0_1
  L20_1 = {}
  L21_1 = "Death"
  L22_1 = "Damaged"
  L23_1 = "Birth"
  L24_1 = "atk"
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L20_1[3] = L23_1
  L20_1[4] = L24_1
  L17_1(L18_1, L19_1, L20_1)
  L17_1 = hero
  L18_1 = L17_1
  L17_1 = L17_1.register_additional_skelet
  L19_1 = hero
  L19_1 = L19_1.def
  L19_1 = L19_1.skelet
  L19_1 = L3_1[L19_1]
  L19_1 = L19_1.ult_holo_skelet
  L20_1 = {}
  L21_1 = "Appear"
  L22_1 = "End"
  L23_1 = "Idle"
  L20_1[1] = L21_1
  L20_1[2] = L22_1
  L20_1[3] = L23_1
  L17_1(L18_1, L19_1, L20_1)
  L17_1 = override_method
  L18_1 = L16_1.take_effect_at
  L19_1 = L13_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.take_effect_at = L17_1
end
L17_1 = hero
L17_1 = L17_1.skills
L17_1 = L17_1.HeroAres_atk3
if L17_1 then
  L19_1 = L17_1
  L18_1 = L17_1.register_additional_buff
  L20_1 = L2_1
  L18_1(L19_1, L20_1)
  L18_1 = override_method
  L19_1 = L17_1.start
  L20_1 = L14_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.start = L18_1
  L18_1 = override_method
  L19_1 = L17_1.finish
  L20_1 = L15_1
  L18_1 = L18_1(L19_1, L20_1)
  L17_1.finish = L18_1
end
L18_1 = hero
L18_1 = L18_1.skills
L18_1 = L18_1.HeroAres_pasv2
if L18_1 then
  L19_1 = {}
  L16_1.affected_unit = L19_1
end
