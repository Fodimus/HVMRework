local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "utils.unit_utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.rewards_fill"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.anim.icon"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.commands"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.season_battle.reward_popup"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.event_sale.relic_rnd_reward_popup"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L14_1 = L14_1()
L15_1 = require
L16_1 = "window.tournament.tournament_class"
L15_1 = L15_1(L16_1)
L14_1.slot_class = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  A0_2.container = A2_2
  A0_2.window = A1_2
  L3_2 = {}
  A0_2.slots = L3_2
  L3_2 = {}
  L4_2 = 0
  L5_2 = 0
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = ipairs
  L5_2 = L1_1.tournament_types
  L5_2 = L5_2.by_id_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_2.is_hidden
    if not L9_2 then
      L9_2 = A0_2.slot_class
      L10_2 = A1_2
      L11_2 = L8_2
      L9_2 = L9_2(L10_2, L11_2)
      L11_2 = L9_2
      L10_2 = L9_2.load_layout
      L12_2 = A2_2
      L10_2(L11_2, L12_2)
      L10_2 = L9_2.root
      L10_2.position = L3_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = A0_2.slots
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L10_2 = L3_2[2]
      L11_2 = tonumber
      L13_2 = A2_2
      L12_2 = A2_2.getUserString
      L14_2 = "Step"
      L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      L10_2 = L10_2 + L11_2
      L3_2[2] = L10_2
    end
  end
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L12_1
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = "tournament"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sb_popup = L1_2
  L1_2 = L13_1
  L2_2 = A0_2.window
  L2_2 = L2_2.root
  L3_2 = A0_2.window
  L4_2 = "none"
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.relic_rnd_reward_popup = L1_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.fill
    L6_2(L7_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.fill_road
  L1_2(L2_2)
end

L14_1.fill = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A0_2.slots
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = L6_2
    L7_2 = L6_2.update
    L9_2 = A1_2
    L7_2(L8_2, L9_2)
  end
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.on_hide
    L6_2(L7_2)
  end
end

L14_1.on_hide = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2.slots
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.get_multy_def
    L6_2 = L6_2(L7_2)
    L5_2.multy_def = L6_2
    L7_2 = L5_2
    L6_2 = L5_2.setup_incoming_panel
    L6_2(L7_2)
  end
  L2_2 = A0_2
  L1_2 = A0_2.update_pass_button
  L1_2(L2_2)
end

L14_1.on_purchase = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "trophy_bg"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/tpurnament_trophy_bg.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/actions/tournament_pass_icon.nxi"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "reward_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = {}
  L3_2.name = "/images/animations/legend_item_back.nxa"
  L3_2.scale = 0.4
  L5_2 = L1_2
  L4_2 = L1_2.findWidget
  L6_2 = "reward_animation"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.object = nil
  L5_2 = L14_1
  L6_2 = L5_2
  L5_2 = L5_2.add_anim
  L7_2 = L2_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_pass_button
  L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.update_trophy_road
  L5_2(L6_2)
end

L14_1.fill_road = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "pass_bnt"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.tournament
  L6_2 = L5_2
  L5_2 = L5_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2
  L5_2 = L5_2.has_champion_pass
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L2_2
    L5_2 = L2_2.changeWidgetSkin
    L7_2 = "nx_common_green_button"
    L5_2(L6_2, L7_2)
    L5_2 = TRSTR
    L5_2 = L5_2["collection.rewards"]
    L2_2.caption = L5_2
  else
    L5_2 = L3_2.tournament
    L6_2 = L5_2
    L5_2 = L5_2.get_model
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L5_2 = L5_2.has_pass
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L6_2 = L2_2
      L5_2 = L2_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2["subscribe.upgrade"]
      L2_2.caption = L5_2
    else
      L6_2 = L2_2
      L5_2 = L2_2.changeWidgetSkin
      L7_2 = "nx_common_gold_button"
      L5_2(L6_2, L7_2)
      L5_2 = TRSTR
      L5_2 = L5_2.ACTIVATE
      L2_2.caption = L5_2
    end
  end
end

L14_1.update_pass_button = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2
  L1_2 = A0_2.window
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "trophy"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.tournament_road
  L5_2 = L3_2
  L4_2 = L3_2.get_progress_for_next_reward
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  if 0 < L4_2 then
    L6_2 = L1_2
    L5_2 = L1_2.findWidget
    L7_2 = "title"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["tournament.trophy_road_header"]
    L7_2.count = L4_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.caption = L6_2
  else
    L6_2 = L1_2
    L5_2 = L1_2.findWidget
    L7_2 = "title"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = TRSTR
    L6_2 = L6_2["tournament.trophy_road_header_final"]
    L5_2.caption = L6_2
  end
  L6_2 = L3_2
  L5_2 = L3_2.get_max_trophy_progress
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.get_trophy_rewards
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "trophy_rewards"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.destroyAllChilds
  L8_2(L9_2)
  L8_2 = {}
  L9_2 = nil
  L10_2 = pairs
  L11_2 = L6_2.by_id_sorted
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = {}
    L16_2 = L14_2.id
    L15_2.item_id = L16_2
    L16_2 = L3_1.extra_reward_type
    L16_2 = L16_2._tostring
    L17_2 = L14_2.reward_type
    L16_2 = L16_2[L17_2]
    L15_2.type = L16_2
    L16_2 = L14_2.reward_type
    L15_2.reward_type = L16_2
    L16_2 = L14_2.reward_id
    L15_2.id = L16_2
    L16_2 = L14_2.reward_amount
    L15_2.amount = L16_2
    L16_2 = L14_2.reward_variants
    L15_2.variants = L16_2
    L16_2 = L14_2.reward_tag
    L15_2.tag = L16_2
    L16_2 = L14_2.is_donate
    L15_2.is_donate = L16_2
    L16_2 = L14_2.progress_target
    L15_2.progress = L16_2
    L16_2 = L14_2.progress_target
    if L16_2 == L5_2 then
      L16_2 = L14_2.is_donate
      if L16_2 then
        L9_2 = L15_2
    end
    else
      L16_2 = table
      L16_2 = L16_2.insert
      L17_2 = L8_2
      L18_2 = L15_2
      L16_2(L17_2, L18_2)
    end
  end
  L10_2 = 330
  L11_2 = 30
  L12_2 = #L8_2
  L12_2 = L12_2 * L11_2
  L12_2 = L10_2 - L12_2
  L13_2 = L12_2 / L5_2
  L14_2 = 0
  L15_2 = ipairs
  L16_2 = L8_2
  L15_2, L16_2, L17_2 = L15_2(L16_2)
  for L18_2, L19_2 in L15_2, L16_2, L17_2 do
    L20_2 = L19_2.progress
    L20_2 = L20_2 * L13_2
    L20_2 = L14_2 + L20_2
    L22_2 = A0_2
    L21_2 = A0_2.fill_trophy_reward
    L23_2 = L7_2
    L24_2 = L19_2
    L25_2 = {}
    L26_2 = L20_2
    L27_2 = 0
    L25_2[1] = L26_2
    L25_2[2] = L27_2
    L21_2(L22_2, L23_2, L24_2, L25_2)
    L21_2 = L11_2 / 2
    L21_2 = L20_2 + L21_2
    L22_2 = L19_2.progress
    if L22_2 == L5_2 then
      L22_2 = L11_2 / 2
      if L22_2 then
        goto lbl_123
      end
    end
    L22_2 = 0
    ::lbl_123::
    L21_2 = L21_2 + L22_2
    L19_2.x_coord = L21_2
    L14_2 = L14_2 + L11_2
  end
  L16_2 = A0_2
  L15_2 = A0_2.fill_trophy_reward
  L17_2 = L7_2
  L18_2 = L9_2
  L19_2 = {}
  L20_2 = #L8_2
  L20_2 = L20_2 * L11_2
  L21_2 = L9_2.progress
  L21_2 = L21_2 * L13_2
  L20_2 = L20_2 + L21_2
  L21_2 = 0
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L15_2(L16_2, L17_2, L18_2, L19_2)
  L16_2 = A0_2
  L15_2 = A0_2.fill_progress
  L17_2 = L8_2
  L18_2 = L5_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = A0_2.window
  if L15_2 then
    L15_2 = A0_2.window
    L15_2 = L15_2.update_dots
    if L15_2 then
      L15_2 = A0_2.window
      L16_2 = L15_2
      L15_2 = L15_2.update_dots
      L15_2(L16_2)
    end
  end
end

L14_1.update_trophy_road = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L4_2 = L2_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.tournament_road
  L6_2 = {}
  L7_2 = A2_2.is_donate
  L6_2.is_donate = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_reward_taken
  L9_2 = A2_2.item_id
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L6_2.disabled = L7_2
  L8_2 = L5_2
  L7_2 = L5_2.is_trophy_reward_available
  L9_2 = A2_2.item_id
  L10_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = {}
  L8_2.name = "/images/animations/legend_item_back.nxa"
  L8_2.scale = 0.34
  L8_2.need_pulse = L7_2
  L9_2 = L6_1.fill_tournament_reward
  L10_2 = A1_2
  L11_2 = A2_2
  L12_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  if L9_2 then
    L9_2.position = A3_2
    L10_2 = A2_2.is_donate
    L10_2 = A2_2.is_donate
    L10_2 = not L10_2 or L10_2 and L10_2
    L8_2.no_bliss = L10_2
    L11_2 = L9_2
    L10_2 = L9_2.findWidget
    L12_2 = "reward_container"
    L10_2 = L10_2(L11_2, L12_2)
    L12_2 = L9_2
    L11_2 = L9_2.findWidget
    L13_2 = "reward_animation"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.object = nil
    L12_2 = L14_1
    L13_2 = L12_2
    L12_2 = L12_2.add_anim
    L14_2 = L10_2
    L15_2 = L8_2
    L12_2(L13_2, L14_2, L15_2)
    L12_2 = L9_1.setup_button_click
    L14_2 = L9_2
    L13_2 = L9_2.findWidget
    L15_2 = "reward"
    L13_2 = L13_2(L14_2, L15_2)
    
    function L14_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.trophy_reward_click
      L2_3 = L9_2
      L3_3 = L2_3
      L2_3 = L2_3.findWidget
      L4_3 = "reward"
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = A2_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L12_2(L13_2, L14_2)
  end
end

L14_1.fill_trophy_reward = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L3_2 = 330
  L4_2 = L3_2 / A2_2
  L5_2 = A0_2.window
  L5_2 = L5_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "trophy"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "progress"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L2_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.server_time
  L7_2 = L7_2(L8_2)
  L8_2 = L2_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.tournament_road
  L10_2 = L8_2
  L9_2 = L8_2.get_current_progress
  L11_2 = L7_2
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.progressRange = A2_2
  if L9_2 == 0 then
    L6_2.progressPosition = 0
  elseif A2_2 <= L9_2 then
    L6_2.progressPosition = A2_2
  else
    L10_2 = nil
    L11_2 = ipairs
    L12_2 = A1_2
    L11_2, L12_2, L13_2 = L11_2(L12_2)
    for L14_2, L15_2 in L11_2, L12_2, L13_2 do
      L16_2 = L15_2.progress
      if L9_2 <= L16_2 then
        if L10_2 then
          L16_2 = L10_2.x_coord
          if L16_2 then
            goto lbl_43
          end
        end
        L16_2 = 0
        ::lbl_43::
        if L10_2 then
          L17_2 = L10_2.progress
          if L17_2 then
            goto lbl_49
          end
        end
        L17_2 = 0
        ::lbl_49::
        L18_2 = L15_2.progress
        L18_2 = L18_2 - L17_2
        L19_2 = L15_2.x_coord
        L19_2 = L19_2 - L16_2
        L19_2 = L19_2 / L4_2
        L20_2 = L19_2 / L18_2
        L21_2 = L9_2 - L17_2
        L21_2 = L20_2 * L21_2
        L22_2 = L16_2 / L4_2
        L22_2 = L22_2 + L21_2
        L6_2.progressPosition = L22_2
        break
      else
        L10_2 = L15_2
      end
    end
  end
end

L14_1.fill_progress = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.tournament
  L5_2 = L2_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.tournament_road
  L7_2 = L5_2
  L6_2 = L5_2.is_trophy_reward_available
  L8_2 = A2_2.item_id
  L9_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if L6_2 then
    L6_2 = L11_1.tournament_take_trophy_reward
    L7_2 = {}
    L8_2 = A2_2.item_id
    L7_2.reward_id = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = L2_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.execute_drop
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L8_2 = L2_1.instance
      L9_2 = {}
      L9_2.mechanics = "tournament_road"
      L10_2 = L8_2.model
      L10_2 = L10_2.user
      L11_2 = L10_2
      L10_2 = L10_2.get_vip_level
      L10_2 = L10_2(L11_2)
      L9_2.k3 = L10_2
      L11_2 = L5_2
      L10_2 = L5_2.get_trophy_reward
      L12_2 = L3_2
      L13_2 = A2_2.item_id
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L11_2 = L10_2.reward_type
      L12_2 = L3_1.extra_reward_type
      L12_2 = L12_2.none
      if L11_2 == L12_2 then
        L11_2 = L10_2.reward_tag
        if L11_2 ~= "" then
          L11_2 = L8_2.model
          L11_2 = L11_2.user
          L11_2 = L11_2.pvp_arena
          L12_2 = L11_2
          L11_2 = L11_2.get_current_league_level
          L14_2 = L8_2
          L13_2 = L8_2.server_time
          L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L13_2(L14_2)
          L11_2, L12_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
          L13_2 = L10_2.reward_tag
          L9_2.k1 = L13_2
          L9_2.k2 = L12_2
          L14_2 = A0_2
          L13_2 = A0_2.show_chest_open
          L15_2 = A1_2
          L16_2 = L7_2
          L17_2 = L6_2
          L13_2(L14_2, L15_2, L16_2, L17_2)
      end
      else
        L11_2 = L10_2.reward_type
        L12_2 = L3_1.extra_reward_type
        L12_2 = L12_2.legend_soul_stone_rnd
        if L11_2 == L12_2 then
          L11_2 = require
          L12_2 = "window.collection.collection_chest_opening_modal"
          L11_2 = L11_2(L12_2)
          L12_2 = L11_2
          L13_2 = {}
          L14_2 = {}
          L14_2.type = "legend"
          L14_2.scale = 0.3
          L13_2[1] = L14_2
          L14_2 = {}
          L15_2 = L6_2.rewards
          L14_2[1] = L15_2
          L15_2 = L7_2
          L12_2 = L12_2(L13_2, L14_2, L15_2)
          L14_2 = L12_2
          L13_2 = L12_2.show
          L13_2(L14_2)
        else
          L11_2 = L10_2.reward_type
          L12_2 = L3_1.extra_reward_type
          L12_2 = L12_2.titan_soul_stone_rnd
          if L11_2 == L12_2 then
            L11_2 = require
            L12_2 = "window.collection.collection_chest_opening_modal"
            L11_2 = L11_2(L12_2)
            L12_2 = L11_2
            L13_2 = {}
            L14_2 = {}
            L14_2.type = "heroes"
            L14_2.scale = 0.3
            L13_2[1] = L14_2
            L14_2 = {}
            L15_2 = L6_2.rewards
            L14_2[1] = L15_2
            L15_2 = L7_2
            L12_2 = L12_2(L13_2, L14_2, L15_2)
            L14_2 = L12_2
            L13_2 = L12_2.show
            L13_2(L14_2)
          else
            L11_2 = L10_2.reward_type
            L12_2 = L3_1.extra_reward_type
            L12_2 = L12_2.rune_rnd
            if L11_2 == L12_2 then
              L11_2 = L6_2.drop_rune_rnd
              if L11_2 then
                L11_2 = L6_2.drop_rune_rnd
                L11_2 = #L11_2
                if 0 < L11_2 then
                  L11_2 = require
                  L12_2 = "window.rune.random_rune_modal"
                  L11_2 = L11_2(L12_2)
                  L12_2 = L11_2
                  L13_2 = L6_2.drop_rune_rnd
                  L14_2 = L7_2
                  L12_2 = L12_2(L13_2, L14_2)
                  L14_2 = L12_2
                  L13_2 = L12_2.show
                  L13_2(L14_2)
                end
              end
            else
              L11_2 = L9_1.drop_rewards
              L12_2 = A1_2
              L13_2 = L7_2
              L11_2(L12_2, L13_2)
            end
          end
        end
      end
      L11_2 = L10_2.reward_type
      L12_2 = L3_1.extra_reward_type
      L12_2 = L12_2.relic_rnd
      if L11_2 == L12_2 then
        L11_2 = ipairs
        L12_2 = L6_2.rewards
        L11_2, L12_2, L13_2 = L11_2(L12_2)
        for L14_2, L15_2 in L11_2, L12_2, L13_2 do
          L16_2 = L15_2.type
          L17_2 = L3_1.extra_reward_type
          L17_2 = L17_2.relic
          if L16_2 == L17_2 then
            L16_2 = require
            L17_2 = "window.new_relic_modal"
            L16_2 = L16_2(L17_2)
            L17_2 = L15_2.id
            L18_2 = L15_2.tag
            L19_2 = "tournament"
            L16_2 = L16_2(L17_2, L18_2, L19_2)
            L18_2 = L16_2
            L17_2 = L16_2.show
            L17_2(L18_2)
            break
          end
        end
      end
      L11_2 = L5_1.stat_rewards
      L12_2 = L6_2.rewards
      L13_2 = L9_2
      L11_2(L12_2, L13_2)
      L12_2 = A0_2
      L11_2 = A0_2.update_trophy_road
      L11_2(L12_2)
    end
  else
    L6_2 = A2_2.is_donate
    if L6_2 then
      L7_2 = L4_2
      L6_2 = L4_2.has_pass
      L8_2 = L3_2
      L6_2 = L6_2(L7_2, L8_2)
      if not L6_2 then
        L6_2 = A0_2.window
        L7_2 = L6_2
        L6_2 = L6_2.show_pass_window
        L8_2 = A1_2
        L9_2 = A2_2
        L6_2(L7_2, L8_2, L9_2)
    end
    else
      L6_2 = A2_2.progress
      L8_2 = L5_2
      L7_2 = L5_2.get_current_progress
      L9_2 = L3_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L6_2 - L7_2
      L7_2 = nil
      if 0 < L6_2 then
        L8_2 = L0_1.format
        L9_2 = {}
        L10_2 = TRSTR
        L10_2 = L10_2["tournament.trophy_road_hint"]
        L9_2.count = L6_2
        L9_2[1] = L10_2
        L8_2 = L8_2(L9_2)
        L7_2 = L8_2
      end
      L8_2 = L6_1.get_collection_reward_info
      L9_2 = A2_2
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = A2_2.reward_type
      L10_2 = L3_1.extra_reward_type
      L10_2 = L10_2.relic_rnd
      if L9_2 == L10_2 then
        L9_2 = A0_2.relic_rnd_reward_popup
        L10_2 = L9_2
        L9_2 = L9_2.update_info
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
        L9_2 = A0_2.relic_rnd_reward_popup
        L9_2 = L9_2.root
        L10_2 = L9_2
        L9_2 = L9_2.show_on_widget
        L11_2 = A1_2
        L9_2(L10_2, L11_2)
      else
        L9_2 = A0_2.sb_popup
        L10_2 = L9_2
        L9_2 = L9_2.update_info
        L11_2 = L8_2
        L9_2(L10_2, L11_2)
        L9_2 = A0_2.sb_popup
        L9_2 = L9_2.root
        L10_2 = L9_2
        L9_2 = L9_2.show_on_widget
        L11_2 = A1_2
        L9_2(L10_2, L11_2)
      end
    end
  end
end

L14_1.trophy_reward_click = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = {}
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.left
  L8_2 = A1_2.absolutePosition
  L8_2 = L8_2.top
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = ipairs
  L8_2 = A3_2.chests
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.rewards
    L13_2 = {}
    L13_2.scale = 0.18
    L13_2.chest_pos = L6_2
    L14_2 = L11_2.type
    L13_2.type = L14_2
    L14_2 = L11_2.level
    L13_2.league = L14_2
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L4_2
    L16_2 = L13_2
    L14_2(L15_2, L16_2)
    L14_2 = table
    L14_2 = L14_2.insert
    L15_2 = L5_2
    L16_2 = L12_2
    L14_2(L15_2, L16_2)
  end
  L7_2 = require
  L8_2 = "window.offers_shop.multy_chest_opening_modal"
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2
  L9_2 = L4_2
  L10_2 = L5_2
  L11_2 = A2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L10_2 = L8_2
  L9_2 = L8_2.show
  L9_2(L10_2)
end

L14_1.show_chest_open = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.Thread
  L5_2 = L4_2
  L4_2 = L4_2.Clear
  L4_2(L5_2)
  L4_2 = A2_2.need_pulse
  if L4_2 then
    L4_2 = L10_1.pulse_widget
    L5_2 = L3_2
    L6_2 = nil
    L7_2 = 1.1
    L8_2 = 2
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L4_2 = A2_2.no_bliss
  if not L4_2 then
    L5_2 = A1_2
    L4_2 = A1_2.findWidget
    L6_2 = "reward_animation"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.inheritsPick = true
    L5_2 = Sandbox
    L5_2 = L5_2.ContainerBlend
    L5_2 = L5_2()
    L7_2 = L5_2
    L6_2 = L5_2.GetTransformModificator
    L6_2 = L6_2(L7_2)
    L7_2 = L4_2.width
    L8_2 = L4_2.height
    L9_2 = Sandbox
    L9_2 = L9_2.Vector2f
    L10_2 = L7_2 * 0.5
    L11_2 = L8_2 * 0.5
    L9_2 = L9_2(L10_2, L11_2)
    L6_2.Translate = L9_2
    L9_2 = L8_1.load_skeleton_animation
    L10_2 = {}
    L11_2 = A2_2.name
    L10_2.skelet = L11_2
    L11_2 = A2_2.scale
    L10_2.scale = L11_2
    L9_2 = L9_2(L10_2)
    L10_2 = L3_2.Thread
    L11_2 = L10_2
    L10_2 = L10_2.AddThread
    L12_2 = L9_2.controller
    L10_2(L11_2, L12_2)
    L10_2 = L9_2.controller
    L11_2 = L10_2
    L10_2 = L10_2.StartAnimation
    L12_2 = "Loop"
    L13_2 = true
    L10_2(L11_2, L12_2, L13_2)
    L4_2.object = L5_2
    L11_2 = L5_2
    L10_2 = L5_2.AddObject
    L12_2 = L9_2.container
    L10_2(L11_2, L12_2)
  end
end

L14_1.add_anim = L15_1
return L14_1
