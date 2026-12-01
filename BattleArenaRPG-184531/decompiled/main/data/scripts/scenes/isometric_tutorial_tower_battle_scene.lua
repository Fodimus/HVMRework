local L0_178994, L7_179001 = require, "utils.common"
L0_178994 = L0_178994(L7_179001)
L7_179001 = require
local L7_179001, L2_178996 = L7_179001("model.commands"), "model.commands"
L2_178996 = require
local L2_178996, L3_178997 = L2_178996("client.utils"), "client.utils"
L3_178997 = require
local L3_178997, L4_178998 = L3_178997("client.context"), "client.context"
L4_178998 = require
local L4_178998, L5_178999 = L4_178998("isometric_battle.tutorial.minigame_tower_battle"), "isometric_battle.tutorial.minigame_tower_battle"
L5_178999 = require
local L5_178999, L6_179000 = L5_178999("window.minigame_tower.tutorial_chest_opening_modal"), "window.minigame_tower.tutorial_chest_opening_modal"
L6_179000 = L0_178994.class
local L8_179002 = require("scenes.minigame_tower_scene")
L6_179000 = L6_179000(L8_179002, require("scenes.minigame_tower_scene"))
L6_179000.name = "IsometricTutorialTowerScene"
L8_179002 = "isometric_tutorial_tower"

function L6_179000.process_events(A0_179003, A1_179004)
  if A1_179004 and A1_179004.world_change then
    return
  end
  local L2_179005 = L6_179000.baseclass.process_events, A0_179003
  local L3_179006 = A0_179003, A1_179004
  L2_179005(L3_179006, A1_179004)
  local L4_179007 = A1_179004
end

function L6_179000.present(A0_179008, A1_179009)
  L6_179000.baseclass.present(A0_179008, A1_179009)
  local L4_179011 = L6_179000.baseclass.present
  L4_179011 = A1_179009.parent_battle
  A0_179008.parent_battle = L4_179011
  L4_179011 = A1_179009.tower_poi
  A0_179008.tower_poi = L4_179011
  L4_179011 = A0_179008.tower_model
  L4_179011 = L4_179011(A0_179008)
  L4_179011 = L4_179011.on_tower_battle_start
  L4_179011(L4_179011)
end

function L6_179000.tower_model(A0_179012)
  local L1_179013
  L1_179013 = L3_178997.instance
  L1_179013 = L1_179013.isometric_tutorial
  L1_179013 = L1_179013.tower_context
  return L1_179013
end

function L6_179000.get_tower_data(A0_179014)
  local L1_179015, L2_179016
  L1_179015 = A0_179014._tower_id
  L2_179016 = A0_179014._stage
  return L1_179015, L2_179016
end

function L6_179000.get_battle_data(A0_179017)
  local L2_179018, L3_179019 = L3_178997.instance.isometric_tutorial.tower_context, L3_178997.instance.isometric_tutorial.tower_context.get_battle_data, L3_178997.instance.isometric_tutorial.tower_context, A0_179017._tower_id
  do return L3_179019(L3_178997.instance.isometric_tutorial.tower_context, A0_179017._tower_id) end
  local L4_179020 = L3_178997.instance.isometric_tutorial.tower_context
end

function L6_179000.create_battle(A0_179021)
  A0_179021.battle = L4_178998(A0_179021)
  A0_179021.battle:update_battle_data()
  local L2_179022 = A0_179021.battle.present, A0_179021.battle, A0_179021.root_container
  L2_179022(A0_179021.battle, A0_179021.root_container)
  local L3_179023 = A0_179021.battle
end

function L6_179000.complete_room(A0_179024, A1_179025)
  local L2_179026 = A0_179024:tower_model()
  if L2_179026:room_completed(A1_179025) then
    return
  end
  L2_179026:attack_room(A1_179025)
  local L5_179028 = L2_179026.attack_room
  L5_179028 = A0_179024.battle
  L5_179028 = L5_179028.update_battle_data
  L5_179028(L5_179028)
end

function L6_179000.tutorial_room(A0_179029)
  local L1_179030, L2_179031
  L1_179030 = 4
  L2_179031 = A0_179029.battle
  L2_179031 = L2_179031.tower
  L2_179031 = L2_179031.rooms
  L2_179031 = L2_179031[L1_179030]
  if L2_179031 then
    L2_179031 = true
    return L2_179031
  end
end

function L6_179000.prepare_start_tutorial(A0_179032)
  local L3_179035 = A0_179032:tutorial_room()
  if not L3_179035 then
    return
  end
  L3_179035 = A0_179032.start_thread
  local L2_179034 = A0_179032, function()
    A0_179032:lock(true)
    A0_179032:hide_attack_btns()
    A0_179032:show_tower_top()
    local L0_179036 = A0_179032.start_animation_view, A0_179032, false
    L0_179036 = L0_179036(A0_179032, false)
    while not L0_179036.Completed do
      coroutine.yield()
    end
    local L1_179037, L2_179038 = A0_179032.lock, A0_179032, false
    L1_179037(L2_179038, false)
    local L3_179039 = false
  end
  L3_179035(L2_179034, function()
    A0_179032:lock(true)
    A0_179032:hide_attack_btns()
    A0_179032:show_tower_top()
    local L0_179036 = A0_179032.start_animation_view, A0_179032, false
    L0_179036 = L0_179036(A0_179032, false)
    while not L0_179036.Completed do
      coroutine.yield()
    end
    local L1_179037, L2_179038 = A0_179032.lock, A0_179032, false
    L1_179037(L2_179038, false)
    local L3_179039 = false
  end)
end

function L6_179000.open_chest(A0_179040)
  local L5_179045 = A0_179040.chest_opened
  if A0_179040.chest_opened then
    return
  end
  A0_179040.chest_opened = true
  L5_179045 = log
  L5_179045 = L5_179045.info
  L5_179045(L7_179001, "open_chest")
  L5_179045 = A0_179040.battle
  L5_179045 = L5_179045.tower
  L5_179045 = L5_179045.chest_delegate
  local L5_179045, L2_179042 = L5_179045(L5_179045), L5_179045
  L2_179042 = L3_178997.instance
  local L3_179043, L4_179044 = application.thread.AddThread, application.thread, function()
    local L8_179054 = L0_178994.pause, 0.5
    L8_179054(0.5)
    L8_179054 = A0_179040
    L8_179054 = L8_179054.create_complete_command
    L8_179054 = L8_179054(L8_179054)
    local L1_179047 = L2_179042.execute_drop, L2_179042, L8_179054
    L1_179047 = L1_179047(L2_179042, L8_179054)
    if not L1_179047 or not L8_179054.rewards then
      if L1_179047 then
        L1_179047:free()
      end
      A0_179040.chest_opened = false
      local L2_179048 = log.error, L7_179001
      L2_179048(L7_179001, "open_chest_failed")
      return
    end
    L2_179048 = {L3_179049}
    local L3_179049 = "isometric_tutorial_tower_chest", A0_179040._tower_id
    L2_179048.k1 = A0_179040._tower_id
    L2_179048.k2 = A0_179040._stage + 1
    L3_179049 = L2_178996.stat_rewards
    L3_179049(L8_179054.rewards, L2_179048)
    L3_179049 = {}
    L3_179049.scale = 0.17
    L3_179049.final_scale = 0.3
    L3_179049.chest_pos = L1_179041.position
    L3_179049.type = "minigame_tower_chest"
    L1_179041.hide()
    table.insert(L8_179054.rewards, {type = "tower_key", amount = 1})
    local L4_179050 = L5_178999, L3_179049
    L4_179050 = L4_179050(L3_179049, {
      L8_179054.rewards
    }, L1_179047)
    L4_179050:show()
    L4_179050:wait_close()
    local L5_179051, L6_179052 = A0_179040.pop, A0_179040, {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    }
    L5_179051(L6_179052, {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    })
    local L7_179053 = {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    }
  end
  L3_179043(L4_179044, function()
    local L8_179054 = L0_178994.pause, 0.5
    L8_179054(0.5)
    L8_179054 = A0_179040
    L8_179054 = L8_179054.create_complete_command
    L8_179054 = L8_179054(L8_179054)
    local L1_179047 = L2_179042.execute_drop, L2_179042, L8_179054
    L1_179047 = L1_179047(L2_179042, L8_179054)
    if not L1_179047 or not L8_179054.rewards then
      if L1_179047 then
        L1_179047:free()
      end
      A0_179040.chest_opened = false
      local L2_179048 = log.error, L7_179001
      L2_179048(L7_179001, "open_chest_failed")
      return
    end
    L2_179048 = {L3_179049}
    local L3_179049 = "isometric_tutorial_tower_chest", A0_179040._tower_id
    L2_179048.k1 = A0_179040._tower_id
    L2_179048.k2 = A0_179040._stage + 1
    L3_179049 = L2_178996.stat_rewards
    L3_179049(L8_179054.rewards, L2_179048)
    L3_179049 = {}
    L3_179049.scale = 0.17
    L3_179049.final_scale = 0.3
    L3_179049.chest_pos = L1_179041.position
    L3_179049.type = "minigame_tower_chest"
    L1_179041.hide()
    table.insert(L8_179054.rewards, {type = "tower_key", amount = 1})
    local L4_179050 = L5_178999, L3_179049
    L4_179050 = L4_179050(L3_179049, {
      L8_179054.rewards
    }, L1_179047)
    L4_179050:show()
    L4_179050:wait_close()
    local L5_179051, L6_179052 = A0_179040.pop, A0_179040, {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    }
    L5_179051(L6_179052, {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    })
    local L7_179053 = {
      battle = A0_179040.parent_battle,
      battle_type = "battle_tower",
      finished = true,
      tower_poi = A0_179040.tower_poi
    }
  end)
end

function L6_179000.create_complete_command(A0_179055)
  local L1_179056, L2_179057
  L1_179056 = {}
  L2_179057 = nil
  if A0_179055.parent_battle and A0_179055.parent_battle.model then
    L1_179056 = A0_179055.parent_battle.model:get_data_to_store()
    local L3_179058 = A0_179055:tower_model()
    local L6_179061 = L3_179058:stage_def(), L3_179058.hero_attack_data, L3_179058, L3_179058:stage_def()
    local L7_179062 = L3_179058:hero_attack_data((L3_179058:stage_def()))
    L2_179057 = L7_179062
  end
  L3_179058 = {}
  L3_179058.type = "tower_battle_complete"
  L6_179061 = A0_179055._tower_id
  L3_179058.battle_id = L6_179061
  L6_179061 = L1_179056.killed_monsters
  L3_179058.killed_monsters = L6_179061
  L6_179061 = L1_179056.killed_battle_monsters
  L3_179058.killed_battle_monsters = L6_179061
  L6_179061 = L1_179056.chests_collected
  L3_179058.chests_collected = L6_179061
  L3_179058.hp = L2_179057
  L6_179061 = L1_178995.isometric_tutorial_complete
  L7_179062 = {}
  L7_179062.line = "intro"
  L7_179062.stage = 0
  L7_179062.progress = L3_179058
  L6_179061 = L6_179061(L7_179062)
  return L6_179061
end

function L6_179000.close_scene(A0_179063)
  local L1_179064, L2_179065 = A0_179063.pop, A0_179063, {
    battle = A0_179063.parent_battle,
    battle_type = "battle_tower",
    finished = false,
    tower_poi = A0_179063.tower_poi
  }
  local L4_179067 = {
    battle = A0_179063.parent_battle,
    battle_type = "battle_tower",
    finished = false,
    tower_poi = A0_179063.tower_poi
  }
  L1_179064(L2_179065, L4_179067)
end

return L6_179000
