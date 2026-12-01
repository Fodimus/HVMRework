local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "id"
L7_1.table = "expedition_levels"
L6_1.level_id = L7_1
L7_1 = {}
L7_1.type = "id"
L7_1.table = "expedition_stage_lines"
L6_1.line_id = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_guild_expedition"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = assert
  L3_2 = A1_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.check_area_unlock
  L5_2 = "guild_expedition"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = "try use locked mechanic"
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.rand32
  L2_2 = L2_2(L3_2)
  A0_2.map_seed = L2_2
end

L5_1.execute_user_world = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = assert
  L4_2 = L2_1.expedition_levels
  L4_2 = L4_2.by_id
  L5_2 = A0_2.args
  L5_2 = L5_2.level_id
  L4_2 = L4_2[L5_2]
  L3_2 = L3_2(L4_2)
  L4_2 = assert
  L5_2 = L2_1.expedition_stage_lines
  L5_2 = L5_2.by_id
  L6_2 = A0_2.args
  L6_2 = L6_2.line_id
  L5_2 = L5_2[L6_2]
  L4_2 = L4_2(L5_2)
  L5_2 = A2_2.model
  L5_2 = L5_2.expedition
  L6_2 = L5_2
  L5_2 = L5_2.stage_start_allowed
  L7_2 = L4_2.id
  L8_2 = L3_2.id
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "stage start disallowed"
    L5_2(L6_2)
  end
  L5_2 = A2_2.model
  L5_2 = L5_2.expedition
  L6_2 = L5_2
  L5_2 = L5_2.is_active
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = A0_2.throw
    L6_2 = "expedition is active now"
    L5_2(L6_2)
  end
  L5_2 = A2_2.model
  L5_2 = L5_2.main
  L6_2 = L5_2
  L5_2 = L5_2.get_resource_value
  L7_2 = "activity_points"
  L8_2 = A1_2.exec_time
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L6_2 = A2_2.model
  L6_2 = L6_2.expedition
  L7_2 = L6_2
  L6_2 = L6_2.get_start_cost
  L8_2 = A0_2.args
  L8_2 = L8_2.level_id
  L9_2 = A1_2.exec_time
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L5_2 < L6_2 then
    L7_2 = A0_2.throw
    L8_2 = "not enough activity_points"
    L9_2 = {}
    L9_2.has = L5_2
    L9_2.need = L6_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A1_2.guild
  L7_2 = L7_2.data_storage
  L8_2 = L7_2
  L7_2 = L7_2.get_key
  L9_2 = "expedition"
  L10_2 = "bonus_chest_members"
  L11_2 = -1
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  if L7_2 then
    L8_2 = #L7_2
    if 0 < L8_2 then
      L8_2 = {}
      L8_2.title = "guild_expedition.bonus_mail.title"
      L9_2 = L3_1.mail_type
      L9_2 = L9_2.guild
      L8_2.type = L9_2
      L8_2.text = "guild_expedition.bonus_mail.text"
      L9_2 = A1_2.exec_time
      L8_2.created_at = L9_2
      L9_2 = A1_2.exec_time
      L10_2 = L2_1.expedition_settings
      L10_2 = L10_2.bonus_chest_letter_time
      L9_2 = L9_2 + L10_2
      L8_2.remove_at = L9_2
      L8_2.accept_action = "open_guild_expedition_bonus_chest"
      L9_2 = {}
      L10_2 = A2_2.model
      L10_2 = L10_2.expedition
      L10_2 = L10_2.info
      L10_2 = L10_2.last_level
      L9_2.expedition_level = L10_2
      L10_2 = A2_2.model
      L10_2 = L10_2.expedition
      L10_2 = L10_2.info
      L10_2 = L10_2.last_id
      L9_2.action_param_expedition_id = L10_2
      L10_2 = A2_2.model
      L10_2 = L10_2.expedition
      L10_2 = L10_2.info
      L10_2 = L10_2.last_level
      L9_2.action_param_level_id = L10_2
      L10_2 = A2_2.model
      L10_2 = L10_2.expedition
      L10_2 = L10_2.info
      L10_2 = L10_2.last_line
      L9_2.action_param_line_id = L10_2
      L9_2.chest_icon = "pairs"
      L9_2.button = "take"
      L8_2.text_params = L9_2
      L9_2 = ipairs
      L10_2 = L7_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = A1_2.guild
        L14_2 = L14_2.ds
        L14_2 = L14_2.expedition
        L15_2 = L14_2
        L14_2 = L14_2.chest_available_for_user
        L16_2 = A1_2.exec_time
        L17_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2, L17_2)
        if L14_2 then
          L15_2 = A0_2
          L14_2 = A0_2.add_delayed_action
          L16_2 = "create_message"
          L17_2 = L13_2
          L18_2 = L8_2
          L14_2(L15_2, L16_2, L17_2, L18_2)
        end
      end
    end
  end
  L8_2 = A1_2.guild
  L8_2 = L8_2.ds
  L8_2 = L8_2.expedition
  L9_2 = L8_2
  L8_2 = L8_2.clean_members
  L8_2(L9_2)
  L5_2 = L5_2 - L6_2
  L8_2 = A2_2.ds
  L8_2 = L8_2.main
  L8_2 = L8_2.resources
  L8_2.activity_points = L5_2
  L8_2 = A2_2.ds
  L8_2 = L8_2.expedition
  L9_2 = L8_2
  L8_2 = L8_2.clear
  L8_2(L9_2)
  L8_2 = A2_2.ds
  L8_2 = L8_2.expedition
  L9_2 = L8_2
  L8_2 = L8_2.start
  L10_2 = L4_2.id
  L11_2 = L3_2.id
  L12_2 = A1_2.exec_time
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L4_1
  L9_2 = A0_2.map_seed
  L8_2 = L8_2(L9_2)
  L9_2 = A2_2.ds
  L9_2 = L9_2.expedition_map
  L10_2 = L9_2
  L9_2 = L9_2.create_map
  L11_2 = L8_2
  L12_2 = L3_2
  L13_2 = L4_2
  L9_2(L10_2, L11_2, L12_2, L13_2)
  L9_2 = {}
  A0_2.generate_expedition_opponents = L9_2
  L9_2 = L0_1.copy_list
  L10_2 = L4_2.guardians_list
  L9_2 = L9_2(L10_2)
  L10_2 = L0_1.copy_list
  L11_2 = L4_2.bosses_list
  L10_2 = L10_2(L11_2)
  L11_2 = ipairs
  L12_2 = L3_2.opponents
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = A2_2.ds
    L16_2 = L16_2.expedition_opponent
    L16_2 = L16_2[L14_2]
    L17_2 = {}
    L17_2.id = L14_2
    L18_2 = L15_2.level_min
    L17_2.level_min = L18_2
    L18_2 = L15_2.level_max
    L17_2.level_max = L18_2
    L18_2 = L15_2.hp_mod
    if not L18_2 then
      L18_2 = 100
    end
    L17_2.hp_mod = L18_2
    L18_2 = L15_2.pd_mod
    if not L18_2 then
      L18_2 = 100
    end
    L17_2.pd_mod = L18_2
    L18_2 = L15_2.type
    L19_2 = L3_1.expedition_opponent_type
    L19_2 = L19_2.squad
    if L18_2 == L19_2 then
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = A0_2.generate_expedition_opponents
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    else
      L18_2 = L15_2.type
      L19_2 = L3_1.expedition_opponent_type
      L19_2 = L19_2.island_guardian
      if L18_2 == L19_2 then
        L18_2 = nil
        L19_2 = next
        L20_2 = L9_2
        L19_2 = L19_2(L20_2)
        if L19_2 then
          L19_2 = table
          L19_2 = L19_2.remove
          L20_2 = L9_2
          L21_2 = 1
          L19_2 = L19_2(L20_2, L21_2)
          L18_2 = L19_2
        else
          L20_2 = L8_2
          L19_2 = L8_2.random_element
          L21_2 = L4_2.guardians_list
          L19_2 = L19_2(L20_2, L21_2)
          L18_2 = L19_2
        end
        L20_2 = L16_2
        L19_2 = L16_2.create_island_guardian
        L21_2 = L18_2
        L22_2 = L17_2
        L23_2 = L8_2
        L19_2(L20_2, L21_2, L22_2, L23_2)
      else
        L18_2 = L15_2.type
        L19_2 = L3_1.expedition_opponent_type
        L19_2 = L19_2.pve_boss
        if L18_2 == L19_2 then
          L18_2 = nil
          L19_2 = next
          L20_2 = L10_2
          L19_2 = L19_2(L20_2)
          if L19_2 then
            L19_2 = table
            L19_2 = L19_2.remove
            L20_2 = L10_2
            L21_2 = 1
            L19_2 = L19_2(L20_2, L21_2)
            L18_2 = L19_2
          else
            L20_2 = L8_2
            L19_2 = L8_2.random_element
            L21_2 = L4_2.bosses_list
            L19_2 = L19_2(L20_2, L21_2)
            L18_2 = L19_2
          end
          L20_2 = L16_2
          L19_2 = L16_2.create_pve_boss
          L21_2 = L18_2
          L22_2 = L17_2
          L23_2 = L8_2
          L19_2(L20_2, L21_2, L22_2, L23_2)
        else
          L18_2 = A0_2.throw
          L19_2 = "undefined opponet type"
          L20_2 = {}
          L20_2.opp_id = L14_2
          L21_2 = L3_2.id
          L20_2.level = L21_2
          L21_2 = L15_2.type
          L20_2.type = L21_2
          L18_2(L19_2, L20_2)
        end
      end
    end
  end
end

L5_1.execute_guild_world = L6_1
return L5_1
