local L0_184381 = require, "utils.common"
local L0_184381, L1_184382 = L0_184381("utils.common"), "utils.common"
L1_184382 = require
local L1_184382, L2_184383 = L1_184382("ui.scene_manager"), "ui.scene_manager"
L2_184383 = require
local L2_184383, L3_184384 = L2_184383("ui.tutorial_fader"), "ui.tutorial_fader"
L3_184384 = require
local L3_184384, L4_184385 = L3_184384("tutorial.base_stage"), "tutorial.base_stage"
L4_184385 = require
local L4_184385, L5_184386 = L4_184385("client.context"), "client.context"
L5_184386 = require
L5_184386 = L5_184386("model.defs")
local L6_184387 = L0_184381.class, L3_184384
local L6_184387, L7_184388 = L6_184387(L3_184384), L3_184384

function L7_184388(A0_184389, A1_184390)
  L6_184387.baseclass._init(A0_184389)
  local L3_184391 = L6_184387.baseclass._init
  A0_184389._params = A1_184390
  A0_184389._scene = "CampaignScene"
end

L6_184387._init = L7_184388

function L7_184388(A0_184392, A1_184393)
  local L2_184394 = L6_184387.baseclass.check_start, A0_184392
  L2_184394 = L2_184394(A0_184392, A1_184393)
  if L2_184394 then
    L2_184394 = A1_184393.model
    L2_184394 = L2_184394.minigame_towers
    local L3_184395 = L2_184394.get_tower_data, L2_184394, A0_184392._params
    L3_184395 = L3_184395(L2_184394, A0_184392._params.tower_field_id)
    local L4_184396, L5_184397 = A1_184393.available:get_user_campaign_stars(), A1_184393.available
    L5_184397 = L3_184395.need_stars
    L5_184397 = L4_184396 >= L5_184397
    return L5_184397
  end
  L2_184394 = false
  return L2_184394
end

L6_184387.check_start = L7_184388

function L7_184388(A0_184398)
  local L3_184401 = L6_184387.baseclass.start
  L3_184401(A0_184398)
  L3_184401 = A0_184398.thread
  L3_184401 = L3_184401.AddThread
  local L2_184400 = L3_184401, function()
    local L0_184402
    L0_184402 = L1_184382.current_scene
    local L1_184403 = L0_184402.lock_buttons, L0_184402, true
    L1_184403(L0_184402, true)
    L1_184403 = A0_184398._params
    L1_184403 = L1_184403.tower_field_id
    L0_184402:animate_enable_minigame_tower(L1_184403)
    local L2_184404 = A0_184398.show_battle_dialog, A0_184398, {
      text = TRSTR["minigame_tower.tutorial.map_building_enabled"]
    }
    L2_184404(A0_184398, {
      text = TRSTR["minigame_tower.tutorial.map_building_enabled"]
    })
    L2_184404 = L0_184402.map
    local L6_184408 = L4_184385.instance.advisor.make_rect_advice, L4_184385.instance.advisor, L2_184404, L1_184403, true
    L6_184408(L4_184385.instance.advisor, L2_184404, L1_184403, true)
    local L7_184409 = L4_184385.instance.advisor
    L6_184408 = L4_184385.instance
    L6_184408 = L6_184408.advisor
    L7_184409 = L6_184408
    L6_184408 = L6_184408.wait_hole
    L6_184408(L7_184409)
    L6_184408 = A0_184398.npc_battle_dialog
    L7_184409 = L6_184408
    L6_184408 = L6_184408.wait_close
    L6_184408(L7_184409)
    L6_184408 = L4_184385.instance
    L6_184408 = L6_184408.advisor
    L7_184409 = L6_184408
    L6_184408 = L6_184408.close
    L6_184408(L7_184409)
    L2_184404.disable_manual_scroll = false
    L7_184409 = L2_184404
    L6_184408 = L2_184404.find_building
    L6_184408 = L6_184408(L7_184409, L1_184403)
    L7_184409 = L6_184408.on_click
    L7_184409(L6_184408)
    L7_184409 = A0_184398
    L7_184409 = L7_184409.complete
    L7_184409(L7_184409)
    local L5_184407 = L7_184409
  end
  L3_184401(L2_184400, function()
    local L0_184402
    L0_184402 = L1_184382.current_scene
    local L1_184403 = L0_184402.lock_buttons, L0_184402, true
    L1_184403(L0_184402, true)
    L1_184403 = A0_184398._params
    L1_184403 = L1_184403.tower_field_id
    L0_184402:animate_enable_minigame_tower(L1_184403)
    local L2_184404 = A0_184398.show_battle_dialog, A0_184398, {
      text = TRSTR["minigame_tower.tutorial.map_building_enabled"]
    }
    L2_184404(A0_184398, {
      text = TRSTR["minigame_tower.tutorial.map_building_enabled"]
    })
    L2_184404 = L0_184402.map
    local L6_184408 = L4_184385.instance.advisor.make_rect_advice, L4_184385.instance.advisor, L2_184404, L1_184403, true
    L6_184408(L4_184385.instance.advisor, L2_184404, L1_184403, true)
    local L7_184409 = L4_184385.instance.advisor
    L6_184408 = L4_184385.instance
    L6_184408 = L6_184408.advisor
    L7_184409 = L6_184408
    L6_184408 = L6_184408.wait_hole
    L6_184408(L7_184409)
    L6_184408 = A0_184398.npc_battle_dialog
    L7_184409 = L6_184408
    L6_184408 = L6_184408.wait_close
    L6_184408(L7_184409)
    L6_184408 = L4_184385.instance
    L6_184408 = L6_184408.advisor
    L7_184409 = L6_184408
    L6_184408 = L6_184408.close
    L6_184408(L7_184409)
    L2_184404.disable_manual_scroll = false
    L7_184409 = L2_184404
    L6_184408 = L2_184404.find_building
    L6_184408 = L6_184408(L7_184409, L1_184403)
    L7_184409 = L6_184408.on_click
    L7_184409(L6_184408)
    L7_184409 = A0_184398
    L7_184409 = L7_184409.complete
    L7_184409(L7_184409)
    local L5_184407 = L7_184409
  end)
end

L6_184387.start = L7_184388

function L7_184388(A0_184410, A1_184411)
  local L2_184412, L3_184413
  L2_184412 = {}
  local L3_184413, L6_184416 = {}, nil
  L6_184416 = L4_184385.instance
  L6_184416 = L6_184416.model
  L6_184416 = L6_184416.heroes
  L6_184416 = L6_184416[1]
  L6_184416 = L6_184416.dump
  local L6_184416, L5_184415 = L6_184416(L6_184416), L6_184416
  L5_184415 = L6_184416.active_skin
  if L5_184415 then
    L5_184415 = L5_184386.skins
    L5_184415 = L5_184415.by_id
    L5_184415 = L5_184415[L6_184416.active_skin]
    if L5_184415 then
      goto lbl_19
    end
  end
  L5_184415 = nil
  ::lbl_19::
  L3_184413.hero_unit_name = L5_184415 and L5_184415.icon or "HeroThunder"
  L3_184413.text = A1_184411.text
  L3_184413.name = TRSTR["hero.1.name"]
  L3_184413.is_hero = true
  L2_184412[1] = L3_184413
  return L2_184412
end

L6_184387.parse_dialog_data = L7_184388

function L7_184388(A0_184417, A1_184418)
  if not A0_184417.npc_battle_dialog then
    local L6_184423 = require("battle.battle_dialog"), MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], require("battle.battle_dialog"), MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_184417.scene, nil
    local L7_184424 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], require("battle.battle_dialog")(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_184417.scene, nil)
    A0_184417.npc_battle_dialog = require("battle.battle_dialog")(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_184417.scene, nil)
  end
  L7_184424 = A0_184417
  L6_184423 = A0_184417.parse_dialog_data
  L6_184423 = L6_184423(L7_184424, A1_184418)
  L7_184424 = A0_184417.npc_battle_dialog
  L7_184424 = L7_184424.show
  local L4_184421 = L7_184424, L6_184423
  L7_184424(L4_184421, L6_184423)
  local L5_184422 = L6_184423
end

L6_184387.show_battle_dialog = L7_184388
return L6_184387
