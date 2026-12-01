local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.constants"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.context"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.hero_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.actions"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.resource_drop_label"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.campaign.stage_multi_raid_reward_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.select_count_tap_helper"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "model.modifiers"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "scenes.stage_battle_scene"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.battle_start_base_modal1"
L18_1 = L18_1(L19_1)
L19_1 = L0_1.class
L20_1 = L18_1
L19_1 = L19_1(L20_1)
L19_1.name = "campaign_battle_start"
L20_1 = {}
L21_1 = 10
L22_1 = 5
L23_1 = 3
L20_1[1] = L21_1
L20_1[2] = L22_1
L20_1[3] = L23_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L3_1.stages
  L2_2 = L2_2.by_id
  L3_2 = A1_2.stage_id
  L2_2 = L2_2[L3_2]
  A0_2.stage_def = L2_2
  A0_2.type = "campaign"
  A0_2.raid_cmd = "start_stage_raid"
  A0_2.layout = "ui/battle_start/campaign_window.layout"
  A0_2._fill_info_first_time = true
end

L19_1._init = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L13_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "common_energy_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.energy_label = L1_2
  L1_2 = L11_1.configure_energy_label
  L2_2 = A0_2.energy_label
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findSkinWidget
  L3_2 = "Caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L1_2.position
  L3_2 = L3_2.left
  L3_2 = 2 * L3_2
  L4_2 = A0_2.energy_label
  L4_2 = L4_2._root
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L3_2 = L3_2 + L4_2
  L4_2 = L1_2.position
  L4_2 = L4_2.top
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.position = L2_2
  L2_2 = {}
  L3_2 = L1_2.size
  L3_2 = L3_2.width
  L4_2 = A0_2.energy_label
  L4_2 = L4_2._root
  L4_2 = L4_2.size
  L4_2 = L4_2.width
  L4_2 = 1.5 * L4_2
  L3_2 = L3_2 - L4_2
  L4_2 = L1_2.size
  L4_2 = L4_2.height
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L1_2.size = L2_2
  L2_2 = L15_1
  L3_2 = {}
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "inc_raid"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.increase_btn = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "dec_raid"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.decrease_btn = L4_2
  L4_2 = A0_2.raid_count
  L3_2.value = L4_2
  L4_2 = A0_2.max_raid
  L3_2.max_value = L4_2
  L2_2 = L2_2(L3_2)
  A0_2.select_count_helper = L2_2
  L2_2 = A0_2
  L3_2 = A0_2.select_count_helper
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_2.raid_count = A1_3
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.update_raid
    L2_3(L3_3)
  end
  
  L3_2.set_external_value = L4_2
end

L19_1.on_show = L21_1

function L21_1(A0_2, A1_2)
  local L2_2
  L2_2 = L6_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.stages
  L2_2 = L2_2[A1_2]
  return L2_2
end

L19_1.get_stage_info = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.stage_def
  L2_2 = 1
  L3_2 = ipairs
  L4_2 = L3_1.stages
  L4_2 = L4_2.by_chapter_id_sorted
  L5_2 = L1_2.chapter_id
  L4_2 = L4_2[L5_2]
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.id
    L9_2 = L1_2.id
    if L8_2 == L9_2 then
      break
    end
    L8_2 = L7_2.level
    L9_2 = L1_2.level
    if L8_2 == L9_2 then
      L2_2 = L2_2 + 1
    end
  end
  return L2_2
end

L19_1.get_stage_number = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.stage_def
  L2_2 = L1_2.id
  L3_2 = L1_2.chapter_id
  L4_2 = A0_2.root
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["battle.start.stage_name_format"]
  L9_2 = A0_2
  L8_2 = A0_2.get_stage_number
  L8_2 = L8_2(L9_2)
  L6_2.num = L8_2
  L8_2 = TRSTR
  L9_2 = "stage."
  L10_2 = L2_2
  L11_2 = ".name"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L8_2 = L8_2[L9_2]
  L6_2.name = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chapter_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["battle.start.chapter_name_format"]
  L6_2.num = L3_2
  L6_2.name = ""
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "chapter_val"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "chapter."
  L7_2 = L3_2
  L8_2 = ".name"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hardness_label"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L6_2 = "battle.hardness."
  L7_2 = L1_2.level
  L6_2 = L6_2 .. L7_2
  L5_2 = L5_2[L6_2]
  L4_2.caption = L5_2
  L4_2 = L6_1.instance
  L5_2 = L16_1.get_modifier
  L6_2 = L4_2
  L7_2 = "campaign_drop"
  L9_2 = L4_2
  L8_2 = L4_2.server_time
  L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L5_2 ~= 0 then
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "loot_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2.trophies
    L8_2 = " #67EF54+"
    L9_2 = L5_2
    L10_2 = "%"
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2.caption = L7_2
  else
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "loot_label"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = TRSTR
    L7_2 = L7_2.trophies
    L6_2.caption = L7_2
  end
end

L19_1.fill_captions = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L17_1.get_stat_mechanics
  L2_2 = A0_2.stage_def
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  A0_2.stat_mechanics = L1_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.fill_info
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_stage_info
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L6_1.instance
  L2_2 = L2_2.tutorial
  L3_2 = L2_2
  L2_2 = L2_2.is_line_complete
  L4_2 = "intro"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = A0_2.stage_def
    L2_2 = L2_2.id
    if L2_2 == 1 then
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "energy_label"
      L2_2 = L2_2(L3_2, L4_2)
      L3_2 = "0"
      L4_2 = "#ffffff"
      L5_2 = TRSTR
      L5_2 = L5_2.icon_energy
      L3_2 = L3_2 .. L4_2 .. L5_2
      L2_2.caption = L3_2
  end
  else
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "energy_label"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L1_2
    L3_2 = L1_2.get_energy_cost
    L3_2 = L3_2(L4_2)
    L4_2 = "#ffffff"
    L5_2 = TRSTR
    L5_2 = L5_2.icon_energy
    L3_2 = L3_2 .. L4_2 .. L5_2
    L2_2.caption = L3_2
  end
end

L19_1.fill_info = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_update_vip
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_chances
  L1_2(L2_2)
  L1_2 = A0_2.select_count_helper
  if L1_2 then
    L1_2 = A0_2.select_count_helper
    L2_2 = L1_2
    L1_2 = L1_2.update_data
    L3_2 = {}
    L4_2 = A0_2.raid_count
    L3_2.value = L4_2
    L4_2 = A0_2.max_raid
    L3_2.max_value = L4_2
    L1_2(L2_2, L3_2)
  end
end

L19_1.on_update_vip = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.fill_stars
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "raid_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A1_2.stars
  L3_2 = L3_2 == 3
  L2_2.visible = L3_2
end

L19_1.fill_stars = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.stage_def
  L1_2 = L1_2.id
  L3_2 = A0_2
  L2_2 = A0_2.get_stage_info
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.stage_def
  L5_2 = L2_2
  L4_2 = L2_2.get_energy_cost
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L6_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_energy
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_vip_level_settings
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = L6_2 / L4_2
  L8_2 = L8_2(L9_2)
  A0_2.max_raid = L8_2
  L9_2 = false
  L10_2 = L3_2.max_day_starts
  if L10_2 then
    L10_2 = L3_2.max_day_starts
    if L10_2 ~= 0 then
      L10_2 = L3_2.max_day_starts
      L12_2 = L2_2
      L11_2 = L2_2.get_day_starts
      L13_2 = L5_2
      L11_2 = L11_2(L12_2, L13_2)
      L10_2 = L10_2 - L11_2
      L11_2 = L0_1.iif
      L12_2 = 0 < L10_2
      L13_2 = L10_2
      L14_2 = L3_2.max_day_starts
      L11_2 = L11_2(L12_2, L13_2, L14_2)
      A0_2.max_raid = L11_2
      L9_2 = L10_2 == 0
    end
  end
  L10_2 = A0_2.max_raid
  if L10_2 == 0 then
    A0_2.max_raid = 10
  end
  L10_2 = A0_2.raid_count
  if not L10_2 then
    L10_2 = L3_2.level
    L10_2 = L20_1[L10_2]
    A0_2.raid_count = L10_2
  end
  if L9_2 then
    L10_2 = A0_2.max_raid
    A0_2.raid_count = L10_2
  end
  L10_2 = A0_2.raid_count
  L11_2 = A0_2.max_raid
  if L10_2 > L11_2 then
    L10_2 = A0_2.max_raid
    A0_2.raid_count = L10_2
  end
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "dec_raid"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.raid_multiple
  if L11_2 then
    L11_2 = A0_2.raid_count
    L11_2 = 1 < L11_2
  end
  L10_2.enabled = L11_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "inc_raid"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.raid_multiple
  if L11_2 then
    L11_2 = A0_2.raid_count
    L12_2 = A0_2.max_raid
    L11_2 = L11_2 < L12_2
  end
  L10_2.enabled = L11_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "raid_number_button"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2
  L10_2 = L10_2.changeWidgetSkin
  L12_2 = L7_2.raid_multiple
  if L12_2 then
    L12_2 = "nx_common_green_button"
    if L12_2 then
      goto lbl_112
    end
  end
  L12_2 = "nx_common_gray_button"
  ::lbl_112::
  L10_2(L11_2, L12_2)
  L11_2 = A0_2
  L10_2 = A0_2.update_raid
  L10_2(L11_2)
end

L19_1.update_raid_info = L21_1

function L21_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_stage_info
  L3_2 = A0_2.stage_def
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_energy_cost
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.raid_count
  L3_2 = L2_2 * L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "raid_number_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["battle.stage_start.multi_raid_format"]
  L8_2 = A0_2.raid_count
  L6_2.raids = L8_2
  L6_2.cost = L3_2
  L8_2 = TRSTR
  L8_2 = L8_2.icon_energy
  L6_2.currency = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "raid_button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["battle.stage_start.single_raid_format"]
  L6_2.cost = L2_2
  L8_2 = TRSTR
  L8_2 = L8_2.icon_energy
  L6_2.currency = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L4_2.caption = L5_2
  L4_2 = L6_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L5_2 = L4_2
  L4_2 = L4_2.get_vip_level_settings
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "dec_raid"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.raid_multiple
  if L6_2 then
    L6_2 = A0_2.raid_count
    L6_2 = 1 < L6_2
  end
  L5_2.enabled = L6_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "inc_raid"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L4_2.raid_multiple
  if L6_2 then
    L6_2 = A0_2.raid_count
    L7_2 = A0_2.max_raid
    L6_2 = L6_2 < L7_2
  end
  L5_2.enabled = L6_2
end

L19_1.update_raid = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = A2_2 or nil
  if not A2_2 then
    L3_2 = {}
  end
  L4_2 = A0_2.stage_def
  L6_2 = A0_2
  L5_2 = A0_2.get_stage_info
  L7_2 = L4_2.id
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L6_1.instance
  L7_2 = L6_2
  L6_2 = L6_2.server_time
  L6_2 = L6_2(L7_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_energy_cost
  L7_2 = L7_2(L8_2)
  L8_2 = L6_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.get_energy
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 > L8_2 then
    L9_2 = L3_2.check_energy
    if L9_2 then
      return
    end
    L3_2.check_energy = true
    L9_2 = L11_1.add_energy
    L10_2 = {}
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["battle.need_more_energy_to_start_format"]
    L12_2.energy_cost = L7_2
    L14_2 = TRSTR
    L14_2 = L14_2.icon_energy
    L12_2.energy_icon = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L10_2.text = L11_2
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.go_next
      L2_3 = A1_2
      L3_3 = L3_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L10_2.wait_callback = L11_2
    L9_2(L10_2)
    return
  end
  A0_2.accepted = true
  L10_2 = A0_2
  L9_2 = A0_2.close
  L11_2 = {}
  L11_2.mute = true
  L9_2(L10_2, L11_2)
end

L19_1.go_next = L21_1

function L21_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L19_1.baseclass
  L4_2 = L4_2.check_raid
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  if not L4_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L6_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.user
  L6_2 = L5_2
  L5_2 = L5_2.get_energy
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.get_stage_info
  L8_2 = A0_2.stage_def
  L8_2 = L8_2.id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L6_2
  L7_2 = L6_2.get_energy_cost
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2 * A1_2
  if L5_2 < L8_2 then
    L8_2 = A3_2.check_energy
    if L8_2 then
      L8_2 = false
      return L8_2
    end
    A3_2.check_energy = true
    L8_2 = L11_1.add_energy
    L9_2 = {}
    L10_2 = L0_1.format
    L11_2 = {}
    L12_2 = TRSTR
    L12_2 = L12_2["battle.need_more_energy_to_start_format"]
    L13_2 = L7_2 * A1_2
    L11_2.energy_cost = L13_2
    L13_2 = TRSTR
    L13_2 = L13_2.icon_energy
    L11_2.energy_icon = L13_2
    L11_2[1] = L12_2
    L10_2 = L10_2(L11_2)
    L9_2.text = L10_2
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.do_raid
      L2_3 = A1_2
      L3_3 = A2_2
      L4_3 = A3_2
      L0_3(L1_3, L2_3, L3_3, L4_3)
    end
    
    L9_2.wait_callback = L10_2
    L8_2(L9_2)
    L8_2 = false
    return L8_2
  end
  L8_2 = true
  return L8_2
end

L19_1.check_raid = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_msg_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["battle.start.campaign_raid_popup_text"]
  L2_2(L3_2, L4_2, L5_2)
end

L19_1.on_collect_stars_MouseButtonPressed = L21_1

function L21_1(A0_2)
  local L1_2, L2_2
  L1_2 = L19_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.energy_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
end

L19_1.on_close = L21_1

function L21_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_stage_info
  L5_2 = A0_2.stage_def
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L14_1
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A0_2.search_item
  L8_2 = {}
  L9_2 = A0_2.type
  L8_2.type = L9_2
  L9_2 = A0_2.stage_def
  L8_2.stage_def = L9_2
  L9_2 = A0_2.stat_mechanics
  L8_2.stat_mechanics = L9_2
  L10_2 = L3_2
  L9_2 = L3_2.get_energy_cost
  L9_2 = L9_2(L10_2)
  L8_2.energy_cost = L9_2
  return L4_2(L5_2, L6_2, L7_2, L8_2)
end

L19_1.get_raid_rewards_modal = L21_1

function L21_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L19_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.select_count_helper
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L19_1.update = L21_1

function L21_1(A0_2, ...)
  local L1_2
end

L19_1.on_inc_raid_MouseButtonClick = L21_1

function L21_1(A0_2, ...)
  local L1_2
end

L19_1.on_dec_raid_MouseButtonClick = L21_1
return L19_1
