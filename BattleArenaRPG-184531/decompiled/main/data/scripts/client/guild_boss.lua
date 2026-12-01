local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.vip.vip_chest_opening_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.popup"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()
L6_1 = "[guild_boss]"
L7_1 = 10

function L8_1(A0_2, A1_2)
  local L2_2
  A0_2._ctx = A1_2
  L2_2 = {}
  A0_2.guilds = L2_2
end

L5_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_active
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_model
    L1_2 = L1_2(L2_2)
    L1_2 = L1_2.souls
    if 0 < L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.set_state
      L3_2 = "gathered"
      L1_2(L2_2, L3_2)
      L1_2 = nil
      return L1_2
    end
  end
  L1_2 = true
  return L1_2
end

L5_1.check_gathered = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  A0_2._need_top = nil
  L2_2 = A0_2._ctx
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L3_2.cmd = "get_guild_boss_group"
  L4_2 = {}
  L4_2.guild_id = A1_2
  L3_2.params = L4_2
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L3_2.at = L4_2
  L4_2 = A0_2._ctx
  L5_2 = L4_2
  L4_2 = L4_2.exec_server_command
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_my_guild
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  if L4_2 then
    L7_2 = L5_2.current_boss
    if L7_2 then
      L7_2 = next
      L8_2 = L5_2.current_boss
      L8_2 = L8_2.group
      L7_2 = L7_2(L8_2)
      if L7_2 then
        if L6_2 then
          L8_2 = A0_2
          L7_2 = A0_2.set_state
          L9_2 = "gathered"
          L7_2(L8_2, L9_2)
          A0_2._top_exec = nil
          L7_2 = L5_2.current_boss
          L7_2 = L7_2.league
          A0_2._league = L7_2
        end
        L8_2 = A0_2
        L7_2 = A0_2.save_data
        L9_2 = L5_2.current_boss
        L9_2 = L9_2.group
        L10_2 = A1_2
        L7_2(L8_2, L9_2, L10_2)
      end
    end
  end
  L7_2 = L4_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L5_1.get_top = L8_1

function L8_1(A0_2, A1_2)
  A0_2._state = A1_2
end

L5_1.set_state = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._state
  L1_2 = L1_2 == "gathered"
  return L1_2
end

L5_1.is_gathered = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._need_top
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_top
    L4_2 = A0_2
    L3_2 = A0_2.get_my_guild_id
    L3_2, L4_2 = L3_2(L4_2)
    L1_2(L2_2, L3_2, L4_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.process_online_status
  L1_2(L2_2)
end

L5_1.process = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.model
  L1_2 = L1_2.actions
  L1_2 = L1_2.guild_boss
  return L1_2
end

L5_1.get_model = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L3_2 = L1_2
  L2_2 = L1_2.is_joined
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.get_model
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L2_2 = L2_2.is_active_for_me
    L4_2 = A0_2._ctx
    L5_2 = L4_2
    L4_2 = L4_2.server_time
    L4_2, L5_2 = L4_2(L5_2)
    return L2_2(L3_2, L4_2, L5_2)
  end
end

L5_1.is_active = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = A0_2._is_online
  return L1_2
end

L5_1.is_online = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = application
  L1_2 = L1_2.is_online
  if L1_2 then
    L1_2 = application
    L2_2 = L1_2
    L1_2 = L1_2.is_online
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = false
      return L1_2
    end
  end
  L1_2 = true
  return L1_2
end

L5_1.check_online = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.check_online
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._is_online
  if L2_2 then
    L2_2 = A0_2._is_online
    if L2_2 == L1_2 then
      return
    end
  end
  L2_2 = log
  L2_2 = L2_2.info
  L3_2 = "["
  L4_2 = L6_1
  L5_2 = "] change network state: "
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
  A0_2._is_online = L1_2
end

L5_1.update_network_state = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_online
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_active
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.is_gathered
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        L1_2 = A0_2._top_exec
        if L1_2 then
          L1_2 = A0_2._top_exec
          L2_2 = A0_2._ctx
          L3_2 = L2_2
          L2_2 = L2_2.server_time
          L2_2 = L2_2(L3_2)
          if L1_2 <= L2_2 then
            return
          end
        end
        L2_2 = A0_2
        L1_2 = A0_2.check_gathered
        L1_2 = L1_2(L2_2)
        A0_2._need_top = L1_2
        L1_2 = A0_2._ctx
        L2_2 = L1_2
        L1_2 = L1_2.server_time
        L1_2 = L1_2(L2_2)
        L2_2 = L7_1
        L1_2 = L1_2 + L2_2
        A0_2._top_exec = L1_2
      end
    end
  end
end

L5_1.process_online_status = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = L1_1.open_guild_boss_chest
  L4_2 = {}
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = A0_2._ctx
    L6_2 = L4_2
    L5_2 = L4_2.execute_drop
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L4_2.guild
      L8_2 = L6_2
      L7_2 = L6_2.get_cached_info
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = {}
      end
      L9_2 = A0_2
      L8_2 = A0_2.calc_active_members
      L8_2 = L8_2(L9_2)
      L9_2 = L2_1.send_stat
      L10_2 = L3_2
      L11_2 = "guild_boss"
      L12_2 = nil
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = A2_2 or L9_2
      if not A2_2 then
        L9_2 = A1_2.chest
      end
      L11_2 = A0_2
      L10_2 = A0_2.animate_open
      L12_2 = L9_2
      L13_2 = L3_2.chest
      L13_2 = L13_2.type
      L14_2 = L3_2.rewards
      L15_2 = L3_2.chest
      L15_2 = L15_2.level
      L16_2 = L5_2
      L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    end
  end
end

L5_1.take_chest_reward = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.get_scale
  L7_2 = L7_2(L8_2)
  L6_2.scale = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.get_absolute_position
  L7_2 = L7_2(L8_2)
  L6_2.chest_pos = L7_2
  L6_2.type = A2_2
  L6_2.league = A4_2
  L8_2 = A1_2
  L7_2 = A1_2.destroy
  L7_2(L8_2)
  L7_2 = L2_1
  L8_2 = L6_2
  L9_2 = {}
  L10_2 = A3_2
  L9_2[1] = L10_2
  L10_2 = A5_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L9_2 = L7_2
  L8_2 = L7_2.show
  L8_2(L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.wait_close
  L8_2(L9_2)
end

L5_1.animate_open = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = require
  L3_2 = "scenes.guild_boss_battle_scene"
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_log
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.set_guild_boss_battle_result
  L5_2 = {}
  L5_2.log = L3_2
  L6_2 = L3_2.result
  L5_2.result_code = L6_2
  L4_2 = L4_2(L5_2)
  L5_2 = L3_1.show
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["guild_expedition.finishing"]
  L6_2.text = L7_2
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._ctx
  L7_2 = L6_2
  L6_2 = L6_2.exec_drop_sync_command
  L8_2 = L4_2
  L6_2, L7_2 = L6_2(L7_2, L8_2)
  L9_2 = L5_2
  L8_2 = L5_2.close
  L8_2(L9_2)
  L8_2 = application
  L8_2 = L8_2.stat
  L9_2 = L8_2
  L8_2 = L8_2.send_event
  L11_2 = A1_2
  L10_2 = A1_2.get_result_status_for_stats
  L12_2 = true
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L0_1.merge
  L12_2 = L2_2.get_stat_data
  L12_2 = L12_2()
  L13_2 = {}
  L14_2 = L3_2.heroes
  L14_2 = #L14_2
  L13_2.count = L14_2
  L14_2 = A0_2._league
  L13_2.k1 = L14_2
  L11_2, L12_2, L13_2, L14_2, L15_2 = L11_2(L12_2, L13_2)
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2 = L4_2.guild_boss_add_souls
  if L8_2 then
    L8_2 = L4_2.guild_boss_add_souls
    L8_2 = L8_2.souls
    L9_2 = L4_2.guild_boss_add_souls
    L9_2 = L9_2.total_souls
    if L8_2 and 0 < L8_2 then
      L11_2 = A0_2
      L10_2 = A0_2.calc_active_members
      L10_2 = L10_2(L11_2)
      L11_2 = L0_1.merge
      L12_2 = L2_2.get_stat_data
      L12_2 = L12_2()
      L13_2 = {}
      L14_2 = A0_2._league
      L13_2.k1 = L14_2
      L14_2 = A0_2._group
      L13_2.k2 = L14_2
      L13_2.item = "boss_soul"
      L13_2.value = L9_2
      L13_2.count = L8_2
      L13_2.count2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = application
      L12_2 = L12_2.stat
      L13_2 = L12_2
      L12_2 = L12_2.send_event
      L14_2 = "gain"
      L15_2 = L11_2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
  L8_2 = {}
  L8_2.log = L3_2
  L9_2 = {}
  L10_2 = L3_2.result
  L9_2.code = L10_2
  L11_2 = A1_2
  L10_2 = A1_2.get_stars
  L10_2 = L10_2(L11_2)
  L9_2.stars = L10_2
  L8_2.result = L9_2
  L9_2 = L0_1.copy
  L10_2 = A0_2._ctx
  L11_2 = L10_2
  L10_2 = L10_2.get_me
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L10_2(L11_2)
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L8_2.player_data = L9_2
  L9_2 = L3_2.boss_config
  L9_2 = L9_2.boss_id
  L10_2 = {}
  L10_2.level = 1
  L11_2 = TRSTR
  L12_2 = "hero."
  L13_2 = L9_2
  L14_2 = ".name"
  L12_2 = L12_2 .. L13_2 .. L14_2
  L11_2 = L11_2[L12_2]
  L10_2.name = L11_2
  L10_2.vip_level = 1
  L11_2 = L4_1.units
  L11_2 = L11_2.by_id
  L11_2 = L11_2[L9_2]
  L11_2 = L11_2.name
  L10_2.avatar = L11_2
  L8_2.opponent_data = L10_2
  L10_2 = L6_2
  L11_2 = L7_2
  L12_2 = L8_2
  return L10_2, L11_2, L12_2
end

L5_1.exec_battle_result = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.is_my_guild
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2 = A0_2._ctx
    L3_2 = L3_2.guild
    if L3_2 then
      L4_2 = L3_2.id
      if L4_2 then
        L4_2 = ipairs
        L5_2 = A1_2
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        for L7_2, L8_2 in L4_2, L5_2, L6_2 do
          L9_2 = L8_2.id
          L10_2 = L3_2.id
          if L9_2 == L10_2 then
            L9_2 = L8_2.boss
            L10_2 = L9_2.place
            A0_2.place = L10_2
            break
          end
        end
    end
    else
      A0_2.place = nil
    end
  elseif A2_2 then
    L3_2 = ipairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L7_2.id
      if L8_2 == A2_2 then
        L8_2 = L7_2.boss
        L9_2 = A0_2.guilds
        L10_2 = L8_2.place
        L9_2[A2_2] = L10_2
      end
    end
  end
end

L5_1.save_data = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.is_my_guild
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = A0_2.place
    return L2_2
  elseif A1_2 then
    L2_2 = A0_2.guilds
    L2_2 = L2_2[A1_2]
    return L2_2
  end
  L2_2 = nil
  return L2_2
end

L5_1.get_place = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.get_place
  L2_2 = L2_2(L3_2)
  if L2_2 and L2_2 <= 3 then
    L4_2 = A0_2
    L3_2 = A0_2.get_model
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.get_last_calculated
    L4_2 = L4_2(L5_2)
    L5_2 = A1_2 or L5_2
    L5_2 = A1_2 and A1_2 > L4_2
    return L5_2
  end
  L3_2 = false
  return L3_2
end

L5_1.wait_challenge_calciulate = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = false
  L3_2 = A0_2._ctx
  L3_2 = L3_2.guild
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      if not A1_2 then
        L2_2 = true
      elseif A1_2 then
        L4_2 = L3_2.id
        if A1_2 == L4_2 then
          L2_2 = true
        end
      end
    end
  end
  return L2_2
end

L5_1.is_my_guild = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.id
      return L2_2
    end
  end
end

L5_1.get_my_guild_id = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._ctx
  L1_2 = L1_2.guild
  L2_2 = 0
  if L1_2 then
    L4_2 = L1_2
    L3_2 = L1_2.get_cached_info
    L3_2 = L3_2(L4_2)
    if not L3_2 then
      L3_2 = {}
    end
    L4_2 = ipairs
    L5_2 = L3_2.members
    if not L5_2 then
      L5_2 = {}
    end
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.guild_boss_action_active
      if L9_2 then
        L9_2 = L8_2.guild_boss_souls
        if 0 < L9_2 then
          L2_2 = L2_2 + 1
        end
      end
    end
  end
  return L2_2
end

L5_1.calc_active_members = L8_1
return L5_1
