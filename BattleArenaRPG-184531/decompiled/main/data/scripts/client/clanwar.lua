local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.scene_manager"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.units_controller"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.popup"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L8_1 = L8_1()
L9_1 = 1800

function L10_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 == "table"
  return L1_2
end

function L11_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  A0_2._season_id = nil
  L2_2 = {}
  A0_2._users = L2_2
  L2_2 = {}
  A0_2._players_info = L2_2
  L2_2 = {}
  A0_2.wait_players_info = L2_2
  L2_2 = {}
  A0_2._guilds = L2_2
  L2_2 = {}
  A0_2.finished_season_top = L2_2
  L2_2 = {}
  A0_2.opponents_top = L2_2
  L2_2 = {}
  A0_2.wait_delayed_actions = L2_2
end

L8_1._init = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end

L8_1.get_action_info = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._need_info = true
  A0_2._need_season_info = true
end

L8_1.on_ctx_changed = L11_1

function L11_1(A0_2)
  local L1_2
end

L8_1.on_state_loaded = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._need_season_info
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_load_season_info
    L1_2(L2_2)
  end
  L1_2 = A0_2.wait_players_info
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_load_player_info
    L1_2(L2_2)
  end
  L1_2 = A0_2.wait_delayed_actions
  L1_2 = L1_2[1]
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_delayed_actions
    L1_2(L2_2)
  end
  L1_2 = A0_2._check_leave_guild
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.process_leave_guild
    L1_2(L2_2)
  end
end

L8_1.process = L11_1

function L11_1(A0_2)
  local L1_2
  A0_2._need_season_info = true
end

L8_1.update_season_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.get_action_info
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.current_season
  if L3_2 then
    L3_2 = L2_2.current_season
    L3_2 = L3_2.id
    return L3_2
  else
    L3_2 = L2_2.last_finished_season
    if L3_2 then
      L3_2 = L2_2.last_finished_season
      L3_2 = L3_2.id
      return L3_2
    end
  end
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = A1_2
  L6_2 = "clanwar"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    return L3_2
  end
end

L8_1.get_active_season_id = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.can_join
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = false
    L2_2 = "no_join"
    return L1_2, L2_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.clanwar_approved
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
  if L1_2 then
    L3_2 = false
    if not L2_2 then
      L4_2 = "is_approved"
      if L4_2 then
        goto lbl_26
      end
    end
    L4_2 = "wait_approved"
    ::lbl_26::
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.is_defender
  L5_2 = A0_2._ctx
  L5_2 = L5_2.user_id
  L6_2 = nil
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L3_2 = false
    L4_2 = "is_defender"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.empty_units_defenders
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = false
    L4_2 = "empty_units"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.check_units_defenders
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "wrong_commands"
    return L3_2, L4_2
  end
  L3_2 = true
  return L3_2
end

L8_1.can_setup_units = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._season_id
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_16::
  L2_2 = A0_2._ctx
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.stats
  L2_2 = L2_2.guild_join_time
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = A0_2._current_season
  L3_2 = L3_2.join_time_to
  L3_2 = L2_2 < L3_2
  return L3_2
end

L8_1.can_join = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2._season_id
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  if not A1_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = A2_2 or L3_2
  if not A2_2 then
    L3_2 = 0
  end
  L4_2 = A0_2._current_season
  L4_2 = L4_2.join_time_to
  L4_2 = L3_2 < L4_2
  L5_2 = A0_2._current_season
  L5_2 = L5_2.from
  L5_2 = L3_2 >= L5_2
  return L4_2, L5_2
end

L8_1.is_joined_to_guild = L11_1

function L11_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  if A3_2 then
    L4_2 = "titans"
    if L4_2 then
      goto lbl_7
    end
  end
  L4_2 = "heroes"
  ::lbl_7::
  if A3_2 == nil then
    L4_2 = nil
  end
  L5_2 = A2_2 or L5_2
  if not A2_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.guild
    L5_2 = L5_2.model
  end
  if not L5_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L5_2.clanwar_divisions
  L7_2 = L6_2
  L6_2 = L6_2.divisions_is_ready
  L8_2 = A0_2._ctx
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  if not L6_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = L5_2.clanwar_defenders
  L7_2 = L5_2.clanwar_divisions
  L8_2 = L7_2
  L7_2 = L7_2.get_division
  L9_2 = A1_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = nil
    if L4_2 then
      L10_2 = L6_2
      L9_2 = L6_2.get_type_defenders
      L11_2 = L4_2
      L9_2 = L9_2(L10_2, L11_2)
      L8_2 = L9_2
    else
      L10_2 = L6_2
      L9_2 = L6_2.get_all_defenders
      L9_2 = L9_2(L10_2)
      L8_2 = L9_2
    end
    L9_2 = L8_2[A1_2]
    if L9_2 then
      L9_2 = true
      return L9_2
    end
  end
  L8_2 = false
  return L8_2
end

L8_1.is_defender = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  A0_2._need_season_info = nil
  A0_2._season_id = nil
  A0_2._current_season = nil
  L2_2 = A0_2
  L1_2 = A0_2.get_action_info
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_2.current_season
    L2_2 = L2_2.id
    A0_2._season_id = L2_2
    L2_2 = L1_2.current_season
    A0_2._current_season = L2_2
  end
end

L8_1.process_load_season_info = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = table
  L1_2 = L1_2.remove
  L2_2 = A0_2.wait_players_info
  L3_2 = 1
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.get_user_info
    L4_2 = {}
    L4_2.user_id = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L10_1
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = require
      L4_2 = "window.player_info_modal"
      L3_2 = L3_2(L4_2)
      L3_2 = L3_2.parse_user
      L4_2 = L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = A0_2._players_info
      L4_2[L1_2] = L3_2
      L5_2 = A0_2
      L4_2 = A0_2.do_process_events
      L6_2 = {}
      L6_2.clanwar_load_player_info = L1_2
      L4_2(L5_2, L6_2)
    else
      L3_2 = table
      L3_2 = L3_2.insert
      L4_2 = A0_2.wait_players_info
      L5_2 = L1_2
      L3_2(L4_2, L5_2)
    end
  end
end

L8_1.process_load_player_info = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.current_scene
  if L2_2 then
    L2_2 = L4_1.current_scene
    L3_2 = L2_2
    L2_2 = L2_2.process_events
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
end

L8_1.do_process_events = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if A1_2 then
    L2_2 = A1_2.name
    if L2_2 == "red_envelope_accepted" then
      L2_2 = A1_2.drop_clanwar_perk
      if L2_2 then
        L2_2 = A1_2.drop_clanwar_perk
        L2_2 = #L2_2
        if 0 < L2_2 then
          L2_2 = require
          L3_2 = "window.guild.clanwar.random_perk_modal"
          L2_2 = L2_2(L3_2)
          L3_2 = L2_2
          L4_2 = A1_2.drop_clanwar_perk
          L5_2 = {}
          L3_2 = L3_2(L4_2, L5_2)
          L5_2 = L3_2
          L4_2 = L3_2.show
          L4_2(L5_2)
        end
      end
  end
  else
    if A1_2 then
      L2_2 = A1_2.name
      if L2_2 == "do_clanwar_approve" then
        L2_2 = A0_2._ctx
        L2_2 = L2_2.guild
        if L2_2 then
          L2_2 = A0_2._ctx
          L2_2 = L2_2.guild
          L2_2 = L2_2.id
          if L2_2 then
            goto lbl_38
          end
        end
        L2_2 = nil
        ::lbl_38::
        L3_2 = application
        L3_2 = L3_2.stat
        L4_2 = L3_2
        L3_2 = L3_2.send_event
        L5_2 = "alliance_ready"
        L6_2 = {}
        L6_2.mechanics = "clanwar"
        L7_2 = A0_2._season_id
        L6_2.k3 = L7_2
        L6_2.gid = L2_2
        L3_2(L4_2, L5_2, L6_2)
    end
    else
      if A1_2 then
        L2_2 = A1_2.name
        if L2_2 == "do_clanwar_withdraw" then
          L2_2 = A0_2._ctx
          L2_2 = L2_2.guild
          if L2_2 then
            L2_2 = A0_2._ctx
            L2_2 = L2_2.guild
            L2_2 = L2_2.id
            if L2_2 then
              goto lbl_64
            end
          end
          L2_2 = nil
          ::lbl_64::
          L3_2 = application
          L3_2 = L3_2.stat
          L4_2 = L3_2
          L3_2 = L3_2.send_event
          L5_2 = "alliance_ready_cancel"
          L6_2 = {}
          L6_2.mechanics = "clanwar"
          L7_2 = A0_2._season_id
          L6_2.k3 = L7_2
          L6_2.gid = L2_2
          L3_2(L4_2, L5_2, L6_2)
      end
      else
        if A1_2 then
          L2_2 = A1_2.name
          if L2_2 == "do_clanwar_choose_opponent" then
        end
        elseif A1_2 then
          L2_2 = A1_2.name
          if L2_2 == "leave_guild" then
            A0_2._check_leave_guild = true
          end
        end
      end
    end
  end
end

L8_1.process_cmd_result = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.current_scene
  if L1_2 then
    L1_2 = L4_1.current_scene
    L1_2 = L1_2.on_leave_guild
    if L1_2 then
      L1_2 = L4_1.current_scene
      L2_2 = L1_2
      L1_2 = L1_2.on_leave_guild
      L1_2 = L1_2(L2_2)
      if L1_2 then
        A0_2._check_leave_guild = nil
      end
  end
  else
    A0_2._check_leave_guild = nil
  end
end

L8_1.process_leave_guild = L11_1

function L11_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.clanwar
  return L1_2
end

L8_1.get_model = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L4_2 = L2_2
  L3_2 = L2_2.has_enemy_for_phase
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_opponents
    L4_2 = L4_2(L5_2)
    if not L4_2 then
      L4_2 = {}
    end
    L5_2 = #L4_2
    L5_2 = L4_2[L5_2]
    L6_2 = tonumber
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L5_2 = L6_2
    return L5_2
  end
  L4_2 = nil
  return L4_2
end

L8_1.get_enemy = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "clanwar_squads"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L2_2[A1_2]
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2
    L3_2 = L3_2.get_squad
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L4_2 = L4_2.dump_units
  L6_2 = L3_2 or L6_2
  if not L3_2 then
    L6_2 = {}
  end
  return L4_2(L5_2, L6_2)
end

L8_1.get_save_command = L11_1

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.get_user_profile_data
  L5_2 = "clanwar_squads"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = {}
  end
  L3_2[A1_2] = A2_2
  L4_2 = 1
  L5_2 = L2_1.clanwar_squads_count
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    if not L8_2 then
      L9_2 = A0_2
      L8_2 = A0_2.get_model
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L8_2 = L8_2.get_squad
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = {}
      end
      L3_2[L7_2] = L8_2
    end
  end
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.set_user_profile_data
  L6_2 = "clanwar_squads"
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end

L8_1.set_save_command = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L2_1.clanwar_squads_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L1_2[L5_2] = L6_2
    L7_2 = A0_2
    L6_2 = A0_2.get_save_command
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = ipairs
    L8_2 = L6_2
    L7_2, L8_2, L9_2 = L7_2(L8_2)
    for L10_2, L11_2 in L7_2, L8_2, L9_2 do
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L1_2[L5_2]
      L14_2 = {}
      L15_2 = L11_2.id
      L14_2.id = L15_2
      L15_2 = L11_2.type
      L14_2.type = L15_2
      L12_2(L13_2, L14_2)
    end
  end
  return L1_2
end

L8_1.get_used_defenders = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L2_1.clanwar_heroes_squads_count
  L3_2 = L2_1.clanwar_legend_squads_count
  L2_2 = L2_2 - L3_2
  L2_2 = L2_2 + 1
  L3_2 = A1_2 >= L2_2
  return L3_2
end

L8_1.is_legend_command = L11_1

function L11_1(A0_2, A1_2)
  local L2_2
  L2_2 = L2_1.clanwar_heroes_squads_count
  L2_2 = A1_2 > L2_2
  return L2_2
end

L8_1.is_titans_command = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = L2_1.clanwar_heroes_squads_count
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.get_save_command
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2[1]
    if L6_2 then
      L6_2 = false
      return L6_2
    end
  end
  L1_2 = true
  return L1_2
end

L8_1.empty_units_defenders = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_used_defenders
  L1_2 = L1_2(L2_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.check_clanwar_squads
  L4_2 = L1_2
  return L2_2(L3_2, L4_2)
end

L8_1.check_units_defenders = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._action
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_action_info
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._action = L2_2
  end
  L2_2 = A0_2._action
  L2_2 = L2_2.state
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_action_info
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2._action = L2_2
  else
    L2_2 = A0_2._action
    L2_2 = L2_2.next_state
    if L2_2 then
      L2_2 = A0_2._action
      L2_2 = L2_2.next_state
      if L1_2 >= L2_2 then
        L3_2 = A0_2
        L2_2 = A0_2.get_action_info
        L4_2 = L1_2
        L2_2 = L2_2(L3_2, L4_2)
        A0_2._action = L2_2
    end
    else
      L3_2 = A0_2
      L2_2 = A0_2.get_action_info
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
      A0_2._action = L2_2
    end
  end
  L2_2 = A0_2._action
  return L2_2
end

L8_1.action_update = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = true
  L3_2 = nil
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.users
    L9_2 = #L9_2
    L10_2 = L8_2.def
    L10_2 = L10_2.min_users
    if L9_2 < L10_2 then
      L2_2 = false
      L3_2 = "low_users"
    end
    L9_2 = L8_2.users
    L9_2 = #L9_2
    L10_2 = L8_2.def
    L10_2 = L10_2.max_users
    if L9_2 > L10_2 then
      L2_2 = false
      L3_2 = "many_users"
    end
  end
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L8_1.check_divisions_for_aprove = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = ipairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = ipairs
    L9_2 = L7_2.users
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = {}
      L14_2 = L7_2.def
      L14_2 = L14_2.id
      L13_2.d = L14_2
      L14_2 = L12_2.uid
      L13_2.uid = L14_2
      L14_2 = L12_2.leader
      L13_2.l = L14_2
      L14_2 = table
      L14_2 = L14_2.insert
      L15_2 = L2_2
      L16_2 = L13_2
      L14_2(L15_2, L16_2)
    end
  end
  return L2_2
end

L8_1.parse_divisions_for_aprove = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.get_member
  L3_2 = A0_2._ctx
  L3_2 = L3_2.user_id
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = L1_2.role
  return L2_2
end

L8_1.my_role = L11_1

function L11_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.my_role
  L1_2 = L1_2(L2_2)
  L2_2 = L2_1.guild_member_role
  L2_2 = L2_2.commander
  if L1_2 == L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = L2_1.guild_member_role
  L2_2 = L2_2.coleader
  if L1_2 == L2_2 then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L8_1.have_access_to_edit = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = {}
  L2_2 = 1
  L3_2 = L2_1.clanwar_squads_count
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = {}
    L1_2[L5_2] = L6_2
  end
  L2_2 = pairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = {}
    L8_2 = pairs
    L9_2 = L6_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L7_2
      L15_2 = L5_1.normalize_unit
      L16_2 = tonumber
      L17_2 = L11_2
      L16_2 = L16_2(L17_2)
      L17_2 = L12_2
      L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
      L13_2(L14_2, L15_2, L16_2, L17_2)
    end
    L8_2 = tonumber
    L9_2 = L5_2
    L8_2 = L8_2(L9_2)
    L1_2[L8_2] = L7_2
  end
  return L1_2
end

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = {}
  L3_2 = {}
  L4_2 = A0_2._ctx
  L4_2 = L4_2.user_id
  if A1_2 == L4_2 then
    L4_2 = 1
    L5_2 = L2_1.clanwar_squads_count
    L6_2 = 1
    for L7_2 = L4_2, L5_2, L6_2 do
      L9_2 = A0_2
      L8_2 = A0_2.get_model
      L8_2 = L8_2(L9_2)
      L9_2 = L8_2
      L8_2 = L8_2.get_squad
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L10_2 = A0_2
      L9_2 = A0_2.get_model
      L9_2 = L9_2(L10_2)
      L10_2 = L9_2
      L9_2 = L9_2.dump_units
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L2_2[L7_2] = L9_2
    end
    L4_2 = {}
    L4_2.teams = L2_2
    L5_2 = A0_2._ctx
    L5_2 = L5_2.model
    L5_2 = L5_2.battle_options
    L6_2 = L5_2
    L5_2 = L5_2.dump
    L5_2 = L5_2(L6_2)
    L4_2.battle_options = L5_2
    L5_2 = A0_2._ctx
    L6_2 = L5_2
    L5_2 = L5_2.server_time
    L5_2 = L5_2(L6_2)
    L4_2.at = L5_2
    return L4_2
  end
  L4_2 = A0_2._users
  L4_2 = L4_2[A1_2]
  if L4_2 then
    L5_2 = L4_2.at
    L6_2 = L9_1
    L5_2 = L5_2 + L6_2
    L6_2 = A0_2._ctx
    L7_2 = L6_2
    L6_2 = L6_2.server_time
    L6_2 = L6_2(L7_2)
    if not (L5_2 < L6_2) then
      goto lbl_85
    end
  end
  L5_2 = false
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.get_user_info
  L8_2 = {}
  L8_2.user_id = A1_2
  L8_2.squad = "clanwar"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L10_1
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L11_1
    L8_2 = L6_2.clanwar_squad
    if not L8_2 then
      L8_2 = {}
    end
    L7_2 = L7_2(L8_2)
    L2_2 = L7_2
    L7_2 = L6_2.battle_options
    L3_2 = L7_2 or L3_2
    if not L7_2 then
      L7_2 = {}
      L3_2 = L7_2
    end
    L5_2 = true
  end
  L7_2 = {}
  L7_2.teams = L2_2
  L7_2.battle_options = L3_2
  L8_2 = A0_2._ctx
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L7_2.at = L8_2
  if L5_2 then
    L8_2 = A0_2._users
    L8_2[A1_2] = L7_2
  end
  do return L7_2 end
  ::lbl_85::
  return L4_2
end

L8_1.load_user_data = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = A0_2._ctx
  L3_2 = L3_2.guild
  L3_2 = L3_2.model
  L4_2 = {}
  L5_2 = 0
  L6_2 = L3_2.clanwar_divisions
  L7_2 = L6_2
  L6_2 = L6_2.squad_is_ready
  L8_2 = A1_2
  L9_2 = A0_2._season_id
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L7_2 = {}
    L8_2 = 0
    return L7_2, L8_2
  end
  L8_2 = A2_2
  L7_2 = A2_2.get_squads_idx
  L7_2, L8_2 = L7_2(L8_2)
  L9_2 = A0_2._ctx
  L9_2 = L9_2.user_id
  if A1_2 == L9_2 then
    L9_2 = L7_2
    L10_2 = L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L14_2 = A0_2
      L13_2 = A0_2.get_model
      L13_2 = L13_2(L14_2)
      L14_2 = L13_2
      L13_2 = L13_2.get_squad
      L15_2 = L12_2
      L13_2 = L13_2(L14_2, L15_2)
      L14_2 = L13_2[1]
      if L14_2 then
        L5_2 = L5_2 + 1
        L15_2 = A0_2
        L14_2 = A0_2.get_model
        L14_2 = L14_2(L15_2)
        L15_2 = L14_2
        L14_2 = L14_2.dump_units
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L4_2[L5_2] = L14_2
      end
    end
    L9_2 = L4_2
    L10_2 = L5_2
    return L9_2, L10_2
  end
  
  function L9_2(A0_3)
    local L1_3
    L1_3 = L7_2
    L1_3 = A0_3 >= L1_3
    return L1_3
  end
  
  L10_2 = L3_2.clanwar_divisions
  L11_2 = L10_2
  L10_2 = L10_2.get_user_dimention
  L12_2 = A1_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L5_2 = 0
  else
    L11_2 = type
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 == "number" then
      L11_2 = L9_2
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      if L11_2 then
        L11_2 = 1
        if L11_2 then
          goto lbl_68
          L5_2 = L11_2 or L5_2
        end
      end
      L5_2 = 0
      ::lbl_68::
    else
      L11_2 = string
      L11_2 = L11_2.gmatch
      L12_2 = L10_2
      L13_2 = "([^:]+)"
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      for L14_2 in L11_2, L12_2, L13_2 do
        L15_2 = L9_2
        L16_2 = tonumber
        L17_2 = L14_2
        L16_2, L17_2, L18_2, L19_2, L20_2 = L16_2(L17_2)
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2)
        if L15_2 then
          L5_2 = L5_2 + 1
        end
      end
    end
  end
  L11_2 = A0_2._users
  L11_2 = L11_2[A1_2]
  if L11_2 then
    L12_2 = nil
    L13_2 = ipairs
    L14_2 = L11_2.teams
    if not L14_2 then
      L14_2 = {}
    end
    L13_2, L14_2, L15_2 = L13_2(L14_2)
    for L16_2, L17_2 in L13_2, L14_2, L15_2 do
      L18_2 = L17_2[1]
      if L18_2 then
        L18_2 = L12_2 or L18_2
        if not L12_2 then
          L18_2 = 0
        end
        L12_2 = L18_2 + 1
        L18_2 = table
        L18_2 = L18_2.insert
        L19_2 = L4_2
        L20_2 = L17_2
        L18_2(L19_2, L20_2)
      end
    end
    if L5_2 ~= L12_2 then
      L13_2 = A0_2._users
      L13_2[A1_2] = nil
      L11_2 = nil
      L13_2 = {}
      L4_2 = L13_2
    end
  end
  L12_2 = L4_2
  L13_2 = L5_2
  return L12_2, L13_2
end

L8_1.get_my_guild_player_teams_from_cache = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.load_user_data
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L3_2.teams
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if A2_2 then
      L11_2 = A0_2
      L10_2 = A0_2.is_titans_command
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      if L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = {}
        L10_2(L11_2, L12_2)
      end
    else
      L11_2 = A0_2
      L10_2 = A0_2.is_titans_command
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      if not L10_2 then
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      else
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = {}
        L10_2(L11_2, L12_2)
      end
    end
  end
  return L4_2
end

L8_1.get_player_teams = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.have_access_to_edit
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    L4_2 = "only_commander"
    return L3_2, L4_2
  end
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = L2_2
  L6_2 = "clanwar"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2._ctx
  L4_2 = L4_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.clanwar
  L5_2 = L4_2
  L4_2 = L4_2.get_clanwar_season
  L4_2 = L4_2(L5_2)
  if not L3_2 or L3_2 ~= L4_2 then
    L5_2 = false
    L6_2 = "not_ready"
    return L5_2, L6_2
  end
  L5_2 = ipairs
  L6_2 = L3_1.clanwar_divisions
  L6_2 = L6_2.by_id_sorted
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = A0_2._ctx
    L10_2 = L10_2.guild
    L10_2 = L10_2.model
    L10_2 = L10_2.clanwar_map_divisions
    L11_2 = L9_2.id
    L10_2 = L10_2[L11_2]
    L12_2 = L10_2
    L11_2 = L10_2.get_defenders
    L13_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L11_2[1]
    if not L12_2 then
      L12_2 = false
      L13_2 = "empty_division"
      return L12_2, L13_2
    end
  end
  L5_2 = A0_2._ctx
  L5_2 = L5_2.guild
  L5_2 = L5_2.model
  L5_2 = L5_2.clanwar
  L6_2 = L5_2
  L5_2 = L5_2.wait_approved
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A0_2._ctx
    L5_2 = L5_2.guild
    L5_2 = L5_2.model
    L5_2 = L5_2.clanwar
    L6_2 = L5_2
    L5_2 = L5_2.clanwar_approved
    L7_2 = L2_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = false
      L6_2 = "approved"
      return L5_2, L6_2
    end
  else
    L1_2 = "is_wait"
  end
  L5_2 = true
  L6_2 = L1_2
  return L5_2, L6_2
end

L8_1.is_ready_for_approve = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = nil
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.have_access_to_edit
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L3_1
  L4_2 = L3_2
  L3_2 = L3_2.get_event_season
  L5_2 = L2_2
  L6_2 = "clanwar"
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2._ctx
  L4_2 = L4_2.guild
  L4_2 = L4_2.model
  L4_2 = L4_2.clanwar
  L6_2 = L4_2
  L5_2 = L4_2.get_clanwar_season
  L5_2 = L5_2(L6_2)
  if not L3_2 or L3_2 ~= L5_2 then
    L6_2 = false
    return L6_2
  end
  L7_2 = L4_2
  L6_2 = L4_2.clanwar_approved
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L6_2 = false
    return L6_2
  end
  L7_2 = L4_2
  L6_2 = L4_2.get_lost_withdraw
  L6_2 = L6_2(L7_2)
  if L6_2 <= 0 then
    L7_2 = false
    L8_2 = nil
    L9_2 = nil
    L10_2 = "withdraw_end"
    return L7_2, L8_2, L9_2, L10_2
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_withdraw_timeout
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  if 0 < L7_2 then
    L8_2 = false
    L9_2 = nil
    L10_2 = L7_2
    L11_2 = "withdraw_timeout"
    return L8_2, L9_2, L10_2, L11_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.action_update
  L8_2 = L8_2(L9_2)
  L9_2 = L8_2.next_state
  L9_2 = L9_2 - L2_2
  L10_2 = L3_1.clanwar_settings
  L10_2 = L10_2.withdraw_end_timeout
  if L9_2 < L10_2 then
    L9_2 = false
    L10_2 = nil
    L11_2 = nil
    L12_2 = "withdraw_phase_timeout"
    return L9_2, L10_2, L11_2, L12_2
  end
  L9_2 = true
  L10_2 = L6_2
  L11_2 = L7_2
  return L9_2, L10_2, L11_2
end

L8_1.can_be_withdraw = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.get_guild_data
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.check_guild_valid
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      goto lbl_20
    end
  end
  L3_2 = L6_1.show
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.ERROR
  L4_2.title = L5_2
  L4_2.text = "guild.load_error.challenge"
  L3_2(L4_2)
  L3_2 = nil
  do return L3_2 end
  ::lbl_20::
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L3_1.clanwar_divisions
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L2_2.model
    L9_2 = L9_2.clanwar_map_divisions
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L11_2 = L9_2
    L10_2 = L9_2.dump
    L12_2 = A0_2._ctx
    L13_2 = L12_2
    L12_2 = L12_2.server_time
    L12_2, L13_2 = L12_2(L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L11_2 = L9_2.name
    L3_2[L11_2] = L10_2
  end
  return L3_2
end

L8_1.get_enemy_guild_world = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = nil
    L11_2 = L9_2.type
    L12_2 = L2_1.unit_type
    L12_2 = L12_2.hero
    if L11_2 ~= L12_2 then
      L11_2 = L9_2.type
      L12_2 = L2_1.unit_type
      L12_2 = L12_2.pet
      if L11_2 ~= L12_2 then
        L11_2 = L9_2.type
        L12_2 = L2_1.unit_type
        L12_2 = L12_2.titan
        if L11_2 ~= L12_2 then
          goto lbl_34
        end
      end
    end
    L11_2 = A0_2._ctx
    L11_2 = L11_2.model
    L11_2 = L11_2.clanwar_heroes
    L12_2 = L9_2.id
    L11_2 = L11_2[L12_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L13_2 = A2_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2 = L11_2
    ::lbl_34::
    if L10_2 then
      L11_2 = L9_2.type
      L10_2.type = L11_2
      L10_2.selected_at = L4_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L8_1.load_heroes_data = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = require
  L7_2 = "model.battle.battle_clanwar"
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2._ctx
  L7_2 = L7_2.guild
  L7_2 = L7_2.model
  L7_2 = L7_2.clanwar
  L8_2 = L7_2
  L7_2 = L7_2.is_hight_for_opponents
  L7_2 = L7_2(L8_2)
  L8_2 = L6_2.create
  L9_2 = A0_2._ctx
  L10_2 = A3_2
  L11_2 = A1_2
  L12_2 = A2_2.team
  L13_2 = L7_2
  L14_2 = A4_2
  L15_2 = A2_2.battle_options
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = L8_2
  L9_2 = L8_2.init_perks
  L11_2 = A5_2
  L12_2 = {}
  L9_2(L10_2, L11_2, L12_2)
  return L8_2
end

L8_1.create_battle = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L6_2 = A2_2.zone
  L7_2 = L6_2.def
  L7_2 = L7_2.boss_config
  L8_2 = {}
  L9_2 = {}
  L10_2 = L0_1.copy_list
  L11_2 = L7_2.abilities
  L10_2 = L10_2(L11_2)
  L9_2.abilities = L10_2
  L10_2 = L7_2.background
  L9_2.background = L10_2
  L10_2 = L7_2.boss_id
  L9_2.boss_id = L10_2
  L10_2 = L7_2.id
  L9_2.id = L10_2
  L10_2 = require
  L11_2 = "model.battle.battle_boss_clanwar"
  L10_2 = L10_2(L11_2)
  L11_2 = L6_2.def
  L11_2 = L11_2.immortal
  if L11_2 then
    L11_2 = L6_2.def
    L11_2 = L11_2.is_titan
    if L11_2 then
      L11_2 = require
      L12_2 = "model.battle.battle_titan_immortal_boss_clanwar"
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    else
      L11_2 = require
      L12_2 = "model.battle.battle_immortal_boss_clanwar"
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    end
  else
    L11_2 = L6_2.def
    L11_2 = L11_2.is_titan
    if L11_2 then
      L11_2 = require
      L12_2 = "model.battle.battle_titan_boss_clanwar"
      L11_2 = L11_2(L12_2)
      L10_2 = L11_2
    end
  end
  L11_2 = L10_2.create
  L12_2 = A0_2._ctx
  L13_2 = A3_2
  L14_2 = A4_2
  L15_2 = L9_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  L12_2 = table
  L12_2 = L12_2.insert
  L13_2 = L8_2
  L14_2 = {}
  L15_2 = L7_2.boss_id
  L14_2.id = L15_2
  L15_2 = L7_2.unit_def
  L15_2 = L15_2.unit_type
  L14_2.type = L15_2
  L14_2.level = 1
  L14_2.rank = 1
  L15_2 = L11_2.random_seed
  L14_2.seed = L15_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.init_left_camp
  L14_2 = A1_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.init_right_camp
  L14_2 = L8_2
  L12_2(L13_2, L14_2)
  L13_2 = L11_2
  L12_2 = L11_2.init_perks
  L14_2 = A5_2
  L12_2(L13_2, L14_2)
  return L11_2
end

L8_1.create_boss_battle = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.set_clanwar_battle_result
  L4_2 = {}
  L5_2 = L2_2.result
  L4_2.result_code = L5_2
  L4_2.log = L2_2
  L5_2 = A1_2.division_id
  L4_2.division_id = L5_2
  L5_2 = A1_2.zone_id
  L4_2.zone_id = L5_2
  L5_2 = A1_2.opponent
  L5_2 = L5_2.uid
  L4_2.defender = L5_2
  L5_2 = A1_2.opponent
  L5_2 = L5_2.team_id
  L4_2.team_id = L5_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

L8_1.create_end_command = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.battle
  L3_2 = L2_2
  L2_2 = L2_2.get_log
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.set_clanwar_boss_battle_result
  L4_2 = {}
  L5_2 = L2_2.result
  L4_2.result_code = L5_2
  L4_2.log = L2_2
  L5_2 = A1_2.division_id
  L4_2.division_id = L5_2
  L5_2 = A1_2.zone_id
  L4_2.zone_id = L5_2
  L3_2 = L3_2(L4_2)
  return L3_2
end

L8_1.create_boss_end_command = L12_1

function L12_1(A0_2, A1_2)
end

L8_1.process_end_command = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = pairs
  L3_2 = A0_2._guilds
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.self_guild_info
    if not L7_2 then
      L7_2 = L6_2
    end
    L9_2 = A0_2
    L8_2 = A0_2.check_guild_valid
    L10_2 = L6_2
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = ipairs
      L9_2 = L7_2.members
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L12_2.uid
        if A1_2 == L13_2 then
          return L12_2
        end
      end
    end
  end
end

L8_1.find_player_in_guilds = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 == "boss" then
    L2_2 = nil
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.user_id
  if A1_2 == L2_2 then
    L2_2 = A0_2._ctx
    L3_2 = L2_2
    L2_2 = L2_2.get_me
    L2_2 = L2_2(L3_2)
    L4_2 = A0_2
    L3_2 = A0_2.my_role
    L3_2 = L3_2(L4_2)
    L2_2.role = L3_2
    return L2_2
  end
  L2_2 = A0_2._players_info
  L2_2 = L2_2[A1_2]
  if L2_2 then
    L2_2 = A0_2._players_info
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.find_player_in_guilds
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = L8_1.get_defoult_player_info
    L3_2 = L3_2()
    L2_2 = L3_2
    L2_2.uid = A1_2
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.wait_players_info
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2._players_info
  L3_2[A1_2] = L2_2
  return L2_2
end

L8_1.get_player_info = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L1_2.uid = A0_2
  L2_2 = TRSTR
  L2_2 = L2_2.default_user_name
  L1_2.name = L2_2
  L1_2.level = 0
  L1_2.vip_level = 0
  return L1_2
end

L8_1.get_defoult_player_info = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._season_id
  if not L2_2 then
    L2_2 = nil
    L3_2 = "wrong_season"
    return L2_2, L3_2
  end
  L2_2 = {}
  L2_2.cmd = "get_clanwar_guild_top"
  L3_2 = {}
  L3_2.guild_id = A1_2
  L4_2 = A0_2._season_id
  L3_2.season_id = L4_2
  L2_2.params = L3_2
  L3_2 = math
  L3_2 = L3_2.floor
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L2_2.at = L3_2
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_server_command
  L5_2 = L2_2
  L6_2 = nil
  L7_2 = nil
  L8_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.process_server_response
  L7_2 = {}
  L8_2 = L2_2.cmd
  L7_2.name = L8_2
  L8_2 = L3_2
  L9_2 = L4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2 = L6_2
  L3_2 = L5_2
  if L3_2 and L4_2 then
    L5_2 = L4_2.clanwar_guild_top
    if L5_2 then
      goto lbl_47
    end
  end
  L5_2 = false
  L6_2 = nil
  do return L5_2, L6_2 end
  ::lbl_47::
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L8_1.get_guild_top = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = {}
  L3_2.cmd = "get_clanwar_group"
  L4_2 = {}
  L4_2.guild_id = A1_2
  L4_2.season_id = A2_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2._ctx
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L3_2.at = L4_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L7_2 = nil
  L8_2 = nil
  L9_2 = true
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.process_server_response
  L8_2 = {}
  L9_2 = L3_2.cmd
  L8_2.name = L9_2
  L9_2 = L4_2
  L10_2 = L5_2
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  L5_2 = L7_2
  L4_2 = L6_2
  L6_2 = L4_2
  L7_2 = L5_2
  return L6_2, L7_2
end

L8_1.load_group_top = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._season_id
  if not L1_2 then
    L1_2 = nil
    L2_2 = "wrong_season"
    return L1_2, L2_2
  end
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L1_2 = L1_2.id
  if not L1_2 then
    L2_2 = nil
    L3_2 = "wrong_guild"
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.action_update
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.phase
  if not L3_2 then
    L3_2 = nil
    L4_2 = "wrong_phase"
    return L3_2, L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.load_group_top
  L5_2 = L1_2
  L6_2 = A0_2._season_id
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = true
    L6_2 = L4_2.clanwar_group
    return L5_2, L6_2
  else
    L5_2 = nil
    L6_2 = L4_2 or L6_2
    if not L4_2 then
      L6_2 = {}
    end
    L6_2 = L6_2.message_code
    return L5_2, L6_2
  end
end

L8_1.get_group_top = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2._season_id
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.guild
    if L1_2 then
      L1_2 = A0_2._ctx
      L1_2 = L1_2.guild
      L1_2 = L1_2.self_guild_info
      if L1_2 then
        L1_2 = A0_2._ctx
        L1_2 = L1_2.guild
        L1_2 = L1_2.self_guild_info
        L1_2 = L1_2.has_data
        L1_2 = L1_2.main
        if L1_2 then
          L1_2 = {}
          L2_2 = {}
          L3_2 = ipairs
          L4_2 = L3_1.clanwar_divisions
          L4_2 = L4_2.by_id_sorted
          L3_2, L4_2, L5_2 = L3_2(L4_2)
          for L6_2, L7_2 in L3_2, L4_2, L5_2 do
            L8_2 = L7_2.id
            L9_2 = {}
            L2_2[L8_2] = L9_2
          end
          L3_2 = A0_2._ctx
          L3_2 = L3_2.guild
          L3_2 = L3_2.model
          L3_2 = L3_2.clanwar_divisions
          L4_2 = L3_2
          L3_2 = L3_2.get_full_divisions
          L3_2 = L3_2(L4_2)
          L4_2 = ipairs
          L5_2 = A0_2._ctx
          L5_2 = L5_2.guild
          L5_2 = L5_2.self_guild_info
          L5_2 = L5_2.members
          L4_2, L5_2, L6_2 = L4_2(L5_2)
          for L7_2, L8_2 in L4_2, L5_2, L6_2 do
            L9_2 = L8_2.uid
            L9_2 = L3_2[L9_2]
            if L9_2 then
              L10_2 = L2_2[L9_2]
              if L10_2 then
                L10_2 = A0_2._ctx
                L10_2 = L10_2.guild
                L10_2 = L10_2.model
                L10_2 = L10_2.clanwar_divisions
                L11_2 = L10_2
                L10_2 = L10_2.squad_is_ready
                L12_2 = L8_2.uid
                L13_2 = A0_2._season_id
                L10_2 = L10_2(L11_2, L12_2, L13_2)
                if L10_2 then
                  L10_2 = table
                  L10_2 = L10_2.insert
                  L11_2 = L2_2[L9_2]
                  L12_2 = L8_2.level
                  if not L12_2 then
                    L12_2 = 0
                  end
                  L10_2(L11_2, L12_2)
                end
              end
            end
          end
          L4_2 = L3_1.clanwar_settings
          L4_2 = L4_2.division_counter_members
          L5_2 = ipairs
          L6_2 = L3_1.clanwar_divisions
          L6_2 = L6_2.by_id_sorted
          L5_2, L6_2, L7_2 = L5_2(L6_2)
          for L8_2, L9_2 in L5_2, L6_2, L7_2 do
            L10_2 = L9_2.id
            L10_2 = L2_2[L10_2]
            L11_2 = table
            L11_2 = L11_2.sort
            L12_2 = L10_2
            
            function L13_2(A0_3, A1_3)
              local L2_3
              L2_3 = A1_3 < A0_3
              return L2_3
            end
            
            L11_2(L12_2, L13_2)
            L11_2 = 0
            L12_2 = 1
            L13_2 = L4_2
            L14_2 = 1
            for L15_2 = L12_2, L13_2, L14_2 do
              L16_2 = L10_2[L15_2]
              if not L16_2 then
                L16_2 = 0
              end
              L11_2 = L11_2 + L16_2
            end
            L12_2 = L9_2.id
            L13_2 = math
            L13_2 = L13_2.ceil
            L14_2 = L11_2 / L4_2
            L13_2 = L13_2(L14_2)
            L1_2[L12_2] = L13_2
          end
          return L1_2
        end
      end
    end
  end
  L1_2 = nil
  return L1_2
end

L8_1.calc_divisions_params_for_approve = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.calc_divisions_params_for_approve
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = L1_1.try_clanwar_approve
  L3_2 = {}
  L5_2 = A0_2
  L4_2 = A0_2.my_role
  L4_2 = L4_2(L5_2)
  L3_2.guild_role = L4_2
  L3_2.params = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2._ctx
  L4_2 = L3_2
  L3_2 = L3_2.exec_sync_command
  L5_2 = L2_2
  L6_2 = true
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[clanwar] try_clanwar_approve success"
    L5_2(L6_2)
  else
    L5_2 = L6_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.ERROR
    L6_2.title = L7_2
    L7_2 = A0_2._ctx
    L8_2 = L7_2
    L7_2 = L7_2.format_error_message
    L9_2 = L4_2
    L10_2 = "clanwar.failed_approve"
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L6_2.text = L7_2
    L5_2(L6_2)
  end
end

L8_1.try_clanwar_approve = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.try_clanwar_withdraw
  L2_2 = {}
  L4_2 = A0_2
  L3_2 = A0_2.my_role
  L3_2 = L3_2(L4_2)
  L2_2.guild_role = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.exec_sync_command
  L4_2 = L1_2
  L5_2 = true
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[clanwar] try_clanwar_withdraw success"
    L4_2(L5_2)
  else
    L4_2 = L6_1.show
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2.ERROR
    L5_2.title = L6_2
    L6_2 = A0_2._ctx
    L7_2 = L6_2
    L6_2 = L6_2.format_error_message
    L8_2 = L3_2
    L9_2 = "clanwar.failed_withdraw"
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L5_2.text = L6_2
    L4_2(L5_2)
  end
end

L8_1.try_clanwar_withdraw = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2
  L3_2 = A0_2.action_update
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_enemy_guild_world
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = nil
    return L5_2
  end
  L5_2 = L1_1.try_clanwar_choose_opponent
  L6_2 = {}
  L6_2.guild_world = L4_2
  L6_2.guild_id = A1_2
  L8_2 = A0_2
  L7_2 = A0_2.my_role
  L7_2 = L7_2(L8_2)
  L6_2.guild_role = L7_2
  L6_2.is_hi = A2_2
  L7_2 = L3_2.phase
  L6_2.phase = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.exec_sync_command
  L8_2 = L5_2
  L9_2 = true
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L8_2 = log
    L8_2 = L8_2.info
    L9_2 = "[clanwar] try_clanwar_choose_opponent success"
    L8_2(L9_2)
    L8_2 = true
    return L8_2
  else
    L8_2 = L6_1.show
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2.ERROR
    L9_2.title = L10_2
    L10_2 = A0_2._ctx
    L11_2 = L10_2
    L10_2 = L10_2.format_error_message
    L12_2 = L7_2
    L13_2 = "clanwar.failed_choose"
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L9_2.text = L10_2
    L8_2(L9_2)
    L8_2 = nil
    return L8_2
  end
end

L8_1.try_clanwar_choose_opponent = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.is_valid
  if L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = A1_2.self_guild_info
      if L2_2 then
        L2_2 = A1_2.self_guild_info
        L2_2 = L2_2.has_data
        L2_2 = L2_2.main
      end
    end
    return L2_2
  else
    L2_2 = A1_2.model
    if L2_2 then
      L2_2 = A1_2.has_data
      L2_2 = L2_2.main
    end
    return L2_2
  end
end

L8_1.check_guild_valid = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    L3_2 = A0_2._guilds
    L4_2 = A0_2._ctx
    L4_2 = L4_2.guild
    L5_2 = L4_2
    L4_2 = L4_2.get_guild_info
    L6_2 = A2_2
    L7_2 = "main"
    L4_2 = L4_2(L5_2, L6_2, L7_2)
    L3_2[A2_2] = L4_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.check_guild_valid
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A0_2._guilds
      L3_2[A2_2] = A1_2
    else
      L3_2 = A0_2._guilds
      L4_2 = A0_2._ctx
      L4_2 = L4_2.guild
      L5_2 = L4_2
      L4_2 = L4_2.get_guild_info
      L6_2 = A2_2
      L7_2 = "main"
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      L3_2[A2_2] = L4_2
    end
  end
end

L8_1.update_guild_data = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2._load_popup
  if L2_2 then
    L2_2 = nil
    return L2_2
  end
  L2_2 = L7_1.show
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2["guild.applying_command"]
  L3_2.text = L4_2
  L2_2 = L2_2(L3_2)
  A0_2._load_popup = L2_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  L2_2 = L2_2.id
  if A1_2 == L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_guild_data
    L4_2 = A0_2._ctx
    L4_2 = L4_2.guild
    L5_2 = A0_2._ctx
    L5_2 = L5_2.guild
    L5_2 = L5_2.id
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2._load_popup
    L3_2 = L2_2
    L2_2 = L2_2.close
    L2_2(L3_2)
    A0_2._load_popup = nil
    L2_2 = A0_2._ctx
    L2_2 = L2_2.guild
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_guild_data
  L4_2 = A0_2._guilds
  L4_2 = L4_2[A1_2]
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A0_2._guilds
  L2_2 = L2_2[A1_2]
  L3_2 = A0_2._load_popup
  L4_2 = L3_2
  L3_2 = L3_2.close
  L3_2(L4_2)
  A0_2._load_popup = nil
  return L2_2
end

L8_1.get_guild_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_valid
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L6_1.show
    L3_2 = {}
    L4_2 = TRSTR
    L4_2 = L4_2.ERROR
    L3_2.title = L4_2
    L3_2.text = "guild.load_error.challenge"
    L2_2(L3_2)
    return
  end
  L2_2 = L1_2.model
  L2_2 = L2_2.clanwar_divisions
  L3_2 = L2_2
  L2_2 = L2_2.get_division
  L4_2 = A0_2._ctx
  L4_2 = L4_2.user_id
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 1
  end
  return L2_2
end

L8_1.get_my_divizion_id = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L2_2 = application
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_guild_data
    L2_3 = L1_2.id
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L2_3 = L0_3
      L1_3 = L0_3.is_valid
      L1_3 = L1_3(L2_3)
      if L1_3 then
        goto lbl_19
      end
    end
    L1_3 = L6_1.show
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3.ERROR
    L2_3.title = L3_3
    L2_3.text = "guild.load_error.challenge"
    L1_3(L2_3)
    do return end
    ::lbl_19::
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_my_divizion_id
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L2_3 = L4_1
    L3_3 = L2_3
    L2_3 = L2_3.present
    L4_3 = "ClanwarScene"
    L5_3 = {}
    L5_3.division_id = L1_3
    L5_3.guild = L0_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L2_2(L3_2, L4_2)
end

L8_1.show_my_scene = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.get_my_divizion_id
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_guild_data
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.check_guild_valid
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        goto lbl_21
      end
    end
    L1_3 = L6_1.show
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3.ERROR
    L2_3.title = L3_3
    L2_3.text = "guild.load_error.challenge"
    L1_3(L2_3)
    do return end
    ::lbl_21::
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_my_divizion_id
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L2_3 = L4_1
    L3_3 = L2_3
    L2_3 = L2_3.present
    L4_3 = "ClanwarScenePreview"
    L5_3 = {}
    L5_3.division_id = L1_3
    L5_3.guild = L0_3
    L6_3 = A2_2
    L5_3.is_hi = L6_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L4_2(L5_2, L6_2)
end

L8_1.show_preview_scene = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.get_my_divizion_id
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  L2_2 = L2_2.model
  L2_2 = L2_2.clanwar
  L3_2 = L2_2
  L2_2 = L2_2.get_opponents
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = #L2_2
  L3_2 = L2_2[L3_2]
  if not L3_2 then
    return
  end
  L4_2 = tonumber
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L3_2 = L4_2
  L4_2 = application
  L4_2 = L4_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_guild_data
    L2_3 = L3_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.check_guild_valid
      L3_3 = L0_3
      L1_3 = L1_3(L2_3, L3_3)
      if L1_3 then
        goto lbl_21
      end
    end
    L1_3 = L6_1.show
    L2_3 = {}
    L3_3 = TRSTR
    L3_3 = L3_3.ERROR
    L2_3.title = L3_3
    L2_3.text = "guild.load_error.challenge"
    L1_3(L2_3)
    do return end
    ::lbl_21::
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.get_my_divizion_id
    L1_3 = L1_3(L2_3)
    if not L1_3 then
      return
    end
    L2_3 = L4_1
    L3_3 = L2_3
    L2_3 = L2_3.present
    L4_3 = "ClanwarSceneAttack"
    L5_3 = {}
    L5_3.division_id = L1_3
    L5_3.guild = L0_3
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L4_2(L5_2, L6_2)
end

L8_1.show_enemy_scene = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = A0_2
  L3_2 = A0_2.actual_notification
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2._ctx
  L3_2 = L3_2.guild
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L5_2 = L3_2
      L4_2 = L3_2.is_valid
      L4_2 = L4_2(L5_2)
      if L4_2 then
        goto lbl_20
      end
    end
  end
  L4_2 = false
  do return L4_2 end
  ::lbl_20::
  L5_2 = A0_2
  L4_2 = A0_2.action_update
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.active
  if not L5_2 then
    L5_2 = L4_2.start_at
    if L5_2 then
      L5_2 = A0_2._ctx
      L5_2 = L5_2.model
      L5_2 = L5_2.clanwar
      L5_2 = L5_2.get_last_season_id
      L6_2 = L4_2.start_at
      L5_2 = L5_2(L6_2)
      L6_2 = L4_2.start_at
      if A2_2 < L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.is_legality
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L7_2 = A0_2
          L6_2 = A0_2.add_notification
          L8_2 = A1_2
          L9_2 = L4_2.start_at
          L10_2 = "clanwar.notification.prepear"
          L6_2(L7_2, L8_2, L9_2, L10_2)
        end
      end
    end
  else
    L5_2 = L4_2.state
    if L5_2 then
      L5_2 = L4_2.state
      L6_2 = L2_1.clanwar_state
      L6_2 = L6_2.battle
      if L5_2 == L6_2 then
        L5_2 = L4_2.phase
        if L5_2 then
          L5_2 = A0_2._ctx
          L5_2 = L5_2.guild
          L5_2 = L5_2.model
          L5_2 = L5_2.clanwar_divisions
          L7_2 = L5_2
          L6_2 = L5_2.divisions_is_ready
          L8_2 = A2_2
          L6_2 = L6_2(L7_2, L8_2)
          if not L6_2 then
            return
          end
          L6_2 = A0_2._ctx
          L6_2 = L6_2.model
          L6_2 = L6_2.clanwar
          L7_2 = L6_2
          L6_2 = L6_2.get_attacks
          L8_2 = L4_2.phase
          L6_2 = L6_2(L7_2, L8_2)
          if 0 < L6_2 then
            L7_2 = L4_2.next_state
            if L7_2 then
              L7_2 = L4_2.next_state
              L7_2 = L7_2 - 1800
              if A2_2 < L7_2 then
                L9_2 = A0_2
                L8_2 = A0_2.add_notification
                L10_2 = A1_2
                L11_2 = L7_2
                L12_2 = "clanwar.notification.battle_has_attacks"
                L8_2(L9_2, L10_2, L11_2, L12_2)
              else
                L8_2 = L4_2.phase
                L9_2 = L3_1.clanwar_settings
                L9_2 = L9_2.battles_count
                if L8_2 < L9_2 then
                  L9_2 = A0_2
                  L8_2 = A0_2.add_notification
                  L10_2 = A1_2
                  L11_2 = L4_2.next_state
                  L12_2 = "clanwar.notification.battle"
                  L8_2(L9_2, L10_2, L11_2, L12_2)
                end
              end
            end
          else
            L7_2 = L4_2.phase
            L8_2 = L3_1.clanwar_settings
            L8_2 = L8_2.battles_count
            if L7_2 < L8_2 then
              L8_2 = A0_2
              L7_2 = A0_2.add_notification
              L9_2 = A1_2
              L10_2 = L4_2.next_state
              L11_2 = "clanwar.notification.battle"
              L7_2(L8_2, L9_2, L10_2, L11_2)
            end
          end
        end
      end
    end
  end
  return A1_2
end

L8_1.schedule_notifications = L12_1

function L12_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.get_user_name
  L4_2 = L4_2(L5_2)
  L5_2 = table
  L5_2 = L5_2.insert
  L6_2 = A1_2
  L7_2 = 1
  L8_2 = {}
  L8_2.name = "clanwar"
  L8_2.time = A2_2
  L8_2.is_night = false
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = TRSTR
  L11_2 = L11_2[A3_2]
  L10_2.name = L4_2
  L10_2[1] = L11_2
  L9_2 = L9_2(L10_2)
  L8_2.description = L9_2
  L10_2 = A0_2
  L9_2 = A0_2.get_notifications_config
  L9_2 = L9_2(L10_2)
  L8_2.config = L9_2
  L5_2(L6_2, L7_2, L8_2)
end

L8_1.add_notification = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.id = "clanwar"
  return L1_2
end

L8_1.get_notifications_config = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get_notifications_config
  L1_2 = L1_2(L2_2)
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.notifications
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L1_2.id
  L3_2 = L2_2[L3_2]
  L4_2 = type
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "nil" then
    L3_2 = true
  end
  return L3_2
end

L8_1.actual_notification = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_joined
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_15
    end
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_15::
  L3_2 = L3_1.clanwar_seasons
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2._ctx
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L4_2 = L4_2.guild_join_time
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.join_time_to
  L5_2 = L4_2 < L5_2
  return L5_2
end

L8_1.is_legality = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_11
    end
  end
  L2_2 = false
  do return L2_2 end
  ::lbl_11::
  L2_2 = L1_2.self_guild_info
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = nil
  L3_2 = ipairs
  L4_2 = L1_2.self_guild_info
  L4_2 = L4_2.members
  if not L4_2 then
    L4_2 = {}
  end
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.role
    L9_2 = L2_1.guild_member_role
    L9_2 = L9_2.commander
    if L8_2 == L9_2 then
      L2_2 = L7_2
      break
    end
  end
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = L3_1.actions
  L3_2 = L3_2.by_name
  L3_2 = L3_2.clanwar
  L4_2 = L2_2.level
  if not L4_2 then
    L4_2 = 0
  end
  L5_2 = L3_2.level
  L4_2 = L4_2 >= L5_2
  return L4_2
end

L8_1.check_commander = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._ctx
  L2_2 = L2_2.guild
  L3_2 = L2_2
  L2_2 = L2_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = A0_2._ctx
    L2_2 = L2_2.guild
    L3_2 = L2_2
    L2_2 = L2_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_15
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_15::
  L2_2 = L3_1.clanwar_seasons
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A1_2]
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.load_group_top
  L5_2 = A0_2._ctx
  L5_2 = L5_2.guild
  L5_2 = L5_2.id
  L6_2 = A1_2
  L3_2, L4_2 = L3_2(L4_2, L5_2, L6_2)
  if L3_2 then
    L5_2 = L4_2.clanwar_group
    return L5_2
  else
    L5_2 = nil
    return L5_2
  end
end

L8_1.get_clanwar_group = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L2_2 = L1_2
  L1_2 = L1_2.is_joined
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = A0_2._ctx
    L1_2 = L1_2.guild
    L2_2 = L1_2
    L1_2 = L1_2.is_valid
    L1_2 = L1_2(L2_2)
    if L1_2 then
      goto lbl_15
    end
  end
  L1_2 = nil
  do return L1_2 end
  ::lbl_15::
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.clanwar
  L2_2 = L1_2
  L1_2 = L1_2.get_clanwar_approve_season
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2.finished_season_top
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L2_2 = A0_2.finished_season_top
    L2_2 = L2_2[L1_2]
    L3_2 = L1_2
    return L2_2, L3_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_clanwar_group
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2.finished_season_top
    L3_2[L1_2] = L2_2
    L3_2 = L2_2
    L4_2 = L1_2
    return L3_2, L4_2
  end
  L3_2 = nil
  L4_2 = L1_2
  return L3_2, L4_2
end

L8_1.get_last_season_top = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2
  L1_2 = A0_2.get_last_season_top
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = 0
  L4_2 = ipairs
  L5_2 = L1_2 or L5_2
  if not L1_2 then
    L5_2 = {}
  end
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.squad_id
    L10_2 = A0_2._ctx
    L10_2 = L10_2.guild
    L10_2 = L10_2.id
    if L9_2 == L10_2 then
      L3_2 = L8_2.place
      break
    end
  end
  return L3_2
end

L8_1.get_my_place_finished_season = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.id
  if L2_2 then
    L2_2 = A1_2.model
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = nil
  do return L2_2 end
  ::lbl_9::
  L2_2 = A1_2.id
  L3_2 = nil
  L4_2 = A0_2.opponents_top
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L4_2 = A0_2.opponents_top
    L3_2 = L4_2[L2_2]
  else
    L4_2 = A1_2.model
    L4_2 = L4_2.clanwar
    L5_2 = L4_2
    L4_2 = L4_2.get_clanwar_approve_season
    L4_2 = L4_2(L5_2)
    L6_2 = A0_2
    L5_2 = A0_2.load_group_top
    L7_2 = L2_2
    L8_2 = L4_2
    L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L3_2 = L6_2.clanwar_group
      L7_2 = A0_2.opponents_top
      L7_2[L2_2] = L3_2
    end
  end
  if L3_2 then
    L4_2 = ipairs
    L5_2 = L3_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.squad_id
      if L9_2 == L2_2 then
        L9_2 = L8_2.place
        return L9_2
      end
    end
  end
  L4_2 = 0
  return L4_2
end

L8_1.get_opponent_place_finished_season = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.cmd
  if L2_2 then
    L2_2 = A1_2.cmd
    if L2_2 ~= "do_clanwar_approve" then
      L2_2 = A1_2.cmd
      if L2_2 ~= "do_clanwar_withdraw" then
        L2_2 = A1_2.cmd
        if L2_2 ~= "do_clanwar_choose_opponent" then
          goto lbl_28
        end
      end
    end
    L2_2 = A0_2._ctx
    L2_2 = L2_2.guild
    if L2_2 then
      L4_2 = L2_2
      L3_2 = L2_2.is_valid
      L3_2 = L3_2(L4_2)
      if L3_2 then
        goto lbl_28
      end
    end
    L3_2 = table
    L3_2 = L3_2.insert
    L4_2 = A0_2.wait_delayed_actions
    L5_2 = A1_2
    L3_2(L4_2, L5_2)
    L3_2 = false
    return L3_2
  end
  ::lbl_28::
  L2_2 = true
  return L2_2
end

L8_1.not_ready_for_execute = L12_1

function L12_1(A0_2, A1_2)
  local L2_2
  if A1_2 and (A1_2 == "do_clanwar_approve" or A1_2 == "do_clanwar_withdraw" or A1_2 == "do_clanwar_choose_opponent") then
    L2_2 = true
    return L2_2
  end
  L2_2 = false
  return L2_2
end

L8_1.need_force_for_execute = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_valid
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = ipairs
  L3_2 = A0_2.wait_delayed_actions
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = log
    L7_2 = L7_2.info
    L8_2 = "clanwar delayed_actions: processing action "
    L9_2 = L0_1.tostring
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2(L8_2)
    L7_2 = L6_2.cmd
    L7_2 = L1_1[L7_2]
    if L7_2 then
      L8_2 = L6_2.cmd_params
      if not L8_2 then
        L8_2 = {}
      end
      L9_2 = L6_2.apply_at
      L8_2.delayed_apply_at = L9_2
      L9_2 = L7_2
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = L6_2.id
      L9_2.action_id = L10_2
      L10_2 = A0_2._ctx
      L11_2 = L10_2
      L10_2 = L10_2.execute
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    else
      L8_2 = log
      L8_2 = L8_2.error
      L9_2 = "unknown delayed command "
      L10_2 = tostring
      L11_2 = L6_2.cmd
      L10_2 = L10_2(L11_2)
      L9_2 = L9_2 .. L10_2
      L8_2(L9_2)
    end
  end
  L2_2 = {}
  A0_2.wait_delayed_actions = L2_2
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.force_commit
  L4_2 = false
  L2_2(L3_2, L4_2)
end

L8_1.process_delayed_actions = L12_1
return L8_1
