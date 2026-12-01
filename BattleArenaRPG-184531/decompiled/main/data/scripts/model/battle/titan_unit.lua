local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.titan_skill"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.battle.titan_support_skill"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.battle.engine"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.constants"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.attribs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.battle.relic"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L10_1 = L7_1.attrib_names
L11_1 = {}
L12_1 = {}
L12_1.HP = 18
L12_1.PHYSICAL_ARMOR = 0.15
L11_1.STRENGTH = L12_1
L12_1 = {}
L12_1.MAGIC_STRENGTH = 2.4
L12_1.MAGIC_RESISTANCE = 0.1
L11_1.INTELLIGENCE = L12_1
L12_1 = {}
L12_1.PHYSICAL_DAMAGE = 0.4
L12_1.PHYSICAL_CRIT = 0.4
L12_1.PHYSICAL_ARMOR = 0.08
L11_1.AGILITY = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1
  L4_2 = A0_2
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.set_camp
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  return L3_2
end

L9_1.create = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L9_1._init = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = assert
  L4_2 = L2_1.units
  L4_2 = L4_2.by_id
  L5_2 = A1_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = "unknown unit id:"
  L6_2 = A1_2.id
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A1_2.active_skin
  if L4_2 then
    L4_2 = A1_2.active_skin
    if 0 < L4_2 then
      L4_2 = A1_2.active_skin
      A0_2.active_skin = L4_2
      L4_2 = L2_1.titans_skins
      L4_2 = L4_2.by_id
      L5_2 = A1_2.active_skin
      L4_2 = L4_2[L5_2]
      if L4_2 then
        L5_2 = L4_2.skelet
        L6_2 = L3_2.skelet
        if L5_2 ~= L6_2 then
          L5_2 = L0_1.wraptable
          L6_2 = L3_2
          L7_2 = {}
          L8_2 = L4_2.skelet
          L7_2.skelet = L8_2
          L5_2 = L5_2(L6_2, L7_2)
          L3_2 = L5_2
        end
      end
    end
  end
  A0_2.def = L3_2
  L4_2 = {}
  L5_2 = A0_2.def
  L5_2 = L5_2.skelet
  L4_2[1] = L5_2
  A0_2.skelet_stack = L4_2
  L4_2 = L2_1
  L5_2 = L4_2
  L4_2 = L4_2.get_animations_info
  L6_2 = A0_2.def
  L6_2 = L6_2.skelet
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2.scale
  A0_2.skelet_scale = L4_2
  A0_2.will_cast_manual_skill = true
  if not A2_2 then
    L4_2 = {}
    A2_2 = L4_2
  end
  L4_2 = A2_2.hp_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.hp_mod = L4_2
  L4_2 = A2_2.pd_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.pd_mod = L4_2
  L4_2 = A2_2.size_mod
  if not L4_2 then
    L4_2 = 1
  end
  A2_2.size_mod = L4_2
  L4_2 = A2_2.money
  if not L4_2 then
    L4_2 = 0
  end
  A2_2.money = L4_2
  L4_2 = A2_2.script
  if not L4_2 then
    L4_2 = ""
  end
  A2_2.script = L4_2
  L4_2 = assert
  L5_2 = A0_2.rank
  L4_2(L5_2)
  L4_2 = A0_2.rank
  if L4_2 < 1 then
    A0_2.rank = 1
  end
  L4_2 = L6_1.unit_state
  L4_2 = L4_2.idle
  A0_2.state = L4_2
  L4_2 = {}
  A0_2.buff_effects = L4_2
  L4_2 = {}
  A0_2.buff_list = L4_2
  A0_2.idle_action = "Idle"
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.walk_velocity = L4_2
  A0_2.knock_up_time = -1
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.knock_up_v = L4_2
  L4_2 = A0_2.def
  L4_2 = L4_2.collide_radius
  if not L4_2 then
    L4_2 = 1
  end
  L5_2 = A2_2.size_mod
  L4_2 = L4_2 * L5_2
  A0_2.radius = L4_2
  L4_2 = L6_1.camp
  L4_2 = L4_2.left
  A0_2.self_camp = L4_2
  L4_2 = L6_1.camp
  L4_2 = L4_2.right
  A0_2.opp_camp = L4_2
  L4_2 = {}
  A0_2.skill_list = L4_2
  L4_2 = {}
  A0_2.support_skill_list = L4_2
  L4_2 = {}
  A0_2.passive_skill_list = L4_2
  L4_2 = {}
  A0_2.connection_skill_list = L4_2
  L4_2 = {}
  A0_2.aura_skill_list = L4_2
  L4_2 = {}
  A0_2.negative_aura_skill_list = L4_2
  L4_2 = {}
  A0_2.unremovable_effects = L4_2
  A0_2.attack_range = 0
  L4_2 = A0_2.def
  L4_2 = L4_2.init_global_cd
  if not L4_2 then
    L4_2 = 0
  end
  A0_2.global_cd = L4_2
  L4_2 = A0_2.def
  L4_2 = L4_2.anim_speed
  if not L4_2 then
    L4_2 = 1
  end
  A0_2.animation_speed = L4_2
  A0_2.action_name = nil
  A0_2.action_duration = 0
  A0_2.action_elapsed = 0
  A0_2.hp = 0
  A0_2.mp = 0
  A0_2.gs = 0
  A0_2.hide_hp_level = 0
  L4_2 = {}
  A0_2.orig_attribs = L4_2
  L4_2 = {}
  A0_2.skin_attribs = L4_2
  L4_2 = {}
  A0_2.runes_attribs = L4_2
  L4_2 = {}
  A0_2.paragon_attribs = L4_2
  L4_2 = {}
  A0_2.attribs = L4_2
  L4_2 = L1_1.calc_potential_proc
  L5_2 = A1_2.owner_potential
  if not L5_2 then
    L5_2 = 0
  end
  L4_2 = L4_2(L5_2)
  A0_2.atk_bonus = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.init_skills
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_attribs
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_relic
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.init_hp_mp_info
  L4_2(L5_2)
  L4_2 = A2_2.script
  if L4_2 ~= "" then
    L4_2 = A2_2.script
    if L4_2 then
      goto lbl_185
    end
  end
  L4_2 = A0_2.def
  L4_2 = L4_2.script
  ::lbl_185::
  if L4_2 ~= "" then
    L5_2 = L5_1.load_script
    L6_2 = L4_2
    L7_2 = L9_1
    L8_2 = "titan"
    L9_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
    A0_2.script = L5_2
    L5_2 = A0_2.script
    if L5_2 then
      L5_2 = A0_2.script
      L5_2()
    else
      L5_2 = log
      L5_2 = L5_2.error
      L6_2 = "failed loading unit script "
      L7_2 = L4_2
      L6_2 = L6_2 .. L7_2
      L5_2(L6_2)
    end
  end
  L6_2 = A0_2
  L5_2 = A0_2.calc_gs
  L5_2(L6_2)
end

L9_1.init_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L2_1.titans_relics
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L3_2 = L8_1.create
    L4_2 = A0_2
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.relics
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
  end
end

L9_1.init_single_relic = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
  A0_2.manual_skill = nil
  L1_2 = {}
  L2_2 = {}
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.level
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.skill_max_lv
  L5_2 = ipairs
  L6_2 = L2_1.skill_slots
  L6_2 = L6_2.by_id
  L7_2 = A0_2.def
  L7_2 = L7_2.id
  L6_2 = L6_2[L7_2]
  L6_2 = L6_2.groups
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = 0
    L11_2 = A0_2.config
    L11_2 = L11_2.estimate_max_rank
    if not L11_2 then
      L11_2 = A0_2.config
      L11_2 = L11_2.estimate_skill
      if not L11_2 then
        goto lbl_49
      end
    end
    L11_2 = L2_1.titans_levels
    L11_2 = L11_2.by_level
    L12_2 = A0_2.level
    L11_2 = L11_2[L12_2]
    L10_2 = L4_2
    goto lbl_59
    ::lbl_49::
    L11_2 = A0_2.proto
    L11_2 = L11_2.skills
    if L11_2 then
      L11_2 = A0_2.proto
      L11_2 = L11_2.skills
      L11_2 = L11_2[L8_2]
      L10_2 = L11_2 or L10_2
      if not L11_2 then
        L10_2 = 0
      end
    end
    ::lbl_59::
    L11_2 = A0_2.def
    L11_2 = L11_2.basic_skill
    L11_2 = L11_2.id
    L12_2 = L9_2.skill_id
    if L11_2 == L12_2 then
      L10_2 = L4_2
    end
    if L4_2 < L10_2 then
      L10_2 = L4_2
    end
    L11_2 = A0_2.rank
    L12_2 = L9_2.unlock
    if L11_2 >= L12_2 and 0 < L10_2 then
      L11_2 = L9_2.skill
      L12_2 = L11_2.active_type
      L13_2 = L6_1.skill_active_type
      L13_2 = L13_2.active
      if L12_2 == L13_2 then
        L12_2 = L3_1
        L13_2 = L11_2
        L14_2 = L9_2
        L15_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2, L15_2)
        L14_2 = A0_2
        L13_2 = A0_2.add_skill
        L15_2 = L12_2
        L13_2(L14_2, L15_2)
        L13_2 = L11_2.id
        L1_2[L13_2] = L12_2
        L13_2 = L11_2.name
        L1_2[L13_2] = L12_2
        L13_2 = L11_2.manual
        if L13_2 then
          A0_2.manual_skill = L12_2
        end
      else
        L12_2 = L11_2.active_type
        L13_2 = L6_1.skill_active_type
        L13_2 = L13_2.support
        if L12_2 == L13_2 then
          L12_2 = L4_1
          L13_2 = L11_2
          L14_2 = L9_2
          L15_2 = L10_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L14_2 = A0_2
          L13_2 = A0_2.add_support_skill
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
          L13_2 = L11_2.id
          L2_2[L13_2] = L12_2
          L13_2 = L11_2.name
          L2_2[L13_2] = L12_2
        else
          L12_2 = L11_2.active_type
          L13_2 = L6_1.skill_active_type
          L13_2 = L13_2.aura
          if L12_2 == L13_2 then
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = A0_2.aura_skill_list
            L14_2 = {}
            L14_2.level = L10_2
            L14_2.def = L11_2
            L14_2.group_def = L9_2
            L12_2(L13_2, L14_2)
          else
            L12_2 = L11_2.active_type
            L13_2 = L6_1.skill_active_type
            L13_2 = L13_2.negative_aura
            if L12_2 == L13_2 then
              L12_2 = table
              L12_2 = L12_2.insert
              L13_2 = A0_2.negative_aura_skill_list
              L14_2 = {}
              L14_2.level = L10_2
              L14_2.def = L11_2
              L14_2.group_def = L9_2
              L12_2(L13_2, L14_2)
            else
              L12_2 = L11_2.active_type
              L13_2 = L6_1.skill_active_type
              L13_2 = L13_2.passive
              if L12_2 == L13_2 then
                L12_2 = table
                L12_2 = L12_2.insert
                L13_2 = A0_2.passive_skill_list
                L14_2 = {}
                L14_2.level = L10_2
                L14_2.def = L11_2
                L14_2.group_def = L9_2
                L12_2(L13_2, L14_2)
              else
                L12_2 = L11_2.active_type
                L13_2 = L6_1.skill_active_type
                L13_2 = L13_2.connection
                if L12_2 == L13_2 then
                  L12_2 = table
                  L12_2 = L12_2.insert
                  L13_2 = A0_2.connection_skill_list
                  L14_2 = {}
                  L14_2.level = L10_2
                  L14_2.def = L11_2
                  L14_2.group_def = L9_2
                  L12_2(L13_2, L14_2)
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
  L5_2 = assert
  L6_2 = A0_2.def
  L6_2 = L6_2.basic_skill_id
  L6_2 = L1_2[L6_2]
  L7_2 = "not found basic_skill_id "
  L8_2 = A0_2.def
  L8_2 = L8_2.basic_skill_id
  L9_2 = " for "
  L10_2 = A0_2.def
  L10_2 = L10_2.id
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L5_2 = L5_2(L6_2, L7_2)
  A0_2.basic_skill = L5_2
  L6_2 = L5_2.def
  L6_2 = L6_2.max_range
  L6_2 = L6_2 - 5
  A0_2.attack_range = L6_2
end

L9_1.init_skills = L12_1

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

L9_1.add_support_skill = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2
  L1_2 = {}
  A0_2.attribs = L1_2
  L1_2 = A0_2.stars
  L2_2 = A0_2.attribs
  L3_2 = A0_2.orig_attribs
  L4_2 = A0_2.def
  L5_2 = A0_2.def
  L5_2 = L5_2.id
  L6_2 = A0_2.level
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = L6_2 - 1
  L8_2 = L2_1.titan_evolution
  L8_2 = L8_2.by_id
  L8_2 = L8_2[L5_2]
  L9_2 = L8_2.rank
  L9_2 = L9_2.ranks
  L9_2 = L9_2.by_num
  L10_2 = A0_2.rank
  L9_2 = L9_2[L10_2]
  L10_2 = L8_2.levelup
  L11_2 = A0_2.skin_attribs
  L12_2 = A0_2.runes_attribs
  L13_2 = ipairs
  L14_2 = L10_1
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L9_2[L17_2]
    if not L18_2 then
      L18_2 = 0
    end
    L19_2 = "INC_"
    L20_2 = L17_2
    L19_2 = L19_2 .. L20_2
    L19_2 = L10_2[L19_2]
    if not L19_2 then
      L19_2 = 0
    end
    L20_2 = L4_2[L17_2]
    if not L20_2 then
      L20_2 = 0
    end
    L20_2 = L20_2 + L18_2
    L21_2 = L7_2 * L19_2
    L20_2 = L20_2 + L21_2
    L21_2 = L0_1.str_round
    L22_2 = L20_2
    L21_2 = L21_2(L22_2)
    L2_2[L17_2] = L21_2
    L3_2[L17_2] = L21_2
  end
  L13_2 = ipairs
  L14_2 = L10_1
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = "INC_"
    L19_2 = L17_2
    L20_2 = L1_2
    L18_2 = L18_2 .. L19_2 .. L20_2
    L19_2 = L4_2[L18_2]
    if not L19_2 then
      L19_2 = 0
    end
    L20_2 = L0_1.str_round
    L21_2 = L2_2[L17_2]
    if not L21_2 then
      L21_2 = 0
    end
    L22_2 = L19_2 * L6_2
    L21_2 = L21_2 + L22_2
    L20_2 = L20_2(L21_2)
    L2_2[L17_2] = L20_2
    L20_2 = L2_2[L17_2]
    L3_2[L17_2] = L20_2
  end
  L2_2.PHYSICAL_DAMAGE_MODE = 1
  L13_2 = A0_2.rank
  if 1 < L13_2 then
    L13_2 = A0_2.rank
    L14_2 = 1
    L15_2 = L13_2 - 1
    L16_2 = 1
    for L17_2 = L14_2, L15_2, L16_2 do
      L18_2 = L8_2.equipment_slots
      L18_2 = L18_2.ranks
      L18_2 = L18_2[L17_2]
      if L18_2 then
        L19_2 = 1
        L20_2 = 3
        L21_2 = 1
        for L22_2 = L19_2, L20_2, L21_2 do
          L23_2 = "equip"
          L24_2 = L22_2
          L23_2 = L23_2 .. L24_2
          L24_2 = L18_2[L23_2]
          L25_2 = L2_1.titans_items_quality
          L25_2 = L25_2.by_id
          L26_2 = L24_2.quality
          L25_2 = L25_2[L26_2]
          L26_2 = L25_2.max_level
          L27_2 = L25_2.max_star
          L28_2 = ipairs
          L29_2 = L10_1
          L28_2, L29_2, L30_2 = L28_2(L29_2)
          for L31_2, L32_2 in L28_2, L29_2, L30_2 do
            L33_2 = L24_2[L32_2]
            if not L33_2 then
              L33_2 = 0
            end
            L34_2 = L0_1.str_round
            L35_2 = L33_2
            L34_2 = L34_2(L35_2)
            L35_2 = 0
            L36_2 = 0
            if 1 < L26_2 then
              L37_2 = L0_1.str_round
              L38_2 = "INC_"
              L39_2 = L32_2
              L38_2 = L38_2 .. L39_2
              L38_2 = L24_2[L38_2]
              if not L38_2 then
                L38_2 = 0
              end
              L37_2 = L37_2(L38_2)
              L35_2 = L37_2
              L37_2 = L26_2 - 1
              L35_2 = L35_2 * L37_2
            end
            if 1 < L27_2 then
              L37_2 = L0_1.str_round
              L38_2 = L32_2
              L39_2 = "_S"
              L38_2 = L38_2 .. L39_2
              L38_2 = L24_2[L38_2]
              if not L38_2 then
                L38_2 = 0
              end
              L37_2 = L37_2(L38_2)
              L36_2 = L37_2
              L37_2 = L27_2 - 1
              L36_2 = L36_2 * L37_2
            end
            L37_2 = L2_2[L32_2]
            if not L37_2 then
              L37_2 = 0
            end
            L37_2 = L37_2 + L34_2
            L37_2 = L37_2 + L35_2
            L37_2 = L37_2 + L36_2
            L2_2[L32_2] = L37_2
            L37_2 = L3_2[L32_2]
            if not L37_2 then
              L37_2 = 0
            end
            L37_2 = L37_2 + L34_2
            L37_2 = L37_2 + L35_2
            L37_2 = L37_2 + L36_2
            L3_2[L32_2] = L37_2
          end
        end
      end
    end
  end
  L13_2 = A0_2.proto
  L13_2 = L13_2.equip
  if L13_2 then
    L13_2 = A0_2.rank
    L14_2 = L8_2.equipment_slots
    L14_2 = L14_2.ranks
    L14_2 = L14_2[L13_2]
    L15_2 = ipairs
    L16_2 = A0_2.proto
    L16_2 = L16_2.equip
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
      L20_2 = L19_2.level
      if L20_2 then
        L20_2 = L19_2.level
        if 0 < L20_2 then
          L20_2 = "equip"
          L21_2 = L18_2
          L20_2 = L20_2 .. L21_2
          L21_2 = L14_2[L20_2]
          L22_2 = ipairs
          L23_2 = L10_1
          L22_2, L23_2, L24_2 = L22_2(L23_2)
          for L25_2, L26_2 in L22_2, L23_2, L24_2 do
            L27_2 = L21_2[L26_2]
            if not L27_2 then
              L27_2 = 0
            end
            L28_2 = 0
            L29_2 = 0
            L30_2 = L19_2.level
            if 1 < L30_2 then
              L30_2 = L0_1.str_round
              L31_2 = "INC_"
              L32_2 = L26_2
              L31_2 = L31_2 .. L32_2
              L31_2 = L21_2[L31_2]
              if not L31_2 then
                L31_2 = 0
              end
              L30_2 = L30_2(L31_2)
              L28_2 = L30_2
              L30_2 = L19_2.level
              L30_2 = L30_2 - 1
              L28_2 = L28_2 * L30_2
            end
            L30_2 = L19_2.star
            if L30_2 then
              L30_2 = L19_2.star
              if 1 < L30_2 then
                L30_2 = L0_1.str_round
                L31_2 = L26_2
                L32_2 = "_S"
                L31_2 = L31_2 .. L32_2
                L31_2 = L21_2[L31_2]
                if not L31_2 then
                  L31_2 = 0
                end
                L30_2 = L30_2(L31_2)
                L29_2 = L30_2
                L30_2 = L19_2.star
                L30_2 = L30_2 - 1
                L29_2 = L29_2 * L30_2
              end
            end
            L30_2 = L2_2[L26_2]
            if not L30_2 then
              L30_2 = 0
            end
            L31_2 = L0_1.str_round
            L32_2 = L27_2
            L31_2 = L31_2(L32_2)
            L30_2 = L30_2 + L31_2
            L30_2 = L30_2 + L29_2
            L30_2 = L30_2 + L28_2
            L2_2[L26_2] = L30_2
          end
        end
      end
    end
  end
  L13_2 = ipairs
  L14_2 = A0_2.passive_skill_list
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = assert
    L19_2 = L17_2.def
    L19_2 = L19_2.passive_attr
    L18_2 = L18_2(L19_2)
    L20_2 = A0_2
    L19_2 = A0_2.get_pasv_skill_value
    L21_2 = L17_2
    L19_2 = L19_2(L20_2, L21_2)
    L20_2 = L0_1.str_round
    L21_2 = L2_2[L18_2]
    if not L21_2 then
      L21_2 = 0
    end
    L22_2 = L0_1.str_round
    L23_2 = L19_2
    L22_2 = L22_2(L23_2)
    L21_2 = L21_2 + L22_2
    L20_2 = L20_2(L21_2)
    L2_2[L18_2] = L20_2
  end
  L13_2 = A0_2.battle
  if L13_2 then
    L13_2 = A0_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.foreach_alive_unit
    L15_2 = A0_2.self_camp
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    for L16_2 in L13_2, L14_2, L15_2 do
      L17_2 = ipairs
      L18_2 = L16_2.aura_skill_list
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L3_1.check_aura_hero_tag
        L23_2 = L21_2
        L24_2 = A0_2
        L22_2, L23_2 = L22_2(L23_2, L24_2)
        if L22_2 and L23_2 then
          L24_2 = L21_2.def
          L24_2 = L24_2.passive_attr
          L26_2 = L16_2
          L25_2 = L16_2.get_pasv_skill_value
          L27_2 = L21_2
          L25_2 = L25_2(L26_2, L27_2)
          L26_2 = L0_1.str_round
          L27_2 = L2_2[L24_2]
          if not L27_2 then
            L27_2 = 0
          end
          L28_2 = L25_2 * L23_2
          L27_2 = L27_2 + L28_2
          L26_2 = L26_2(L27_2)
          L2_2[L24_2] = L26_2
        end
      end
    end
    L13_2 = A0_2.battle
    L14_2 = L13_2
    L13_2 = L13_2.foreach_alive_unit
    L15_2 = A0_2.opp_camp
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    for L16_2 in L13_2, L14_2, L15_2 do
      L17_2 = ipairs
      L18_2 = L16_2.negative_aura_skill_list
      L17_2, L18_2, L19_2 = L17_2(L18_2)
      for L20_2, L21_2 in L17_2, L18_2, L19_2 do
        L22_2 = L3_1.check_aura_hero_tag
        L23_2 = L21_2
        L24_2 = A0_2
        L22_2, L23_2 = L22_2(L23_2, L24_2)
        if L22_2 then
          L24_2 = L21_2.def
          L24_2 = L24_2.passive_attr
          L26_2 = L16_2
          L25_2 = L16_2.get_pasv_skill_value
          L27_2 = L21_2
          L25_2 = L25_2(L26_2, L27_2)
          L26_2 = L0_1.str_round
          L27_2 = L2_2[L24_2]
          if not L27_2 then
            L27_2 = 0
          end
          L28_2 = L25_2 * L23_2
          L27_2 = L27_2 + L28_2
          L26_2 = L26_2(L27_2)
          L2_2[L24_2] = L26_2
        end
      end
    end
  end
  L13_2 = {}
  A0_2.buff_effects = L13_2
  L13_2 = A0_2.buff_effects
  L14_2 = pairs
  L15_2 = A0_2.buff_list
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L20_2 = L18_2
    L19_2 = L18_2.apply
    L19_2(L20_2)
  end
  L14_2 = L4_2.main_attrib
  if L14_2 then
    L14_2 = L4_2.main_attrib
    if L14_2 ~= "" then
      L14_2 = L4_2.main_attrib
      L15_2 = L0_1.str_round
      L16_2 = L2_2.PHYSICAL_DAMAGE
      L17_2 = L2_2[L14_2]
      L16_2 = L16_2 + L17_2
      L15_2 = L15_2(L16_2)
      L2_2.PHYSICAL_DAMAGE = L15_2
      L15_2 = L0_1.str_round
      L16_2 = L3_2.PHYSICAL_DAMAGE
      L17_2 = L3_2[L14_2]
      L16_2 = L16_2 + L17_2
      L15_2 = L15_2(L16_2)
      L3_2.PHYSICAL_DAMAGE = L15_2
    end
  end
  L14_2 = pairs
  L15_2 = L11_1
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    L19_2 = L2_2[L17_2]
    L20_2 = L3_2[L17_2]
    L21_2 = pairs
    L22_2 = L18_2
    L21_2, L22_2, L23_2 = L21_2(L22_2)
    for L24_2, L25_2 in L21_2, L22_2, L23_2 do
      L26_2 = L0_1.str_round
      L27_2 = L2_2[L24_2]
      L28_2 = L0_1.str_round
      L29_2 = L19_2 * L25_2
      L28_2 = L28_2(L29_2)
      L27_2 = L27_2 + L28_2
      L26_2 = L26_2(L27_2)
      L2_2[L24_2] = L26_2
      L26_2 = L0_1.str_round
      L27_2 = L3_2[L24_2]
      L28_2 = L0_1.str_round
      L29_2 = L20_2 * L25_2
      L28_2 = L28_2(L29_2)
      L27_2 = L27_2 + L28_2
      L26_2 = L26_2(L27_2)
      L3_2[L24_2] = L26_2
    end
  end
  L14_2 = L2_2.HP
  L15_2 = A0_2.config
  L15_2 = L15_2.hp_mod
  L14_2 = L14_2 * L15_2
  L2_2.HP = L14_2
  L14_2 = A0_2.config
  L14_2 = L14_2.pd_mod
  L2_2.PHYSICAL_DAMAGE_MODE = L14_2
  L14_2 = A0_2.proto
  L14_2 = L14_2.skins
  if L14_2 then
    L14_2 = ipairs
    L15_2 = A0_2.proto
    L15_2 = L15_2.skins
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.level
      if L19_2 then
        L19_2 = L18_2.level
        if L19_2 ~= 0 then
          L19_2 = L2_1.titans_skins
          L19_2 = L19_2.by_id
          L20_2 = L18_2.id
          L19_2 = L19_2[L20_2]
          if L19_2 then
            L20_2 = L19_2.skin_template_def
            L20_2 = L20_2.levels
            L21_2 = L18_2.level
            L20_2 = L20_2[L21_2]
            if L20_2 then
              L21_2 = ipairs
              L22_2 = L10_1
              L21_2, L22_2, L23_2 = L21_2(L22_2)
              for L24_2, L25_2 in L21_2, L22_2, L23_2 do
                L26_2 = L25_2
                L27_2 = "_INC"
                L26_2 = L26_2 .. L27_2
                L26_2 = L20_2[L26_2]
                if not L26_2 then
                  L26_2 = 0
                end
                L27_2 = L25_2
                L28_2 = "_MIN"
                L27_2 = L27_2 .. L28_2
                L27_2 = L20_2[L27_2]
                if not L27_2 then
                  L27_2 = 0
                end
                if 0 < L26_2 then
                  L28_2 = math
                  L28_2 = L28_2.floor
                  L29_2 = L3_2[L25_2]
                  L29_2 = L29_2 * L26_2
                  L29_2 = L29_2 / 100
                  L29_2 = L29_2 + 0.5
                  L28_2 = L28_2(L29_2)
                  L29_2 = L28_2 or L29_2
                  if not (L27_2 < L28_2) or not L28_2 then
                    L29_2 = L27_2
                  end
                  L30_2 = L0_1.str_round
                  L31_2 = L29_2
                  L30_2 = L30_2(L31_2)
                  L31_2 = L0_1.str_round
                  L32_2 = L2_2[L25_2]
                  L32_2 = L32_2 + L30_2
                  L31_2 = L31_2(L32_2)
                  L2_2[L25_2] = L31_2
                  L31_2 = L11_2[L25_2]
                  if not L31_2 then
                    L31_2 = {}
                  end
                  L11_2[L25_2] = L31_2
                  L31_2 = L11_2[L25_2]
                  L32_2 = L11_2[L25_2]
                  L32_2 = L32_2.value
                  if not L32_2 then
                    L32_2 = 0
                  end
                  L32_2 = L32_2 + L30_2
                  L31_2.value = L32_2
                  L31_2 = L11_2[L25_2]
                  L32_2 = L11_2[L25_2]
                  L32_2 = L32_2.percent
                  if not L32_2 then
                    L32_2 = 0
                  end
                  L32_2 = L32_2 + L26_2
                  L31_2.percent = L32_2
                end
              end
            end
          end
        end
      end
    end
  end
  L14_2 = A0_2.proto
  L14_2 = L14_2.runes
  if L14_2 then
    L14_2 = pairs
    L15_2 = A0_2.proto
    L15_2 = L15_2.runes
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      if 0 < L18_2 then
        L19_2 = string
        L19_2 = L19_2.match
        L20_2 = L17_2
        L21_2 = "^(%d+)_rune_(%d+)"
        L19_2, L20_2 = L19_2(L20_2, L21_2)
        L21_2 = tonumber
        L22_2 = L20_2
        L21_2 = L21_2(L22_2)
        if L21_2 then
          L22_2 = L2_1.titans_runes
          L22_2 = L22_2.by_id
          L22_2 = L22_2[L21_2]
          if L22_2 then
            L23_2 = L22_2.rune_template_def
            L23_2 = L23_2.levels
            L23_2 = L23_2[L18_2]
            if L23_2 then
              L24_2 = ipairs
              L25_2 = L10_1
              L24_2, L25_2, L26_2 = L24_2(L25_2)
              for L27_2, L28_2 in L24_2, L25_2, L26_2 do
                L29_2 = L28_2
                L30_2 = "_INC"
                L29_2 = L29_2 .. L30_2
                L29_2 = L23_2[L29_2]
                if not L29_2 then
                  L29_2 = 0
                end
                L30_2 = L28_2
                L31_2 = "_MIN"
                L30_2 = L30_2 .. L31_2
                L30_2 = L23_2[L30_2]
                if not L30_2 then
                  L30_2 = 0
                end
                if 0 < L29_2 then
                  L31_2 = math
                  L31_2 = L31_2.floor
                  L32_2 = L3_2[L28_2]
                  L32_2 = L32_2 * L29_2
                  L32_2 = L32_2 / 100
                  L32_2 = L32_2 + 0.5
                  L31_2 = L31_2(L32_2)
                  L32_2 = L31_2 or L32_2
                  if not (L30_2 < L31_2) or not L31_2 then
                    L32_2 = L30_2
                  end
                  L33_2 = L0_1.str_round
                  L34_2 = L32_2
                  L33_2 = L33_2(L34_2)
                  L34_2 = L0_1.str_round
                  L35_2 = L2_2[L28_2]
                  L35_2 = L35_2 + L33_2
                  L34_2 = L34_2(L35_2)
                  L2_2[L28_2] = L34_2
                  L34_2 = L12_2[L28_2]
                  if not L34_2 then
                    L34_2 = {}
                  end
                  L12_2[L28_2] = L34_2
                  L34_2 = L12_2[L28_2]
                  L35_2 = L12_2[L28_2]
                  L35_2 = L35_2.value
                  if not L35_2 then
                    L35_2 = 0
                  end
                  L35_2 = L35_2 + L33_2
                  L34_2.value = L35_2
                  L34_2 = L12_2[L28_2]
                  L35_2 = L12_2[L28_2]
                  L35_2 = L35_2.percent
                  if not L35_2 then
                    L35_2 = 0
                  end
                  L35_2 = L35_2 + L29_2
                  L34_2.percent = L35_2
                end
              end
            end
          end
        end
      end
    end
  end
end

L9_1.init_attribs = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = 0
  L2_2 = 1
  L3_2 = A0_2.stars
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = L2_1.titans_evolve_levels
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
  L3_2 = L2_1.titans_settings
  L3_2 = L3_2.level_add_gs
  L2_2 = L2_2 * L3_2
  L1_2 = L1_2 + L2_2
  L3_2 = 1
  L4_2 = A0_2.rank
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L2_1.titan_ranks
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = {}
    end
    L8_2 = L7_2.add_gs
    if not L8_2 then
      L8_2 = 0
    end
    L1_2 = L1_2 + L8_2
  end
  L3_2 = 0
  L4_2 = A0_2.def
  L4_2 = L4_2.id
  L5_2 = L2_1.titan_evolution
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L4_2]
  L6_2 = 1
  L7_2 = A0_2.rank
  L7_2 = L7_2 - 1
  L8_2 = 1
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = L5_2.equipment_slots
    L10_2 = L10_2.ranks
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = 1
      L12_2 = 3
      L13_2 = 1
      for L14_2 = L11_2, L12_2, L13_2 do
        L15_2 = "equip"
        L16_2 = L14_2
        L15_2 = L15_2 .. L16_2
        L16_2 = L10_2[L15_2]
        L17_2 = L2_1.titan_equip_gs
        L17_2 = L17_2.by_quality
        L18_2 = L16_2.quality
        L17_2 = L17_2[L18_2]
        L18_2 = L2_1.titans_items_quality
        L18_2 = L18_2.by_id
        L19_2 = L16_2.quality
        L18_2 = L18_2[L19_2]
        L19_2 = L18_2.max_star
        L20_2 = L18_2.max_level
        L21_2 = L17_2.base
        L22_2 = L17_2.add_level
        L23_2 = L20_2 - 1
        L22_2 = L22_2 * L23_2
        L21_2 = L21_2 + L22_2
        L22_2 = L17_2.add_star
        L23_2 = L19_2 - 1
        L22_2 = L22_2 * L23_2
        L21_2 = L21_2 + L22_2
        L3_2 = L3_2 + L21_2
      end
    end
  end
  L1_2 = L1_2 + L3_2
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A0_2.proto
  L8_2 = L8_2.equip
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.level
    if L12_2 then
      L12_2 = L11_2.level
      if 0 < L12_2 then
        L12_2 = L2_1.titans_items
        L12_2 = L12_2.by_id
        L13_2 = L11_2.id
        L12_2 = L12_2[L13_2]
        if L12_2 then
          L13_2 = L2_1.titan_equip_gs
          L13_2 = L13_2.by_quality
          L14_2 = L12_2.quality
          L13_2 = L13_2[L14_2]
          L14_2 = L2_1.titans_items_quality
          L14_2 = L14_2.by_id
          L15_2 = L12_2.quality
          L14_2 = L14_2[L15_2]
          L15_2 = L11_2.star
          if not L15_2 then
            L15_2 = 1
          end
          L16_2 = L11_2.level
          L17_2 = L13_2.base
          L18_2 = L13_2.add_level
          L19_2 = L16_2 - 1
          L18_2 = L18_2 * L19_2
          L17_2 = L17_2 + L18_2
          L18_2 = L13_2.add_star
          L19_2 = L15_2 - 1
          L18_2 = L18_2 * L19_2
          L17_2 = L17_2 + L18_2
          L6_2 = L6_2 + L17_2
        end
      end
    end
  end
  L1_2 = L1_2 + L6_2
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = A0_2.skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A0_2.basic_skill
    if L12_2 ~= L13_2 then
      L14_2 = L12_2
      L13_2 = L12_2.calc_gs
      L13_2 = L13_2(L14_2)
      L7_2 = L7_2 + L13_2
    end
  end
  L8_2 = ipairs
  L9_2 = A0_2.support_skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L14_2 = L12_2
    L13_2 = L12_2.calc_support_gs
    L13_2 = L13_2(L14_2)
    L7_2 = L7_2 + L13_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.aura_skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L3_1.calc_gs_for_aura
    L14_2 = L12_2
    L15_2 = L11_1
    L13_2 = L13_2(L14_2, L15_2)
    L7_2 = L7_2 + L13_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.negative_aura_skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L3_1.calc_gs_for_aura
    L14_2 = L12_2
    L15_2 = L11_1
    L13_2 = L13_2(L14_2, L15_2)
    L7_2 = L7_2 + L13_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.passive_skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L3_1.calc_passive_gs
    L14_2 = L12_2
    L15_2 = L11_1
    L13_2 = L13_2(L14_2, L15_2)
    L7_2 = L7_2 + L13_2
  end
  L8_2 = ipairs
  L9_2 = A0_2.connection_skill_list
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L3_1.calc_connection_gs
    L14_2 = L12_2
    L15_2 = L11_1
    L13_2 = L13_2(L14_2, L15_2)
    L7_2 = L7_2 + L13_2
  end
  L8_2 = L7_2 * 0.01
  L1_2 = L1_2 + L8_2
  A0_2.gs = L1_2
end

L9_1.calc_gs = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L9_1.baseclass
  L2_2 = L2_2.preload_resources
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = ipairs
  L3_2 = A0_2.support_skill_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.preload_resources
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L9_1.preload_resources = L12_1
return L9_1
