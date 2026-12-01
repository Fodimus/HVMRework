local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.load_ui"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.string"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.battle"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.hero_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.unit_utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "utils.animation"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "utils.time"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.constants"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "client.units_controller"
L12_1 = L12_1(L13_1)
L13_1 = "[tournament-ui]"
L14_1 = {}
L14_1.tickets = "tournament_tickets"
L14_1.energy = "energy"
L14_1.multy_tickets = "tournament_tickets"
L14_1.multy_energy = "energy"
L14_1.champion_tickets = "tournament_tickets"
L14_1.champion_energy = "energy"
L15_1 = L0_1.class
L15_1 = L15_1()

function L16_1(A0_2, A1_2)
  A0_2.parent = A1_2
  A0_2.layout = "ui/tournament/tournament_requested_panel.layout"
  A0_2.hero_layout = "ui/hero_cell/mini.layout"
  A0_2.pet_layout = "ui/pets/mini.layout"
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = assert
  L3_2 = L1_1.loadLayout
  L4_2 = {}
  L5_2 = assert
  L6_2 = A0_2.layout
  L5_2 = L5_2(L6_2)
  L4_2.name = L5_2
  L4_2.parent = A1_2
  L3_2, L4_2, L5_2, L6_2, L7_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  A0_2.root = L2_2
  L2_2 = A0_2.root
  L3_2 = A1_2.size
  L2_2.size = L3_2
  L2_2 = L1_1.bindEvents
  L3_2 = A0_2.root
  L4_2 = A0_2.__index
  L5_2 = A0_2
  L6_2 = nil
  L7_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
  L3_2 = A0_2
  L2_2 = A0_2.setup_wnd
  L2_2(L3_2)
end

L15_1.load_layout = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._setup
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.setup_team
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.setup_info
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.update_info
    L1_2(L2_2)
    L2_2 = A0_2
    L1_2 = A0_2.set_setup
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L15_1.setup_wnd = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.get_heroes
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "units_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.destroyAllChilds
  L4_2(L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "power_line"
  L4_2 = L4_2(L5_2, L6_2)
  if L2_2 then
    L5_2 = next
    L6_2 = L2_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L4_2.visible = true
      L5_2 = L6_1.sort_hero_list
      L6_2 = L2_2
      L5_2(L6_2)
      L5_2 = L12_1.setup_units_panel
      L6_2 = {}
      L6_2.container = L3_2
      L6_2.units = L2_2
      L7_2 = A0_2.hero_layout
      L6_2.hero_layout = L7_2
      L7_2 = A0_2.pet_layout
      L6_2.pet_layout = L7_2
      L7_2 = {}
      L7_2.mirror = false
      L6_2.flags = L7_2
      
      function L7_2(...)
        local L0_3, L1_3, L2_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.setup_hero
        L2_3 = ...
        L0_3(L1_3, L2_3)
      end
      
      L6_2.setup_item = L7_2
      L5_2(L6_2)
      L6_2 = A0_2
      L5_2 = A0_2.calc_power
      L7_2 = L2_2
      L5_2, L6_2 = L5_2(L6_2, L7_2)
      L7_2 = A0_2.root
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "label_power"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L5_1.int_to_string
      L9_2 = math
      L9_2 = L9_2.floor
      L10_2 = L5_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      L8_2 = L8_2(L9_2, L10_2, L11_2)
      L7_2.caption = L8_2
      L7_2 = L4_1.setup_power_percent
      L8_2 = {}
      L8_2.gs = L5_2
      L8_2.max_gs = L6_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_percent"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.label = L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "power_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.progress_w = L9_2
      L7_2(L8_2)
  end
  else
    L5_2 = log
    L5_2 = L5_2.info
    L6_2 = "[tournament] state = requested heroes nill"
    L5_2(L6_2)
  end
end

L15_1.setup_team = L16_1

function L16_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = L12_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L15_1.setup_hero = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.get_team_power
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L3_2 = L12_1.calc_my_squad_max_gs
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L15_1.calc_power = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.tournament
  L3_2 = L1_2
  L2_2 = L1_2.get_active_type_def
  L2_2 = L2_2(L3_2)
  L3_2 = "icon_"
  L4_2 = L2_2.type
  L4_2 = L14_1[L4_2]
  L3_2 = L3_2 .. L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "label_info_1"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = "#{"
  L8_2 = L3_2
  L9_2 = "} "
  L10_2 = TRSTR
  L10_2 = L10_2["tournament.requested_panel.header"]
  L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.setup_find_animation
  L5_2(L6_2)
end

L15_1.setup_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Sandbox
  L1_2 = L1_2.ContainerBlend
  L1_2 = L1_2()
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "animation"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L9_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/animations/tournament_request.nxa"
  L4_2.scale = 0.15
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.add_thread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  A0_2.skeleton = L3_2
  L4_2 = A0_2.skeleton
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Idle"
  L7_2 = 0
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 32
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L3_2.transform
  L5_2.Translate = L4_2
  L6_2 = L1_2
  L5_2 = L1_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
  L2_2.object = L1_2
end

L15_1.setup_find_animation = L16_1

function L16_1(A0_2)
  local L1_2
end

L15_1.update_info = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "search_timer"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.visible
  if L2_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "player_search"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L3_1.instance
    L4_2 = L3_2.model
    L4_2 = L4_2.tournament
    L5_2 = L4_2
    L4_2 = L4_2.get_request_lifetime
    L7_2 = L3_2
    L6_2 = L3_2.server_time
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2)
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
    L5_2 = L2_1.tournament_settings
    L5_2 = L5_2.join_timeout
    if L4_2 <= L5_2 then
      L5_2 = L3_2.tournament
      L6_2 = L5_2
      L5_2 = L5_2.get_players_count
      L5_2 = L5_2(L6_2)
      L6_2 = L2_1.tournament_settings
      L6_2 = L6_2.members
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["tournament.play.wait_timer"]
      L10_2 = L10_1.timediff_tostring
      L11_2 = L4_2
      L10_2 = L10_2(L11_2)
      L8_2.time = L10_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L1_2.caption = L7_2
      L7_2 = L0_1.format
      L8_2 = {}
      L9_2 = TRSTR
      L9_2 = L9_2["tournament.play.find_players"]
      L8_2.count = L5_2
      L8_2.max = L6_2
      L8_2[1] = L9_2
      L7_2 = L7_2(L8_2)
      L2_2.caption = L7_2
    else
      L5_2 = TRSTR
      L5_2 = L5_2["tournament.requested_panel.timeout"]
      L2_2.caption = L5_2
      L5_2 = TRSTR
      L5_2 = L5_2["tournament.requested_panel.timeout_cancel"]
      L1_2.caption = L5_2
    end
  end
end

L15_1.update = L16_1

function L16_1(A0_2)
  local L1_2
end

L15_1.on_hide = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.tournament
  L4_2 = L2_2
  L3_2 = L2_2.get_active_type_def
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "window.tournament.tournament_cancel_alert"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2
  L6_2 = L3_2
  L7_2 = L14_1
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.show
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.start_thread
  
  function L8_2()
    local L0_3, L1_3
    L0_3 = L5_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
  end
  
  L6_2(L7_2, L8_2)
end

L15_1.on_off_bnt_MouseButtonClick = L16_1

function L16_1(A0_2, A1_2)
  A0_2._setup = A1_2
end

L15_1.set_setup = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.parent
  L2_2 = L1_2
  L1_2 = L1_2.start_thread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L15_1.start_thread = L16_1

function L16_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.parent
  L1_2 = L1_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end

L15_1.add_thread = L16_1
return L15_1
