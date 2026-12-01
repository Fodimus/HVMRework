local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.season_battle.reward_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.quests.start_quests.trophy_road"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.scene_manager"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.money_get"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.resource_label"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.quests.quests_tab"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "utils.time"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "client.actions.special_actions"
L14_1 = L14_1(L15_1)
L15_1 = L0_1.class
L15_1 = L15_1()

function L16_1(A0_2, A1_2)
  A0_2.value = A1_2
  A0_2.total = A1_2
end

L15_1._init = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = math
  L2_2 = L2_2.max
  L3_2 = A0_2.value
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = A0_2.total
  L5_2 = A1_2 * L5_2
  L4_2 = L4_2(L5_2)
  L3_2 = L3_2 - L4_2
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.value = L2_2
end

L15_1.accept = L16_1
L16_1 = L0_1.class
L17_1 = L11_1
L16_1 = L16_1(L17_1)

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  A0_2._lockers = L2_2
  A0_2._modal = A1_2
  L2_2 = A1_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy_progress"
  L2_2 = L2_2(L3_2, L4_2)
  A0_2._label = L2_2
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2._lockers
  L3_2[A2_2] = A2_2
end

L16_1.start_drop = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lockers
  L2_2[A1_2] = nil
  L3_2 = A0_2
  L2_2 = A0_2.update_value
  L2_2(L3_2)
end

L16_1.end_drop = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  if A1_2 then
    L4_2 = A1_2
    L3_2 = A1_2.accept
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L4_2 = A0_2
  L3_2 = A0_2.update_value
  L3_2(L4_2)
end

L16_1.animate = L17_1

function L17_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get_icon_pos
  return L1_2(L2_2)
end

L16_1.get_pos = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  L2_2 = A0_2._label
  L2_2 = L2_2.absolutePosition
  L2_2 = L2_2.left
  L3_2 = A0_2._modal
  L3_2 = L3_2.trophy_road
  L4_2 = L3_2
  L3_2 = L3_2.get_progress_position
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2 + L3_2
  L3_2 = A0_2._label
  L3_2 = L3_2.absolutePosition
  L3_2 = L3_2.top
  L4_2 = A0_2._label
  L4_2 = L4_2.size
  L4_2 = L4_2.height
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L1_2[1] = L2_2
  L1_2[2] = L3_2
  return L1_2
end

L16_1.get_icon_pos = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.start_quests_road
  L3_2 = L1_1.settings
  L3_2 = L3_2.start_quests_max_trophy_progress
  L5_2 = L2_2
  L4_2 = L2_2.get_current_progress
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = pairs
  L6_2 = A0_2._lockers
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.value
    if not L10_2 then
      L10_2 = 0
    end
    L4_2 = L4_2 - L10_2
  end
  if L4_2 < 0 then
    L4_2 = 0
  end
  if L3_2 <= L4_2 then
    L4_2 = L3_2
  end
  L5_2 = A0_2._modal
  L5_2 = L5_2.trophy_road
  L6_2 = L5_2
  L5_2 = L5_2.fill_progress
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
end

L16_1.update_value = L17_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2._count
  L3_2 = A1_2 * L3_2
  return L2_2(L3_2)
end

L16_1.get_locked = L17_1
L17_1 = {}
L17_1.button = "Go"
L17_1.name = "guild"

function L18_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = L4_1.instance
  L2_2 = L0_2
  L1_2 = L0_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L0_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "guild_battle_pass"
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L14_1.guild_battle_pass
    L5_2 = L3_2
    L4_2 = L3_2.on_click
    L4_2(L5_2)
  else
    L3_2 = require
    L4_2 = "window.guild.guild_modal"
    L3_2 = L3_2(L4_2)
    L4_2 = L3_2.show_window
    L5_2 = "camp"
    L4_2(L5_2)
  end
end

L17_1.open = L18_1
L18_1 = {}
L18_1.button = "Go"

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = nil
  L2_2 = A0_2.def
  L2_2 = L2_2.progress_data
  if L2_2 then
    L2_2 = A0_2.def
    L2_2 = L2_2.progress_data
    L2_2 = L2_2[1]
    if L2_2 then
      L2_2 = A0_2.def
      L2_2 = L2_2.progress_data
      L2_2 = L2_2[1]
      L3_2 = L4_1.instance
      L3_2 = L3_2.model
      L3_2 = L3_2.stages
      L4_2 = L3_2[L2_2]
      L6_2 = L4_2
      L5_2 = L4_2.is_available
      L5_2, L6_2 = L5_2(L6_2)
      if L5_2 then
        L8_2 = L4_2
        L7_2 = L4_2.is_unlocked
        L7_2 = L7_2(L8_2)
        if L7_2 then
          L7_2 = {}
          L7_2.stage_id = L2_2
          L1_2 = L7_2
        else
          L7_2 = L4_2.def
          L8_2 = L7_2.required_stage
          L9_2 = L3_2[L8_2]
          while true do
            L11_2 = L9_2
            L10_2 = L9_2.is_unlocked
            L10_2 = L10_2(L11_2)
            if L10_2 then
              break
            end
            L10_2 = L9_2.def
            L8_2 = L10_2.required_stage
            L9_2 = L3_2[L8_2]
          end
          L10_2 = L7_1.show
          L11_2 = {}
          L12_2 = TRSTR
          L12_2 = L12_2["quest.campaign.need_compete_previous"]
          L11_2.text = L12_2
          L12_2 = {}
          L13_2 = TRSTR
          L13_2 = L13_2.Go
          L12_2.text = L13_2
          
          function L13_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3
            L0_3 = L8_1
            L1_3 = L0_3
            L0_3 = L0_3.present
            L2_3 = "CampaignScene"
            L3_3 = {}
            L4_3 = L8_2
            L3_3.stage_id = L4_3
            L0_3(L1_3, L2_3, L3_3)
          end
          
          L12_2.on = L13_2
          L11_2.ok = L12_2
          L12_2 = {}
          L12_2.red = true
          L11_2.cancel = L12_2
          L10_2(L11_2)
          return
        end
      else
        L7_2 = L7_1.show
        L8_2 = {}
        L9_2 = L0_1.format
        L10_2 = {}
        L11_2 = TRSTR
        L11_2 = L11_2["stageselect.available_on_level"]
        L10_2.level = L6_2
        L10_2[1] = L11_2
        L9_2 = L9_2(L10_2)
        L8_2.text = L9_2
        L7_2(L8_2)
        return
      end
    end
  end
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.present
  L4_2 = "CampaignScene"
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end

L18_1.open = L19_1
L19_1 = {}
L19_1.button = "Go"

function L20_1()
  local L0_2, L1_2, L2_2
  L0_2 = L4_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.user
  L1_2 = L0_2
  L0_2 = L0_2.unlock_require
  L2_2 = "relic"
  L0_2 = L0_2(L1_2, L2_2)
  if L0_2 then
    L0_2 = require
    L1_2 = "window.relic.relic_modal"
    L0_2 = L0_2(L1_2)
    L0_2 = L0_2()
    L2_2 = L0_2
    L1_2 = L0_2.show
    L1_2(L2_2)
  else
    L0_2 = L14_1.season_battle
    L2_2 = L0_2
    L1_2 = L0_2.on_click
    L1_2(L2_2)
  end
end

L19_1.open = L20_1
L20_1 = {}
L20_1.button = "Go"
L20_1.window = "guild.guild_modal"
L20_1.func = "show_window"
L20_1.name = "guild"
L21_1 = {}
L21_1.button = "Go"
L21_1.name = "pvp"
L21_1.scene = "ArenaScene"
L22_1 = {}
L22_1.button = "Go"
L22_1.scene = "CampaignScene"
L23_1 = {}
L24_1 = {}
L24_1.window = "heroes_info.heroes_info_modal"
L24_1.button = "Go"
L23_1.event_improve_skill = L24_1
L23_1.event_stage_win = L22_1
L23_1.complete_stage = L18_1
L24_1 = {}
L24_1.window = "enchantment.choose_hero_modal"
L24_1.button = "Go"
L24_1.name = "enhance"
L23_1.event_enchant_equipment = L24_1
L24_1 = {}
L24_1.window = "guild.guild_modal"
L24_1.button = "Go"
L24_1.parameter = "camp"
L24_1.func = "show_window"
L24_1.name = "guild"
L23_1.event_donate_hero = L24_1
L23_1.event_pvp_arena_chest_open = L21_1
L24_1 = {}
L24_1.window = "dungeon.dungeon_building_controller"
L24_1.button = "Go"
L24_1.func = "on_dungeon_enter"
L24_1.name = "dungeon"
L23_1.event_dungeon_battle = L24_1
L23_1.squad_invite_accepted = L20_1
L24_1 = {}
L24_1.window = "chest.chests_modal"
L24_1.button = "Go"
L23_1.event_add_soul_stone = L24_1
L23_1.event_receive_item = L20_1
L23_1.ask_item = L20_1
L23_1.event_transfer_item = L20_1
L23_1.event_spend_energy = L22_1
L23_1.event_add_arena_coins = L21_1
L24_1 = {}
L24_1.button = "Go"
L24_1.name = "market"
L24_1.window = "shop.shop_market_modal"
L23_1.event_spend_gold = L24_1
L24_1 = {}
L24_1.button = "Go"
L24_1.scene = "SpaceportScene"
L24_1.name = "spaceport"
L23_1.event_add_spaceport_coins = L24_1
L24_1 = {}
L24_1.window = "heroes_info.heroes_info_modal"
L24_1.button = "Go"
L23_1.event_spend_sign_coins = L24_1
L24_1 = {}
L24_1.button = "Go"
L24_1.window = "guild.guild_modal"
L24_1.parameter = "camp"
L24_1.func = "show_window"
L24_1.name = "guild"
L23_1.event_add_gold_mercenary = L24_1
L24_1 = {}
L24_1.window = "quests.quests_modal"
L24_1.button = "Go"
L23_1.event_daily_quests_completed = L24_1
L24_1 = {}
L24_1.window = "shop.shop_market_modal"
L24_1.button = "Go"
L24_1.name = "market"
L23_1.event_spend_gems = L24_1
L23_1.event_add_relic = L19_1
L23_1.team_level = L22_1
L23_1.pvp_arena_league_change = L21_1
L23_1.event_guild_expedition_battle = L20_1
L23_1.event_take_guild_battle_pass_quest = L17_1
L24_1 = L0_1.class
L25_1 = L12_1.base_element
L24_1 = L24_1(L25_1)
L24_1.widgetType = 1

function L25_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.start_quests
  L4_2 = A0_2.id
  L3_2 = L3_2[L4_2]
  L5_2 = L3_2
  L4_2 = L3_2.get_rewards
  L6_2 = L2_2
  L8_2 = L2_2
  L7_2 = L2_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L7_2(L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L5_2 = ipairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L2_1.reward_type
    L10_2 = L10_2._tostring
    L11_2 = L9_2.type
    L10_2 = L10_2[L11_2]
    L11_2 = L9_2.amount
    L12_2 = "#ffffff"
    L11_2 = L11_2 .. L12_2
    L1_2[L10_2] = L11_2
  end
  L5_2 = A0_2.progress_target
  L1_2.progress_target = L5_2
  return L1_2
end

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = L12_1.base_element
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A2_2.id
  A0_2.id = L3_2
  L3_2 = A2_2.id
  A0_2.name_id = L3_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_target
  A0_2.progress_target = L3_2
  L3_2 = L25_1
  L4_2 = A0_2.def
  L3_2 = L3_2(L4_2)
  A0_2.format_description_data = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.progress_type
  L3_2 = L23_1[L3_2]
  A0_2.goto_data = L3_2
  L3_2 = L1_1.start_quests
  L3_2 = L3_2.by_id
  L4_2 = A2_2.id
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.group
  A0_2.group = L3_2
end

L24_1._init = L26_1

function L26_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L12_1.base_element
  L2_2 = L2_2.updateWidget
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "name"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = TRSTR
  L4_2 = "start_quest."
  L5_2 = A0_2.name_id
  L6_2 = ".name"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2 = L3_2[L4_2]
  L2_2.caption = L3_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = TRSTR
  L5_2 = "start_quest."
  L6_2 = A0_2.name_id
  L7_2 = ".descr"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2.format_description_data
  if not L5_2 then
    L5_2 = {}
  end
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.caption = L3_2
  L3_2 = A0_2
  L2_2 = A0_2.get_info
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_state
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_1.quest_state
  L5_2 = L5_2.inactive
  if L4_2 == L5_2 then
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "bg"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.colour = "#969696"
  end
end

L24_1.updateWidget = L26_1

function L26_1(A0_2)
  local L1_2, L2_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.start_quests
  L2_2 = A0_2.id
  L1_2 = L1_2[L2_2]
  return L1_2
end

L24_1.get_info = L26_1

function L26_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "quest_image"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = false
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "daily_event_image"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L12_1.update_daily_quest_icon
  L5_2 = L3_2
  L6_2 = A0_2.def
  L6_2 = L6_2.icon
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L24_1.update_icon = L26_1
L26_1 = L0_1.class
L27_1 = L12_1.base_tab
L26_1 = L26_1(L27_1)

function L27_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L4_1.instance
  L0_2 = L0_2.model
  L0_2 = L0_2.start_quests
  L2_2 = L0_2
  L1_2 = L0_2.is_active
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.start_quests
  L2_2 = L1_2
  L1_2 = L1_2.has_complete
  L3_2 = nil
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L1_2 = L4_1.instance
    L1_2 = L1_2.model
    L1_2 = L1_2.start_quests_road
    L2_2 = L1_2
    L1_2 = L1_2.has_avail_trophy_reward
    L1_2 = L1_2(L2_2)
  end
  return L1_2
end

L26_1.get_notification = L27_1
L27_1 = L0_1.class
L27_1 = L27_1()
L27_1.widgetType = 3
L27_1.size = 20

function L28_1(A0_2, A1_2, A2_2)
  A0_2.number = A1_2
  A0_2.taken = A2_2
end

L27_1._init = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/quests_daily_events/start_quest_separator.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L4_2 = A0_2
  L3_2 = A0_2.update_stage_caption
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L27_1.createWidget = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.update_stage_caption
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L27_1.updateWidget = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "stage_caption"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L0_1.format
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["newbie_offer.day_format"]
    L6_2 = A0_2.number
    L4_2.day = L6_2
    L4_2[1] = L5_2
    L3_2 = L3_2(L4_2)
    L2_2.caption = L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "teken_check"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.taken
  if L4_2 then
    L4_2 = images
    L4_2 = L4_2.icons
    L4_2 = L4_2.check_icon_small
    L3_2.image = L4_2
  else
    L3_2.image = nil
  end
end

L27_1.update_stage_caption = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L26_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.type = "first_quests"
  L2_2 = L5_1
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L2_2 = L2_2(L3_2)
  A0_2.sb_popup = L2_2
end

L26_1._init = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.items = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.get_quests
  L1_2 = L1_2(L2_2)
  L2_2 = L4_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.start_quests
  L3_2 = L2_2
  L2_2 = L2_2.get_taken_groups
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = L2_2[1]
  if L4_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.items
    L6_2 = L27_1
    L7_2 = 1
    L8_2 = true
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2, L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  else
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2.items
    L6_2 = L27_1
    L7_2 = 1
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  end
  L4_2 = ipairs
  L5_2 = L1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A0_2.element_class
    L10_2 = A0_2
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    if L3_2 then
      L10_2 = L9_2.group
      if L10_2 ~= L3_2 then
        L10_2 = L9_2.group
        L10_2 = L2_2[L10_2]
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.items
          L12_2 = L27_1
          L13_2 = L9_2.group
          L14_2 = true
          L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
          L10_2(L11_2, L12_2, L13_2, L14_2)
        else
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = A0_2.items
          L12_2 = L27_1
          L13_2 = L9_2.group
          L12_2, L13_2, L14_2 = L12_2(L13_2)
          L10_2(L11_2, L12_2, L13_2, L14_2)
        end
      end
    end
    L3_2 = L9_2.group
    L10_2 = L9_2.group
    L10_2 = L2_2[L10_2]
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.items
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
end

L26_1.fill_data = L28_1

function L28_1(A0_2, A1_2)
  local L2_2
  if A1_2 <= 3 then
    L2_2 = L3_1.check_notifications_enabled
    L2_2()
  end
end

L26_1.get_callback = L28_1
L26_1.element_class = L24_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.start_quests
  L2_2 = L1_2
  L1_2 = L1_2.get_sorted_visible_quests
  L3_2 = L4_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L26_1.get_quests = L28_1

function L28_1(A0_2)
  local L1_2
end

L26_1.update_data = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A0_2
  L3_2 = A0_2.drop_points
  L5_2 = A2_2
  L6_2 = A1_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = L9_1.drop_rewards
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "award_container"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.trophy_road
  if L3_2 then
    L3_2 = A0_2.trophy_road
    L4_2 = L3_2
    L3_2 = L3_2.update_trophy_road
    L3_2(L4_2)
  end
end

L26_1.drop_rewards = L28_1

function L28_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A1_2
  L3_2 = A1_2.get_locker
  L5_2 = "quest_start_point"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.get_diff
    L4_2 = L4_2(L5_2)
    L6_2 = A2_2
    L5_2 = A2_2.findWidget
    L7_2 = "award_container"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L7_2 = L5_2
      L6_2 = L5_2.getChildCount
      L6_2 = L6_2(L7_2)
      L8_2 = L5_2
      L7_2 = L5_2.getChildAt
      if L6_2 ~= 0 then
        L9_2 = L6_2 - 1
        if L9_2 then
          goto lbl_22
        end
      end
      L9_2 = 0
      ::lbl_22::
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L5_2.absolutePosition
      L8_2 = L8_2.left
      L9_2 = L5_2.absolutePosition
      L9_2 = L9_2.top
      if L7_2 then
        L10_2 = L7_2.absolutePosition
        L10_2 = L10_2.left
        L11_2 = L7_2.absolutePosition
        L9_2 = L11_2.top
        L8_2 = L10_2
      end
      L10_2 = L10_1.create_fireworks
      L11_2 = {}
      L12_2 = {}
      L13_2 = L8_2
      L14_2 = L9_2
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.start_pos = L12_2
      L12_2 = images
      L12_2 = L12_2.icons
      L12_2 = L12_2.currency
      L12_2 = L12_2.start_quest_point
      L11_2.icon = L12_2
      L12_2 = A0_2.window
      L11_2.modal = L12_2
      L12_2 = A0_2.progress_label
      L11_2.to_label = L12_2
      L12_2 = L15_1
      L13_2 = L4_2
      L12_2 = L12_2(L13_2)
      L11_2.locker = L12_2
      L11_2.count = L4_2
      L11_2.skip_sound = true
      
      function L12_2()
        local L0_3, L1_3
      end
      
      L11_2.on_end = L12_2
      L11_2.popup_colour = "#F6C040"
      L10_2(L11_2)
      L10_2 = A0_2.progress_label
      L11_2 = L10_2
      L10_2 = L10_2.update_value
      L10_2(L11_2)
    end
  end
end

L26_1.drop_points = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2._scene_container
  if L1_2 then
    L1_2 = A0_2._scene_container
    return L1_2
  end
  L1_2 = MyGUI
  L1_2 = L1_2.Gui
  L1_2 = L1_2.getInstancePtr
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.createWidget
  L3_2 = "SceneObjectWidget"
  L4_2 = "ng_common_object"
  L5_2 = MyGUI
  L5_2 = L5_2.IntCoord
  L6_2 = 0
  L7_2 = 0
  L8_2 = application
  L8_2 = L8_2.size
  L8_2 = L8_2.width
  L9_2 = application
  L9_2 = L9_2.size
  L9_2 = L9_2.height
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L6_2 = MyGUI
  L6_2 = L6_2.Align
  L7_2 = "Stretch"
  L6_2 = L6_2(L7_2)
  L7_2 = "Effects"
  L8_2 = "effects_scene"
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  A0_2._scene_widget = L1_2
  L1_2 = A0_2._scene_widget
  L1_2.needMouse = false
  L1_2 = A0_2._scene_container
  if not L1_2 then
    L1_2 = Sandbox
    L1_2 = L1_2.ContainerBlend
    L1_2 = L1_2()
  end
  A0_2._scene_container = L1_2
  L2_2 = A0_2._scene_widget
  L2_2.object = L1_2
  return L1_2
end

L26_1.get_effects_scene = L28_1

function L28_1(A0_2)
  local L1_2
  L1_2 = "start"
  return L1_2
end

L26_1.get_cmd_type = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "trophy"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.window
  L3_2 = L3_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "chest_block"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = 13
  L6_2 = 104
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.position = L4_2
  L4_2 = MyGUI
  L4_2 = L4_2.IntSize
  L5_2 = 439
  L6_2 = 204
  L4_2 = L4_2(L5_2, L6_2)
  L1_2.size = L4_2
  L2_2.visible = true
  L3_2.visible = false
  L4_2 = L16_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  A0_2.progress_label = L4_2
  L4_2 = L6_1
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  A0_2.trophy_road = L4_2
  L4_2 = A0_2.trophy_road
  L5_2 = L4_2
  L4_2 = L4_2.update_trophy_road
  L6_2 = true
  L4_2(L5_2, L6_2)
end

L26_1.on_show = L28_1

function L28_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L26_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.update_trophy_road
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L26_1.on_show_modal = L28_1

function L28_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.trophy_road
  if L1_2 then
    L1_2 = A0_2.trophy_road
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
end

L26_1.on_close = L28_1

function L28_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L4_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.start_quests
  L4_2 = L3_2
  L3_2 = L3_2.get_end_time
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 - L2_2
  if L3_2 < 0 then
    A0_2._need_close = true
    L3_2 = 0
  end
  L4_2 = A0_2.window
  L4_2 = L4_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "timer"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L13_1.timediff_tostring
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2._need_close
  if L4_2 then
    L4_2 = A0_2.window
    L5_2 = L4_2
    L4_2 = L4_2.close
    L4_2(L5_2)
  end
end

L26_1.update = L28_1
return L26_1
