local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pet_skill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.pet_support_skill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.isometric_battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.attribs"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L9_1 = L7_1.attrib_names
L10_1 = L7_1.pet_attrib_names
L11_1 = L7_1.pet_base_attrib_names

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.set_camp
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L8_1.create = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = A1_2.level
  L3_2 = L3_2(L4_2)
  A0_2.level = L3_2
  L3_2 = A1_2.stars
  if not L3_2 then
    L3_2 = 1
  end
  A0_2.stars = L3_2
  A0_2.proto = A1_2
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = {}
    L3_2.estimate_rank = false
    L3_2.estimate_skill = false
  end
  A0_2.config = L3_2
  L3_2 = A0_2.config
  L3_2 = L3_2.estimate_rank
  if L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A0_2.level
    L5_2 = L5_2 + 9
    L5_2 = L5_2 / 10
    L4_2 = L4_2(L5_2)
    L5_2 = L6_1.max_pet_rank
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.rank = L3_2
    L3_2 = A0_2.level
    L3_2 = L3_2 - 1
    L3_2 = L3_2 % 10
    L3_2 = L3_2 / 10
    A0_2.rank_ratio = L3_2
  else
    L3_2 = math
    L3_2 = L3_2.floor
    L4_2 = A1_2.rank
    if not L4_2 then
      L4_2 = 1
    end
    L3_2 = L3_2(L4_2)
    A0_2.rank = L3_2
    A0_2.rank_ratio = 0
  end
  L4_2 = A0_2
  L3_2 = A0_2.init_data
  L5_2 = A1_2
  L6_2 = A0_2.config
  L3_2(L4_2, L5_2, L6_2)
end

L8_1._init = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = assert
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = "unknown pet unit id:"
  L6_2 = A1_2.id
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.def = L3_2
  L4_2 = A0_2.def
  L4_2 = L4_2.skelet
  L5_2 = {}
  L6_2 = L4_2
  L5_2[1] = L6_2
  A0_2.skelet_stack = L5_2
  L5_2 = L2_1
  L6_2 = L5_2
  L5_2 = L5_2.get_animations_info
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L5_2.scale
  A0_2.skelet_scale = L5_2
  if not A2_2 then
    L5_2 = {}
    A2_2 = L5_2
  end
  L5_2 = A2_2.size_mod
  if not L5_2 then
    L5_2 = 1
  end
  A2_2.size_mod = L5_2
  A2_2.hp_mod = 1
  L5_2 = A2_2.pd_mod
  if not L5_2 then
    L5_2 = 1
  end
  A2_2.pd_mod = L5_2
  L5_2 = A2_2.script
  if not L5_2 then
    L5_2 = ""
  end
  A2_2.script = L5_2
  L5_2 = assert
  L6_2 = A0_2.rank
  L5_2(L6_2)
  L5_2 = A0_2.rank
  if L5_2 < 1 then
    A0_2.rank = 1
  end
  L5_2 = L6_1.unit_state
  L5_2 = L5_2.idle
  A0_2.state = L5_2
  L5_2 = {}
  A0_2.buff_effects = L5_2
  L5_2 = {}
  A0_2.buff_list = L5_2
  A0_2.idle_action = "Idle"
  L5_2 = {}
  L6_2 = 0
  L7_2 = 0
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  A0_2.walk_velocity = L5_2
  A0_2.radius = 0
  L5_2 = L6_1.camp
  L5_2 = L5_2.left
  A0_2.self_camp = L5_2
  L5_2 = L6_1.camp
  L5_2 = L5_2.right
  A0_2.opp_camp = L5_2
  L5_2 = {}
  A0_2.skill_list = L5_2
  L5_2 = {}
  A0_2.support_skill_list = L5_2
  L5_2 = {}
  A0_2.passive_skill_list = L5_2
  L5_2 = {}
  A0_2.connection_skill_list = L5_2
  L5_2 = {}
  A0_2.aura_skill_list = L5_2
  L5_2 = {}
  A0_2.negative_aura_skill_list = L5_2
  L5_2 = {}
  A0_2.unremovable_effects = L5_2
  A0_2.attack_range = 0
  A0_2.global_cd = 0
  A0_2.action_name = nil
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
  A0_2.hp = 0
  A0_2.mp = 0
  A0_2.gs = 0
  A0_2.hide_hp_level = 0
  A0_2.max_mp = 0
  L5_2 = {}
  A0_2.orig_attribs = L5_2
  L5_2 = {}
  A0_2.attribs = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.init_skills
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.init_attribs
  L5_2(L6_2)
  L5_2 = A2_2.script
  if L5_2 ~= "" then
    L5_2 = A2_2.script
    if L5_2 then
      goto lbl_110
    end
  end
  L5_2 = A0_2.def
  L5_2 = L5_2.script
  ::lbl_110::
  if L5_2 ~= "" then
    L6_2 = L5_1.load_script
    L7_2 = L5_2
    L8_2 = L8_1
    L9_2 = "pet"
    L10_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
    A0_2.script = L6_2
    L6_2 = A0_2.script
    if L6_2 then
      L6_2 = A0_2.script
      L6_2()
    else
      L6_2 = log
      L6_2 = L6_2.error
      L7_2 = "failed loading unit script "
      L8_2 = L5_2
      L7_2 = L7_2 .. L8_2
      L6_2(L7_2)
    end
  end
  L7_2 = A0_2
  L6_2 = A0_2.calc_gs
  L6_2(L7_2)
end

L8_1.init_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2
  L1_2 = A0_2.is_alive
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2.action_Birth
    if not L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.change_state
      L3_2 = L6_1.unit_state
      L3_2 = L3_2.birth
      L1_2(L2_2, L3_2)
    else
      L2_2 = A0_2
      L1_2 = A0_2.change_state
      L3_2 = L6_1.unit_state
      L3_2 = L3_2.idle
      L1_2(L2_2, L3_2)
    end
  else
    L2_2 = A0_2
    L1_2 = A0_2.change_state
    L3_2 = L6_1.unit_state
    L3_2 = L3_2.dead
    L1_2(L2_2, L3_2)
    A0_2.has_corpse = false
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_init_dir
  L1_2 = L1_2(L2_2)
  A0_2.direction = L1_2
  L1_2 = {}
  A0_2.buff_effects = L1_2
  A0_2.global_cd = 0
  A0_2.current_skill = nil
  A0_2.action_name = nil
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
  L1_2 = {}
  A0_2.buff_list = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.skill_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.reset
    L6_2(L7_2)
  end
  L1_2 = A0_2.battle
  if L1_2 then
  end
  L2_2 = A0_2
  L1_2 = A0_2.rebuild
  L1_2(L2_2)
end

L8_1.reset = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.skill_list = L1_2
  L1_2 = {}
  A0_2.skills = L1_2
  L1_2 = {}
  A0_2.passive_skill_list = L1_2
  L1_2 = {}
  A0_2.aura_skill_list = L1_2
  L1_2 = {}
  A0_2.negative_aura_skill_list = L1_2
  L1_2 = {}
  A0_2.support_skill_list = L1_2
  L1_2 = {}
  A0_2.support_skills = L1_2
  L1_2 = {}
  A0_2.connection_skill_list = L1_2
  L1_2 = {}
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = L2_1.skill_slots
  L4_2 = L4_2.by_id
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L4_2 = L4_2[L5_2]
  L4_2 = L4_2.groups
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = 0
    L9_2 = A0_2.config
    L9_2 = L9_2.estimate_max_rank
    if not L9_2 then
      L9_2 = A0_2.config
      L9_2 = L9_2.estimate_skill
      if not L9_2 then
        goto lbl_39
      end
    end
    L8_2 = A0_2.level
    goto lbl_49
    ::lbl_39::
    L9_2 = A0_2.proto
    L9_2 = L9_2.skills
    if L9_2 then
      L9_2 = A0_2.proto
      L9_2 = L9_2.skills
      L9_2 = L9_2[L6_2]
      L8_2 = L9_2 or L8_2
      if not L9_2 then
        L8_2 = 0
      end
    end
    ::lbl_49::
    L9_2 = A0_2.rank
    L10_2 = L7_2.unlock
    if L9_2 >= L10_2 and 0 < L8_2 then
      L9_2 = L7_2.skill
      L10_2 = L9_2.active_type
      L11_2 = L6_1.skill_active_type
      L11_2 = L11_2.active
      if L10_2 == L11_2 then
        L10_2 = L3_1
        L11_2 = L9_2
        L12_2 = L7_2
        L13_2 = {}
        L13_2.skill_level = L8_2
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L12_2 = A0_2
        L11_2 = A0_2.add_skill
        L13_2 = L10_2
        L11_2(L12_2, L13_2)
        L11_2 = L9_2.id
        L1_2[L11_2] = L10_2
        L11_2 = L9_2.name
        L1_2[L11_2] = L10_2
      else
        L10_2 = L9_2.active_type
        L11_2 = L6_1.skill_active_type
        L11_2 = L11_2.support
        if L10_2 == L11_2 then
          L10_2 = L4_1
          L11_2 = L9_2
          L12_2 = L7_2
          L13_2 = {}
          L13_2.skill_level = L8_2
          L10_2 = L10_2(L11_2, L12_2, L13_2)
          L12_2 = A0_2
          L11_2 = A0_2.add_support_skill
          L13_2 = L10_2
          L11_2(L12_2, L13_2)
          L11_2 = L9_2.id
          L2_2[L11_2] = L10_2
          L11_2 = L9_2.name
          L2_2[L11_2] = L10_2
        else
          L10_2 = L9_2.active_type
          L11_2 = L6_1.skill_active_type
          L11_2 = L11_2.aura
          if L10_2 == L11_2 then
            L10_2 = table
            L10_2 = L10_2.insert
            L11_2 = A0_2.aura_skill_list
            L12_2 = {}
            L12_2.level = L8_2
            L12_2.def = L9_2
            L12_2.group_def = L7_2
            L10_2(L11_2, L12_2)
          else
            L10_2 = L9_2.active_type
            L11_2 = L6_1.skill_active_type
            L11_2 = L11_2.negative_aura
            if L10_2 == L11_2 then
              L10_2 = table
              L10_2 = L10_2.insert
              L11_2 = A0_2.negative_aura_skill_list
              L12_2 = {}
              L12_2.level = L8_2
              L12_2.def = L9_2
              L12_2.group_def = L7_2
              L10_2(L11_2, L12_2)
            else
              L10_2 = L9_2.active_type
              L11_2 = L6_1.skill_active_type
              L11_2 = L11_2.passive
              if L10_2 == L11_2 then
                L10_2 = table
                L10_2 = L10_2.insert
                L11_2 = A0_2.passive_skill_list
                L12_2 = {}
                L12_2.level = L8_2
                L12_2.def = L9_2
                L12_2.group_def = L7_2
                L10_2(L11_2, L12_2)
              else
                L10_2 = L9_2.active_type
                L11_2 = L6_1.skill_active_type
                L11_2 = L11_2.connection
                if L10_2 == L11_2 then
                  L10_2 = table
                  L10_2 = L10_2.insert
                  L11_2 = A0_2.connection_skill_list
                  L12_2 = {}
                  L12_2.level = L8_2
                  L12_2.def = L9_2
                  L12_2.group_def = L7_2
                  L10_2(L11_2, L12_2)
                end
              end
            end
          end
        end
      end
    end
  end
  A0_2.skills = L1_2
  A0_2.support_skills = L2_2
end

L8_1.init_skills = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.add_skill
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = math
  L2_2 = L2_2.max
  L4_2 = A1_2
  L3_2 = A1_2.get_cost_mp
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.max_mp
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.max_mp = L2_2
end

L8_1.add_skill = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.attach
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = table
  L2_2 = L2_2.insert
  L3_2 = A0_2.support_skill_list
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.add_support_skill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = {}
  A0_2.attribs = L1_2
  L1_2 = A0_2.stars
  L2_2 = A0_2.attribs
  L3_2 = A0_2.orig_attribs
  L4_2 = A0_2.def
  L5_2 = ipairs
  L6_2 = L9_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L4_2[L9_2]
    if not L10_2 then
      L10_2 = 0
    end
    L2_2[L9_2] = L10_2
    L10_2 = L2_2[L9_2]
    L3_2[L9_2] = L10_2
  end
  L5_2 = A0_2.config
  L5_2 = L5_2.pd_mod
  L2_2.PHYSICAL_DAMAGE_MODE = L5_2
  L5_2 = ipairs
  L6_2 = L10_1
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = "INC_"
    L11_2 = L9_2
    L12_2 = L1_2
    L10_2 = L10_2 .. L11_2 .. L12_2
    L11_2 = L4_2[L10_2]
    if not L11_2 then
      L11_2 = 0
    end
    L12_2 = L0_1.str_round
    L13_2 = L4_2[L9_2]
    if not L13_2 then
      L13_2 = 0
    end
    L14_2 = A0_2.level
    L14_2 = L14_2 - 1
    L14_2 = L11_2 * L14_2
    L13_2 = L13_2 + L14_2
    L12_2 = L12_2(L13_2)
    L2_2[L9_2] = L12_2
    L12_2 = L2_2[L9_2]
    L3_2[L9_2] = L12_2
  end
  L5_2 = A0_2.proto
  L5_2 = L5_2.equip
  if L5_2 then
    L5_2 = A0_2.rank
    L6_2 = A0_2.def
    L6_2 = L6_2.id
    L7_2 = 1
    L8_2 = L5_2 - 1
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L2_1.pet_equipment_slots
      L11_2 = L11_2.by_id
      L11_2 = L11_2[L6_2]
      L11_2 = L11_2.ranks
      L11_2 = L11_2[L10_2]
      if L11_2 then
        L12_2 = 1
        L13_2 = 6
        L14_2 = 1
        for L15_2 = L12_2, L13_2, L14_2 do
          L16_2 = "equip"
          L17_2 = L15_2
          L16_2 = L16_2 .. L17_2
          L17_2 = L11_2[L16_2]
          L18_2 = ipairs
          L19_2 = L10_1
          L18_2, L19_2, L20_2 = L18_2(L19_2)
          for L21_2, L22_2 in L18_2, L19_2, L20_2 do
            L23_2 = L17_2[L22_2]
            if not L23_2 then
              L23_2 = 0
            end
            L24_2 = L0_1.str_round
            L25_2 = L23_2
            L24_2 = L24_2(L25_2)
            L25_2 = L0_1.str_round
            L26_2 = L2_2[L22_2]
            if not L26_2 then
              L26_2 = 0
            end
            L26_2 = L26_2 + L24_2
            L25_2 = L25_2(L26_2)
            L2_2[L22_2] = L25_2
            L25_2 = L0_1.str_round
            L26_2 = L3_2[L22_2]
            if not L26_2 then
              L26_2 = 0
            end
            L26_2 = L26_2 + L24_2
            L25_2 = L25_2(L26_2)
            L3_2[L22_2] = L25_2
          end
        end
      end
    end
    L7_2 = L2_1.pet_equipment_slots
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L7_2 = L7_2.ranks
    L7_2 = L7_2[L5_2]
    L8_2 = ipairs
    L9_2 = A0_2.proto
    L9_2 = L9_2.equip
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L12_2.level
      if 0 < L13_2 then
        L13_2 = "equip"
        L14_2 = L11_2
        L13_2 = L13_2 .. L14_2
        L14_2 = L7_2[L13_2]
        L15_2 = ipairs
        L16_2 = L10_1
        L15_2, L16_2, L17_2 = L15_2(L16_2)
        for L18_2, L19_2 in L15_2, L16_2, L17_2 do
          L20_2 = L14_2[L19_2]
          if not L20_2 then
            L20_2 = 0
          end
          L21_2 = L0_1.str_round
          L22_2 = L2_2[L19_2]
          if not L22_2 then
            L22_2 = 0
          end
          L23_2 = L0_1.str_round
          L24_2 = L20_2
          L23_2 = L23_2(L24_2)
          L22_2 = L22_2 + L23_2
          L21_2 = L21_2(L22_2)
          L2_2[L19_2] = L21_2
        end
      end
    end
  end
  L5_2 = A0_2.proto
  L5_2 = L5_2.paragon
  if L5_2 then
    L5_2 = A0_2.proto
    L5_2 = L5_2.paragon
    if 0 < L5_2 then
      L5_2 = A0_2.def
      L5_2 = L5_2.paragon_def
      L6_2 = L5_2.levels
      L7_2 = A0_2.proto
      L7_2 = L7_2.paragon
      L6_2 = L6_2[L7_2]
      if L6_2 then
        L7_2 = ipairs
        L8_2 = L11_1
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = L11_2
          L13_2 = "_INC"
          L12_2 = L12_2 .. L13_2
          L12_2 = L6_2[L12_2]
          if L12_2 and 0 < L12_2 then
            L13_2 = L0_1.str_round
            L14_2 = L2_2[L11_2]
            if not L14_2 then
              L14_2 = 0
            end
            L15_2 = L0_1.str_round
            L16_2 = L12_2
            L15_2 = L15_2(L16_2)
            L14_2 = L14_2 + L15_2
            L13_2 = L13_2(L14_2)
            L2_2[L11_2] = L13_2
          end
        end
      end
    end
  end
end

L8_1.init_attribs = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  A0_2.self_camp = A1_2
  L2_2 = A1_2 * -1
  A0_2.opp_camp = L2_2
end

L8_1.set_camp = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.set_hp = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2.mp
  L3_2 = A0_2.max_mp
  if A1_2 > L3_2 then
    A1_2 = A0_2.max_mp
  end
  if A1_2 < 0 then
    A1_2 = 0
  end
  A0_2.mp = A1_2
  L3_2 = A1_2 - L2_2
  return L3_2
end

L8_1.set_mp = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.cd_speedup
  L3_2 = A1_2 * L3_2
  L4_2 = A0_2.global_cd
  L4_2 = L4_2 - L3_2
  A0_2.global_cd = L4_2
  L4_2 = ipairs
  L5_2 = A0_2.skill_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.update
    L11_2 = A2_2
    L12_2 = L3_2
    L9_2(L10_2, L11_2, L12_2)
  end
end

L8_1.update_skills = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.walk_velocity
  L2_2 = A0_2.velocity
  L3_2 = L1_2[1]
  L2_2[1] = L3_2
  L2_2 = A0_2.velocity
  L3_2 = L1_2[2]
  L2_2[2] = L3_2
  return L1_2
end

L8_1.update_velocity = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2
  L3_2 = A0_2.update_velocity
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.position
  L5_2 = A0_2.destination
  L6_2 = L3_2[1]
  if L6_2 < 0 then
    L6_2 = -1
    if L6_2 then
      goto lbl_12
    end
  end
  L6_2 = 1
  ::lbl_12::
  A0_2.direction = L6_2
  L6_2 = L4_2[1]
  L7_2 = A0_2.velocity
  L7_2 = L7_2[1]
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  L4_2[1] = L6_2
  L6_2 = L4_2[2]
  L7_2 = A0_2.velocity
  L7_2 = L7_2[2]
  L7_2 = L7_2 * A2_2
  L6_2 = L6_2 + L7_2
  L4_2[2] = L6_2
  L6_2 = A0_2.prev_position
  L7_2 = L4_2[1]
  L6_2[1] = L7_2
  L6_2 = A0_2.prev_position
  L7_2 = L4_2[2]
  L6_2[2] = L7_2
end

L8_1.process_move = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.battle
  L2_2 = L2_2.main_hero
  L2_2 = L2_2.position
  L3_2 = L2_1.depths_chaos_battle_settings
  L3_2 = L3_2.hero_chase_radius
  L4_2 = L5_1.calc_distance_sq
  L5_2 = A0_2.position
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if L3_2 < L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.walk_to_destination
    L7_2 = L2_2
    L5_2(L6_2, L7_2)
    L5_2 = A0_2.ai_target
    if not L5_2 then
      A0_2.returning = true
    end
  end
  L5_2 = A0_2.returning
  if L5_2 then
    L5_2 = L2_1.depths_chaos_battle_settings
    L5_2 = L5_2.hero_patrol_radius
    L7_2 = A0_2
    L6_2 = A0_2.walk_to_destination
    L8_2 = L2_2
    L6_2(L7_2, L8_2)
    if L4_2 < L5_2 then
      A0_2.returning = false
    end
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.search_target
  L7_2 = A0_2.position
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    A0_2.ai_target = L5_2
    L7_2 = A0_2
    L6_2 = A0_2.ai_find_skill_to_cast
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.cast_skill
      L9_2 = L6_2
      L10_2 = L5_2
      L7_2(L8_2, L9_2, L10_2)
    else
      A0_2.ai_target = nil
      L8_2 = A0_2
      L7_2 = A0_2.do_idle
      L7_2(L8_2)
    end
  else
    A0_2.ai_target = nil
    L7_2 = A0_2
    L6_2 = A0_2.do_idle
    L6_2(L7_2)
  end
end

L8_1.process_ai = L12_1

function L12_1(A0_2, A1_2)
  A0_2.collide = false
end

L8_1.process_collide = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A1_2
  A0_2.speeder = 1
  A0_2.dt_action = L2_2
  L3_2 = false
  L4_2 = A0_2.action_name
  if L4_2 then
    L4_2 = A0_2.action_loop
    if not L4_2 then
      L4_2 = A0_2.action_elapsed
      L4_2 = L4_2 + L2_2
      L5_2 = A0_2.action_duration
      if 0 < L5_2 and L4_2 > L5_2 then
        L3_2 = true
        L4_2 = L4_2 - L5_2
        L7_2 = A0_2
        L6_2 = A0_2.on_action_finished
        L6_2(L7_2)
      end
      A0_2.action_elapsed = L4_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.do_delay_damage
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.is_alive
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L5_2 = A0_2
  L4_2 = A0_2.process_move
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.update_skills
  L6_2 = A1_2
  L7_2 = L2_2
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.set_mp
  L6_2 = A0_2.mp
  L6_2 = L6_2 + A1_2
  L4_2(L5_2, L6_2)
  if L3_2 then
    L4_2 = A0_2.state
    L5_2 = L6_1.unit_state
    L5_2 = L5_2.attack
    if L4_2 == L5_2 then
      L4_2 = A0_2.current_skill
      L5_2 = L4_2
      L4_2 = L4_2.on_phase_finished
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.battle
  L4_2 = L4_2.freeze_level
  if L4_2 == 0 then
    L4_2 = A0_2.state
    L5_2 = L6_1.unit_state
    L5_2 = L5_2.idle
    if L4_2 ~= L5_2 then
      L4_2 = A0_2.state
      L5_2 = L6_1.unit_state
      L5_2 = L5_2.move
      if L4_2 ~= L5_2 then
        goto lbl_70
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.process_ai
    L6_2 = A1_2
    L4_2(L5_2, L6_2)
    goto lbl_82
    ::lbl_70::
    L4_2 = A0_2.state
    L5_2 = L6_1.unit_state
    L5_2 = L5_2.birth
    if L4_2 == L5_2 then
      L4_2 = A0_2.action_Birth
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.set_action
        L6_2 = "Birth"
        L4_2(L5_2, L6_2)
        A0_2.action_Birth = true
      end
    end
  end
  ::lbl_82::
  L5_2 = A0_2
  L4_2 = A0_2.process_collide
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = A0_2.buff_list
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L8_2
    L9_2 = L8_2.update
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
    L10_2 = A0_2
    L9_2 = A0_2.is_alive
    L9_2 = L9_2(L10_2)
    if not L9_2 then
      return
    end
  end
end

L8_1.update = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L2_2 = math
  L2_2 = L2_2.huge
  L3_2 = A0_2.skill_list
  L3_2 = L3_2[1]
  if not L3_2 then
    L4_2 = nil
    L5_2 = L2_2
    return L4_2, L5_2
  end
  L4_2 = nil
  L5_2 = A0_2.battle
  L6_2 = L5_2
  L5_2 = L5_2.foreach_alive_unit
  L8_2 = L3_2
  L7_2 = L3_2.target_camp
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L7_2(L8_2)
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  for L8_2 in L5_2, L6_2, L7_2 do
    if L8_2 ~= A0_2 then
      L9_2 = L8_2.buff_effects
      L9_2 = L9_2.untargetable
      if not L9_2 then
        L9_2 = L8_2.position
        L9_2 = L9_2[1]
        L10_2 = A0_2.position
        L10_2 = L10_2[1]
        L9_2 = L9_2 - L10_2
        L10_2 = L8_2.position
        L10_2 = L10_2[2]
        L11_2 = A0_2.position
        L11_2 = L11_2[2]
        L10_2 = L10_2 - L11_2
        L11_2 = L9_2 * L9_2
        L12_2 = L10_2 * L10_2
        L11_2 = L11_2 + L12_2
        L11_2 = L11_2 ^ 0.5
        L13_2 = L8_2
        L12_2 = L8_2.is_force_target
        L14_2 = A0_2.position
        L12_2 = L12_2(L13_2, L14_2)
        if L12_2 then
          L4_2 = L8_2
          L12_2 = L4_2
          L13_2 = L11_2
          return L12_2, L13_2
        end
        L12_2 = L2_1.depths_chaos_battle_settings
        L12_2 = L12_2.pet_attack_radius
        if L11_2 <= L12_2 and L2_2 > L11_2 then
          L12_2 = L5_1.transform_to_orth
          L13_2 = A0_2.position
          L13_2 = L13_2[1]
          L14_2 = A0_2.position
          L14_2 = L14_2[2]
          L12_2 = L12_2(L13_2, L14_2)
          L13_2 = L5_1.orth_to_grid
          L14_2 = L12_2
          L13_2 = L13_2(L14_2)
          L14_2 = L5_1.transform_to_orth
          L15_2 = L9_2
          L16_2 = L10_2
          L14_2 = L14_2(L15_2, L16_2)
          L15_2 = L5_1.orth_to_grid
          L16_2 = L14_2
          L15_2 = L15_2(L16_2)
          L16_2 = L5_1.calc_distance_sq
          L17_2 = {}
          L18_2 = 0
          L19_2 = 0
          L17_2[1] = L18_2
          L17_2[2] = L19_2
          L18_2 = L15_2
          L16_2 = L16_2(L17_2, L18_2)
          L16_2 = L16_2 ^ 0.5
          L17_2 = L5_1.raycast
          L18_2 = A0_2.battle
          L18_2 = L18_2.map
          L19_2 = L13_2
          L20_2 = {}
          L21_2 = L15_2[1]
          L21_2 = L21_2 / L16_2
          L22_2 = L15_2[2]
          L22_2 = L22_2 / L16_2
          L20_2[1] = L21_2
          L20_2[2] = L22_2
          L21_2 = L16_2 - 0.5
          L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
          if not L17_2 then
            L2_2 = L11_2
            L4_2 = L8_2
          end
        end
      end
    end
  end
  L5_2 = L4_2
  L6_2 = L2_2
  return L5_2, L6_2
end

L8_1.search_target = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.notify_die = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_alive
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.walk_velocity
  L2_2[1] = 0
  L2_2 = A0_2.walk_velocity
  L2_2[2] = 0
  L3_2 = A0_2
  L2_2 = A0_2.update_velocity
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.change_state
  L4_2 = L6_1.unit_state
  L4_2 = L4_2.dying
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L3_2 = L2_2
    L2_2 = L2_2.interrupt
    L2_2(L3_2)
  end
  L2_2 = A0_2.frozen_model
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.unfreeze
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.set_death_action
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.notify_die
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L3_2 = L2_2
    L2_2 = L2_2.on_dead
    L2_2(L3_2)
  end
end

L8_1.do_die = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.position
  if L2_2 then
    A1_2 = A1_2.position
  end
  L2_2 = L5_1.calc_distance_linear
  L3_2 = A1_2
  L4_2 = A0_2.position
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 <= 0 then
    L4_2 = A0_2
    L3_2 = A0_2.is_out_of_view
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.do_idle
      L3_2(L4_2)
      L3_2 = false
      return L3_2
  end
  else
    L4_2 = A0_2
    L3_2 = A0_2.do_walk
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
end

L8_1.walk_to = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
end

L8_1.take_heal = L12_1

function L12_1(A0_2)
  local L1_2
end

L8_1.process_next_wave = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.add_effect = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L8_1.on_hp_damaged = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L8_1.on_hp_heal = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2)
end

L8_1.add_damage_popup = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = 0
  return L2_2
end

L8_1.take_damage = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L8_1.knock_up = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = 0
  return L3_2
end

L8_1.get_lost_hp_after_immunity = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.current_skill
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.interrupt
    L2_2(L3_2)
  end
end

L8_1.rebuild = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L8_1.add_buff = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.remove_buff = L12_1

function L12_1(A0_2)
  local L1_2
end

L8_1.remove_all_buffs = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.remove_buff_by_id = L12_1

function L12_1(A0_2)
  local L1_2
end

L8_1.hurt = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  if A1_2 ~= A0_2 then
    L3_2 = A1_2.config
    L3_2 = L3_2.is_summoned
    if not L3_2 then
      L3_2 = A1_2.self_camp
      L4_2 = A0_2.self_camp
      if L3_2 == L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.check_alive_ally
        L3_2 = L3_2(L4_2)
        if not L3_2 then
          L3_2 = log
          L3_2 = L3_2.info
          L5_2 = A0_2
          L4_2 = A0_2.name
          L4_2 = L4_2(L5_2)
          L5_2 = "need die pet"
          L6_2 = A0_2.unit_id
          L3_2(L4_2, L5_2, L6_2)
          L4_2 = A0_2
          L3_2 = A0_2.do_die
          L3_2(L4_2)
        end
      end
    end
  end
end

L8_1.handle_unit_die_event = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L8_1.change_unit_skeleton = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.current_skill
  if L2_2 then
    L2_2 = A0_2.current_skill
    L2_2.casting = false
    A0_2.current_skill = nil
  end
  L3_2 = A0_2
  L2_2 = A0_2.is_alive
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.do_idle
    L2_2(L3_2)
  end
  L2_2 = {}
  L3_2 = 0
  L4_2 = 0
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  A0_2.velocity = L2_2
end

L8_1.on_end_battle = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.position
  L2_2 = L1_2[1]
  L3_2 = L1_2[2]
  L4_2 = A0_2.stage_rect
  if not L4_2 then
    L4_2 = L5_1.stage_rect
  end
  L5_2 = 30
  L6_2 = false
  return L6_2
end

L8_1.is_out_of_view = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.current_skill
  if L1_2 then
    L1_2 = A0_2.current_skill
    L1_2 = L1_2.def
    L1_2 = L1_2.damage_type
    L2_2 = L6_1.damage_type
    L2_2 = L2_2.heal
    if L1_2 == L2_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = true
  return L1_2
end

L8_1.allow_battle_end = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.load_skelet
  L4_2 = A0_2.def
  L4_2 = L4_2.skelet
  L5_2 = {}
  L6_2 = "Idle"
  L7_2 = "Move"
  L8_2 = "Death"
  L9_2 = "atk"
  L10_2 = "Birth"
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = ipairs
  L3_2 = A0_2.support_skill_list
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = A0_2.additional_effects
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.additional_effects
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L8_2 = A1_2
      L7_2 = A1_2.load_effect
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    end
  end
end

L8_1.preload_resources = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  L2_2 = false
  return L2_2
end

L8_1.have_passive_skill = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.add_must_die = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.delete_must_die = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.must_unit_die = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.is_reborn
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = 0
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_mp_percent
  return L1_2(L2_2)
end

L8_1.get_visible_mp = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = 100
  return L1_2
end

L8_1.get_hp_percent = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_mp_info
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 == 0 then
    L3_2 = log
    L3_2 = L3_2.error
    L5_2 = A0_2
    L4_2 = A0_2.name
    L4_2 = L4_2(L5_2)
    L5_2 = "wrong skill cd for pet "
    L3_2(L4_2, L5_2)
    L3_2 = 100
    return L3_2
  else
    L3_2 = math
    L3_2 = L3_2.max
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = math
    L5_2 = L5_2.ceil
    L6_2 = L2_2 / L1_2
    L6_2 = L6_2 * 100
    L5_2 = L5_2(L6_2)
    L6_2 = 100
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = 0
    return L3_2(L4_2, L5_2)
  end
end

L8_1.get_mp_percent = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 0
  L2_2 = ipairs
  L3_2 = A0_2.skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.get_cost_mp
    L7_2 = L7_2(L8_2)
    L1_2 = L7_2
  end
  L2_2 = L1_2
  L3_2 = A0_2.mp
  return L2_2, L3_2
end

L8_1.get_mp_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = A0_2.stars
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L2_1.pets_evolve_levels
    L6_2 = L6_2.by_id
    L6_2 = L6_2[L5_2]
    L7_2 = L6_2.add_gs
    if not L7_2 then
      L7_2 = 0
    end
    L1_2 = L1_2 + L7_2
  end
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.level
  L3_2 = L3_2 - 1
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.pets_settings
  L3_2 = L3_2.level_add_gs
  L2_2 = L2_2 * L3_2
  L1_2 = L1_2 + L2_2
  L3_2 = 1
  L4_2 = A0_2.rank
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_1.pets_ranks
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L8_2 = L7_2.add_gs
    if not L8_2 then
      L8_2 = 0
    end
    L1_2 = L1_2 + L8_2
  end
  L3_2 = 0
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L5_2 = 1
  L6_2 = A0_2.rank
  L6_2 = L6_2 - 1
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_1.pet_equipment_slots
    L9_2 = L9_2.by_id
    L9_2 = L9_2[L4_2]
    L9_2 = L9_2.ranks
    L9_2 = L9_2[L8_2]
    if L9_2 then
      L10_2 = 1
      L11_2 = 6
      L12_2 = 1
      for L13_2 = L10_2, L11_2, L12_2 do
        L14_2 = "equip"
        L15_2 = L13_2
        L14_2 = L14_2 .. L15_2
        L15_2 = L9_2[L14_2]
        L16_2 = L15_2.add_gs
        if not L16_2 then
          L16_2 = 0
        end
        L3_2 = L3_2 + L16_2
      end
    end
  end
  L1_2 = L1_2 + L3_2
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = A0_2.proto
  L7_2 = L7_2.equip
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.level
    if 0 < L11_2 then
      L11_2 = L2_1.pets_slots
      L11_2 = L11_2.by_id
      L12_2 = L10_2.id
      L11_2 = L11_2[L12_2]
      L12_2 = L11_2.add_gs
      if not L12_2 then
        L12_2 = 0
      end
      L5_2 = L5_2 + L12_2
    end
  end
  L1_2 = L1_2 + L5_2
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A0_2.skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L11_2
    L12_2 = L11_2.calc_gs
    L12_2 = L12_2(L13_2)
    L6_2 = L6_2 + L12_2
  end
  L7_2 = ipairs
  L8_2 = A0_2.aura_skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.calc_passive_gs
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L6_2 = L6_2 + L12_2
  end
  L7_2 = ipairs
  L8_2 = A0_2.negative_aura_skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.calc_passive_gs
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L6_2 = L6_2 + L12_2
  end
  L7_2 = ipairs
  L8_2 = A0_2.passive_skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.calc_passive_gs
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L6_2 = L6_2 + L12_2
  end
  L7_2 = ipairs
  L8_2 = A0_2.connection_skill_list
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L3_1.calc_passive_gs
    L13_2 = L11_2
    L12_2 = L12_2(L13_2)
    L6_2 = L6_2 + L12_2
  end
  L1_2 = L1_2 + L6_2
  A0_2.gs = L1_2
end

L8_1.calc_gs = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = false
  return L1_2
end

L8_1.disable_any_manual_casting = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = ipairs
  L4_2 = A0_2.aura_skill_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.check_aura_hero_tag
    L9_2 = L7_2
    L10_2 = A1_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 and L9_2 then
      L10_2 = L7_2.def
      L10_2 = L10_2.passive_attr
      L12_2 = A0_2
      L11_2 = A0_2.get_pasv_skill_value
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = A2_2[L10_2]
      if not L12_2 then
        L12_2 = 0
      end
      L13_2 = L0_1.str_round
      L14_2 = L11_2 * L9_2
      L13_2 = L13_2(L14_2)
      L12_2 = L12_2 + L13_2
      A2_2[L10_2] = L12_2
    end
  end
end

L8_1.apply_aura = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = ipairs
  L4_2 = A0_2.negative_aura_skill_list
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.check_aura_hero_tag
    L9_2 = L7_2
    L10_2 = A1_2
    L8_2, L9_2 = L8_2(L9_2, L10_2)
    if L8_2 and L9_2 then
      L10_2 = L7_2.def
      L10_2 = L10_2.passive_attr
      L12_2 = A0_2
      L11_2 = A0_2.get_pasv_skill_value
      L13_2 = L7_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = A2_2[L10_2]
      if not L12_2 then
        L12_2 = 0
      end
      L13_2 = L0_1.str_round
      L14_2 = L11_2 * L9_2
      L13_2 = L13_2(L14_2)
      L12_2 = L12_2 + L13_2
      A2_2[L10_2] = L12_2
    end
  end
end

L8_1.apply_negative_aura = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.get_pasv_skill_value
  L3_2 = A1_2.def
  L4_2 = A1_2.group_def
  L5_2 = A1_2.level
  L6_2 = A0_2
  return L2_2(L3_2, L4_2, L5_2, L6_2)
end

L8_1.get_pasv_skill_value = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.proto = A1_2
  L2_2 = A1_2.level
  A0_2.level = L2_2
  L2_2 = A1_2.rank
  A0_2.rank = L2_2
  L2_2 = assert
  L3_2 = A0_2.rank
  L2_2(L3_2)
  L2_2 = A0_2.rank
  if L2_2 < 1 then
    A0_2.rank = 1
  end
  A0_2.gs = 0
  L2_2 = {}
  A0_2.orig_attribs = L2_2
  L2_2 = {}
  A0_2.attribs = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_skills_level
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.init_attribs
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.calc_gs
  L2_2(L3_2)
  L2_2 = A0_2.delegate
  if L2_2 then
    L2_2 = A0_2.delegate
    L2_2 = L2_2.reinit_bars
    if L2_2 then
      L2_2 = A0_2.delegate
      L3_2 = L2_2
      L2_2 = L2_2.reinit_bars
      L2_2(L3_2)
    end
  end
end

L8_1.update_level = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = ipairs
  L2_2 = L2_1.skill_slots
  L2_2 = L2_2.by_id
  L3_2 = A0_2.def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.groups
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = 0
    L7_2 = L5_2.skill
    L8_2 = A0_2.config
    L8_2 = L8_2.estimate_max_rank
    if not L8_2 then
      L8_2 = A0_2.config
      L8_2 = L8_2.estimate_skill
      if not L8_2 then
        goto lbl_22
      end
    end
    L6_2 = A0_2.level
    goto lbl_32
    ::lbl_22::
    L8_2 = A0_2.proto
    L8_2 = L8_2.skills
    if L8_2 then
      L8_2 = A0_2.proto
      L8_2 = L8_2.skills
      L8_2 = L8_2[L4_2]
      L6_2 = L8_2 or L6_2
      if not L8_2 then
        L6_2 = 0
      end
    end
    ::lbl_32::
    L8_2 = L7_2.active_type
    L9_2 = L6_1.skill_active_type
    L9_2 = L9_2.active
    if L8_2 == L9_2 then
      L8_2 = A0_2.skills
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      if L8_2 then
        L10_2 = A0_2
        L9_2 = A0_2.patch_skill
        L11_2 = L8_2
        L12_2 = L7_2
        L13_2 = L5_2
        L14_2 = L6_2
        L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      end
    else
      L8_2 = L7_2.active_type
      L9_2 = L6_1.skill_active_type
      L9_2 = L9_2.support
      if L8_2 == L9_2 then
        L8_2 = A0_2.support_skills
        L9_2 = L7_2.id
        L8_2 = L8_2[L9_2]
        if L8_2 then
          L10_2 = A0_2
          L9_2 = A0_2.patch_skill
          L11_2 = L8_2
          L12_2 = L7_2
          L13_2 = L5_2
          L14_2 = L6_2
          L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
        end
      else
        L8_2 = L7_2.active_type
        L9_2 = L6_1.skill_active_type
        L9_2 = L9_2.connection
        if L8_2 == L9_2 then
          L8_2 = ipairs
          L9_2 = A0_2.connection_skill_list
          L8_2, L9_2, L10_2 = L8_2(L9_2)
          for L11_2, L12_2 in L8_2, L9_2, L10_2 do
            L13_2 = L12_2.def
            if L13_2 == L7_2 then
              L12_2.level = L6_2
            end
          end
        else
          L9_2 = A0_2
          L8_2 = A0_2.update_aura_skill_levels
          L10_2 = L7_2
          L11_2 = L6_2
          L8_2(L9_2, L10_2, L11_2)
        end
      end
    end
  end
end

L8_1.update_skills_level = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.delegate
  if L1_2 then
    L1_2 = A0_2.delegate
    L1_2 = L1_2.play_portal_anim
    if L1_2 then
      L1_2 = A0_2.delegate
      L2_2 = L1_2
      L1_2 = L1_2.play_portal_anim
      L1_2(L2_2)
    end
  end
end

L8_1.play_portal_anim = L12_1
return L8_1
