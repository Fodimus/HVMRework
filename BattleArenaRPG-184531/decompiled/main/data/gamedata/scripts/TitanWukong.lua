local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "model.battle.titan_unit"
L0_1 = L0_1(L1_1)

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.summon_clones
  L1_2 = #L1_2
  L2_2 = L1_2
  L3_2 = 1
  L4_2 = -1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = A0_2.summon_clones
    L6_2 = L6_2[L5_2]
    if L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.do_die
      L7_2(L8_2)
    end
  end
end

function L2_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L1_1
  L5_2 = A1_2
  L4_2(L5_2)
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L4_2 = A1_2
  L3_2 = A1_2.do_die
  L3_2(L4_2)
end

function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A1_2.config
  L4_2 = L4_2.summoner
  L5_2 = ipairs
  L6_2 = L4_2.summon_clones
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == A1_2 then
      L10_2 = table
      L10_2 = L10_2.remove
      L11_2 = L4_2.summon_clones
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      break
    end
  end
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L5_2(L6_2, L7_2, L8_2)
end

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2.unit
  L3_2 = {}
  L4_2 = L2_2.proto
  L4_2 = L4_2.id
  L3_2.id = L4_2
  L4_2 = L2_2.level
  L3_2.level = L4_2
  L4_2 = L2_2.stars
  L3_2.stars = L4_2
  L4_2 = L2_2.rank
  L3_2.rank = L4_2
  L4_2 = L2_2.proto
  L4_2 = L4_2.equip
  L3_2.equip = L4_2
  L4_2 = L2_2.proto
  L4_2 = L4_2.skills
  if not L4_2 then
    L4_2 = {}
  end
  L3_2.skills = L4_2
  L4_2 = L2_2.proto
  L4_2 = L4_2.selected_at
  L3_2.selected_at = L4_2
  L4_2 = {}
  L4_2.is_monster = true
  L5_2 = L2_2.config
  L5_2 = L5_2.hp_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.hp_mod = L5_2
  L5_2 = L2_2.config
  L5_2 = L5_2.dps_mod
  if not L5_2 then
    L5_2 = 1
  end
  L4_2.dps_mod = L5_2
  L5_2 = L2_2.config
  L5_2 = L5_2.estimate_skill
  if not L5_2 then
    L5_2 = L3_2.skills
    L5_2 = L5_2[1]
    L5_2 = not L5_2
  end
  L4_2.estimate_skill = L5_2
  L5_2 = L0_1
  L6_2 = L3_2
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.set_camp
  L8_2 = L2_2.self_camp
  L6_2(L7_2, L8_2)
  L6_2 = L2_2.self_camp
  L5_2.direction = L6_2
  L6_2 = override_method
  L7_2 = L5_2.do_die
  L8_2 = L4_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.do_die = L6_2
  L6_2 = override_method
  L7_2 = L5_2.on_end_battle
  L8_2 = L3_1
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.on_end_battle = L6_2
  L5_2.manual_skill = nil
  L6_2 = common
  L6_2 = L6_2.wraptable
  L7_2 = L5_2.def
  L8_2 = {}
  L9_2 = L2_2.def
  L9_2 = L9_2.skelet
  L8_2.skelet = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.def = L6_2
  return L5_2
end

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L4_2 = A1_2.unit
  L5_2 = {}
  L6_2 = {}
  L7_2 = L4_2.position
  L7_2 = L7_2[1]
  L8_2 = L4_2.position
  L8_2 = L8_2[2]
  L8_2 = L8_2 + 30
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = L4_2.position
  L8_2 = L8_2[1]
  L9_2 = L4_2.position
  L9_2 = L9_2[2]
  L9_2 = L9_2 - 30
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = L4_2.position
  L9_2 = L9_2[1]
  L9_2 = L9_2 + 80
  L10_2 = L4_2.position
  L10_2 = L10_2[2]
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L6_2 = L1_1
  L7_2 = L4_2
  L6_2(L7_2)
  L6_2 = 1
  L7_2 = A1_2.max_clones
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L5_1
    L11_2 = A1_2
    L10_2 = L10_2(L11_2)
    L11_2 = L5_2[L9_2]
    L12_2 = L4_2.battle
    L13_2 = L12_2
    L12_2 = L12_2.summon_unit
    L14_2 = L10_2
    L15_2 = L11_2
    L16_2 = L4_2
    L17_2 = "Birth"
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
    L13_2 = L10_2
    L12_2 = L10_2.add_buff
    L15_2 = A1_2
    L14_2 = A1_2.create_buff
    L16_2 = L10_2
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L4_2
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L10_2
    L12_2 = L10_2.add_effect
    L14_2 = {}
    L15_2 = Defs
    L15_2 = L15_2.effects
    L15_2 = L15_2.by_name
    L15_2 = L15_2.HeroNightKnight_epic_4_sp3_goal
    L14_2.def = L15_2
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L4_2.summon_clones
    L14_2 = L10_2
    L12_2(L13_2, L14_2)
  end
end

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.unit
  L2_2 = L2_2.delegate
  if L2_2 then
    L2_2 = A1_2.unit
    L2_2 = L2_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.get_slot_pos
    L4_2 = "effects_centre"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A1_2.unit
    L4_2 = L3_2
    L3_2 = L3_2.get_unit_scale
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2 * L3_2
    L3_2 = {}
    L4_2 = A1_2.unit
    L4_2 = L4_2.position
    L4_2 = L4_2[1]
    L5_2 = L2_2.x
    L4_2 = L4_2 + L5_2
    L5_2 = L2_2.y
    L3_2[1] = L4_2
    L3_2[2] = L5_2
    L4_2 = 0
    return L3_2, L4_2
  end
  L2_2 = A0_2
  L3_2 = A1_2
  return L2_2(L3_2)
end

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.ult_buff_applied
  if L3_2 then
    L3_2 = A1_2.summon_clones
    L3_2 = L3_2[1]
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.remove_buff
      L5_2 = A1_2.ult_buff_applied
      L3_2(L4_2, L5_2)
    end
  else
    L3_2 = A1_2.summon_clones
    L3_2 = L3_2[1]
    if L3_2 then
      L3_2 = A1_2.skills
      L3_2 = L3_2.TitanWukong_ult
      L4_2 = Defs
      L4_2 = L4_2.buffs
      L4_2 = L4_2.by_id
      L5_2 = L3_2.def
      L5_2 = L5_2.script_args
      L5_2 = L5_2[2]
      L4_2 = L4_2[L5_2]
      L5_2 = A1_2.skills
      L5_2 = L5_2.TitanWukong_ult_support
      if L5_2 then
        L6_2 = common
        L6_2 = L6_2.wraptable
        L7_2 = L4_2
        L8_2 = {}
        L9_2 = L5_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[2]
        L8_2.HASTEV = L9_2
        L9_2 = L5_2.def
        L9_2 = L9_2.script_args
        L9_2 = L9_2[2]
        L8_2.MAGIC_SPEEDER = L9_2
        L6_2 = L6_2(L7_2, L8_2)
        L4_2 = L6_2
      end
      L6_2 = Buff
      L6_2 = L6_2.create
      L7_2 = L4_2
      L8_2 = A1_2
      L9_2 = A1_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = override_method
      L8_2 = L6_2.is_conflict_invulnerable
      L9_2 = L8_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.is_conflict_invulnerable = L7_2
      L7_2 = override_method
      L8_2 = L6_2.is_conflict_invincible
      L9_2 = L8_1
      L7_2 = L7_2(L8_2, L9_2)
      L6_2.is_conflict_invincible = L7_2
      L8_2 = A1_2
      L7_2 = A1_2.add_buff
      L9_2 = L6_2
      L10_2 = A1_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      if L7_2 then
        A1_2.ult_buff_applied = L6_2
      end
    end
  end
  L3_2 = A1_2.pasv_timer
  if L3_2 then
    L4_2 = A1_2
    L3_2 = A1_2.is_alive
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = A1_2.pasv_timer
      L3_2 = L3_2 - A2_2
      A1_2.pasv_timer = L3_2
      L3_2 = A1_2.pasv_timer
      if L3_2 <= 0 then
        L3_2 = A1_2.battle
        L4_2 = L3_2
        L3_2 = L3_2.is_finished
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = A1_2.skills
          L3_2 = L3_2.TitanWukong_pasv1
          if L3_2 then
            L4_2 = A1_2.pasv_timer
            L5_2 = L3_2.def
            L5_2 = L5_2.script_args
            L5_2 = L5_2[1]
            L4_2 = L4_2 + L5_2
            A1_2.pasv_timer = L4_2
            L5_2 = L3_2
            L4_2 = L3_2.select_target
            L4_2(L5_2)
            L5_2 = L3_2
            L4_2 = L3_2.do_attack
            L4_2(L5_2)
          end
        end
      end
    end
  end
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = A1_2.unit
  L6_2 = L6_2.skills
  L6_2 = L6_2.TitanWukong_atk_support
  L8_2 = L6_2
  L7_2 = L6_2.power
  L9_2 = A2_2
  L10_2 = A3_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L4_2 = L4_2 + L7_2
  L8_2 = L4_2
  L9_2 = L5_2
  return L8_2, L9_2
end

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L3_2 = A1_2
  L2_2(L3_2)
  L2_2 = A1_2.skills
  L2_2 = L2_2.TitanWukong_atk
  L3_2 = A1_2.skills
  L3_2 = L3_2.TitanWukong_atk_support
  if L2_2 and L3_2 then
    L4_2 = common
    L4_2 = L4_2.wraptable
    L5_2 = assert
    L6_2 = L2_2.def
    L5_2 = L5_2(L6_2)
    L6_2 = {}
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_radius
    L6_2.aoe_radius = L7_2
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_form
    L6_2.aoe_form = L7_2
    L7_2 = L3_2.def
    L7_2 = L7_2.aoe_origin
    L6_2.aoe_origin = L7_2
    L4_2 = L4_2(L5_2, L6_2)
    L2_2.def = L4_2
    L5_2 = L2_2
    L4_2 = L2_2.set_aoe_shape_function
    L4_2(L5_2)
  end
end

L12_1 = titan
L13_1 = override_method
L14_1 = titan
L14_1 = L14_1.update
L15_1 = L9_1
L13_1 = L13_1(L14_1, L15_1)
L12_1.update = L13_1
L12_1 = titan
L12_1 = L12_1.skills
L12_1 = L12_1.TitanWukong_ult
if L12_1 then
  L13_1 = titan
  L14_1 = L13_1
  L13_1 = L13_1.register_additional_effect
  L15_1 = Defs
  L15_1 = L15_1.effects
  L15_1 = L15_1.by_name
  L15_1 = L15_1.HeroNightKnight_epic_4_sp3_goal
  L13_1(L14_1, L15_1)
  L13_1 = titan
  L14_1 = {}
  L13_1.summon_clones = L14_1
  L13_1 = titan
  L14_1 = override_method
  L15_1 = titan
  L15_1 = L15_1.do_die
  L16_1 = L2_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.do_die = L14_1
  L13_1 = titan
  L13_1 = L13_1.skills
  L13_1 = L13_1.TitanWukong_ult_support
  L15_1 = L12_1
  L14_1 = L12_1.register_additional_buff
  L16_1 = L12_1.def
  L16_1 = L16_1.script_args
  L16_1 = L16_1[2]
  L14_1(L15_1, L16_1)
  if L13_1 then
    L14_1 = L13_1.def
    L14_1 = L14_1.script_args
    L14_1 = L14_1[1]
    if L14_1 then
      goto lbl_62
    end
  end
  L14_1 = L12_1.def
  L14_1 = L14_1.script_args
  L14_1 = L14_1[1]
  ::lbl_62::
  L12_1.max_clones = L14_1
  L14_1 = override_method
  L15_1 = L12_1.take_effect_at
  L16_1 = L6_1
  L14_1 = L14_1(L15_1, L16_1)
  L12_1.take_effect_at = L14_1
end
L13_1 = titan
L13_1 = L13_1.skills
L13_1 = L13_1.TitanWukong_pasv1
if L13_1 then
  L14_1 = titan
  L15_1 = L13_1.def
  L15_1 = L15_1.script_args
  L15_1 = L15_1[1]
  L14_1.pasv_timer = L15_1
  L14_1 = override_method
  L15_1 = L13_1.get_launch_point
  L16_1 = L7_1
  L14_1 = L14_1(L15_1, L16_1)
  L13_1.get_launch_point = L14_1
end
L14_1 = titan
L14_1 = L14_1.skills
L14_1 = L14_1.TitanWukong_atk
L15_1 = titan
L15_1 = L15_1.skills
L15_1 = L15_1.TitanWukong_atk_support
if L14_1 and L15_1 then
  L16_1 = override_method
  L17_1 = L14_1.power
  L18_1 = L10_1
  L16_1 = L16_1(L17_1, L18_1)
  L14_1.power = L16_1
  L16_1 = titan
  L17_1 = override_method
  L18_1 = titan
  L18_1 = L18_1.reset
  L19_1 = L11_1
  L17_1 = L17_1(L18_1, L19_1)
  L16_1.reset = L17_1
end
