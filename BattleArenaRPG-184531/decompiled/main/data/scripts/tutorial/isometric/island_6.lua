local L0_185150, L7_185157 = require, "utils.common"
L0_185150 = L0_185150(L7_185157)
L7_185157 = require
local L7_185157, L2_185152 = L7_185157("tutorial.isometric.base"), "tutorial.isometric.base"
L2_185152 = require
local L2_185152, L3_185153 = L2_185152("ui.scene_manager"), "ui.scene_manager"
L3_185153 = require
local L3_185153, L4_185154 = L3_185153("model.defs"), "model.defs"
L4_185154 = require
L4_185154 = L4_185154("model.constants")
local L5_185155 = L0_185150.class, L7_185157
local L5_185155, L6_185156 = L5_185155(L7_185157), L7_185157
L6_185156 = 6

function L5_185155.start(A0_185158)
  local L1_185159 = L5_185155.baseclass.start, A0_185158
  L1_185159(A0_185158)
  L1_185159 = L2_185152.current_scene
  A0_185158._intro_thread = Sandbox.LuaThread(function()
    L3_185166 = A0_185158
    local L2_185165, L3_185166, L4_185167, L5_185168, L6_185169, L7_185170, L8_185171, L10_185173 = A0_185158.show_tutorial_scene, A0_185158, nil, nil, nil, nil, nil, nil
    L2_185165(L3_185166)
    L2_185165 = L2_185152.current_scene
    L1_185159 = L2_185165
    L2_185165 = L1_185159.battle
    L2_185165 = L2_185165.model
    L3_185166 = L2_185165.main_hero
    L4_185167 = L2_185165.enemy_battle_units
    L4_185167 = L4_185167 or {}
    L5_185168 = L6_185156
    L5_185168 = L4_185167[L5_185168]
    L5_185168 = L5_185168 or {}
    L6_185169 = L2_185165.ally_battle_units
    L6_185169 = L6_185169 or {}
    L7_185170 = L6_185156
    L7_185170 = L6_185169[L7_185170]
    L7_185170 = L7_185170 or {}
    L8_185171 = L7_185170[1]
    L10_185173 = L5_185168[1]
    if L10_185173 then
      L10_185173.tutor_progress_step = 1
      while L3_185166.position[1] < 5800 do
      end
      if L5_185155.activate_task(7) then
      end
      if L5_185155.activate_task(7) then
      end
      L1_185159.lock_by_tutor_dialog = true
      while L10_185173:is_alive() do
      end
      L1_185159 = L2_185152.current_scene
      while L1_185159.name ~= "IsometricTutorialScene" do
        L1_185159 = L2_185152.current_scene
      end
      if L5_185155.activate_task(7) then
      end
      local L15_185178 = L5_185155.activate_task(7), L3_185153.initial_world_heroes.by_no[3] or {}, (L3_185153.initial_world_heroes.by_no[3] or {}).id or 45, A0_185158:play_end_animation(L1_185159, (L3_185153.initial_world_heroes.by_no[3] or {}).id or 45, L8_185171)
      L1_185159.lock_by_tutor_dialog = nil
    end
    while L3_185166.position[2] > -930 or L3_185166.position[1] < 6500 do
    end
    local L12_185175, L13_185176 = L3_185153.initial_world_heroes.by_no[3] or {}, (L3_185153.initial_world_heroes.by_no[3] or {}).id or 45, L2_185165:get_data_to_store(), A0_185158.complete, A0_185158, L2_185165:get_data_to_store()
    local L14_185177 = L2_185165:get_data_to_store(), A0_185158:complete((L2_185165:get_data_to_store()))
  end)
  local L2_185160, L3_185161 = application.thread.AddThread, application.thread, A0_185158._intro_thread
  L2_185160(L3_185161, A0_185158._intro_thread)
  local L4_185162 = A0_185158._intro_thread
end

function L5_185155.play_animation(A0_185179, A1_185180, A2_185181, A3_185182)
  local L4_185183, L5_185184
  L4_185183 = A1_185180.battle
  L4_185183 = L4_185183.model
  L5_185184 = L4_185183.main_hero
  if not L5_185184 or not A2_185181 then
    return
  end
  A1_185180:pause_battle()
  A1_185180:hide_user_gui()
  L5_185184:stop_move()
  L5_185184:do_idle()
  L0_185150.pause(0.5)
  L5_185155.turn_towards(A2_185181, L5_185184)
  if A3_185182 and A3_185182.delegate then
    A3_185182.delegate:start_animation("ult", false)
    A3_185182.delegate:add_animation("Idle", true)
    A3_185182.delegate:make_visible({alpha = 1, time = 0.5})
    L0_185150.pause(0.5)
  end
  local L6_185185 = A1_185180.set_pointer_visible_state, A1_185180, false
  L6_185185(A1_185180, false)
  L6_185185 = A2_185181.def
  L6_185185 = L6_185185.id
  A1_185180.npc_battle_dialog._top_panel.visible = false
  A1_185180.battle.tutorial_move = true
  A1_185180.battle:move_camera_to(A2_185181.position, 0.5, L5_185155.ease_in_out)
  A1_185180.battle:dark_fade(0.6, 1)
  local L11_185190 = A1_185180.npc_battle_dialog.show, A1_185180.npc_battle_dialog, {
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185184
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_2",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_45_5",
      enemy_unit_name = "unit_50_2",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.45.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_4"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185182
    }
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.1.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L5_185184
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_2",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }
  local L16_185195 = A1_185180.npc_battle_dialog, {
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185184
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_2",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_45_5",
      enemy_unit_name = "unit_50_2",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.45.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_4"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185182
    }
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.1.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L5_185184
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_2",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }, "#ffc548", TRSTR, "hero.", L6_185185, ".name"
  local L17_185196 = {
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_1",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185184
    },
    {
      hero_unit_name = "unit_1_5",
      enemy_unit_name = "unit_50_2",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A2_185181
    },
    {
      hero_unit_name = "unit_45_5",
      enemy_unit_name = "unit_50_2",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.45.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_4"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185182
    }
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_1"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_1",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.1.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_2"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L5_185184
  }, {
    hero_unit_name = "unit_1_5",
    enemy_unit_name = "unit_50_2",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. L6_185185 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_3"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A2_185181
  }, "#ffc548", TRSTR, "hero." .. L6_185185 .. ".name"
  L11_185190(L16_185195, L17_185196)
  L11_185190 = A1_185180.npc_battle_dialog
  L16_185195 = L11_185190
  L11_185190 = L11_185190.wait_close
  L11_185190(L16_185195)
  L11_185190 = A1_185180.battle
  L16_185195 = L11_185190
  L11_185190 = L11_185190.dark_unfade
  L17_185196 = 1
  L11_185190(L16_185195, L17_185196)
  L11_185190 = A1_185180.battle
  L16_185195 = L11_185190
  L11_185190 = L11_185190.move_camera_to
  L17_185196 = L5_185184.position
  L11_185190(L16_185195, L17_185196, 0.5, L5_185155.ease_in_out)
  L11_185190 = A1_185180.battle
  L11_185190.tutorial_move = false
  L16_185195 = A1_185180
  L11_185190 = A1_185180.show_user_gui
  L11_185190(L16_185195)
  L16_185195 = A1_185180
  L11_185190 = A1_185180.set_pointer_visible_state
  L17_185196 = true
  L11_185190(L16_185195, L17_185196)
  L11_185190 = L5_185155.activate_task
  L16_185195 = 7
  L11_185190(L16_185195)
  L16_185195 = L5_185184
  L11_185190 = L5_185184.stop_move
  L11_185190(L16_185195)
  L16_185195 = A1_185180
  L11_185190 = A1_185180.end_pause_battle
  L11_185190(L16_185195)
end

function L5_185155.play_end_animation(A0_185197, A1_185198, A2_185199, A3_185200)
  local L4_185201, L5_185202
  L4_185201 = A1_185198.battle
  L4_185201 = L4_185201.model
  L5_185202 = L4_185201.main_hero
  if not L5_185202 then
    return
  end
  A1_185198:pause_battle()
  A1_185198:hide_user_gui(true)
  local L6_185203 = A0_185197.add_ally_unit, A0_185197, {
    id = 2,
    island_id = L6_185156,
    position = {
      L5_185202.position[1] - 70,
      L5_185202.position[2] + 50
    }
  }
  L6_185203 = L6_185203(A0_185197, {
    id = 2,
    island_id = L6_185156,
    position = {
      L5_185202.position[1] - 70,
      L5_185202.position[2] + 50
    }
  }, A1_185198.battle.model)
  L6_185203.delegate:make_visible({alpha = 1, time = 1})
  L6_185203.direction = -1
  L5_185202:do_idle()
  L5_185155.turn_towards(A3_185200, L5_185202)
  L6_185203.direction = L5_185202.direction
  A1_185198:set_pointer_visible_state(false)
  A1_185198.battle:dark_fade(0.6, 1)
  A1_185198.npc_battle_dialog._top_panel.visible = false
  local L17_185214 = A1_185198.npc_battle_dialog.show, A1_185198.npc_battle_dialog, {
    {
      hero_unit_name = "unit_1_6",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_5"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185202
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.2.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_6"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L6_185203
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_7"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_6",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_8"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    }
  }, {
    hero_unit_name = "unit_1_6",
    enemy_unit_name = "unit_45_4",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.1.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_5"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L5_185202
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_4",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.2.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_6"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L6_185203
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_4",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_7"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A3_185200
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_6",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_8"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A3_185200
  }, "#ffc548", TRSTR, "hero.", A2_185199, ".name"
  local L18_185215 = A1_185198.npc_battle_dialog, {
    {
      hero_unit_name = "unit_1_6",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_5"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185202
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.2.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_6"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L6_185203
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_7"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_6",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_8"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    }
  }, {
    hero_unit_name = "unit_1_6",
    enemy_unit_name = "unit_45_4",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.1.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_5"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L5_185202
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_4",
    is_hero = true,
    name = "#ffc548" .. TRSTR["hero.2.name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_6"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = L6_185203
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_4",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_7"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A3_185200
  }, {
    hero_unit_name = "unit_2_5",
    enemy_unit_name = "unit_45_6",
    is_hero = false,
    name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
    text = TRSTR["isometric_tutor.island_6.npc_dialog_8"],
    art_path = "gamedata/art/isometric_tutorial/npc/",
    speaker = A3_185200
  }, "#ffc548", TRSTR, "hero." .. A2_185199 .. ".name"
  L17_185214(L18_185215, {
    {
      hero_unit_name = "unit_1_6",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.1.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_5"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L5_185202
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = true,
      name = "#ffc548" .. TRSTR["hero.2.name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_6"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = L6_185203
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_4",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_7"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    },
    {
      hero_unit_name = "unit_2_5",
      enemy_unit_name = "unit_45_6",
      is_hero = false,
      name = "#ffc548" .. TRSTR["hero." .. A2_185199 .. ".name"],
      text = TRSTR["isometric_tutor.island_6.npc_dialog_8"],
      art_path = "gamedata/art/isometric_tutorial/npc/",
      speaker = A3_185200
    }
  })
  L17_185214 = A1_185198.npc_battle_dialog
  L18_185215 = L17_185214
  L17_185214 = L17_185214.wait_close
  L17_185214(L18_185215)
  L17_185214 = A1_185198.battle
  L18_185215 = L17_185214
  L17_185214 = L17_185214.dark_unfade
  L17_185214(L18_185215, 1)
  L18_185215 = A1_185198
  L17_185214 = A1_185198.show_user_gui
  L17_185214(L18_185215)
  L18_185215 = A1_185198
  L17_185214 = A1_185198.set_pointer_visible_state
  L17_185214(L18_185215, true)
  L17_185214 = require
  L18_185215 = "window.new_hero_modal"
  L17_185214 = L17_185214(L18_185215)
  L18_185215 = require
  L18_185215 = L18_185215("client.context")
  L18_185215 = L18_185215.instance
  local L9_185206 = L18_185215.model.heroes[45]:dump()
  local L10_185207 = L17_185214, L9_185206
  L10_185207 = L10_185207(L9_185206, true)
  L10_185207:show()
  L10_185207:wait_close()
  A1_185198:end_pause_battle()
  L5_185202:stop_move()
  if A3_185200 then
    if A3_185200.delegate then
      A3_185200.is_death_with_effect = true
      A3_185200.delegate:make_visible({
        alpha = 0,
        time = 1,
        end_function = function()
          A3_185200:do_die()
          local L1_185216 = A3_185200.do_die
        end
      })
    else
      A3_185200:do_die()
    end
  end
  local L11_185208, L12_185209 = L6_185203.delegate.make_visible, L6_185203.delegate, {alpha = 0, time = 1}
  L11_185208(L12_185209, {alpha = 0, time = 1})
  local L13_185210 = {alpha = 0, time = 1}
end

function L5_185155.wait_battle(A0_185217, A1_185218, A2_185219)
  local L3_185220
  L3_185220 = L2_185152.current_scene
  ::lbl_2::
  if L3_185220.name ~= "IsometricTutorialNormalBS" then
    coroutine.yield()
    local L4_185221 = coroutine.yield
    L3_185220 = L2_185152.current_scene
    goto lbl_2
  end
  L4_185221 = L3_185220.battle
  L4_185221 = L4_185221.model
  ::lbl_12::
  local L6_185223 = L4_185221:is_playing()
  if L6_185223 then
    L6_185223 = coroutine
    L6_185223 = L6_185223.yield
    L6_185223()
    goto lbl_12
  end
  L6_185223 = L4_185221.result_code
  if L6_185223 and L6_185223 == L4_185154.battle_result_code.win then
    A1_185218.position = {
      A2_185219.position[1],
      A2_185219.position[2]
    }
    local L7_185224 = L6_185223 and L6_185223 == L4_185154.battle_result_code.win, A1_185218:stop_move()
    local L10_185227 = A1_185218.battle.delegate, A1_185218.battle.delegate.set_camera_offset, A1_185218.battle.delegate, -A1_185218.position[1]
    local L11_185228 = A1_185218.battle.delegate.set_camera_offset, A1_185218.battle.delegate, -A1_185218.position[1], -A1_185218.position[2]
    L11_185228(A1_185218.battle.delegate, -A1_185218.position[1], -A1_185218.position[2])
    L10_185227.force_camera = true
    L11_185228 = L10_185227.update_camera
    L11_185228(L10_185227)
  end
  return L7_185224
end

function L5_185155.get_progress_data(A0_185229, A1_185230)
  local L2_185231, L3_185232
  L2_185231 = {}
  L3_185232 = L6_185156
  L2_185231.island_id = L3_185232
  return L2_185231
end

return L5_185155
