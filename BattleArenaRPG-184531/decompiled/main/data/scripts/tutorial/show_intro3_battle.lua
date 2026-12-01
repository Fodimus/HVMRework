local L0_186429, L5_186434 = require, "client.mr_stat"
L0_186429 = L0_186429(L5_186434)
L5_186434 = require
local L5_186434, L2_186431 = L5_186434("utils.common"), "utils.common"
L2_186431 = require
local L2_186431, L3_186432 = L2_186431("ui.scene_manager"), "ui.scene_manager"
L3_186432 = require
local L3_186432, L4_186433 = L3_186432("ui.alpha_fade"), "ui.alpha_fade"
L4_186433 = {}
L4_186433.layout = "ui/tutorial/intro_cut_scene.layout"
L4_186433.background = "gamedata/art/tutorial2/bg_main"
L4_186433.scenario = "scripts/tutorial/intro_cut.lua"
L4_186433.paralax = {
  {
    "gamedata/art/tutorial2/bg_paralax_far",
    layer = "bg",
    order = -100,
    name = "far"
  },
  {
    "gamedata/art/tutorial2/bg_paralax_near",
    layer = "bg",
    order = -50,
    name = "near"
  },
  {
    "gamedata/art/tutorial2/bg_paralax_front",
    name = "front",
    order = 500,
    layer = "camera",
    pos_y = 601,
    dublicate_mirror = true
  }
}
local L9_186438 = {
  {
    name = "door",
    image = "gamedata/art/tutorial2/door.nxi",
    layer = "bg",
    order = 50,
    position = {2295, 25}
  },
  {
    name = "door_top",
    image = "gamedata/art/tutorial2/door_top.nxi",
    layer = "camera",
    order = 300,
    position = {1983}
  }
}
L4_186433.objects = L9_186438
L9_186438 = L5_186434.class
L9_186438 = L9_186438(require("scenes.battle_cut_scene"))
L9_186438.name = "IntroCutScene"

function L9_186438.present(A0_186439, ...)
  L5_186434.baseclass.present(A0_186439, L4_186433)
  local L1_186440 = A0_186439.gui.findWidget, A0_186439.gui, "cinema_top"
  L1_186440 = L1_186440(A0_186439.gui, "cinema_top")
  local L2_186441 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), "ui/tutorial/skip.layout"
  local L2_186441, L6_186445 = L2_186441(MyGUI.LayoutManager.getInstancePtr(), "ui/tutorial/skip.layout", "", L1_186440), MyGUI.LayoutManager.getInstancePtr()
  L2_186441 = L2_186441[1]
  L6_186445 = {
    L1_186440.width - L2_186441.width - 3,
    3
  }
  L2_186441.position = L6_186445
  L6_186445 = L2_186441.findWidget
  L6_186445 = L6_186445(L2_186441, "skip_button")
  L6_186445 = L6_186445.eventMouseButtonClick
  L6_186445(L6_186445, function()
    local L0_186446 = require, "client.context"
    L0_186446 = L0_186446("client.context")
    L0_186446 = L0_186446.instance
    if L0_186446:execute(require("model.commands").tutorial_complete({line = "intro", stage = 100})) then
      local L3_186449 = application.stat.send_event, application.stat, "tutorial", {"intro", k1 = "skip"}
      local L5_186451 = application.stat
      L3_186449(L5_186451, "tutorial", {"intro", k1 = "skip"})
      L3_186449 = application
      L3_186449 = L3_186449.app
      L5_186451 = L3_186449
      L3_186449 = L3_186449.Restart
      L3_186449(L5_186451)
    end
  end)
  L6_186445 = L3_186432
  local L6_186445, L4_186443 = L6_186445(L2_186441), L2_186441
  A0_186439._skip_fader = L6_186445
  A0_186439._need_skip = true
end

function L9_186438.show_cinema_borders(A0_186452, ...)
  L5_186434.baseclass.show_cinema_borders(A0_186452, ...)
  if A0_186452._need_skip then
    A0_186452._skip_fader:show()
    local L1_186453, L2_186454 = A0_186452._skip_fader.show, A0_186452._skip_fader
  end
end

function L9_186438.hide_cinema_borders(A0_186455, ...)
  L5_186434.baseclass.hide_cinema_borders(A0_186455, ...)
  A0_186455._skip_fader:hide()
  local L1_186456, L2_186457 = A0_186455._skip_fader.hide, A0_186455._skip_fader
  A0_186455._need_skip = false
end

L2_186431:register_scene(L9_186438)
local L7_186436 = require("tutorial.base_stage"), L5_186434.class, require("tutorial.base_stage")
local L8_186437 = L5_186434.class((require("tutorial.base_stage")))

function L8_186437._init(A0_186458)
  L7_186436.baseclass._init(A0_186458)
  local L2_186459 = L7_186436.baseclass._init
end

function L8_186437.check_start(A0_186460, A1_186461)
  local L3_186462 = L7_186436.baseclass.check_start, A0_186460, A1_186461
  do return L3_186462(A0_186460, A1_186461) end
  local L4_186463 = A0_186460
end

function L8_186437.start(A0_186464)
  L0_186429:stat_tutorial_start()
  L7_186436.baseclass.start(A0_186464)
  A0_186464.scene = L2_186431:present("IntroCutScene")
  local L5_186469 = application.stat.send_event
  L5_186469(application.stat, "tutorial", {"intro", k1 = "start"})
  L5_186469 = Sandbox
  L5_186469 = L5_186469.LuaThread
  L5_186469 = L5_186469(function()
    A0_186464.scene:wait_complete()
    A0_186464.scene:pop()
    A0_186464:complete()
    local L0_186470, L1_186471 = A0_186464.complete, A0_186464
  end)
  local L2_186466, L3_186467 = application.thread.AddThread, application.thread, L5_186469
  L2_186466(L3_186467, L5_186469)
  local L4_186468 = L5_186469
end

return L8_186437
