local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.pvp_arena.recommended_squads_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "utils.unit_utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.units_controller"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L1_1
L8_1 = L8_1(L9_1)
L8_1.name = "recommended_squads_islands_modal"

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L8_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/arena/recommended_squads_window.layout"
  A0_2.cell_layout = "ui/portals/stage_squad_cell.layout"
  A0_2.stage_id = A1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = {}
  L3_2 = pairs
  L4_2 = A1_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L3_1.units
    L8_2 = L8_2.by_id
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2[L9_2]
    L9_2 = L7_1.get_model_class
    L10_2 = L8_2.unit_type
    L9_2, L10_2 = L9_2(L10_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L2_2
    L13_2 = L9_2.normalize
    L14_2 = tonumber
    L15_2 = L6_2
    L14_2 = L14_2(L15_2)
    L15_2 = L7_2
    L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
    L11_2(L12_2, L13_2, L14_2, L15_2)
  end
  L3_2 = {}
  L4_2 = A1_2.user
  L4_2 = L4_2.name
  L3_2.name = L4_2
  L4_2 = A1_2.user
  L4_2 = L4_2.level
  L3_2.level = L4_2
  L4_2 = A1_2.user
  L4_2 = L4_2.avatar
  L3_2.avatar = L4_2
  L4_2 = A1_2.user
  L4_2 = L4_2.vip_level
  L3_2.vip = L4_2
  L4_2 = A1_2.user
  L4_2 = L4_2.uid
  L3_2.uid = L4_2
  L3_2.team = L2_2
  L4_2 = A1_2.stars
  L3_2.stars = L4_2
  L4_2 = A1_2.power
  L3_2.power = L4_2
  return L3_2
end

L8_1.fill_squad_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L2_2 = L2_2.rating
  L1_2.rating = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.avatar
  L1_2.avatar = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.level
  L1_2.vip = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.user_id
  L1_2.uid = L2_2
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.special_stages
  L3_2 = A0_2.stage_id
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.stars
  L1_2.stars = L2_2
  L2_2 = L3_1.special_stages
  L2_2 = L2_2.by_id
  L3_2 = A0_2.stage_id
  L2_2 = L2_2[L3_2]
  L3_2 = L2_2.exercise_id
  L4_2 = {}
  L5_2 = L4_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.islands_squad
  L5_2 = L5_2[L3_2]
  if L5_2 then
    L5_2 = L4_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.islands_squad
    L5_2 = L5_2[L3_2]
    L6_2 = L5_2
    L5_2 = L5_2.dump
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L5_2 = next
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = L4_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.squad
    L6_2 = A0_2.type
    L5_2 = L5_2[L6_2]
    if L5_2 then
      L5_2 = L4_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.squad
      L6_2 = A0_2.type
      L5_2 = L5_2[L6_2]
      L6_2 = L5_2
      L5_2 = L5_2.dump
      L5_2 = L5_2(L6_2)
      L4_2 = L5_2
    end
  end
  L5_2 = L7_1.dump_team
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L1_2.team = L5_2
  L6_2 = L6_1.get_team_power
  L7_2 = L1_2.team
  L6_2 = L6_2(L7_2)
  L1_2.power = L6_2
  L1_2.max_gs = 0
  L6_2 = L7_1.calc_my_squad_max_gs
  L7_2 = L1_2.team
  L6_2 = L6_2(L7_2)
  L1_2.max_gs = L6_2
  return L1_2
end

L8_1.self_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L1_2.cmd = "get_recommended_stages_teams"
  L2_2 = {}
  L3_2 = A0_2.stage_id
  L2_2.stage_id = L3_2
  L1_2.params = L2_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.at = L2_2
  return L1_2
end

L8_1.get_command = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.recommended_stages_teams
  L3_2 = A1_2.recommended_stages_teams_filtered
  return L2_2, L3_2
end

L8_1.response_squad_field = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L4_1.instance
  L5_2 = A0_2
  L4_2 = A0_2.copy_available
  L6_2 = A1_2.team
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L7_2 = A0_2.popup
    L8_2 = L7_2
    L7_2 = L7_2.show_on_widget
    L9_2 = A2_2
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
    return
  end
  L7_2 = L5_1.show
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["recommended_squads_islands.want_to_copy_squad"]
  L8_2.text = L9_2
  L9_2 = {}
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L4_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.execute
    L2_3 = L2_1.set_island_squad
    L3_3 = {}
    L4_3 = L5_2
    L3_3.heroes = L4_3
    L4_3 = A0_2.stage_id
    L3_3.stage_id = L4_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if not L0_3 then
      L0_3 = log
      L0_3 = L0_3.error
      L1_3 = "failed set stage heroes"
      L0_3(L1_3)
    end
    L0_3 = A0_2.popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = A2_2
    L3_3 = TRSTR
    L3_3 = L3_3["recommended_squads_islands.team_copied"]
    L0_3(L1_3, L2_3, L3_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.close
    L0_3(L1_3)
  end
  
  L9_2.on = L10_2
  L8_2.ok = L9_2
  L9_2 = {}
  L9_2.red = true
  L8_2.cancel = L9_2
  L7_2(L8_2)
end

L8_1.on_copy_click = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.panel
  L2_2 = A0_2.stars
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = 1
  L4_2 = 3
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L8_2 = L1_2
    L7_2 = L1_2.findWidget
    L9_2 = "star_"
    L10_2 = L6_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L6_2 <= L2_2
    L7_2.enabled = L8_2
  end
end

L8_1.setup_stars_panel = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L8_1.setup_stars_panel
  L5_2 = {}
  L6_2 = A2_2.stars
  L5_2.stars = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rating_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.panel = L6_2
  L4_2(L5_2)
end

L8_1.setup_sp_panel = L9_1

function L9_1(A0_2, A1_2)
end

L8_1.on_rating_panel_click = L9_1
return L8_1
