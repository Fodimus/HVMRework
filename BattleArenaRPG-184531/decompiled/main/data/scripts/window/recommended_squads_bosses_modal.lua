local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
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
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.units_controller"
L8_1 = L8_1(L9_1)
L9_1 = L0_1.class
L10_1 = L1_1
L9_1 = L9_1(L10_1)
L9_1.name = "recommended_squads_bosses_modal"

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L9_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.cell_layout = "ui/campaign/recommended_squad_cell.layout"
  A0_2.boss_id = A1_2
  A0_2.boss_level = A2_2
end

L9_1._init = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = {}
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2 = L2_2(L3_2)
  L1_2.name = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L1_2.level = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.avatar
  L1_2.avatar = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.level
  L1_2.vip = L2_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.user_id
  L1_2.uid = L2_2
  L2_2 = nil
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.pve_boss_squad
  L4_2 = A0_2.boss_id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.pve_boss_squad
    L4_2 = A0_2.boss_id
    L3_2 = L3_2[L4_2]
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.squad
    L4_2 = A0_2.type
    L3_2 = L3_2[L4_2]
    if L3_2 then
      L3_2 = L5_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.squad
      L4_2 = A0_2.type
      L3_2 = L3_2[L4_2]
      L4_2 = L3_2
      L3_2 = L3_2.dump
      L3_2 = L3_2(L4_2)
      L2_2 = L3_2
    end
  end
  L3_2 = next
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L5_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.squad
    L3_2 = L3_2.campaign
    L4_2 = L3_2
    L3_2 = L3_2.dump
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  end
  L3_2 = {}
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.bosses
  L5_2 = A0_2.boss_id
  L4_2 = L4_2[L5_2]
  L5_2 = nil
  L6_2 = ipairs
  L7_2 = L2_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    if L10_2 ~= "mercenary" then
      L11_2 = tonumber
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      L5_2 = L11_2
      L12_2 = A0_2
      L11_2 = A0_2.get_unit_model
      L13_2 = {}
      L13_2.id = L5_2
      L11_2, L12_2 = L11_2(L12_2, L13_2)
      L14_2 = L4_2
      L13_2 = L4_2.is_hero_available
      L15_2 = L11_2
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = L8_1.dump_team
        L14_2 = {}
        L15_2 = L5_2
        L14_2[1] = L15_2
        L13_2 = L13_2(L14_2)
        L14_2 = table
        L14_2 = L14_2.insert
        L15_2 = L3_2
        L16_2 = L13_2[1]
        L14_2(L15_2, L16_2)
      end
    end
  end
  L1_2.team = L3_2
  L6_2 = L4_1.get_team_power
  L7_2 = L1_2.team
  L6_2 = L6_2(L7_2)
  L1_2.power = L6_2
  L1_2.max_gs = 0
  L6_2 = L8_1.calc_my_squad_max_gs
  L7_2 = L1_2.team
  L6_2 = L6_2(L7_2)
  L1_2.max_gs = L6_2
  return L1_2
end

L9_1.self_info = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.recommended_boss_teams
  L3_2 = A1_2.recommended_boss_teams_filtered
  return L2_2, L3_2
end

L9_1.response_squad_field = L10_1

function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.bosses
  L3_2 = A0_2.boss_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_level
  L3_2 = L3_2(L4_2)
  L4_2 = assert
  L6_2 = L2_2
  L5_2 = L2_2.get_level_def
  L7_2 = L3_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = {}
  L5_2.cmd = "get_recommended_boss_teams"
  L6_2 = {}
  L7_2 = L4_2.id
  L6_2.stage_id = L7_2
  L5_2.params = L6_2
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L5_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2, L8_2 = L7_2(L8_2)
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.at = L6_2
  return L5_2
end

L9_1.get_command = L10_1

function L10_1(A0_2, A1_2)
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
    L9_2 = L8_1.get_model_class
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
  L4_2 = A1_2.damage
  L3_2.damage = L4_2
  L4_2 = A1_2.power
  L3_2.power = L4_2
  return L3_2
end

L9_1.fill_squad_info = L10_1

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L5_1.instance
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
  L7_2 = L6_1.show
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["recommended_squads_islands.want_to_copy_squad"]
  L8_2.text = L9_2
  L9_2 = {}
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = L5_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.execute
    L2_3 = L2_1.set_boss_squad
    L3_3 = {}
    L4_3 = L5_2
    L3_3.heroes = L4_3
    L4_3 = A0_2.boss_id
    L3_3.boss_id = L4_3
    L2_3, L3_3, L4_3 = L2_3(L3_3)
    L0_3 = L0_3(L1_3, L2_3, L3_3, L4_3)
    if not L0_3 then
      L0_3 = log
      L0_3 = L0_3.error
      L1_3 = "failed set boss heroes"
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

L9_1.on_copy_click = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "damage"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L7_1.int_to_string
  L6_2 = A2_2.damage
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "rating_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not A3_2
  L4_2.visible = L5_2
end

L9_1.setup_sp_panel = L10_1

function L10_1(A0_2, A1_2)
end

L9_1.on_rating_panel_click = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L5_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.bosses
  L4_2 = A0_2.boss_id
  L3_2 = L3_2[L4_2]
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A1_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L11_2 = A0_2
    L10_2 = A0_2.get_unit_model
    L12_2 = L9_2
    L10_2, L11_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L13_2 = L10_2
      L12_2 = L10_2.is_unlocked
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L13_2 = L3_2
        L12_2 = L3_2.is_hero_available
        L14_2 = L10_2
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          L12_2 = false
          L13_2 = L4_2
          L14_2 = TRSTR
          L14_2 = L14_2["pve_boss.hero_level_required"]
          return L12_2, L13_2, L14_2
        else
          L12_2 = L2_2.model
          L12_2 = L12_2.boss_heroes
          L13_2 = L9_2.id
          L12_2 = L12_2[L13_2]
          L13_2 = L12_2
          L12_2 = L12_2.dump
          L12_2 = L12_2(L13_2)
          L12_2 = L12_2.is_dead
          if not L12_2 then
            L12_2 = table
            L12_2 = L12_2.insert
            L13_2 = L4_2
            L14_2 = {}
            L15_2 = L9_2.id
            L14_2.id = L15_2
            L14_2.type = L11_2
            L12_2(L13_2, L14_2)
          else
            L12_2 = false
            L13_2 = L4_2
            L14_2 = TRSTR
            L14_2 = L14_2["pve_boss.hero_health_required"]
            return L12_2, L13_2, L14_2
          end
        end
    end
    else
      L12_2 = false
      L13_2 = L4_2
      L14_2 = TRSTR
      L14_2 = L14_2["recommended_squads.dont_have_req_heroes"]
      return L12_2, L13_2, L14_2
    end
  end
  L5_2 = true
  L6_2 = L4_2
  return L5_2, L6_2
end

L9_1.copy_available = L10_1
return L9_1
