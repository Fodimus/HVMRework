local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.hero_info.hero_base_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.item_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.relic_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.anim.money_get"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.string"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.anim.icon"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "model.commands"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "client.utils"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "utils.time"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "utils.unit_utils"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "window.hero_item.hero_item_modal"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "alerts.quality_up"
L19_1 = L19_1(L20_1)
L20_1 = require
L21_1 = "alerts.evolution"
L20_1 = L20_1(L21_1)
L21_1 = require
L22_1 = "window.inventory.modal"
L21_1 = L21_1(L22_1)
L22_1 = require
L23_1 = "window.hero_info.hero_fast_upgrade_modal"
L22_1 = L22_1(L23_1)
L23_1 = require
L24_1 = "ui.resource_drop_label"
L23_1 = L23_1(L24_1)
L24_1 = require
L25_1 = "alerts.how_get_hero"
L24_1 = L24_1(L25_1)
L25_1 = require
L26_1 = "alerts.how_get_legend_hero"
L25_1 = L25_1(L26_1)
L26_1 = require
L27_1 = "alerts.how_get_unic_hero"
L26_1 = L26_1(L27_1)
L27_1 = require
L28_1 = "window.hero_info.hero_fast_equip_modal"
L27_1 = L27_1(L28_1)
L28_1 = require
L29_1 = "window.chest.sign_coins_chests_modal"
L28_1 = L28_1(L29_1)
L29_1 = require
L30_1 = "window.unlock_skin_modal"
L29_1 = L29_1(L30_1)
L30_1 = require
L31_1 = "window.unlock_epic_skin_modal"
L30_1 = L30_1(L31_1)
L31_1 = require
L32_1 = "model.attribs"
L31_1 = L31_1(L32_1)
L32_1 = require
L33_1 = "utils.animation"
L32_1 = L32_1(L33_1)
L33_1 = require
L34_1 = "window.unlock_action_skin_modal"
L33_1 = L33_1(L34_1)
L34_1 = require
L35_1 = "client.config"
L34_1 = L34_1(L35_1)
L35_1 = require
L36_1 = "ui.hero_cell"
L35_1 = L35_1(L36_1)
L36_1 = require
L37_1 = "window.rune.rune_use_modal"
L36_1 = L36_1(L37_1)
L37_1 = require
L38_1 = "window.rune.rune_popup"
L37_1 = L37_1(L38_1)
L38_1 = require
L39_1 = "ui.scene_manager"
L38_1 = L38_1(L39_1)
L39_1 = require
L40_1 = "window.hero_info.hero_potential_modal"
L39_1 = L39_1(L40_1)
L40_1 = require
L41_1 = "window.hero_info.resonance_upgrade_modal"
L40_1 = L40_1(L41_1)
L41_1 = L0_1.class
L42_1 = L2_1
L41_1 = L41_1(L42_1)
L41_1.name = "hero_modal"

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L41_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/hero_info/window.layout"
  L3_2 = A0_2.layout_subitems
  if not L3_2 then
    L3_2 = {}
    A0_2.layout_subitems = L3_2
  end
  L3_2 = A0_2.layout_subitems
  L3_2 = L3_2[1]
  L3_2.layout = "ui/hero_info/common_window_opened.layout"
  L3_2 = A0_2.layout_subitems
  L3_2 = L3_2[2]
  L3_2.layout = "ui/hero_info/common_opend_hero.layout"
  L3_2 = "ui/hero_info/common_hero_evo_info_opened.layout"
  L4_2 = L5_1.instance
  L4_2 = L4_2.available
  L5_2 = L4_2
  L4_2 = L4_2.relics_unlocked
  L4_2 = L4_2(L5_2)
  if L4_2 then
    L3_2 = "ui/hero_info/relic_hero_info.layout"
  end
  L4_2 = table
  L4_2 = L4_2.insert
  L5_2 = A0_2.layout_subitems
  L6_2 = {}
  L6_2.layout = L3_2
  L4_2(L5_2, L6_2)
  A0_2.heroes_list = A1_2
  L5_2 = A0_2
  L4_2 = A0_2.select_hero
  L6_2 = assert
  L7_2 = L0_1.ifind
  L8_2 = A0_2.heroes_list
  
  function L9_2(A0_3)
    local L1_3
    L1_3 = A2_2
    L1_3 = A0_3 == L1_3
    return L1_3
  end
  
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2, L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end

L41_1._init = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.hero_index = A1_2
  L2_2 = L3_1.units
  L2_2 = L2_2.by_id
  L3_2 = assert
  L4_2 = A0_2.heroes_list
  L4_2 = L4_2[A1_2]
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  A0_2.hero_def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_time_for_change_appearance
  L2_2 = L2_2(L3_2)
  A0_2.time_to_change = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_time_change_appearance
  L4_2 = 0
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.selected_skin = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.get_hero_model
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.active_skin
  if not L2_2 then
    L2_2 = 0
  end
  A0_2.active_skin = L2_2
end

L41_1.select_hero = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.units_additional_appearance
  L3_2 = L3_2.by_unit_id
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L3_2 = L3_2[L4_2]
  if L3_2 then
    L1_2 = L3_2.change_at
    L4_2 = L3_2.end_at
    if L4_2 then
      L4_2 = L3_2.end_at
      if L4_2 ~= 0 then
        L4_2 = L3_2.change_at
        if L2_2 > L4_2 then
          L1_2 = L3_2.end_at
        end
      end
    end
    L4_2 = L1_2 - L2_2
    L5_2 = log
    L5_2 = L5_2.debug
    L6_2 = "time_to_change"
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    if L4_2 < 0 then
      L1_2 = nil
    else
      L5_2 = L3_2.announcement
      if L5_2 then
        L5_2 = L3_2.announcement
        if L5_2 ~= 0 then
          L5_2 = L3_2.announcement
          if L4_2 > L5_2 then
            L1_2 = nil
          end
        end
      end
    end
  end
  L4_2 = A0_2.root
  if L4_2 and L1_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "change_appearance_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = true
  end
  if L1_2 then
    L4_2 = L1_2 - L2_2
    if L4_2 then
      goto lbl_59
    end
  end
  L4_2 = 0
  ::lbl_59::
  return L4_2
end

L41_1.get_time_for_change_appearance = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.unlimited_skillpoints
  L4_2 = L1_2
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "get_skill"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "skill_panel_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 1
  L7_2 = not L2_2
  L4_2.visible = L7_2
  L7_2 = A0_2.skill_points
  L8_2 = {}
  L9_2 = L0_1.iif
  L10_2 = L2_2
  L11_2 = L6_2
  L12_2 = L4_2.size
  L12_2 = L12_2.width
  L12_2 = L12_2 + L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2.skill_points
  L10_2 = L10_2.position
  L10_2 = L10_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L7_2 = A0_2.skill_points
  L8_2 = {}
  L9_2 = L0_1.iif
  L10_2 = L2_2
  L11_2 = L5_2.size
  L11_2 = L11_2.width
  L12_2 = 2 * L6_2
  L11_2 = L11_2 - L12_2
  L12_2 = L5_2.size
  L12_2 = L12_2.width
  L13_2 = L4_2.size
  L13_2 = L13_2.width
  L12_2 = L12_2 - L13_2
  L13_2 = 2 * L6_2
  L12_2 = L12_2 - L13_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2.skill_points
  L10_2 = L10_2.size
  L10_2 = L10_2.height
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.size = L8_2
  if L2_2 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.unlimited_skillpoints"]
    L10_2 = L16_1.timediff_tostring
    L11_2 = L3_2
    L12_2 = true
    L10_2 = L10_2(L11_2, L12_2)
    L8_2.time = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = A0_2.skill_points
    L8_2.caption = L7_2
  else
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.user
    L8_2 = L7_2
    L7_2 = L7_2.get_skillpoints_info
    L9_2 = L1_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L4_2
    L8_2 = L4_2.changeWidgetSkin
    L10_2 = L7_2.purchase_max
    if 0 < L10_2 then
      L10_2 = "nx_common_green_button_add"
      if L10_2 then
        goto lbl_86
      end
    end
    L10_2 = "nx_common_gray_button_add"
    ::lbl_86::
    L8_2(L9_2, L10_2)
    L8_2 = L7_2.current
    if L8_2 == 0 then
      L8_2 = L15_1.colors
      L8_2 = L8_2.insufficient
      L9_2 = " "
      L8_2 = L8_2 .. L9_2
      color = L8_2
    else
      L8_2 = L7_2.current
      L9_2 = L7_2.max
      if L8_2 > L9_2 then
        L8_2 = L15_1.colors
        L8_2 = L8_2.overfill
        L9_2 = " "
        L8_2 = L8_2 .. L9_2
        color = L8_2
      else
        color = "#ffffff"
      end
    end
    L8_2 = color
    L9_2 = L11_1.int_to_string
    L10_2 = L7_2.current
    L9_2 = L9_2(L10_2)
    L10_2 = "#ffffff"
    L11_2 = "/"
    L12_2 = L11_1.int_to_string
    L13_2 = L7_2.max
    L12_2 = L12_2(L13_2)
    L13_2 = TRSTR
    L13_2 = L13_2.icon_skillpoints
    L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L9_2 = L7_2.current
    L10_2 = L7_2.max
    if L9_2 < L10_2 then
      L9_2 = "#0fe7ff"
      L10_2 = L16_1.format_time
      L11_2 = L7_2.next_get_time
      L10_2 = L10_2(L11_2)
      L11_2 = "  "
      L12_2 = L8_2
      L8_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    end
    L9_2 = A0_2.skill_points
    L9_2.caption = L8_2
  end
end

L41_1.update_skill_points = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L41_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_skill_points
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_sign_currency
  L2_2(L3_2)
  L2_2 = A0_2.spheres_updater
  L3_2 = L2_2
  L2_2 = L2_2.update
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_time_change_appearance
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_skin_timers
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._need_skins_update
  if L2_2 then
    A0_2._need_skins_update = false
    L3_2 = A0_2
    L2_2 = A0_2.load_hero_skin_list
    L2_2(L3_2)
  end
end

L41_1.update = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = A0_2._skin_timers
  if not L2_2 then
    return
  end
  L2_2 = pairs
  L3_2 = A0_2._skin_timers
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L5_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.server_time
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2.end_time
    L9_2 = L6_2.tz
    L9_2 = L7_2 + L9_2
    L8_2 = L8_2 - L9_2
    if L8_2 < 0 then
      L8_2 = 0
      A0_2._need_skins_update = true
      L9_2 = A0_2._skin_timers
      L9_2[L5_2] = nil
    end
    L9_2 = L6_2.widget
    L10_2 = TRSTR
    L10_2 = L10_2["skin.available_timer"]
    L11_2 = " "
    L12_2 = "#0fe7ff"
    L13_2 = L16_1.timediff_tostring
    L14_2 = L8_2
    L13_2 = L13_2(L14_2)
    L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
    L9_2.caption = L10_2
  end
end

L41_1.update_skin_timers = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  if not L2_2 then
    return
  else
    L2_2 = A0_2.time_to_change
    if 0 < L2_2 then
      L2_2 = A0_2.time_to_change
      L2_2 = L2_2 - A1_2
      A0_2.time_to_change = L2_2
      L2_2 = A0_2.time_to_change
      if L2_2 <= 0 then
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "change_appearance_panel"
        L2_2 = L2_2(L3_2, L4_2)
        L2_2.visible = false
        L3_2 = A0_2
        L2_2 = A0_2.fill_data
        L2_2(L3_2)
      else
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "timer_caption"
        L2_2 = L2_2(L3_2, L4_2)
        L3_2 = L16_1.timediff_tostring
        L4_2 = A0_2.time_to_change
        L3_2 = L3_2(L4_2)
        L4_2 = L0_1.format
        L5_2 = {}
        L6_2 = TRSTR
        L6_2 = L6_2["hero.change_appearance_after"]
        L5_2.time = L3_2
        L5_2[1] = L6_2
        L4_2 = L4_2(L5_2)
        L2_2.caption = L4_2
      end
    else
      L2_2 = A0_2.root
      L3_2 = L2_2
      L2_2 = L2_2.findWidget
      L4_2 = "change_appearance_panel"
      L2_2 = L2_2(L3_2, L4_2)
      L2_2.visible = false
    end
  end
end

L41_1.update_time_change_appearance = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.skins_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.currency_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.coins_label
  if L1_2 then
    L1_2 = A0_2.coins_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
  end
  L1_2 = A0_2.rune_popup
  if L1_2 then
    L1_2 = A0_2.rune_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L41_1.on_close = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2
  L1_2 = A0_2.get_active_skin
  L1_2 = L1_2(L2_2)
  L2_2 = L3_1.skins
  L2_2 = L2_2.by_id
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = L3_1
    L3_2 = L2_2
    L2_2 = L2_2.find_default_skin
    L4_2 = A0_2.hero_def
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L2_2.bg_name
  if not L3_2 then
    L3_2 = "gothic"
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bg_gradient"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "client_bg_left_top"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L4_2
    L5_2 = L4_2.isTypeOf
    L7_2 = "BattleBackgroundWidget"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L5_2 = "gamedata/art/back_heroes/hero_bg_"
      L6_2 = L3_2
      L7_2 = ".jpg"
      L5_2 = L5_2 .. L6_2 .. L7_2
      L7_2 = L4_2
      L6_2 = L4_2.setBackgroundImage
      L8_2 = L5_2
      L9_2 = {}
      L10_2 = L4_2.width
      L10_2 = L10_2 * 3
      L10_2 = 1280 - L10_2
      L10_2 = L10_2 * 0.5
      L11_2 = L4_2.height
      L11_2 = L11_2 * 3
      L11_2 = 720 - L11_2
      L11_2 = L11_2 * 0.5
      L12_2 = L4_2.width
      L12_2 = L12_2 * 3
      L13_2 = L4_2.height
      L13_2 = L13_2 * 3
      L9_2[1] = L10_2
      L9_2[2] = L11_2
      L9_2[3] = L12_2
      L9_2[4] = L13_2
      L10_2 = false
      L6_2(L7_2, L8_2, L9_2, L10_2)
      L4_2.visible = true
    else
      L4_2.visible = false
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_stand"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L17_1.is_premium
    L5_2 = A0_2.hero_def
    L5_2 = L5_2.id
    L4_2 = L4_2(L5_2)
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "hero_stand"
    L5_2 = L5_2(L6_2, L7_2)
    if L4_2 then
      L6_2 = application
      L6_2 = L6_2.resources
      L7_2 = L6_2
      L6_2 = L6_2.GetDelayedImage
      L8_2 = "gamedata/art/common/heroes_stands/hero_stand_leg.nxi"
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        goto lbl_88
      end
    end
    L6_2 = application
    L6_2 = L6_2.resources
    L7_2 = L6_2
    L6_2 = L6_2.GetDelayedImage
    L8_2 = "gamedata/art/common/heroes_stands/hero_stand_"
    L9_2 = L3_2
    L10_2 = ".nxi"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L6_2 = L6_2(L7_2, L8_2)
    ::lbl_88::
    L5_2.image = L6_2
  end
end

L41_1.set_hero_bg = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L10_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/notification_popup.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.error_msg_popup = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skill_points"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_points = L1_2
  L1_2 = L23_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "coins_balance"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.coins_label = L1_2
  L1_2 = A0_2.skill_points_popup
  if not L1_2 then
    L1_2 = L10_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/notification_popup.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.skill_points_popup = L1_2
  end
  L1_2 = A0_2.skins_popup
  if not L1_2 then
    L1_2 = L10_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/notification_popup_skins.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.skins_popup = L1_2
  end
  L1_2 = A0_2.currency_popup
  if not L1_2 then
    L1_2 = L10_1
    L2_2 = MyGUI
    L2_2 = L2_2.LayoutManager
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.loadLayout
    L4_2 = "ui/common/notification_popup_currency.layout"
    L5_2 = ""
    L6_2 = A0_2.root
    L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
    L2_2 = L2_2[1]
    L1_2 = L1_2(L2_2)
    A0_2.currency_popup = L1_2
  end
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L1_2 = L1_2.stats
  L1_2 = L1_2.tz
  A0_2._user_tz = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "evo_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L15_1.updater_boost
  L3_2 = L1_2
  L4_2 = "progressPosition"
  L5_2 = 10
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2.spheres_updater = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_skill_points
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_sign_currency
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.build_equipment_hexes
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
  L2_2 = A0_2.need_pointer
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_pointer
    L2_2(L3_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_time_for_change_appearance
  L2_2 = L2_2(L3_2)
  A0_2.time_to_change = L2_2
end

L41_1.on_show = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.need_pointer
  if L1_2 == "exp" then
    L1_2 = L5_1.instance
    L1_2 = L1_2.advisor
    L2_2 = L1_2
    L1_2 = L1_2.show_btn_advise
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "getexp"
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L3_2(L4_2, L5_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  else
    L1_2 = A0_2.need_pointer
    if L1_2 == "evolve" then
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "evolution"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = L1_2.visible
      if not L2_2 then
        L2_2 = A0_2.root
        L3_2 = L2_2
        L2_2 = L2_2.findWidget
        L4_2 = "get_herostone"
        L2_2 = L2_2(L3_2, L4_2)
        L1_2 = L2_2
      end
      L2_2 = L5_1.instance
      L2_2 = L2_2.advisor
      L3_2 = L2_2
      L2_2 = L2_2.show_btn_advise
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    else
      L1_2 = A0_2.need_pointer
      if L1_2 == "skill" then
        L2_2 = A0_2
        L1_2 = A0_2.get_hero_model
        L1_2 = L1_2(L2_2)
        L2_2 = L1_2
        L1_2 = L1_2.has_skill_for_upgrade
        L1_2, L2_2, L3_2 = L1_2(L2_2)
        if L1_2 then
          L5_2 = A0_2
          L4_2 = A0_2.get_skill_widget
          L6_2 = L3_2
          L4_2 = L4_2(L5_2, L6_2)
          if L4_2 then
            L6_2 = L4_2
            L5_2 = L4_2.findWidget
            L7_2 = "add"
            L5_2 = L5_2(L6_2, L7_2)
            if L5_2 then
              L6_2 = L5_2.visible
              if L6_2 then
                L6_2 = L5_1.instance
                L6_2 = L6_2.advisor
                L7_2 = L6_2
                L6_2 = L6_2.show_btn_advise
                L8_2 = L5_2
                L6_2(L7_2, L8_2)
              end
            end
          end
        end
      else
        L1_2 = A0_2.need_pointer
        if L1_2 == "equip" then
          L1_2 = nil
          L2_2 = nil
          L3_2 = nil
          L5_2 = A0_2
          L4_2 = A0_2.get_hero_model
          L4_2 = L4_2(L5_2)
          L5_2 = L4_2
          L4_2 = L4_2.get_equip_info
          L4_2 = L4_2(L5_2)
          L5_2 = 1
          L6_2 = 6
          L7_2 = 1
          for L8_2 = L5_2, L6_2, L7_2 do
            L9_2 = "equip"
            L10_2 = L8_2
            L11_2 = "_id"
            L9_2 = L9_2 .. L10_2 .. L11_2
            L10_2 = L4_2[L9_2]
            L12_2 = A0_2
            L11_2 = A0_2.get_hero_model
            L11_2 = L11_2(L12_2)
            L12_2 = L11_2
            L11_2 = L11_2.get_equip_id
            L13_2 = L8_2
            L11_2 = L11_2(L12_2, L13_2)
            if L10_2 and L10_2 ~= 0 and L11_2 == 0 then
              L12_2 = L3_1.items
              L12_2 = L12_2.by_id
              L12_2 = L12_2[L10_2]
              L14_2 = A0_2
              L13_2 = A0_2.get_equip_info
              L15_2 = L10_2
              L13_2, L14_2, L15_2 = L13_2(L14_2, L15_2)
              L16_2 = L12_2.level
              L18_2 = A0_2
              L17_2 = A0_2.get_hero_model
              L17_2 = L17_2(L18_2)
              L17_2 = L17_2.level
              if L16_2 <= L17_2 then
                if L13_2 and not L1_2 then
                  L1_2 = L8_2
                end
                if L14_2 and not L2_2 then
                  L2_2 = L8_2
                end
                if L15_2 and not L3_2 then
                  L3_2 = L8_2
                end
              end
            end
          end
          if L1_2 or L2_2 or L3_2 then
            L5_2 = "equip_"
            L6_2 = L1_2 or L6_2
            L6_2 = L2_2 or L6_2
            if not L1_2 and not L2_2 then
              L6_2 = L3_2
            end
            L5_2 = L5_2 .. L6_2
            L6_2 = A0_2.root
            L7_2 = L6_2
            L6_2 = L6_2.findWidget
            L8_2 = L5_2
            L6_2 = L6_2(L7_2, L8_2)
            L7_2 = L5_1.instance
            L7_2 = L7_2.advisor
            L8_2 = L7_2
            L7_2 = L7_2.show_btn_advise
            L9_2 = L6_2
            L7_2(L8_2, L9_2)
          end
        end
      end
    end
  end
end

L41_1.show_pointer = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "skill_points"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.skill_points = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.update_skill_points
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_sign_currency
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "soulstone_sale"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.visible
    if L2_2 then
      L3_2 = L1_2
      L2_2 = L1_2.changeWidgetSkin
      L4_2 = "nx_common_animated_gold_button"
      L2_2(L3_2, L4_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_data
  L2_2(L3_2)
end

L41_1.on_show_modal = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  A0_2.equip_slots = L1_2
  L1_2 = 1
  L2_2 = 6
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "equip_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = MyGUI
    L6_2 = L6_2.LayoutManager
    L6_2 = L6_2.getInstancePtr
    L6_2 = L6_2()
    L7_2 = L6_2
    L6_2 = L6_2.loadLayout
    L8_2 = "ui/hero_info/equip_slot.layout"
    L9_2 = ""
    L10_2 = L5_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = A0_2.equip_slots
    L7_2 = {}
    L7_2.widget = L5_2
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "plus"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.plus = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "text"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.text = L8_2
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "search"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.search = L8_2
    
    function L8_2()
      local L0_3, L1_3
    end
    
    L7_2.on_click = L8_2
    L6_2[L4_2] = L7_2
    L7_2 = L5_2
    L6_2 = L5_2.eventMouseButtonClick
    
    function L8_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_2.equip_slots
      L2_3 = L4_2
      L1_3 = L1_3[L2_3]
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L1_3(L2_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.updateChilds
  L1_2(L2_2)
end

L41_1.build_equipment_hexes = L42_1

function L42_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L41_1.on_window_close_pressed = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  return L1_2(L2_2)
end

L41_1.get_hero_model = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_level_limit
  L2_2 = L2_2(L3_2)
  L4_2 = L1_2
  L3_2 = L1_2.get_max_exp
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.exp
  L5_2 = L3_2 <= L4_2
  L6_2 = L5_2
  L7_2 = L4_2
  L8_2 = L3_2
  return L6_2, L7_2, L8_2
end

L41_1.is_max_exp = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.soul_stone
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = L1_2.id
  end
  if L2_2 then
    L3_2 = L24_1.get_shop
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L3_2 = true
      return L3_2
    end
  end
  L3_2 = false
  return L3_2
end

L41_1.is_in_shop = L42_1

function L42_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L24_1.get_action_info
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L41_1.get_action_info = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L1_2 = A0_2.soul_stone
  L2_2 = L1_2.id
  L3_2 = L5_1.instance
  L5_2 = L3_2
  L4_2 = L3_2.server_time
  L4_2 = L4_2(L5_2)
  L5_2 = L41_1.get_action_info
  L6_2 = "hero_packs"
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L41_1.get_action_info
  L7_2 = "high_hero_packs"
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L41_1.get_action_info
  L8_2 = "newbie_offer"
  L9_2 = L4_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L41_1.get_action_info
  L9_2 = "newbie_offer_alternate"
  L10_2 = L4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L41_1.get_action_info
  L10_2 = "type_s"
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L41_1.get_action_info
  L11_2 = "artifact"
  L12_2 = L4_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L41_1.get_action_info
  L12_2 = "legend_packs"
  L13_2 = L4_2
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L41_1.get_action_info
  L13_2 = "hero_event"
  L14_2 = L4_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = nil
  L14_2 = nil
  L15_2 = nil
  L16_2 = nil
  L17_2 = nil
  L18_2 = nil
  L19_2 = L5_2.active
  if L19_2 then
    L19_2 = L5_2.sale_def
    L13_2 = L19_2 or L13_2
    if L19_2 then
      L19_2 = L5_2.sale_def
      L13_2 = L19_2.item_id
    end
  end
  L19_2 = L6_2.active
  if L19_2 then
    L19_2 = L6_2.def
    L14_2 = L19_2.item_id
  end
  L19_2 = L7_2.active
  if L19_2 then
    L19_2 = L5_1.instance
    L19_2 = L19_2.model
    L19_2 = L19_2.actions
    L19_2 = L19_2.newbie_offer
    L19_2 = L19_2.unit_id
    L20_2 = L3_2.model
    L20_2 = L20_2.heroes
    L20_2 = L20_2[L19_2]
    L21_2 = L20_2.def
    L15_2 = L21_2.soul_stone_id
  end
  L19_2 = L8_2.active
  if not L19_2 then
    L19_2 = L8_2.subscription
    if not L19_2 then
      goto lbl_76
    end
  end
  L19_2 = L5_1.instance
  L19_2 = L19_2.model
  L19_2 = L19_2.actions
  L19_2 = L19_2.newbie_offer_alternate
  L15_2 = L19_2.soul_stone
  ::lbl_76::
  L19_2 = L9_2.active
  if L19_2 then
    L19_2 = L9_2.sale_def
    L16_2 = L19_2 or L16_2
    if L19_2 then
      L19_2 = L9_2.sale_def
      L16_2 = L19_2.item_id
    end
  end
  L19_2 = L10_2.active
  if L19_2 then
    L19_2 = L10_2.sale_def
    L17_2 = L19_2 or L17_2
    if L19_2 then
      L19_2 = L10_2.sale_def
      L17_2 = L19_2.item_id
    end
  end
  L19_2 = L11_2.active
  if L19_2 then
    L19_2 = L11_2.sale_def
    L19_2 = L19_2[1]
    L18_2 = L19_2 or L18_2
    if L19_2 then
      L19_2 = L11_2.sale_def
      L19_2 = L19_2[1]
      L18_2 = L19_2.item_id
    end
  end
  if L2_2 == L13_2 or L2_2 == L14_2 or L2_2 == L15_2 or L2_2 == L16_2 or L2_2 == L17_2 or L2_2 == L18_2 then
    L19_2 = true
    return L19_2
  end
  L19_2 = L12_2.active
  if L19_2 then
    L19_2 = L12_2.current_season
    L19_2 = L19_2.hero_id
    if L19_2 then
      L20_2 = A0_2.id
      if L19_2 == L20_2 then
        L20_2 = true
        return L20_2
      end
    end
  end
  L19_2 = L17_1.is_premium
  L20_2 = A0_2.id
  L19_2 = L19_2(L20_2)
  if L19_2 then
    L19_2 = L5_1.instance
    L20_2 = L19_2
    L19_2 = L19_2.server_time
    L19_2 = L19_2(L20_2)
    L20_2 = L5_1.instance
    L20_2 = L20_2.available
    L21_2 = L20_2
    L20_2 = L20_2.is_hero_in_premium_action
    L22_2 = L19_2
    L23_2 = A0_2.id
    L20_2 = L20_2(L21_2, L22_2, L23_2)
    L21_2 = ipairs
    L22_2 = L20_2 or L22_2
    if not L20_2 then
      L22_2 = {}
    end
    L21_2, L22_2, L23_2 = L21_2(L22_2)
    for L24_2, L25_2 in L21_2, L22_2, L23_2 do
      L26_2 = L25_2.end_at
      if L19_2 < L26_2 then
        L26_2 = true
        return L26_2
      end
    end
  end
  L19_2 = false
  return L19_2
end

L41_1.is_in_actions = L42_1

function L42_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L5_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.model
  L3_2 = L3_2.actions
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = "equality_arena"
  L6_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = L1_2.model
  L4_2 = L4_2.equality_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_season_heroes
  L4_2 = L4_2(L5_2)
  L5_2 = A0_2.id
  L6_2 = L3_2.active
  if L6_2 then
    L6_2 = L0_1.is_element_in_table
    L7_2 = L4_2
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
  end
  return L6_2
end

L41_1.is_in_events = L42_1

function L42_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.start_panel_initial_pos
  if not L3_2 then
    L3_2 = A1_2.position
    A0_2.start_panel_initial_pos = L3_2
  else
    L3_2 = A0_2.start_panel_initial_pos
    A1_2.position = L3_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_stars
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L41_1.create_stars = L42_1

function L42_1(A0_2)
  local L1_2
  L1_2 = L34_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L34_1.gui_show_stars
    L1_2 = L1_2.small_stars
    if A0_2 > L1_2 then
      L1_2 = 1.05
      return L1_2
    else
      L1_2 = 1
      return L1_2
    end
  end
end

function L43_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L35_1.choose_stars_skin
  L5_2 = A2_2.stars
  L6_2 = false
  L7_2 = true
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L6_2 = L3_2
  L5_2 = L3_2.setUserString
  L7_2 = "StarsSkin"
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L42_1
  L6_2 = A2_2.stars
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.getUserString
  L8_2 = "StarsSize"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = string
  L7_2 = L7_2.match
  L8_2 = L6_2
  L9_2 = "(%d+) (%d+)"
  L7_2, L8_2 = L7_2(L8_2, L9_2)
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = tonumber
  L11_2 = L7_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L9_2 = L9_2(L10_2)
  L7_2 = L9_2
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = tonumber
  L11_2 = L8_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2 * L5_2
  L9_2 = L9_2(L10_2)
  L8_2 = L9_2
  L9_2 = L15_1.hero_stars_count_in_level
  L10_2 = A2_2.stars
  L9_2, L10_2 = L9_2(L10_2)
  L11_2 = L9_2 + L10_2
  L12_2 = L15_1.hero_stars_in_level
  L13_2 = A2_2.stars
  L12_2 = L12_2(L13_2)
  L13_2 = 1
  L14_2 = L34_1.gui_show_stars
  L14_2 = L14_2.hero_max
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L3_2
    L17_2 = L3_2.findWidget
    L19_2 = "star_"
    L20_2 = L16_2
    L19_2 = L19_2 .. L20_2
    L17_2 = L17_2(L18_2, L19_2)
    if L17_2 then
      L18_2 = MyGUI
      L18_2 = L18_2.Gui
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.destroyWidget
      L20_2 = L17_2
      L18_2(L19_2, L20_2)
    end
  end
  L13_2 = 1
  L14_2 = L11_2
  L15_2 = 1
  for L16_2 = L13_2, L14_2, L15_2 do
    L18_2 = L3_2
    L17_2 = L3_2.createWidget
    L19_2 = "Widget"
    L20_2 = L4_2
    L21_2 = MyGUI
    L21_2 = L21_2.IntCoord
    L22_2 = 0
    L23_2 = L3_2.height
    L23_2 = L23_2 - L8_2
    L24_2 = L7_2
    L25_2 = L8_2
    L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
    L22_2 = MyGUI
    L22_2 = L22_2.Align
    L22_2 = L22_2()
    L23_2 = "star_"
    L24_2 = L16_2
    L23_2 = L23_2 .. L24_2
    L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
    L17_2.inheritsPick = true
    L17_2.inheritsState = true
  end
  L13_2 = assert
  L15_2 = L3_2
  L14_2 = L3_2.findWidget
  L16_2 = "star_1"
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = tonumber
  L17_2 = L3_2
  L16_2 = L3_2.getUserString
  L18_2 = "StarsStep"
  L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L16_2(L17_2, L18_2)
  L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L15_2 = L5_2 * L15_2
  L14_2 = L14_2(L15_2)
  L15_2 = math
  L15_2 = L15_2.floor
  L16_2 = L3_2.width
  L17_2 = L13_2.width
  L18_2 = L11_2 - 1
  L18_2 = L18_2 * L14_2
  L17_2 = L17_2 + L18_2
  L16_2 = L16_2 - L17_2
  L16_2 = L16_2 / 2
  L15_2 = L15_2(L16_2)
  L16_2 = 1
  L17_2 = L11_2
  L18_2 = 1
  for L19_2 = L16_2, L17_2, L18_2 do
    L21_2 = L3_2
    L20_2 = L3_2.findWidget
    L22_2 = "star_"
    L23_2 = L19_2
    L22_2 = L22_2 .. L23_2
    L20_2 = L20_2(L21_2, L22_2)
    L21_2 = L20_2.position
    L21_2.left = L15_2
    L20_2.position = L21_2
    L20_2.visible = true
    L22_2 = L12_2 >= L19_2
    L20_2.enabled = L22_2
    L15_2 = L15_2 + L14_2
  end
end

L41_1.fill_stars = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A0_2
  L1_2 = A0_2.set_hero_bg
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.get_hero_model
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_hero_max_gs
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "hero_stars"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.create_stars
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L41_1.baseclass
  L4_2 = L4_2._fill_data
  L5_2 = A0_2
  L6_2 = L1_2
  L7_2 = L2_2
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A0_2
  L4_2 = A0_2.hero_check_all_tags
  L4_2 = L4_2(L5_2)
  L5_2 = L12_1.setup_tags_panel
  L6_2 = L4_2
  L7_2 = nil
  L8_2 = true
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "sphere_icon"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L12_1.get_sphere_image
    L7_2 = A0_2.hero_def
    L7_2 = L7_2.id
    L6_2 = L6_2(L7_2)
    L7_2 = images
    L7_2 = L7_2.icons
    L7_2 = L7_2.loot
    L7_2 = L7_2[L6_2]
    L5_2.image = L7_2
  end
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "evolution_line"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "evo_progress"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "evo_progress_label"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = true
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "evolution_label"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2.visible = false
  end
  L10_2 = L3_1.evolve_levels
  L10_2 = L10_2.by_id
  L11_2 = A0_2.hero_data
  L11_2 = L11_2.stars
  L11_2 = L11_2 + 1
  L10_2 = L10_2[L11_2]
  if not L10_2 then
    L7_2.progressRange = 1
    L11_2 = A0_2.spheres_updater
    L12_2 = L11_2
    L11_2 = L11_2.set_value
    L13_2 = 1
    L11_2(L12_2, L13_2)
    L11_2 = A0_2.spheres_updater
    L12_2 = L11_2
    L11_2 = L11_2.force
    L11_2(L12_2)
    L11_2 = TRSTR
    L11_2 = L11_2["inventory.MAXIMUM"]
    L8_2.caption = L11_2
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "evolution"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "get_herostone"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L11_2 = {}
    L12_2 = 173
    L13_2 = L6_2.size
    L13_2 = L13_2.height
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L6_2.size = L11_2
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "special_label_btn"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
    L11_2 = A0_2.root
    L12_2 = L11_2
    L11_2 = L11_2.findWidget
    L13_2 = "special_label"
    L11_2 = L11_2(L12_2, L13_2)
    L11_2.visible = false
  else
    L11_2 = L5_1.instance
    L11_2 = L11_2.model
    L11_2 = L11_2.inventory
    L12_2 = L11_2
    L11_2 = L11_2.get_hero_stones
    L13_2 = A0_2.hero_def
    L13_2 = L13_2.id
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L1_2
    L12_2 = L1_2.get_stones_for_evolve
    L12_2 = L12_2(L13_2)
    L13_2 = A0_2.root
    L14_2 = L13_2
    L13_2 = L13_2.findWidget
    L15_2 = "evolution"
    L13_2 = L13_2(L14_2, L15_2)
    L13_2.visible = true
    L7_2.progressRange = L12_2
    L13_2 = A0_2.spheres_updater
    L14_2 = L13_2
    L13_2 = L13_2.set_value
    L15_2 = math
    L15_2 = L15_2.min
    L16_2 = L11_2
    L17_2 = L12_2
    L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L15_2(L16_2, L17_2)
    L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    L13_2 = A0_2.spheres_updater
    L14_2 = L13_2
    L13_2 = L13_2.force
    L13_2(L14_2)
    L7_2.visible = true
    L13_2 = L11_1.int_to_string
    L14_2 = L11_2
    L13_2 = L13_2(L14_2)
    L14_2 = "/"
    L15_2 = L11_1.int_to_string
    L16_2 = L12_2
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L8_2.caption = L13_2
    if L11_2 >= L12_2 then
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "evolution"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      if L9_2 then
        L9_2.visible = true
      end
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "get_herostone"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = false
      L13_2 = L6_2.size
      L14_2 = A0_2.root
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "evolution"
      L14_2 = L14_2(L15_2, L16_2)
      L14_2 = L14_2.position
      L14_2 = L14_2.left
      L14_2 = L14_2 + 2
      L15_2 = L6_2.position
      L15_2 = L15_2.left
      L14_2 = L14_2 - L15_2
      L13_2.width = L14_2
      L6_2.size = L13_2
      L15_2 = L1_2
      L14_2 = L1_2.get_evolve_cost
      L14_2 = L14_2(L15_2)
      L15_2 = L15_1.configure_purchase_button
      L16_2 = A0_2.root
      L17_2 = L16_2
      L16_2 = L16_2.findWidget
      L18_2 = "evolution"
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = L14_2
      L18_2 = L1_1.currency
      L18_2 = L18_2.gold
      L15_2(L16_2, L17_2, L18_2)
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "special_label_btn"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.visible = false
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "special_label"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.visible = false
    else
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "evolution"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = false
      L13_2 = A0_2.root
      L14_2 = L13_2
      L13_2 = L13_2.findWidget
      L15_2 = "get_herostone"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = true
      L13_2 = L6_2.size
      L14_2 = L5_1.instance
      L14_2 = L14_2.available
      L15_2 = L14_2
      L14_2 = L14_2.relics_unlocked
      L14_2 = L14_2(L15_2)
      if L14_2 then
        L14_2 = A0_2.root
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = "get_herostone"
        L14_2 = L14_2(L15_2, L16_2)
        L14_2 = L14_2.position
        L14_2 = L14_2.left
        L14_2 = L14_2 - 3
        L13_2.width = L14_2
      else
        L14_2 = A0_2.root
        L15_2 = L14_2
        L14_2 = L14_2.findWidget
        L16_2 = "get_herostone"
        L14_2 = L14_2(L15_2, L16_2)
        L14_2 = L14_2.position
        L14_2 = L14_2.left
        L14_2 = L14_2 - 3
        L15_2 = L6_2.position
        L15_2 = L15_2.left
        L14_2 = L14_2 - L15_2
        L13_2.width = L14_2
      end
      L6_2.size = L13_2
      L14_2 = A0_2.is_in_shop
      L15_2 = A0_2.hero_def
      L14_2 = L14_2(L15_2)
      if not L14_2 then
        L14_2 = A0_2.is_in_actions
        L15_2 = A0_2.hero_def
        L14_2 = L14_2(L15_2)
        if not L14_2 then
          L14_2 = A0_2.is_in_events
          L15_2 = A0_2.hero_def
          L14_2 = L14_2(L15_2)
        end
      end
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "special_label_btn"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.visible = L14_2
      L15_2 = A0_2.root
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "special_label"
      L15_2 = L15_2(L16_2, L17_2)
      L15_2.visible = L14_2
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.update_soulstone_sale
  L11_2(L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "upgrade"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L5_1.instance
  L12_2 = L12_2.available
  L13_2 = L12_2
  L12_2 = L12_2.can_equip
  L14_2 = A0_2.hero_data
  L14_2 = L14_2.id
  L12_2, L13_2 = L12_2(L13_2, L14_2)
  L14_2 = L13_2 or L14_2
  if L13_2 then
    L14_2 = L5_1.instance
    L14_2 = L14_2.model
    L14_2 = L14_2.user
    L14_2 = L14_2.resources
    L14_2 = L14_2.gold
    L14_2 = L13_2 <= L14_2
  end
  L15_2 = L1_2.rank
  L16_2 = L1_1.max_promote_level
  if L15_2 >= L16_2 then
    if L12_2 then
      L11_2.enabled = true
      L16_2 = L11_2
      L15_2 = L11_2.changeWidgetSkin
      if L14_2 then
        L17_2 = "nx_common_green_button"
        if L17_2 then
          goto lbl_298
        end
      end
      L17_2 = "nx_common_gray_button"
      ::lbl_298::
      L15_2(L16_2, L17_2)
      L15_2 = TRSTR
      L15_2 = L15_2["hero_info.equip_all"]
      L11_2.caption = L15_2
    else
      L11_2.enabled = false
      L15_2 = TRSTR
      L15_2 = L15_2["inventory.MAXIMUM"]
      L11_2.caption = L15_2
    end
  else
    L15_2 = L15_1.check_equip
    L16_2 = A0_2.hero_data
    L16_2 = L16_2.id
    L17_2 = L5_1.instance
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = TRSTR
    L16_2 = L16_2["hero_info.equip_all"]
    L11_2.enabled = true
    L17_2 = "nx_common_gray_button"
    if L15_2 then
      L17_2 = "nx_common_animated_green_button"
    elseif L12_2 and L14_2 then
      L17_2 = "nx_common_green_button"
    end
    L19_2 = L11_2
    L18_2 = L11_2.changeWidgetSkin
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = L16_2 or L18_2
    if not (not L15_2 and L12_2) or not L16_2 then
      L18_2 = TRSTR
      L18_2 = L18_2["hero_info.upgrade"]
    end
    L11_2.caption = L18_2
  end
  L15_2 = L12_1.setup_button_click
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "get_sign"
  L16_2 = L16_2(L17_2, L18_2)
  
  function L17_2()
    local L0_3, L1_3
    L0_3 = L28_1
    L1_3 = "skin_coins"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L0_3 = L0_3.show
    L0_3(L1_3)
  end
  
  L15_2(L16_2, L17_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "skin_descr_info"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = L12_1.setup_button_click
  L17_2 = L15_2
  
  function L18_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_skins_popup
    L0_3(L1_3)
    L0_3 = A0_2.skins_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget_vert
    L2_3 = L15_2
    L0_3(L1_3, L2_3)
  end
  
  L16_2(L17_2, L18_2)
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "currency_panel_bg"
  L16_2 = L16_2(L17_2, L18_2)
  L18_2 = L16_2
  L17_2 = L16_2.eventMouseButtonClick
  
  function L19_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_currency_popup
    L0_3(L1_3)
    L0_3 = A0_2.currency_popup
    L1_3 = L0_3
    L0_3 = L0_3.show_on_widget
    L2_3 = L16_2
    L0_3(L1_3, L2_3)
  end
  
  L17_2(L18_2, L19_2)
  L17_2 = L5_1.instance
  L17_2 = L17_2.available
  L18_2 = L17_2
  L17_2 = L17_2.has_new_skin_for_hero
  L19_2 = A0_2.hero_def
  L19_2 = L19_2.id
  L17_2 = L17_2(L18_2, L19_2)
  if L17_2 then
    L18_2 = A0_2.root
    L19_2 = L18_2
    L18_2 = L18_2.findSkinWidget
    L20_2 = "red_dot"
    L18_2 = L18_2(L19_2, L20_2)
    L18_2.visible = true
  else
    L18_2 = A0_2.root
    L19_2 = L18_2
    L18_2 = L18_2.findSkinWidget
    L20_2 = "red_dot"
    L18_2 = L18_2(L19_2, L20_2)
    L18_2.visible = false
  end
end

L41_1.fill_data = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L5_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.heroes
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.inventory
  L7_2 = L6_2
  L6_2 = L6_2.get_hero_stones
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_stones_for_evolve
  L7_2 = L7_2(L8_2)
  if L6_2 < L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_error_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["hero_info.not_enough_stones"]
    L12_2 = {}
    L13_2 = A2_2
    L14_2 = A3_2
    L12_2[1] = L13_2
    L12_2[2] = L14_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
end

L41_1.on_evolution_MouseButtonPressed = L43_1

function L43_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._lock_evolution
  if L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.evoluate_hero
  L2_2(L3_2)
end

L41_1.on_evolution_MouseButtonClick = L43_1

function L43_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  if not A1_2 then
    L2_2 = {}
    A1_2 = L2_2
  end
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2 = L2_2[L3_2]
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.get_hero_stones
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.get_stones_for_evolve
  L4_2 = L4_2(L5_2)
  if L3_2 < L4_2 then
    return
  end
  L6_2 = L2_2
  L5_2 = L2_2.get_evolve_cost
  L5_2 = L5_2(L6_2)
  L6_2 = L5_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L6_2 = L6_2.resources
  L6_2 = L6_2.gold
  if L5_2 > L6_2 then
    L6_2 = A1_2.check_gold
    if L6_2 then
      return
    end
    A1_2.check_gold = true
    L7_2 = A0_2
    L6_2 = A0_2.need_more_gold
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = A0_2.hero_def
  L6_2 = L6_2.id
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = A0_2.hero
  L8_2 = L8_2.gs
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.floor
  L9_2 = A0_2.hero
  L9_2 = L9_2.attribs
  L9_2 = L9_2.HP
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2.hero_data
  L10_2 = A0_2.info_hero
  L11_2 = L14_1.evolve_hero
  L12_2 = {}
  L12_2.hero_id = L6_2
  L11_2 = L11_2(L12_2)
  L12_2 = L5_1.instance
  L13_2 = L12_2
  L12_2 = L12_2.execute
  L14_2 = L11_2
  L12_2 = L12_2(L13_2, L14_2)
  if not L12_2 then
    return
  end
  L12_2 = L12_1.absolute_center
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "sphere_icon"
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L13_2(L14_2, L15_2)
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L13_2 = L12_1.absolute_center
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "star_"
  L17_2 = L9_2.stars
  L17_2 = L17_2 + 1
  L16_2 = L16_2 .. L17_2
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L14_2(L15_2, L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
  L14_2 = L9_1.create_fireworks
  L15_2 = {}
  L15_2.start_pos = L12_2
  L16_2 = images
  L16_2 = L16_2.icons
  L16_2 = L16_2.loot
  L16_2 = L16_2.icon_stone
  L15_2.icon = L16_2
  L15_2.modal = A0_2
  L15_2.end_pos = L13_2
  L15_2.skip_sound = true
  L14_2(L15_2)
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "evo_progress"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = A0_2.root
  L16_2 = L15_2
  L15_2 = L15_2.findWidget
  L17_2 = "evo_progress_label"
  L15_2 = L15_2(L16_2, L17_2)
  L15_2.visible = false
  L15_2 = L3_1.evolve_levels
  L15_2 = L15_2.by_id
  L16_2 = L9_2.stars
  L16_2 = L16_2 + 2
  L15_2 = L15_2[L16_2]
  if not L15_2 then
    L16_2 = A0_2.spheres_updater
    L17_2 = L16_2
    L16_2 = L16_2.set_value
    L18_2 = 0
    L16_2(L17_2, L18_2)
  else
    L16_2 = L5_1.instance
    L16_2 = L16_2.model
    L16_2 = L16_2.inventory
    L17_2 = L16_2
    L16_2 = L16_2.get_hero_stones
    L18_2 = A0_2.hero_def
    L18_2 = L18_2.id
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L5_1.instance
    L17_2 = L17_2.model
    L17_2 = L17_2.heroes
    L18_2 = A0_2.hero_def
    L18_2 = L18_2.id
    L17_2 = L17_2[L18_2]
    L18_2 = L17_2
    L17_2 = L17_2.get_stones_for_evolve
    L17_2 = L17_2(L18_2)
    L14_2.progressRange = L17_2
    L18_2 = A0_2.spheres_updater
    L19_2 = L18_2
    L18_2 = L18_2.set_value
    L20_2 = L17_2
    L18_2(L19_2, L20_2)
    L18_2 = A0_2.spheres_updater
    L19_2 = L18_2
    L18_2 = L18_2.force
    L18_2(L19_2)
    L18_2 = A0_2.spheres_updater
    L19_2 = L18_2
    L18_2 = L18_2.set_value
    L20_2 = math
    L20_2 = L20_2.min
    L21_2 = L16_2
    L22_2 = L17_2
    L20_2, L21_2, L22_2 = L20_2(L21_2, L22_2)
    L18_2(L19_2, L20_2, L21_2, L22_2)
  end
  L16_2 = L5_1.instance
  L16_2 = L16_2.model
  L16_2 = L16_2.heroes
  L16_2 = L16_2[L6_2]
  L17_2 = L15_1.spent_items_stat
  L18_2 = {}
  L19_2 = {}
  L20_2 = A0_2.hero_def
  L20_2 = L20_2.soul_stone_id
  L19_2.id = L20_2
  L19_2.amount = L4_2
  L18_2[1] = L19_2
  L19_2 = {}
  L20_2 = "improve_hero_stars"
  L21_2 = tostring
  L22_2 = L6_2
  L21_2 = L21_2(L22_2)
  L19_2.k1 = L21_2
  L21_2 = tostring
  L22_2 = L16_2.stars
  L21_2 = L21_2(L22_2)
  L19_2.k3 = L21_2
  L19_2[1] = L20_2
  L17_2(L18_2, L19_2)
  L17_2 = {}
  L18_2 = "improve_hero_stars"
  L17_2.item = L6_2
  L19_2 = L16_2.level
  L17_2.count = L19_2
  L19_2 = L16_2.stars
  L17_2.k3 = L19_2
  L17_2[1] = L18_2
  if 0 < L5_2 then
    L18_2 = application
    L18_2 = L18_2.stat
    L19_2 = L18_2
    L18_2 = L18_2.spent
    L20_2 = {}
    L20_2.currency = "gold"
    L20_2.amount = L5_2
    L20_2.mechanics = L17_2
    L21_2 = L5_1.instance
    L21_2 = L21_2.model
    L21_2 = L21_2.user
    L21_2 = L21_2.resources
    L21_2 = L21_2.gold
    L20_2.value = L21_2
    L18_2(L19_2, L20_2)
  end
  L18_2 = application
  L18_2 = L18_2.stat
  L19_2 = L18_2
  L18_2 = L18_2.send_event
  L20_2 = "hero_upgrade"
  L21_2 = L17_2
  L18_2(L19_2, L20_2, L21_2)
  L19_2 = A0_2
  L18_2 = A0_2.start_thread
  
  function L20_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    A0_2._lock_evolution = true
    L0_3 = ui_event_sound
    L1_3 = "evolution"
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_data
    L0_3(L1_3)
    L0_3 = math
    L0_3 = L0_3.floor
    L1_3 = A0_2.hero
    L1_3 = L1_3.gs
    L0_3 = L0_3(L1_3)
    L1_3 = math
    L1_3 = L1_3.floor
    L2_3 = A0_2.hero
    L2_3 = L2_3.attribs
    L2_3 = L2_3.HP
    L1_3 = L1_3(L2_3)
    L2_3 = A0_2.hero_data
    L3_3 = L20_1
    L4_3 = {}
    L5_3 = {}
    L6_3 = L9_2
    L5_3.old = L6_3
    L5_3.new = L2_3
    L4_3.hero = L5_3
    L5_3 = {}
    L6_3 = L7_2
    L5_3.old = L6_3
    L5_3.new = L0_3
    L4_3.power = L5_3
    L5_3 = L10_2
    L4_3.old_hero_model = L5_3
    L5_3 = A0_2.info_hero
    L4_3.new_hero_model = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = L0_1.pause
    L5_3 = 1
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.show
    L4_3(L5_3)
    L5_3 = L3_3
    L4_3 = L3_3.wait_close
    L4_3(L5_3)
    L4_3 = L6_1.mark_positive_review_case
    L5_3 = "evolution_hero_star"
    L4_3(L5_3)
    L4_3 = A0_2.skeleton
    L4_3 = L4_3.controller
    L5_3 = L4_3
    L4_3 = L4_3.StartAnimation
    L6_3 = "Cheer"
    L7_3 = 1
    L4_3(L5_3, L6_3, L7_3)
    L4_3 = A0_2.skeleton
    L4_3 = L4_3.controller
    L5_3 = L4_3
    L4_3 = L4_3.AddAnimation
    L6_3 = "Idle"
    L7_3 = 0
    L4_3(L5_3, L6_3, L7_3)
    A0_2._lock_evolution = false
  end
  
  L18_2(L19_2, L20_2)
end

L41_1.evoluate_hero = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L6_2 = A0_2
  L5_2 = A0_2.get_hero_model
  L5_2 = L5_2(L6_2)
  L7_2 = L5_2
  L6_2 = L5_2.all_equip_collected
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = L15_1.check_equip
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.id
    L8_2 = L5_1.instance
    L6_2, L7_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = L5_2.rank
      L9_2 = L1_1.max_promote_level
      if L8_2 < L9_2 then
        L8_2 = log
        L8_2 = L8_2.debug
        L9_2 = "[hero_info] upgrade hero"
        L8_2(L9_2)
        L9_2 = A0_2
        L8_2 = A0_2.do_upgrade_hero
        L8_2(L9_2)
    end
    else
      L8_2 = L5_1.instance
      L8_2 = L8_2.available
      L9_2 = L8_2
      L8_2 = L8_2.can_equip
      L10_2 = A0_2.hero_data
      L10_2 = L10_2.id
      L8_2, L9_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L11_2 = A0_2
        L10_2 = A0_2.show_error_popup
        L12_2 = A1_2
        L13_2 = TRSTR
        L14_2 = "hero_info.upgrade_not_available."
        L15_2 = L7_2
        L14_2 = L14_2 .. L15_2
        L13_2 = L13_2[L14_2]
        L14_2 = {}
        L15_2 = A2_2
        L16_2 = A3_2
        L14_2[1] = L15_2
        L14_2[2] = L16_2
        L10_2(L11_2, L12_2, L13_2, L14_2)
      else
        L10_2 = log
        L10_2 = L10_2.debug
        L11_2 = "[hero_info] equip hero"
        L10_2(L11_2)
        L11_2 = A0_2
        L10_2 = A0_2.do_equip_hero
        L10_2(L11_2)
      end
    end
  else
    L6_2 = log
    L6_2 = L6_2.debug
    L7_2 = "[hero_info] upgrade hero all equip"
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.do_upgrade_hero
    L6_2(L7_2)
  end
end

L41_1.on_upgrade_MouseButtonClick = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.all_equip_collected
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L15_1.check_equip
    L3_2 = A0_2.hero_data
    L3_2 = L3_2.id
    L4_2 = L5_1.instance
    L2_2, L3_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L4_2 = L3_2.cost
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L5_2 = L5_2.resources
      L5_2 = L5_2.gold
      if L4_2 > L5_2 then
        L5_2 = A0_2
        L4_2 = A0_2.need_more_gold
        L6_2 = L3_2.cost
        L4_2(L5_2, L6_2)
        return
      end
      L4_2 = L22_1
      L5_2 = L3_2.will_be_used
      L6_2 = L3_2.cost
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = L4_2
      L5_2 = L4_2.show
      L5_2(L6_2)
      L5_2 = A0_2.thread
      L6_2 = L5_2
      L5_2 = L5_2.AddThread
      
      function L7_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L0_3 = L4_2
        L1_3 = L0_3
        L0_3 = L0_3.wait_close
        L0_3(L1_3)
        L0_3 = L4_2.accepted
        if L0_3 then
          L0_3 = {}
          L1_3 = ipairs
          L2_3 = L3_2.will_be_used
          L1_3, L2_3, L3_3 = L1_3(L2_3)
          for L4_3, L5_3 in L1_3, L2_3, L3_3 do
            L6_3 = L5_3.def
            L6_3 = L6_3.exp
            if L6_3 then
              L6_3 = L5_3.def
              L6_3 = L6_3.exp
              if 0 < L6_3 then
                L6_3 = table
                L6_3 = L6_3.insert
                L7_3 = L0_3
                L8_3 = L5_3
                L6_3(L7_3, L8_3)
              end
            end
          end
          L3_2.exp_items = L0_3
          L1_3 = A0_2
          L2_3 = L1_3
          L1_3 = L1_3.upgrade_hero
          L3_3 = true
          L4_3 = L3_2
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L5_2(L6_2, L7_2)
    end
    return
  else
    L2_2 = L5_1.instance
    L2_2 = L2_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_active
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.upgrade_hero
      L2_2(L3_2)
    else
      L2_2 = L4_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["hero_info.alert.are_you_sure_to_upgrade_hero"]
      L3_2.text = L4_2
      L4_2 = {}
      
      function L5_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.upgrade_hero
        L0_3(L1_3)
      end
      
      L4_2.on = L5_2
      L3_2.ok = L4_2
      L4_2 = {}
      L4_2.red = true
      L3_2.cancel = L4_2
      L2_2(L3_2)
    end
  end
end

L41_1.do_upgrade_hero = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2[L2_2]
  L3_2 = L1_2
  L2_2 = L1_2.all_equip_collected
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = L5_1.instance
    L2_2 = L2_2.available
    L3_2 = L2_2
    L2_2 = L2_2.can_equip
    L4_2 = A0_2.hero_data
    L4_2 = L4_2.id
    L2_2, L3_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      if L3_2 then
        L4_2 = L5_1.instance
        L4_2 = L4_2.model
        L4_2 = L4_2.user
        L4_2 = L4_2.resources
        L4_2 = L4_2.gold
        if L3_2 > L4_2 then
          L5_2 = A0_2
          L4_2 = A0_2.need_more_gold
          L6_2 = L3_2
          L4_2(L5_2, L6_2)
          return
        end
      end
      L4_2 = A0_2.thread
      L5_2 = L4_2
      L4_2 = L4_2.AddThread
      
      function L6_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
        L0_3 = L5_1.instance
        L0_3 = L0_3.available
        L1_3 = L0_3
        L0_3 = L0_3.check_can_equip
        L2_3 = A0_2.hero_data
        L2_3 = L2_3.id
        L0_3, L1_3, L2_3 = L0_3(L1_3, L2_3)
        L3_3 = L27_1
        L4_3 = L2_3 or L4_3
        if not L2_3 then
          L4_3 = {}
        end
        L5_3 = L3_2
        L3_3 = L3_3(L4_3, L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
        L4_3 = L3_3.accepted
        if L4_3 then
          L4_3 = A0_2
          L5_3 = L4_3
          L4_3 = L4_3.equip_items
          L4_3(L5_3)
        end
      end
      
      L4_2(L5_2, L6_2)
    end
    return
  else
    L2_2 = L5_1.instance
    L2_2 = L2_2.tutorial
    L3_2 = L2_2
    L2_2 = L2_2.is_active
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.upgrade_hero
      L2_2(L3_2)
    else
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = "[hero_info] try equip hero - allready equiped"
      L2_2(L3_2)
      L2_2 = L4_1.show
      L3_2 = {}
      L4_2 = TRSTR
      L4_2 = L4_2["hero_info.alert.allready_equiped"]
      L3_2.text = L4_2
      L4_2 = {}
      
      function L5_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.upgrade_hero
        L0_3(L1_3)
      end
      
      L4_2.on = L5_2
      L3_2.ok = L4_2
      L2_2(L3_2)
    end
  end
end

L41_1.do_equip_hero = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2
  L5_2 = require
  L6_2 = "window.hero_info.hero_improve_modal"
  L5_2 = L5_2(L6_2)
  L6_2 = {}
  L7_2 = A0_2.hero_def
  L7_2 = L7_2.id
  L6_2.hero_id = L7_2
  L7_2 = true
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
    L0_3 = L5_2.pointer
    if L0_3 then
      L0_3 = L5_2.pointer
      A0_2.need_pointer = L0_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_pointer
      L0_3(L1_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L41_1.on_power_line_MouseButtonClick = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L6_2 = A0_2
  L5_2 = A0_2.on_power_line_MouseButtonClick
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end

L41_1.on_name_space_MouseButtonClick = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.show_error_popup
  L7_2 = A1_2
  L8_2 = TRSTR
  L8_2 = L8_2["hero_info.stone_description"]
  L9_2 = {}
  L10_2 = A2_2
  L11_2 = A3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L41_1.on_evolution_line_MouseButtonPressed = L43_1

function L43_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A0_2
  L5_2 = A0_2.show_error_popup
  L7_2 = A1_2
  L8_2 = TRSTR
  L8_2 = L8_2["hero_info.exp_description"]
  L9_2 = {}
  L10_2 = A2_2
  L11_2 = A3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L41_1.on_level_line_MouseButtonPressed = L43_1

function L43_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  if A1_2 then
    L4_2 = A0_2
    L3_2 = A0_2.prepare_updrade
    L5_2 = A2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L4_2 = L14_1.promote_hero
  L5_2 = {}
  L5_2.hero_id = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = A0_2.hero
  L6_2 = L6_2.gs
  L5_2 = L5_2(L6_2)
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = A0_2.hero
  L7_2 = L7_2.attribs
  L7_2 = L7_2.HP
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.hero_data
  L8_2 = A0_2.info_hero
  L9_2 = L5_1.instance
  L10_2 = L9_2
  L9_2 = L9_2.execute
  L11_2 = L4_2
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    return
  end
  L9_2 = 0.8
  L10_2 = 0
  if A1_2 then
    L10_2 = 0.4
  end
  L12_2 = A0_2
  L11_2 = A0_2.get_hero_model
  L11_2 = L11_2(L12_2)
  L12_2 = {}
  L13_2 = ipairs
  L14_2 = L7_2.equip
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L12_2
    L20_2 = {}
    L21_2 = L17_2.id
    L20_2.id = L21_2
    L20_2.amount = 1
    L18_2(L19_2, L20_2)
  end
  L13_2 = L15_1.spent_items_stat
  L14_2 = L12_2
  L15_2 = {}
  L16_2 = "improve_hero_rank"
  L17_2 = L11_2.rank
  L15_2.k1 = L17_2
  L15_2[1] = L16_2
  L13_2(L14_2, L15_2)
  L13_2 = {}
  L14_2 = "improve_hero_rank"
  L13_2.item = L3_2
  L15_2 = L11_2.rank
  L13_2.value = L15_2
  L15_2 = L11_2.level
  L13_2.count = L15_2
  L13_2[1] = L14_2
  L14_2 = application
  L14_2 = L14_2.stat
  L15_2 = L14_2
  L14_2 = L14_2.send_event
  L16_2 = "hero_upgrade"
  L17_2 = L13_2
  L14_2(L15_2, L16_2, L17_2)
  L14_2 = A0_2.thread
  L15_2 = L14_2
  L14_2 = L14_2.AddThread
  
  function L16_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "upgrade"
    L0_3 = L0_3(L1_3, L2_3)
    L0_3.enabled = false
    L0_3 = ui_event_sound
    L1_3 = "merge"
    L0_3(L1_3)
    L0_3 = L0_1.pause
    L1_3 = L10_2
    L0_3(L1_3)
    L0_3 = 1
    L1_3 = 6
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = A0_2.equip_slots
      L4_3 = L4_3[L3_3]
      L4_3 = L4_3.widget
      L5_3 = L12_1.absolute_center
      L6_3 = L4_3
      L5_3 = L5_3(L6_3)
      L6_3 = L12_1.widget_to_sprite
      L7_3 = L4_3
      L6_3 = L6_3(L7_3)
      L7_3 = L12_1.absolute_center
      L8_3 = A0_2.root
      L9_3 = L8_3
      L8_3 = L8_3.findWidget
      L10_3 = "hero_scene"
      L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L8_3(L9_3, L10_3)
      L7_3 = L7_3(L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
      L8_3 = L9_1.play
      L9_3 = {}
      L10_3 = A0_2
      L9_3.modal = L10_3
      L9_3.icon = L6_3
      L9_3.start_pos = L5_3
      L10_3 = {}
      L11_3 = L7_3[1]
      L12_3 = L7_3[2]
      L12_3 = L12_3 + 40
      L10_3[1] = L11_3
      L10_3[2] = L12_3
      L9_3.end_pos = L10_3
      L10_3 = L9_2
      L9_3.time = L10_3
      L9_3.hide_time = 0.05
      L9_3.end_scale = 0.1
      L10_3 = {}
      L11_3 = 0
      L12_3 = -50
      L10_3[1] = L11_3
      L10_3[2] = L12_3
      L9_3.delta = L10_3
      L8_3(L9_3)
    end
    L0_3 = L0_1.pause
    L1_3 = L9_2
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_data
    L0_3(L1_3)
    L0_3 = math
    L0_3 = L0_3.floor
    L1_3 = A0_2.hero
    L1_3 = L1_3.gs
    L0_3 = L0_3(L1_3)
    L1_3 = math
    L1_3 = L1_3.floor
    L2_3 = A0_2.hero
    L2_3 = L2_3.attribs
    L2_3 = L2_3.HP
    L1_3 = L1_3(L2_3)
    L2_3 = A0_2.hero_data
    L3_3 = A0_2.skip_promote_modal
    if not L3_3 then
      L3_3 = L19_1
      L4_3 = {}
      L5_3 = {}
      L6_3 = L7_2
      L5_3.old = L6_3
      L5_3.new = L2_3
      L4_3.hero = L5_3
      L5_3 = {}
      L6_3 = L5_2
      L5_3.old = L6_3
      L5_3.new = L0_3
      L4_3.power = L5_3
      L5_3 = L8_2
      L4_3.old_hero_model = L5_3
      L5_3 = A0_2.info_hero
      L4_3.new_hero_model = L5_3
      L3_3 = L3_3(L4_3)
      L5_3 = L3_3
      L4_3 = L3_3.show
      L4_3(L5_3)
      L5_3 = L3_3
      L4_3 = L3_3.wait_close
      L4_3(L5_3)
    else
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.show_promote_stat_up
      L5_3 = {}
      L6_3 = L8_2
      L5_3.old_hero = L6_3
      L6_3 = A0_2.info_hero
      L5_3.new_hero = L6_3
      L3_3(L4_3, L5_3)
    end
    L3_3 = {}
    L4_3 = L1_1.void_dust_id
    L5_3 = L1_1.shimmer_dust_id
    L6_3 = L1_1.primal_essence_id
    L3_3[1] = L4_3
    L3_3[2] = L5_3
    L3_3[3] = L6_3
    L4_3 = L4_2.dust
    L5_3 = L1_1.void_dust_id
    L4_3 = L4_3[L5_3]
    if not L4_3 then
      L4_3 = 0
    end
    L5_3 = L4_2.dust
    L6_3 = L1_1.shimmer_dust_id
    L5_3 = L5_3[L6_3]
    if not L5_3 then
      L5_3 = 0
    end
    L4_3 = L4_3 + L5_3
    L5_3 = L4_2.dust
    L6_3 = L1_1.primal_essence_id
    L5_3 = L5_3[L6_3]
    if not L5_3 then
      L5_3 = 0
    end
    L4_3 = L4_3 + L5_3
    if 0 < L4_3 then
      L5_3 = {}
      L6_3 = {}
      L7_3 = "improve_hero_rank"
      L8_3 = L3_2
      L6_3.item = L8_3
      L8_3 = L11_2.rank
      L6_3.k1 = L8_3
      L6_3[1] = L7_3
      L7_3 = ipairs
      L8_3 = L3_3
      L7_3, L8_3, L9_3 = L7_3(L8_3)
      for L10_3, L11_3 in L7_3, L8_3, L9_3 do
        L12_3 = L4_2.dust
        L12_3 = L12_3[L11_3]
        if 0 < L12_3 then
          L12_3 = table
          L12_3 = L12_3.insert
          L13_3 = L5_3
          L14_3 = {}
          L15_3 = L1_1.reward_type
          L15_3 = L15_3.item
          L14_3.type = L15_3
          L14_3.id = L11_3
          L15_3 = L4_2.dust
          L15_3 = L15_3[L11_3]
          L14_3.amount = L15_3
          L12_3(L13_3, L14_3)
        end
      end
      L7_3 = L15_1.stat_rewards
      L8_3 = L5_3
      L9_3 = L6_3
      L7_3(L8_3, L9_3)
      L7_3 = require
      L8_3 = "alerts.return_dust"
      L7_3 = L7_3(L8_3)
      L8_3 = L5_3
      L7_3 = L7_3(L8_3)
      L9_3 = L7_3
      L8_3 = L7_3.show
      L8_3(L9_3)
      L9_3 = L7_3
      L8_3 = L7_3.wait_close
      L8_3(L9_3)
    end
    L5_3 = A0_2.skeleton
    L5_3 = L5_3.controller
    L6_3 = L5_3
    L5_3 = L5_3.StartAnimation
    L7_3 = "Cheer"
    L8_3 = 1
    L5_3(L6_3, L7_3, L8_3)
    L5_3 = A0_2.skeleton
    L5_3 = L5_3.controller
    L6_3 = L5_3
    L5_3 = L5_3.AddAnimation
    L7_3 = "Idle"
    L8_3 = 0
    L5_3(L6_3, L7_3, L8_3)
  end
  
  L14_2(L15_2, L16_2)
end

L41_1.upgrade_hero = L43_1

function L43_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = {}
  L3_2 = 1
  L4_2 = 6
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.equip
    L7_2 = L7_2[L6_2]
    if not L7_2 then
      L7_2 = {}
      L7_2.id = 0
      L7_2.level = 0
    end
    L8_2 = L7_2.id
    if L8_2 == 0 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L2_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L3_2 = A1_2.craft_queue
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.craft_queue
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = L14_1.craft_item
        L14_2 = {}
        L15_2 = L12_2.item_id
        L14_2.item_id = L15_2
        L15_2 = L12_2.count
        L14_2.count = L15_2
        L13_2 = L13_2(L14_2)
        L14_2 = L5_1.instance
        L15_2 = L14_2
        L14_2 = L14_2.execute
        L16_2 = L13_2
        L14_2(L15_2, L16_2)
      end
    end
  end
  L3_2 = A1_2.exp_items
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.exp_items
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L14_1.use_item
      L9_2 = {}
      L10_2 = A0_2.hero_data
      L10_2 = L10_2.id
      L9_2.hero_id = L10_2
      L10_2 = L7_2.id
      L9_2.item_id = L10_2
      L9_2.equipment_position_id = 0
      L10_2 = L7_2.amount
      L9_2.item_count = L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = L5_1.instance
      L10_2 = L9_2
      L9_2 = L9_2.execute
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L3_2 = A1_2.need_equip
  if L3_2 then
    L3_2 = ipairs
    L4_2 = A1_2.need_equip
    L3_2, L4_2, L5_2 = L3_2(L4_2)
    for L6_2, L7_2 in L3_2, L4_2, L5_2 do
      L8_2 = L14_1.use_item
      L9_2 = {}
      L10_2 = A0_2.hero_data
      L10_2 = L10_2.id
      L9_2.hero_id = L10_2
      L10_2 = L7_2.position
      L9_2.equipment_position_id = L10_2
      L8_2 = L8_2(L9_2)
      L9_2 = L5_1.instance
      L10_2 = L9_2
      L9_2 = L9_2.execute
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L13_1.animate_widget
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "a_equip_"
    L12_2 = L7_2
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = nil
    L11_2 = 1.2
    L8_2(L9_2, L10_2, L11_2)
  end
end

L41_1.prepare_updrade = L43_1

function L43_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 10000
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = L1_2 * A0_2
  L3_2 = L3_2 + 0.5
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2 / L1_2
  L3_2 = L0_1.iif
  L4_2 = 0 < A0_2
  L5_2 = " +"
  L6_2 = L2_2
  L5_2 = L5_2 .. L6_2
  L6_2 = " "
  L7_2 = L2_2
  L6_2 = L6_2 .. L7_2
  return L3_2(L4_2, L5_2, L6_2)
end

function L44_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2
  L2_2 = A1_2.get_vip_level_settings
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.buy_skillpoints_cd_reset
  if 0 < L3_2 then
    L3_2 = L6_1.add_skillpoints
    L3_2()
  else
    L3_2 = L0_1.ifind
    L4_2 = L3_1.vip_levels
    L4_2 = L4_2.by_level_sorted
    
    function L5_2(A0_3)
      local L1_3
      L1_3 = A0_3.buy_skillpoints_cd_reset
      L1_3 = 0 < L1_3
      return L1_3
    end
    
    L3_2, L4_2 = L3_2(L4_2, L5_2)
    L5_2 = L4_2.level
    L6_2 = L6_1.need_vip_level
    L7_2 = {}
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = TRSTR
    L10_2 = L10_2["hero_info.alert.purchase_skill_need_vip_level_format"]
    L9_2.level = L5_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.text = L8_2
    L6_2(L7_2)
  end
end

L41_1.check_skillpoints_of_vip = L44_1

function L44_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L6_1.need_more_gold
  L3_2 = {}
  L3_2.cost = A1_2
  L2_2(L3_2)
end

L41_1.need_more_gold = L44_1

function L44_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L5_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.hero_data
  L7_2 = L7_2.level
  L8_2 = A1_2.level
  if L7_2 <= L8_2 then
    return
  end
  L8_2 = assert
  L9_2 = L3_1.skills_levelups
  L9_2 = L9_2.by_level
  L10_2 = A1_2.level
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.price
  L8_2 = L8_2(L9_2)
  L9_2 = assert
  L10_2 = L5_2.resources
  L10_2 = L10_2.gold
  L9_2 = L9_2(L10_2)
  if L8_2 > L9_2 then
    L10_2 = A3_2.check_gold
    if L10_2 then
      return
    end
    A3_2.check_gold = true
    L11_2 = A0_2
    L10_2 = A0_2.need_more_gold
    L12_2 = L8_2
    L10_2(L11_2, L12_2)
    return
  end
  L10_2 = L5_1.instance
  L10_2 = L10_2.model
  L10_2 = L10_2.actions
  L11_2 = L10_2
  L10_2 = L10_2.unlimited_skillpoints
  L12_2 = L6_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    L12_2 = L5_2
    L11_2 = L5_2.get_skillpoints
    L13_2 = L6_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 == 0 then
      L12_2 = A0_2
      L11_2 = A0_2.check_skillpoints_of_vip
      L13_2 = L5_2
      L11_2(L12_2, L13_2)
      return
    end
  end
  L11_2 = A0_2.hero_skill_list
  L11_2 = L11_2.skill_list_w
  L13_2 = L11_2
  L12_2 = L11_2.getIndexByWidget
  L14_2 = A2_2
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L5_1.instance
  L14_2 = L13_2
  L13_2 = L13_2.execute
  L15_2 = L14_1.improve_skill
  L16_2 = {}
  L17_2 = A0_2.hero_data
  L17_2 = L17_2.id
  L16_2.hero_id = L17_2
  L17_2 = A1_2.def
  L17_2 = L17_2.id
  L16_2.skill_id = L17_2
  L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2 = L15_2(L16_2)
  L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
  if not L13_2 then
    return
  end
  L13_2 = L5_1.instance
  L13_2 = L13_2.model
  L13_2 = L13_2.heroes
  L14_2 = A0_2.hero_data
  L14_2 = L14_2.id
  L13_2 = L13_2[L14_2]
  L14_2 = L13_2
  L13_2 = L13_2.dump
  L13_2 = L13_2(L14_2)
  L14_2 = {}
  L15_2 = "improve_hero_skill"
  L16_2 = A0_2.hero_data
  L16_2 = L16_2.id
  L14_2.k3 = L16_2
  L16_2 = A1_2.def
  L16_2 = L16_2.id
  L14_2.k1 = L16_2
  L16_2 = L13_2.skills
  L17_2 = A1_2.idx
  L16_2 = L16_2[L17_2]
  L14_2.k2 = L16_2
  L14_2[1] = L15_2
  L15_2 = application
  L15_2 = L15_2.stat
  L16_2 = L15_2
  L15_2 = L15_2.spent
  L17_2 = {}
  L17_2.currency = "gold"
  L17_2.amount = L8_2
  L17_2.mechanics = L14_2
  L18_2 = L5_1.instance
  L18_2 = L18_2.model
  L18_2 = L18_2.user
  L18_2 = L18_2.resources
  L18_2 = L18_2.gold
  L17_2.value = L18_2
  L15_2(L16_2, L17_2)
  L15_2 = application
  L15_2 = L15_2.stat
  L16_2 = L15_2
  L15_2 = L15_2.send_event
  L17_2 = "hero_upgrade"
  L18_2 = L14_2
  L15_2(L16_2, L17_2, L18_2)
  L15_2 = ui_event_sound
  L16_2 = "tap_gui"
  L15_2(L16_2)
  L16_2 = A0_2
  L15_2 = A0_2.fill_data
  L15_2(L16_2)
  L15_2 = {}
  L16_2 = ipairs
  L17_2 = A1_2.group_def
  L17_2 = L17_2.growths
  L16_2, L17_2, L18_2 = L16_2(L17_2)
  for L19_2, L20_2 in L16_2, L17_2, L18_2 do
    L21_2 = L20_2.field
    L22_2 = L20_2.descr_type
    L23_2 = L20_2.value
    L24_2 = L20_2.mul
    if L21_2 and L21_2 ~= "" and L22_2 and L22_2 ~= "" and L24_2 and L24_2 ~= 0 and L23_2 and L23_2 ~= 0 then
      L25_2 = table
      L25_2 = L25_2.insert
      L26_2 = L15_2
      L27_2 = L0_1.format
      L28_2 = {}
      L29_2 = TRSTR
      L30_2 = "skill_add."
      L31_2 = L22_2
      L30_2 = L30_2 .. L31_2
      L29_2 = L29_2[L30_2]
      L30_2 = L43_1
      L31_2 = L23_2 * L24_2
      L30_2 = L30_2(L31_2)
      L28_2.add = L30_2
      L28_2[1] = L29_2
      L27_2, L28_2, L29_2, L30_2, L31_2 = L27_2(L28_2)
      L25_2(L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
    end
  end
  L17_2 = L11_2
  L16_2 = L11_2.getWidgetByIndex
  L18_2 = L12_2
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = L16_2 or L17_2
  if L16_2 then
    L18_2 = L16_2
    L17_2 = L16_2.findWidget
    L19_2 = "icon"
    L17_2 = L17_2(L18_2, L19_2)
  end
  if L17_2 then
    L19_2 = A0_2
    L18_2 = A0_2.show_upgrade_fly_popups
    L20_2 = L15_2
    L21_2 = L16_2
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = L13_1.animate_widget
    L19_2 = L17_2
    L20_2 = nil
    L21_2 = 1.2
    L18_2(L19_2, L20_2, L21_2)
  end
  L18_2 = A0_2.scene
  L19_2 = L18_2
  L18_2 = L18_2.advisor_on_modal_changed
  L18_2(L19_2)
end

L41_1.on_skill_add_click = L44_1

function L44_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L14_1.reset_cooldown
  L2_2 = {}
  L2_2.category = "improve"
  L2_2.type = "skill"
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.stat
    L3_2 = L2_2
    L2_2 = L2_2.spent
    L4_2 = {}
    L5_2 = L1_1.currency
    L5_2 = L5_2._tostring
    L6_2 = L1_2.currency
    L5_2 = L5_2[L6_2]
    L4_2.currency = L5_2
    L5_2 = L1_2.spent_currency
    L4_2.amount = L5_2
    L5_2 = {}
    L6_2 = "reset_improve_skill"
    L5_2[1] = L6_2
    L4_2.mechanics = L5_2
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.resources
    L6_2 = L1_1.currency
    L6_2 = L6_2._tostring
    L7_2 = L1_2.currency
    L6_2 = L6_2[L7_2]
    L5_2 = L5_2[L6_2]
    L4_2.value = L5_2
    L2_2(L3_2, L4_2)
  end
end

L41_1.reset_skillpoints_cooldown = L44_1

function L44_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.hero
  L3_2 = A1_2.equiped
  L4_2 = L18_1
  L5_2 = A1_2
  L6_2 = A0_2.hero_data
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
  L5_2 = A0_2.thread
  L6_2 = L5_2
  L5_2 = L5_2.AddThread
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L4_2
    L1_3 = L0_3
    L0_3 = L0_3.wait_close
    L0_3(L1_3)
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.fill_data
    L0_3(L1_3)
    L0_3 = A0_2.hero_data
    L0_3 = L0_3.equip
    L1_3 = A1_2.idx
    L0_3 = L0_3[L1_3]
    if not L0_3 then
      L0_3 = {}
      L0_3.id = 0
    end
    L1_3 = L3_2
    if not L1_3 then
      L1_3 = L0_3.id
      L2_3 = A1_2.id
      if L1_3 == L2_3 then
        goto lbl_23
      end
    end
    do return end
    ::lbl_23::
    L1_3 = ui_event_sound
    L2_3 = "get_item"
    L1_3(L2_3)
    L1_3 = L3_1.items
    L1_3 = L1_3.by_id
    L2_3 = A1_2.id
    L1_3 = L1_3[L2_3]
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_upgrade_fly_popups
    L4_3 = A0_2
    L5_3 = L4_3
    L4_3 = L4_3.get_heroes_diff_attribs
    L6_3 = A0_2.hero
    L7_3 = L2_2
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L5_3 = A0_2.root
    L6_3 = L5_3
    L5_3 = L5_3.findWidget
    L7_3 = "equip_"
    L8_3 = A1_2.idx
    L7_3 = L7_3 .. L8_3
    L5_3, L6_3, L7_3, L8_3 = L5_3(L6_3, L7_3)
    L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    L2_3 = L13_1.animate_widget
    L3_3 = A0_2.root
    L4_3 = L3_3
    L3_3 = L3_3.findWidget
    L5_3 = "a_equip_"
    L6_3 = A1_2.idx
    L5_3 = L5_3 .. L6_3
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = nil
    L5_3 = 1.2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L5_2(L6_2, L7_2)
end

L41_1.click_equip_item = L44_1
L44_1 = "#969696"
L45_1 = "#91fe1d"
L46_1 = "#fbc731"
L47_1 = "#2de3ff"

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.get_equip_info
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L41_1.get_equip_info = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = A0_2.equip_slots
  L3_2 = L3_2[A1_2]
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "equip_"
  L7_2 = A1_2
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "a_equip_"
    L8_2 = A1_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.createWidgetS
    L7_2 = MyGUI
    L7_2 = L7_2.WidgetStyle
    L7_2 = L7_2.Overlapped
    L8_2 = "XButton"
    L9_2 = "nx_item_button_44"
    L10_2 = MyGUI
    L10_2 = L10_2.IntCoord
    L11_2 = 0
    L12_2 = 0
    L13_2 = 44
    L14_2 = 39
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2()
    L12_2 = ""
    L13_2 = "equip_"
    L14_2 = A1_2
    L13_2 = L13_2 .. L14_2
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L4_2 = L5_2
    L5_2 = MyGUI
    L5_2 = L5_2.LayoutManager
    L5_2 = L5_2.getInstancePtr
    L5_2 = L5_2()
    L6_2 = L5_2
    L5_2 = L5_2.loadLayout
    L7_2 = "ui/hero_info/equip_slot.layout"
    L8_2 = ""
    L9_2 = L4_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L3_2.widget = L4_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "plus"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.plus = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "text"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.text = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "search"
    L5_2 = L5_2(L6_2, L7_2)
    L3_2.search = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3
      L1_3 = L3_2
      L2_3 = L1_3
      L1_3 = L1_3.on_click
      L1_3(L2_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  L5_2 = nil
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.equip
  L6_2 = L6_2[A1_2]
  if not L6_2 then
    L6_2 = {}
    L6_2.id = 0
    L6_2.level = 0
  end
  L7_2 = L6_2.id
  if L7_2 ~= 0 then
    L5_2 = L6_2.id
  else
    L7_2 = "equip"
    L8_2 = A1_2
    L9_2 = "_id"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2 = A2_2[L7_2]
  end
  L7_2 = L5_1.instance
  L7_2 = L7_2.model
  L7_2 = L7_2.inventory
  L8_2 = L7_2
  L7_2 = L7_2.is_craft
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.level
  L10_2 = A0_2
  L11_2 = {}
  L11_2.id = L5_2
  L11_2.idx = A1_2
  L11_2.hero_level = L9_2
  L11_2.is_craft = L7_2
  L12_2 = A0_2.hero_def
  L12_2 = L12_2.id
  L11_2.hero_id = L12_2
  L12_2 = L6_2.id
  L12_2 = L12_2 == L5_2
  L11_2.equiped = L12_2
  L11_2.required = 1
  if L5_2 and L5_2 ~= 0 then
    L13_2 = A0_2
    L12_2 = A0_2.get_hero_model
    L12_2 = L12_2(L13_2)
    L13_2 = L3_1.items
    L13_2 = L13_2.by_id
    L13_2 = L13_2[L5_2]
    L14_2 = {}
    L14_2.id = L5_2
    L14_2.def = L13_2
    L15_2 = L11_2.equiped
    if L15_2 then
      L16_2 = L12_2
      L15_2 = L12_2.get_equip_level
      L17_2 = A1_2
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.level = L15_2
      L15_2 = L14_2.level
      L11_2.level = L15_2
      L16_2 = L12_2
      L15_2 = L12_2.get_equip_max_level
      L17_2 = A1_2
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.max_level = L15_2
    end
    L15_2 = L7_1.fill_layout
    L16_2 = L4_2
    L17_2 = L14_2
    L18_2 = L11_2.equiped
    L18_2 = not L18_2
    L15_2(L16_2, L17_2, L18_2)
    L15_2 = 26
    L16_2 = 7
    L18_2 = L4_2
    L17_2 = L4_2.findSkinWidget
    L19_2 = "item_stars"
    L17_2 = L17_2(L18_2, L19_2)
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = L16_2
    L20_2 = L15_2
    L18_2 = L18_2(L19_2, L20_2)
    L17_2.position = L18_2
    
    function L17_2(A0_3, ...)
      local L1_3, L2_3, L3_3
      L1_3 = L10_2
      L2_3 = L1_3
      L1_3 = L1_3.click_equip_item
      L3_3 = L11_2
      L1_3(L2_3, L3_3)
    end
    
    L3_2.on_click = L17_2
    L17_2 = L11_2.equiped
    if not L17_2 then
      L17_2 = L3_2.text
      L18_2 = L44_1
      L17_2.textColour = L18_2
      L18_2 = A0_2
      L17_2 = A0_2.get_equip_info
      L19_2 = L5_2
      L17_2, L18_2, L19_2 = L17_2(L18_2, L19_2)
      L20_2 = L13_2.level
      L20_2 = L9_2 >= L20_2
      if not L20_2 then
        L19_2 = nil
      end
      if L17_2 or L18_2 or L19_2 then
        if L17_2 then
          L21_2 = L3_2.text
          L22_2 = TRSTR
          L22_2 = L22_2["hero_info.equip_slot.equip"]
          L21_2.caption = L22_2
        elseif L18_2 then
          L21_2 = L3_2.text
          L22_2 = TRSTR
          L22_2 = L22_2["hero_info.equip_slot.craft"]
          L21_2.caption = L22_2
        else
          L21_2 = L3_2.text
          L22_2 = TRSTR
          L22_2 = L22_2["hero_info.equip_slot.get"]
          L21_2.caption = L22_2
        end
        L21_2 = L46_1
        if (L17_2 or L18_2) and L20_2 then
          L21_2 = L45_1
        elseif L17_2 or L18_2 then
          L21_2 = L46_1
        elseif L19_2 then
          L21_2 = L47_1
        else
          L21_2 = L45_1
        end
        L22_2 = L17_2 or L22_2
        if not L17_2 then
          L22_2 = L18_2
        end
        L23_2 = L3_2.plus
        L23_2.colour = L21_2
        L23_2 = L3_2.text
        L23_2.textColour = L21_2
        L23_2 = L3_2.plus
        L23_2.visible = L22_2
        L23_2 = L3_2.search
        L24_2 = not L22_2
        L23_2.visible = L24_2
        L23_2 = L3_2.search
        if L19_2 then
          L24_2 = 2
          if L24_2 then
            goto lbl_233
          end
        end
        L24_2 = 0
        ::lbl_233::
        L23_2.multistate = L24_2
      else
        L21_2 = L3_2.plus
        L21_2.visible = false
        L21_2 = L3_2.search
        L21_2.visible = true
        L21_2 = L3_2.text
        L22_2 = L46_1
        L21_2.textColour = L22_2
        L21_2 = L3_2.text
        L22_2 = TRSTR
        L22_2 = L22_2["hero_info.equip_slot.get"]
        L21_2.caption = L22_2
        L21_2 = L3_2.search
        L21_2.multistate = 0
      end
    else
      L17_2 = L3_2.plus
      L17_2.visible = false
      L17_2 = L3_2.search
      L17_2.visible = false
      L17_2 = L3_2.text
      L17_2.caption = ""
    end
  else
    L12_2 = log
    L12_2 = L12_2.error
    L13_2 = "invalid equip id"
    L14_2 = A1_2
    L15_2 = L5_2
    L12_2(L13_2, L14_2, L15_2)
  end
end

L41_1.fill_equip_slot = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skill_list"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.manualScroll = A1_2
end

L41_1.set_skill_list_scroll = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.state
  if L2_2 ~= "skills" then
    L2_2 = nil
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "goto_skills"
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2(L4_2, L5_2)
    return L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  end
  L2_2 = ipairs
  L3_2 = A0_2.hero_skill_list
  L3_2 = L3_2._items_list
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L6_2.data
    if L7_2 then
      L8_2 = L7_2.is_resonance
      if not L8_2 then
        L8_2 = L7_2.def
        L8_2 = L8_2.id
        if L8_2 == A1_2 then
          L8_2 = A0_2.root
          L9_2 = L8_2
          L8_2 = L8_2.findWidget
          L10_2 = "skill_list"
          L8_2 = L8_2(L9_2, L10_2)
          L10_2 = L8_2
          L9_2 = L8_2.getWidgetByIndex
          L11_2 = L5_2 - 1
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L11_2 = L8_2
            L10_2 = L8_2.isWidgetFullVisible
            L12_2 = L9_2
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              goto lbl_48
            end
          end
          L10_2 = L6_2.offset
          if not L10_2 then
            L10_2 = 0
          end
          L8_2.scroll = L10_2
          L11_2 = L8_2
          L10_2 = L8_2.getWidgetByIndex
          L12_2 = L5_2 - 1
          L10_2 = L10_2(L11_2, L12_2)
          L9_2 = L10_2
          ::lbl_48::
          if L9_2 then
            L11_2 = L9_2
            L10_2 = L9_2.findWidget
            L12_2 = "icon"
            L10_2 = L10_2(L11_2, L12_2)
            if L10_2 then
              return L9_2
            end
          end
        end
      end
    end
  end
end

L41_1.get_skill_widget = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.error_msg_popup
  L4_2 = L3_2
  L3_2 = L3_2.hide
  L3_2(L4_2)
  L3_2 = L41_1.baseclass
  L3_2 = L3_2.show_skill_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L41_1.show_skill_popup = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = A0_2.skill_popup
  L5_2 = L4_2
  L4_2 = L4_2.hide
  L4_2(L5_2)
  L4_2 = A0_2.error_msg_popup
  L5_2 = L4_2
  L4_2 = L4_2.show_on_widget
  L6_2 = A1_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
end

L41_1.show_error_popup = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L15_1.attrib_names
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = A1_2.attribs
    L10_2 = L10_2[L8_2]
    L11_2 = A2_2.attribs
    L11_2 = L11_2[L8_2]
    L10_2 = L10_2 - L11_2
    L9_2 = L9_2(L10_2)
    if 0 < L9_2 then
      L10_2 = TRSTR
      L11_2 = "ATTR_"
      L12_2 = L8_2
      L11_2 = L11_2 .. L12_2
      L10_2 = L10_2[L11_2]
      L11_2 = " +"
      L12_2 = L9_2
      L10_2 = L10_2 .. L11_2 .. L12_2
      L11_2 = table
      L11_2 = L11_2.insert
      L12_2 = L3_2
      L13_2 = L10_2
      L11_2(L12_2, L13_2)
    end
  end
  return L3_2
end

L41_1.get_heroes_diff_attribs = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = 0.5
  L5_2 = A0_2
  L4_2 = A0_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A2_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = A2_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A2_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A2_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = ipairs
    L1_3 = A1_2
    L0_3, L1_3, L2_3 = L0_3(L1_3)
    for L3_3, L4_3 in L0_3, L1_3, L2_3 do
      L5_3 = L9_1.number_effect
      L6_3 = A0_2.thread
      L7_3 = L4_2
      L8_3 = nil
      L9_3 = L4_3
      L10_3 = L5_2
      L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L5_3 = L0_1.pause
      L6_3 = L3_2
      L5_3(L6_3)
    end
  end
  
  L6_2(L7_2, L8_2)
end

L41_1.show_upgrade_fly_popups = L48_1

function L48_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skin_item.layout"
  return L1_2
end

L41_1.get_skin_item_layout = L48_1

function L48_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_info/skill_item.layout"
  return L1_2
end

L41_1.get_item_layout = L48_1

function L48_1(A0_2)
  local L1_2
  L1_2 = true
  return L1_2
end

L41_1.can_edit_resonance = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.resonance_level
  if not L2_2 then
    L2_2 = 0
  end
  L3_2 = L3_1.resonance_levels
  L3_2 = L3_2.by_level
  L4_2 = L2_2 + 1
  L3_2 = L3_2[L4_2]
  if not L3_2 then
    return
  end
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.stars
  L5_2 = L3_2.level
  if L4_2 < L5_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_error_popup
    L6_2 = A1_2
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2["resonance.insufficient_level"]
    L10_2 = L3_2.level
    L8_2.level = L10_2
    L8_2[1] = L9_2
    L7_2, L8_2, L9_2, L10_2 = L7_2(L8_2)
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    return
  end
  L4_2 = L40_1
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = A0_2.root
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_data
      L0_3(L1_3)
    end
  end
  
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.show
  L5_2(L6_2)
end

L41_1.on_resonance_upgrade_MouseButtonClick = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L12_1.setup_button_click
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "add"
  L3_2 = L3_2(L4_2, L5_2)
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2.hero_skill_list
    L1_3 = L0_3
    L0_3 = L0_3.get_item_data
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    if L0_3 then
      L1_3 = L0_3.is_resonance
      if not L1_3 then
        goto lbl_11
      end
    end
    do return end
    ::lbl_11::
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_skill_add_click
    L3_3 = L0_3
    L4_3 = A1_2
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = L12_1.setup_button_click
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "resonance_upgrade"
  L3_2 = L3_2(L4_2, L5_2)
  
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2.hero_skill_list
    L2_3 = L1_3
    L1_3 = L1_3.get_item_data
    L3_3 = A1_2
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = L1_3.is_resonance
      if L2_3 then
        goto lbl_11
      end
    end
    do return end
    ::lbl_11::
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_resonance_upgrade_MouseButtonClick
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2(L3_2, L4_2)
end

L41_1.skill_list_create_widget = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = L41_1.baseclass
  L4_2 = L4_2.skill_list_update_widget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = A2_2.is_resonance
  if L4_2 then
    return
  end
  L4_2 = L15_1.rank_to_color
  L5_2 = A2_2.group_def
  L5_2 = L5_2.unlock
  L4_2 = L4_2(L5_2)
  L6_2 = A1_2
  L5_2 = A1_2.findSkinWidget
  L7_2 = "frame"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.colour = L4_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "cost"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "add"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "lock"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A2_2.unlocked
  if L8_2 then
    L7_2.visible = false
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_bg"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#ffffff"
  else
    L5_2.visible = false
    L6_2.visible = false
    L7_2.visible = true
    L9_2 = A1_2
    L8_2 = A1_2.findWidget
    L10_2 = "item_bg"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.colour = "#b0aeae"
    return
  end
  L5_2.visible = true
  L8_2 = A2_2.level
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.level
  if L8_2 < L9_2 then
    L6_2.visible = true
    L8_2 = L3_1.skills_levelups
    L8_2 = L8_2.by_level
    L9_2 = A2_2.level
    L8_2 = L8_2[L9_2]
    L8_2 = L8_2.price
    L9_2 = L5_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L11_1.int_to_string
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L11_2 = TRSTR
    L11_2 = L11_2.icon_gold
    L10_2 = L10_2 .. L11_2
    L5_2.caption = L10_2
  else
    L6_2.visible = false
    L8_2 = "#0fe7ff"
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.maximum"]
    L8_2 = L8_2 .. L9_2
    L5_2.caption = L8_2
  end
  L8_2 = L5_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.server_time
  L8_2 = L8_2(L9_2)
  L9_2 = L5_1.instance
  L9_2 = L9_2.model
  L9_2 = L9_2.actions
  L10_2 = L9_2
  L9_2 = L9_2.unlimited_skillpoints
  L11_2 = L8_2
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = not L9_2
  L12_2 = L6_2
  L11_2 = L6_2.findWidget
  L13_2 = "button_arrow_up"
  L11_2 = L11_2(L12_2, L13_2)
  L13_2 = L11_2
  L12_2 = L11_2.changeWidgetSkin
  if L10_2 then
    L14_2 = "nx_common_gray_button_arrow_up"
    if L14_2 then
      goto lbl_106
    end
  end
  L14_2 = "nx_common_green_button_arrow_up"
  ::lbl_106::
  L12_2(L13_2, L14_2)
end

L41_1.skill_list_update_widget = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1.is_legend
  L2_2 = A0_2.hero_def
  L2_2 = L2_2.id
  L1_2 = L1_2(L2_2)
  if L1_2 then
    L1_2 = L25_1
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.id
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2
    L1_2 = L1_2.show
    L1_2(L2_2)
  else
    L1_2 = L17_1.is_unic
    L2_2 = A0_2.hero_def
    L2_2 = L2_2.id
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L1_2 = L26_1
      L2_2 = A0_2.hero_def
      L2_2 = L2_2.id
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    else
      L1_2 = L24_1
      L2_2 = A0_2.hero_def
      L2_2 = L2_2.id
      L1_2 = L1_2(L2_2)
      L2_2 = L1_2
      L1_2 = L1_2.show
      L1_2(L2_2)
    end
  end
end

L41_1.show_how_get_hero = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L5_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.set_new_skin_for_hero
  L5_2 = A2_2.def
  L5_2 = L5_2.id
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.selected_skin
  L4_2 = A2_2.id
  L3_2 = A0_2.selected_skin
  L3_2 = A2_2.def
  L3_2 = L3_2 == L4_2 or L3_2
  if L3_2 then
    return
  end
  L4_2 = A2_2.id
  A0_2.selected_skin = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.set_active_skin
  L6_2 = A2_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L4_2 = A0_2.skin_anim
  if L4_2 then
    L4_2 = A0_2.thread
    L5_2 = L4_2
    L4_2 = L4_2.RemoveThread
    L6_2 = A0_2.skin_anim
    L6_2 = L6_2.controller
    L4_2(L5_2, L6_2)
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "skin_anim"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = "casting.nxa"
    L6_2 = Sandbox
    L6_2 = L6_2.Container
    L6_2 = L6_2()
    L8_2 = L6_2
    L7_2 = L6_2.GetTransformModificator
    L7_2 = L7_2(L8_2)
    L8_2 = Sandbox
    L8_2 = L8_2.Vector2f
    L9_2 = L4_2.width
    L9_2 = L9_2 * 0.5
    L10_2 = L4_2.height
    L10_2 = L10_2 * 0.5
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.Translate = L8_2
    L8_2 = L32_1.load_skeleton_animation
    L9_2 = {}
    L9_2.scale = 0.1
    L9_2.shared = true
    L10_2 = "/images/animations/"
    L11_2 = L5_2
    L10_2 = L10_2 .. L11_2
    L9_2.skelet = L10_2
    L8_2 = L8_2(L9_2)
    L4_2.object = L6_2
    L10_2 = L6_2
    L9_2 = L6_2.AddObject
    L11_2 = L8_2.container
    L9_2(L10_2, L11_2)
    A0_2.skin_anim = L8_2
  end
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = A0_2.skin_anim
  L6_2 = L6_2.controller
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.skin_anim
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Start"
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L12_1.setup_button_click
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "unlock"
  L5_2 = L5_2(L6_2, L7_2)
  
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_skin_unlock_click
    L2_3 = A2_2
    L3_3 = A1_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L4_2(L5_2, L6_2)
end

L41_1.select_skin = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L2_2 = L2_2.available
  L3_2 = L2_2
  L2_2 = L2_2.set_new_skin_for_hero
  L4_2 = A1_2.def
  L4_2 = L4_2.id
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.unlocked
  if L2_2 then
    L2_2 = {}
    L3_2 = A0_2.hero_data
    L3_2 = L3_2.id
    L2_2.hero_id = L3_2
    L3_2 = A1_2.def
    L3_2 = L3_2.id
    L2_2.skin_id = L3_2
    L3_2 = L1_1.unit_type
    L3_2 = L3_2.hero
    L2_2.unit_type = L3_2
    L3_2 = L5_1.instance
    L4_2 = L3_2
    L3_2 = L3_2.execute
    L5_2 = L14_1.skin_apply
    L6_2 = L2_2
    L5_2, L6_2 = L5_2(L6_2)
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if L3_2 then
      L3_2 = A1_2.def
      L3_2 = L3_2.id
      A0_2.active_skin = L3_2
    end
  end
end

L41_1.set_active_skin = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "skin_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L12_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "upgrade"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_upgrade_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L12_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "unlock"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_unlock_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = L12_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "get_in_action"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.getIndexByWidget
    L2_3 = A1_2
    L0_3 = L0_3(L1_3, L2_3)
    L1_3 = A0_2.skin_list
    L2_3 = L0_3 + 1
    L1_3 = L1_3[L2_3]
    if not L1_3 then
      return
    end
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.on_skin_unlock_click
    L4_3 = L1_3
    L5_3 = A1_2
    L2_3(L3_3, L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
end

L41_1.skin_list_create_widget = L48_1

function L48_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A1_2.unlocked
  if L3_2 then
    return
  end
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.get_skin_donate
  L6_2 = A1_2.id
  L7_2 = L3_2
  L8_2 = A0_2._user_tz
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L6_2 = A0_2
  L5_2 = A0_2.is_in_skin_action
  L7_2 = A1_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L33_1
    L7_2 = L5_1.instance
    L7_2 = L7_2.model
    L7_2 = L7_2.heroes
    L8_2 = A0_2.hero_data
    L8_2 = L8_2.id
    L7_2 = L7_2[L8_2]
    L8_2 = L7_2
    L7_2 = L7_2.dump
    L7_2 = L7_2(L8_2)
    L8_2 = A1_2.id
    L9_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  elseif L4_2 then
    L6_2 = A1_2.def
    L6_2 = L6_2.type
    L7_2 = L1_1.skin_types
    L7_2 = L7_2.epic
    if L6_2 == L7_2 then
      L6_2 = L30_1
      if L6_2 then
        goto lbl_46
      end
    end
    L6_2 = L29_1
    ::lbl_46::
    L7_2 = L6_2
    L8_2 = L5_1.instance
    L8_2 = L8_2.model
    L8_2 = L8_2.heroes
    L9_2 = A0_2.hero_data
    L9_2 = L9_2.id
    L8_2 = L8_2[L9_2]
    L9_2 = L8_2
    L8_2 = L8_2.dump
    L8_2 = L8_2(L9_2)
    L9_2 = A1_2.id
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L7_2
    L8_2 = L7_2.show
    L8_2(L9_2)
    L8_2 = A0_2.thread
    L9_2 = L8_2
    L8_2 = L8_2.AddThread
    
    function L10_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3
      L0_3 = L7_2
      L1_3 = L0_3
      L0_3 = L0_3.wait_close
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_sign_currency
      L0_3(L1_3)
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.fill_data
      L0_3(L1_3)
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "skin_list"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = L0_3
      L0_3 = L0_3.getIndexByWidget
      L2_3 = A2_2
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2.skin_list
      L2_3 = L0_3 + 1
      L1_3 = L1_3[L2_3]
      L2_3 = A0_2.selected_skin
      L3_3 = A1_2.id
      if L2_3 == L3_3 then
        L2_3 = A0_2.active_skin
        L3_3 = A1_2.id
        if L2_3 ~= L3_3 and L1_3 then
          L2_3 = L1_3.id
          L3_3 = A1_2.id
          if L2_3 == L3_3 then
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.set_active_skin
            L4_3 = L1_3
            L2_3(L3_3, L4_3)
            L2_3 = A0_2
            L3_3 = L2_3
            L2_3 = L2_3.fill_data
            L2_3(L3_3)
          end
        end
      end
    end
    
    L8_2(L9_2, L10_2)
  end
end

L41_1.on_skin_unlock_click = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L4_2 = A1_2.unlocked
  if not L4_2 then
    return
  end
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = L5_1.instance
  L5_2 = L4_2.model
  L5_2 = L5_2.user
  L7_2 = L4_2
  L6_2 = L4_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A1_2.def
  L7_2 = L7_2.skin_price_template_def
  L7_2 = L7_2.levels
  L7_2 = L7_2.by_id
  L8_2 = A1_2.level
  L8_2 = L8_2 + 1
  L7_2 = L7_2[L8_2]
  if not L7_2 then
    return
  end
  L8_2 = ipairs
  L9_2 = L1_1.skin_currency
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L7_2[L12_2]
    if not L13_2 then
      L13_2 = 0
    end
    L15_2 = L5_2
    L14_2 = L5_2.get_resource
    L16_2 = L1_1.currency
    L16_2 = L16_2[L12_2]
    L14_2 = L14_2(L15_2, L16_2)
    if L13_2 > L14_2 then
      L15_2 = L4_1.show
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2["hero_skin.insufficient_sign"]
      L16_2.text = L17_2
      L17_2 = {}
      
      function L18_2()
        local L0_3, L1_3
        L0_3 = L28_1
        L1_3 = "skin_coins"
        L0_3 = L0_3(L1_3)
        L1_3 = L0_3
        L0_3 = L0_3.show
        L0_3(L1_3)
      end
      
      L17_2.on = L18_2
      L16_2.ok = L17_2
      L17_2 = {}
      L17_2.red = true
      L16_2.cancel = L17_2
      L15_2(L16_2)
      return
    end
  end
  L8_2 = {}
  L9_2 = A0_2.hero_data
  L9_2 = L9_2.id
  L8_2.hero_id = L9_2
  L9_2 = A1_2.def
  L9_2 = L9_2.id
  L8_2.skin_id = L9_2
  L9_2 = L1_1.unit_type
  L9_2 = L9_2.hero
  L8_2.unit_type = L9_2
  L9_2 = L14_1.skin_upgrade
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = L5_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.execute
  L12_2 = L9_2
  L10_2 = L10_2(L11_2, L12_2)
  if not L10_2 then
    return
  end
  L10_2 = L9_2.spent_resources
  if L10_2 then
    L10_2 = pairs
    L11_2 = L9_2.spent_resources
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = application
      L15_2 = L15_2.stat
      L16_2 = L15_2
      L15_2 = L15_2.send_event
      L17_2 = "spent"
      L18_2 = {}
      L19_2 = "skins"
      L18_2.k1 = "upgrade"
      L18_2.type = "items"
      L18_2.sub_type = "sign"
      L18_2.item = L13_2
      L18_2.count = L14_2
      L21_2 = L5_2
      L20_2 = L5_2.get_resource
      L22_2 = L1_1.currency
      L22_2 = L22_2[L13_2]
      L20_2 = L20_2(L21_2, L22_2)
      L18_2.value = L20_2
      L18_2[1] = L19_2
      L15_2(L16_2, L17_2, L18_2)
    end
  end
  L10_2 = application
  L10_2 = L10_2.stat
  L11_2 = L10_2
  L10_2 = L10_2.send_event
  L12_2 = "upgrade_skin"
  L13_2 = {}
  L14_2 = "skins"
  L15_2 = A0_2.hero_data
  L15_2 = L15_2.id
  L13_2.k1 = L15_2
  L15_2 = A1_2.def
  L15_2 = L15_2.id
  L13_2.k2 = L15_2
  L15_2 = A1_2.level
  L15_2 = L15_2 + 1
  L13_2.count = L15_2
  L13_2[1] = L14_2
  L10_2(L11_2, L12_2, L13_2)
  L10_2 = {}
  L11_2 = L31_1.attrib_names
  L12_2 = A1_2.def
  L12_2 = L12_2.skin_template_def
  L12_2 = L12_2.levels
  L12_2 = L12_2.by_id
  L13_2 = A1_2.level
  L12_2 = L12_2[L13_2]
  L13_2 = A1_2.def
  L13_2 = L13_2.skin_template_def
  L13_2 = L13_2.levels
  L13_2 = L13_2.by_id
  L14_2 = A1_2.level
  L14_2 = L14_2 + 1
  L13_2 = L13_2[L14_2]
  L14_2 = ipairs
  L15_2 = L11_2
  L14_2, L15_2, L16_2 = L14_2(L15_2)
  for L17_2, L18_2 in L14_2, L15_2, L16_2 do
    if L12_2 then
      L19_2 = L18_2
      L20_2 = "_INC"
      L19_2 = L19_2 .. L20_2
      L19_2 = L12_2[L19_2]
      if L19_2 then
        goto lbl_149
      end
      L19_2 = 0
      if L19_2 then
        goto lbl_149
      end
    end
    L19_2 = 0
    ::lbl_149::
    if L13_2 then
      L20_2 = L18_2
      L21_2 = "_INC"
      L20_2 = L20_2 .. L21_2
      L20_2 = L13_2[L20_2]
      if L20_2 then
        goto lbl_161
      end
      L20_2 = 0
      if L20_2 then
        goto lbl_161
      end
    end
    L20_2 = 0
    ::lbl_161::
    if 0 < L19_2 or 0 < L20_2 then
      L21_2 = A0_2.hero
      L21_2 = L21_2.orig_attribs
      L21_2 = L21_2[L18_2]
      L21_2 = L21_2 * L19_2
      L21_2 = L21_2 / 100
      L22_2 = A0_2.hero
      L22_2 = L22_2.orig_attribs
      L22_2 = L22_2[L18_2]
      L22_2 = L22_2 * L20_2
      L22_2 = L22_2 / 100
      L22_2 = L22_2 - L21_2
      L23_2 = table
      L23_2 = L23_2.insert
      L24_2 = L10_2
      L25_2 = TRSTR
      L26_2 = "ATTR_"
      L27_2 = L18_2
      L26_2 = L26_2 .. L27_2
      L25_2 = L25_2[L26_2]
      L26_2 = " +"
      L27_2 = L11_1.float_to_string
      L28_2 = L22_2
      L27_2 = L27_2(L28_2)
      L25_2 = L25_2 .. L26_2 .. L27_2
      L23_2(L24_2, L25_2)
    end
  end
  L14_2 = L13_1.animate_widget
  L16_2 = A2_2
  L15_2 = A2_2.findWidget
  L17_2 = "icon"
  L15_2 = L15_2(L16_2, L17_2)
  L16_2 = nil
  L17_2 = 1.2
  L14_2(L15_2, L16_2, L17_2)
  L15_2 = A0_2
  L14_2 = A0_2.show_upgrade_fly_popups
  L16_2 = L10_2
  L17_2 = A0_2.root
  L18_2 = L17_2
  L17_2 = L17_2.findWidget
  L19_2 = "hero_scene"
  L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L17_2(L18_2, L19_2)
  L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
  L14_2 = ui_event_sound
  L15_2 = "tap_gui"
  L14_2(L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.fill_data
  L14_2(L15_2)
end

L41_1.on_skin_upgrade_click = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A2_2 then
    L5_2 = A2_2.end_sale_at
    if L5_2 then
      A1_2.visible = true
      L5_2 = A2_2.global
      if L5_2 then
        L6_2 = 0
        if L6_2 then
          goto lbl_14
        end
      end
      L6_2 = A0_2._user_tz
      ::lbl_14::
      L7_2 = A2_2.end_sale_at
      L8_2 = A3_2 + L6_2
      L7_2 = L7_2 - L8_2
      if L7_2 < 0 then
        L7_2 = 0
      end
      L8_2 = TRSTR
      L8_2 = L8_2["skin.available_timer"]
      L9_2 = " "
      L10_2 = "#0fe7ff"
      L11_2 = L16_1.timediff_tostring
      L12_2 = L7_2
      L11_2 = L11_2(L12_2)
      L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
      A1_2.caption = L8_2
      L8_2 = A0_2._skin_timers
      if not L8_2 then
        L8_2 = {}
        A0_2._skin_timers = L8_2
      end
      L8_2 = A0_2._skin_timers
      L9_2 = {}
      L10_2 = A2_2.end_sale_at
      L9_2.end_time = L10_2
      L9_2.widget = A1_2
      L9_2.tz = L6_2
      L8_2[A4_2] = L9_2
  end
  else
    A1_2.visible = false
  end
end

L41_1.set_donate_timer = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L4_2 = L41_1.baseclass
  L4_2 = L4_2.skin_list_update_widget
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L5_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "upgrade"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "unlock"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "max_upgrade"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "locked_text"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "get_in_action"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "available_timer"
  L5_2 = L5_2(L6_2, L7_2)
  L5_2.visible = false
  L5_2 = A2_2.unlocked
  if L5_2 then
    L5_2 = A2_2.level
    L6_2 = A2_2.max_level
    if L5_2 ~= L6_2 then
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost_header"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L5_2 = ""
      L6_2 = A2_2.def
      L6_2 = L6_2.skin_price_template_def
      L6_2 = L6_2.levels
      L6_2 = L6_2.by_id
      L7_2 = A2_2.level
      L7_2 = L7_2 + 1
      L6_2 = L6_2[L7_2]
      L7_2 = true
      L8_2 = ipairs
      L9_2 = L1_1.skin_currency
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = "#ffffff"
        L14_2 = L6_2[L12_2]
        if not L14_2 then
          L14_2 = 0
        end
        L16_2 = L4_2
        L15_2 = L4_2.get_resource
        L17_2 = L1_1.currency
        L17_2 = L17_2[L12_2]
        L15_2 = L15_2(L16_2, L17_2)
        if L14_2 > L15_2 then
          L7_2 = false
          L16_2 = L15_1.colors
          L13_2 = L16_2.insufficient
        end
        if 0 < L14_2 then
          L16_2 = L5_2
          L17_2 = "#ffffff"
          L18_2 = TRSTR
          L19_2 = "icon_"
          L20_2 = L12_2
          L19_2 = L19_2 .. L20_2
          L18_2 = L18_2[L19_2]
          L19_2 = L13_2
          L20_2 = L11_1.int_to_string
          L21_2 = L14_2
          L20_2 = L20_2(L21_2)
          L5_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2
        end
      end
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "cost"
      L8_2 = L8_2(L9_2, L10_2)
      L8_2.caption = L5_2
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "upgrade"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = L8_2
      L8_2 = L8_2.changeWidgetSkin
      if L7_2 then
        L10_2 = "nx_common_green_button"
        if L10_2 then
          goto lbl_111
        end
      end
      L10_2 = "nx_common_gray_button"
      ::lbl_111::
      L8_2(L9_2, L10_2)
      L9_2 = A1_2
      L8_2 = A1_2.findWidget
      L10_2 = "upgrade"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = TRSTR
      L9_2 = L9_2["hero_skin.upgrade_skin"]
      L8_2.caption = L9_2
    else
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "cost_header"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = false
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "max_upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L5_2.visible = true
      L6_2 = A1_2
      L5_2 = A1_2.findWidget
      L7_2 = "max_upgrade"
      L5_2 = L5_2(L6_2, L7_2)
      L6_2 = "#0fe7ff"
      L7_2 = TRSTR
      L7_2 = L7_2["hero_info.maximum"]
      L6_2 = L6_2 .. L7_2
      L5_2.caption = L6_2
    end
  else
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "cost"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "cost_header"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
    L6_2 = A1_2
    L5_2 = A1_2.findWidget
    L7_2 = "unlock"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L5_2 = A2_2.def
    L5_2 = L5_2.type
    L6_2 = L1_1.skin_types
    L6_2 = L6_2.common
    if L5_2 ~= L6_2 then
      L5_2 = L5_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L6_2 = L3_1
      L7_2 = L6_2
      L6_2 = L6_2.get_skin_donate
      L8_2 = A2_2.id
      L9_2 = L5_2
      L10_2 = A0_2._user_tz
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      L8_2 = A0_2
      L7_2 = A0_2.is_in_skin_action
      L9_2 = A2_2.id
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "unlock"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "get_in_action"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = true
        L9_2 = A0_2
        L8_2 = A0_2.set_donate_timer
        L11_2 = A1_2
        L10_2 = A1_2.findWidget
        L12_2 = "available_timer"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L6_2
        L12_2 = L5_2
        L13_2 = A2_2.id
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      elseif L6_2 then
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "unlock"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = true
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "get_in_action"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
        L9_2 = A0_2
        L8_2 = A0_2.set_donate_timer
        L11_2 = A1_2
        L10_2 = A1_2.findWidget
        L12_2 = "available_timer"
        L10_2 = L10_2(L11_2, L12_2)
        L11_2 = L6_2
        L12_2 = L5_2
        L13_2 = A2_2.id
        L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
      else
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "unlock"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "get_in_action"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "locked_text"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = true
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "locked_text"
        L8_2 = L8_2(L9_2, L10_2)
        L9_2 = TRSTR
        L9_2 = L9_2["hero_skin.unlock_later"]
        L8_2.caption = L9_2
        L9_2 = A1_2
        L8_2 = A1_2.findWidget
        L10_2 = "available_timer"
        L8_2 = L8_2(L9_2, L10_2)
        L8_2.visible = false
      end
    end
  end
  L5_2 = A0_2.selected_skin
  L6_2 = A2_2.id
  L5_2 = A0_2.selected_skin
  L5_2 = A2_2.def
  L5_2 = L5_2 == L6_2 or L5_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg"
  L6_2 = L6_2(L7_2, L8_2)
  if L5_2 then
    L7_2 = "#969696"
    if L7_2 then
      goto lbl_251
    end
  end
  L7_2 = "#ffffff"
  ::lbl_251::
  L6_2.colour = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "bg_frame"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2.visible = L5_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "tick"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.active_skin
  L8_2 = A2_2.id
  L7_2 = A0_2.active_skin
  L7_2 = A2_2.def
  L7_2 = L7_2 == L8_2 or L7_2
  L6_2.visible = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L5_1.instance
  L7_2 = L7_2.available
  L8_2 = L7_2
  L7_2 = L7_2.is_new_skin
  L9_2 = A2_2.id
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.visible = L7_2
end

L41_1.skin_list_update_widget = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.available
  L4_2 = L3_2
  L3_2 = L3_2.is_skin_in_action_available
  L5_2 = L2_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end

L41_1.is_in_skin_action = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = ipairs
  L3_2 = L1_1.skin_currency
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L9_2 = L1_2
    L8_2 = L1_2.get_resource
    L10_2 = L1_1.currency
    L10_2 = L10_2[L6_2]
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = TRSTR
    L10_2 = "icon_"
    L11_2 = L6_2
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L10_2 = L11_1.int_to_string
    L11_2 = L8_2
    L10_2 = L10_2(L11_2)
    L9_2 = L9_2 .. L10_2
    L7_2.caption = L9_2
  end
end

L41_1.update_sign_currency = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L1_2 = A0_2.skins_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_desc_attribs"
  L1_2 = L1_2(L2_2, L3_2)
  while true do
    L3_2 = L1_2
    L2_2 = L1_2.getChildCount
    L2_2 = L2_2(L3_2)
    if not (0 < L2_2) then
      break
    end
    L2_2 = MyGUI
    L2_2 = L2_2.Gui
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.destroyWidget
    L5_2 = L1_2
    L4_2 = L1_2.getChildAt
    L6_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
  end
  L2_2 = 0
  L3_2 = 0
  L4_2 = 13
  L5_2 = 3
  L6_2 = L31_1.attrib_names
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.hero
    L12_2 = L12_2.skin_attribs
    L12_2 = L12_2[L11_2]
    if L12_2 then
      if L3_2 == 0 then
        L13_2 = 0
        if L13_2 then
          goto lbl_39
        end
      end
      L13_2 = 120
      ::lbl_39::
      L14_2 = L4_2 + 2
      L14_2 = L2_2 * L14_2
      L16_2 = L1_2
      L15_2 = L1_2.createWidget
      L17_2 = "TextBox"
      L18_2 = "nx_label_h4"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L13_2
      L21_2 = L14_2
      L22_2 = 120
      L23_2 = L4_2
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2.parse
      L21_2 = "Left Top"
      L20_2 = L20_2(L21_2)
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L16_2 = MyGUI
      L16_2 = L16_2.Align
      L16_2 = L16_2.parse
      L17_2 = "Left VCenter"
      L16_2 = L16_2(L17_2)
      L15_2.textAlign = L16_2
      L16_2 = TRSTR
      L17_2 = "ATTR_"
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2 = L16_2[L17_2]
      L17_2 = ": #29FF4D+"
      L18_2 = L11_1.float_to_string
      L19_2 = L12_2.percent
      L18_2 = L18_2(L19_2)
      L19_2 = "% #0fe7ff(+"
      L20_2 = L11_1.int_to_string
      L21_2 = L12_2.value
      L20_2 = L20_2(L21_2)
      L21_2 = ")"
      L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2 .. L20_2 .. L21_2
      L15_2.caption = L16_2
      L2_2 = L2_2 + 1
      if L5_2 <= L2_2 then
        L2_2 = 0
        L3_2 = L3_2 + 1
      end
    end
  end
  L7_2 = L1_2.size
  L8_2 = L5_2 or L8_2
  if not (1 <= L3_2) or not L5_2 then
    L8_2 = L2_2
  end
  L8_2 = L8_2 * L4_2
  L7_2.height = L8_2
  L1_2.size = L7_2
  L8_2 = A0_2.skins_popup
  L8_2 = L8_2.widget
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = 260
  L11_2 = L7_2.height
  L11_2 = 62 + L11_2
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.size = L9_2
end

L41_1.update_skins_popup = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = A0_2.currency_popup
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "currency_desc"
  L1_2 = L1_2(L2_2, L3_2)
  while true do
    L3_2 = L1_2
    L2_2 = L1_2.getChildCount
    L2_2 = L2_2(L3_2)
    if not (0 < L2_2) then
      break
    end
    L2_2 = MyGUI
    L2_2 = L2_2.Gui
    L2_2 = L2_2.getInstancePtr
    L2_2 = L2_2()
    L3_2 = L2_2
    L2_2 = L2_2.destroyWidget
    L5_2 = L1_2
    L4_2 = L1_2.getChildAt
    L6_2 = 0
    L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2(L5_2, L6_2)
    L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L2_2 = 0
  L3_2 = 13
  L4_2 = ipairs
  L5_2 = L1_1.skin_currency
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L3_2 + 2
    L9_2 = L2_2 * L9_2
    L11_2 = L1_2
    L10_2 = L1_2.createWidget
    L12_2 = "TextBox"
    L13_2 = "nx_label_h4"
    L14_2 = MyGUI
    L14_2 = L14_2.IntCoord
    L15_2 = 0
    L16_2 = L9_2
    L17_2 = 120
    L18_2 = L3_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L15_2 = MyGUI
    L15_2 = L15_2.Align
    L15_2 = L15_2.parse
    L16_2 = "Left Top"
    L15_2 = L15_2(L16_2)
    L16_2 = ""
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2.parse
    L12_2 = "Left VCenter"
    L11_2 = L11_2(L12_2)
    L10_2.textAlign = L11_2
    L11_2 = TRSTR
    L12_2 = "icon_"
    L13_2 = L8_2
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L12_2 = " - "
    L13_2 = TRSTR
    L13_2 = L13_2[L8_2]
    L11_2 = L11_2 .. L12_2 .. L13_2
    L10_2.caption = L11_2
    L2_2 = L2_2 + 1
  end
  L4_2 = L1_2.size
  L5_2 = L2_2 * L3_2
  L4_2.height = L5_2
  L1_2.size = L4_2
  L5_2 = A0_2.currency_popup
  L5_2 = L5_2.widget
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 180
  L8_2 = L4_2.height
  L8_2 = 70 + L8_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.size = L6_2
end

L41_1.update_currency_popup = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_how_get_hero
  L1_2(L2_2)
end

L41_1.on_get_herostone_MouseButtonClick = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.show_how_get_hero
  L1_2(L2_2)
end

L41_1.on_special_label_btn_MouseButtonClick = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  A0_2._skin_timers = nil
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_window_prev_pressed
  L2_2 = A0_2
  L1_2(L2_2)
end

L41_1.on_window_prev_pressed = L48_1

function L48_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.error_msg_popup
  L2_2 = L1_2
  L1_2 = L1_2.hide
  L1_2(L2_2)
  A0_2._skin_timers = nil
  L1_2 = L41_1.baseclass
  L1_2 = L1_2.on_window_next_pressed
  L2_2 = A0_2
  L1_2(L2_2)
end

L41_1.on_window_next_pressed = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L6_2 = A0_2
  L5_2 = A0_2.is_max_exp
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_error_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["hero_info.hero_max_level_info"]
    L10_2 = {}
    L11_2 = A2_2
    L12_2 = A3_2
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end

L41_1.on_getexp_MouseButtonPressed = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.is_max_exp
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L2_2 = L21_1
    L3_2 = "thing"
    L4_2 = A0_2.hero_data
    L4_2 = L4_2.id
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
  end
end

L41_1.on_getexp_MouseButtonClick = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L5_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.get_skillpoints_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.purchase_max
  if 0 < L4_2 then
    L4_2 = L6_1.add_skillpoints
    L4_2()
  else
    L4_2 = L0_1.ifind
    L5_2 = L3_1.vip_levels
    L5_2 = L5_2.by_level_sorted
    
    function L6_2(A0_3)
      local L1_3
      L1_3 = A0_3.buy_skillpoints_cd_reset
      L1_3 = 0 < L1_3
      return L1_3
    end
    
    L4_2, L5_2 = L4_2(L5_2, L6_2)
    L6_2 = L5_2.level
    L7_2 = L6_1.need_vip_level
    L8_2 = {}
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["hero_info.alert.purchase_skill_need_vip_level_format"]
    L10_2.level = L6_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.text = L9_2
    L7_2(L8_2)
  end
end

L41_1.on_get_skill_MouseButtonClick = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.skill_points_popup
  L3_2 = L2_2
  L2_2 = L2_2.show_on_widget
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["skillpoints.description"]
  L2_2(L3_2, L4_2, L5_2)
end

L41_1.on_skill_panel_bg_MouseButtonClick = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L4_2 = L0_1.ifind
  L5_2 = A1_2
  
  function L6_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.slot
    L2_3 = A2_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = not L5_2
  L8_2 = A3_2
  L7_2 = A3_2.findWidget
  L9_2 = "plus"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A3_2
  L8_2 = A3_2.findWidget
  L10_2 = "item_cell"
  L8_2 = L8_2(L9_2, L10_2)
  if L6_2 then
    L9_2 = L8_1.empty_slot
    L10_2 = L8_2
    L9_2(L10_2)
    L7_2.visible = true
    L9_2 = L5_1.instance
    L9_2 = L9_2.available
    L10_2 = L9_2
    L9_2 = L9_2.has_relic_for_hero
    L11_2 = A0_2
    L12_2 = nil
    L9_2 = L9_2(L10_2, L11_2, L12_2)
    if L9_2 then
      L10_2 = L45_1
      if L10_2 then
        goto lbl_30
      end
    end
    L10_2 = L46_1
    ::lbl_30::
    L7_2.colour = L10_2
  else
    L9_2 = L8_1.fill_layout
    L10_2 = L8_2
    L11_2 = {}
    L12_2 = L5_2.id
    L11_2.id = L12_2
    L12_2 = L5_2.tag
    L11_2.tag = L12_2
    L9_2(L10_2, L11_2)
    L7_2.visible = false
  end
end

L41_1.fill_slot_relic = L48_1

function L48_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = L0_1.ifind
  L6_2 = A1_2
  
  function L7_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.slot
    L2_3 = A3_2
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = not L6_2
  L9_2 = A4_2
  L8_2 = A4_2.findWidget
  L10_2 = "item_cell"
  L8_2 = L8_2(L9_2, L10_2)
  if L7_2 then
    L9_2 = A2_2[A3_2]
    if not L9_2 then
      L9_2 = {}
    end
    L10_2 = L9_2.quality
    if L10_2 then
      L10_2 = L9_2.quality
      if 0 < L10_2 then
        L10_2 = L5_1.instance
        L10_2 = L10_2.available
        L11_2 = L10_2
        L10_2 = L10_2.has_relic_for_hero
        L12_2 = A0_2
        L13_2 = nil
        L10_2 = L10_2(L11_2, L12_2, L13_2)
        L11_2 = L8_1.empty_socket_slot
        L12_2 = L8_2
        L13_2 = {}
        L13_2.unlocked = true
        L14_2 = L9_2.quality
        L13_2.quality = L14_2
        L13_2.has_relic = L10_2
        L13_2.show_plus = true
        L11_2(L12_2, L13_2)
    end
    else
      L10_2 = L8_1.empty_socket_slot
      L11_2 = L8_2
      L12_2 = {}
      L12_2.unlocked = false
      L10_2(L11_2, L12_2)
    end
  else
    L9_2 = L6_2.slot
    L9_2 = A2_2[L9_2]
    if not L9_2 then
      L9_2 = {}
    end
    L10_2 = L8_1.fill_socket_slot_relic
    L11_2 = L8_2
    L12_2 = {}
    L13_2 = L6_2.id
    L12_2.id = L13_2
    L13_2 = L6_2.tag
    L12_2.tag = L13_2
    L13_2 = L9_2.quality
    L12_2.quality = L13_2
    L10_2(L11_2, L12_2)
  end
end

L41_1.fill_socket_slot_relic = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.available
  L3_2 = L1_2
  L2_2 = L1_2.relics_unlocked
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "relic_place"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.equip_widget
  if not L3_2 then
    L3_2 = MyGUI
    L3_2 = L3_2.LayoutManager
    L3_2 = L3_2.getInstancePtr
    L3_2 = L3_2()
    L4_2 = L3_2
    L3_2 = L3_2.loadLayout
    L5_2 = "ui/hero_info/relic_slot_hero.layout"
    L6_2 = ""
    L7_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    L3_2 = L3_2[1]
    A0_2.equip_widget = L3_2
    L3_2 = A0_2.equip_widget
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "general_panel"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2.equip_widget
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "socket_panel"
    L4_2 = L4_2(L5_2, L6_2)
    L6_2 = L3_2
    L5_2 = L3_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_relic_click
      L1_3(L2_3)
    end
    
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "slot_1"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_socket_relic_click
      L3_3 = 1
      L1_3(L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
    L6_2 = L4_2
    L5_2 = L4_2.findWidget
    L7_2 = "slot_2"
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L5_2
    L5_2 = L5_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.on_socket_relic_click
      L3_3 = 2
      L1_3(L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  L3_2 = A0_2.hero
  if L3_2 then
    L3_2 = A0_2.hero_data
    if L3_2 then
      goto lbl_56
    end
  end
  do return end
  ::lbl_56::
  L3_2 = A0_2.equip_widget
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "general_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.equip_widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "socket_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.hero_data
  L5_2 = L5_2.relics_chain
  if not L5_2 then
    L5_2 = {}
  end
  L6_2 = A0_2.hero_data
  L6_2 = L6_2.relics_slots
  if not L6_2 then
    L6_2 = {}
  end
  L7_2 = L41_1.fill_slot_relic
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L9_2 = L5_2
  L10_2 = 0
  L11_2 = L3_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = 1
  L8_2 = 2
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = L4_2
    L11_2 = L4_2.findWidget
    L13_2 = "slot_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = L41_1.fill_socket_slot_relic
    L13_2 = A0_2.hero_def
    L13_2 = L13_2.id
    L14_2 = L5_2
    L15_2 = L6_2
    L16_2 = L10_2
    L17_2 = L11_2
    L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  end
end

L41_1.fill_unique_equipment = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.hero_data
  if not L1_2 then
    return
  end
  L1_2 = A0_2.hero_data
  L1_2 = L1_2.relics_chain
  if not L1_2 then
    L1_2 = {}
  end
  L2_2 = A0_2.hero_data
  L2_2 = L2_2.relics_slots
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = L0_1.ifind
  L4_2 = L1_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.slot
    L1_3 = L1_3 == 0
    return L1_3
  end
  
  L3_2, L4_2 = L3_2(L4_2, L5_2)
  if L4_2 then
    L5_2 = require
    L6_2 = "window.hero_relic.hero_general_relic_modal"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L7_2 = {}
    L8_2 = L4_2.id
    L7_2.id = L8_2
    L8_2 = A0_2.hero_data
    L8_2 = L8_2.id
    L7_2.hero_id = L8_2
    L8_2 = L4_2.tag
    L7_2.tag = L8_2
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  else
    L5_2 = require
    L6_2 = "window.relic.use_relic_modal"
    L5_2 = L5_2(L6_2)
    L6_2 = L5_2
    L7_2 = A0_2.hero_data
    L7_2 = L7_2.id
    L6_2 = L6_2(L7_2)
    L8_2 = L6_2
    L7_2 = L6_2.show
    L7_2(L8_2)
  end
end

L41_1.on_relic_click = L48_1

function L48_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.hero_data
  if not L2_2 then
    return
  end
  L2_2 = require
  L3_2 = "window.hero_relic.setup_relic_modal"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L4_2 = A0_2.hero_data
  L4_2 = L4_2.id
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.show
  L4_2(L5_2)
end

L41_1.on_socket_relic_click = L48_1

function L48_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = {}
  L2_2 = L3_1.items
  L2_2 = L2_2.by_id
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L2_2 = {}
  end
  L3_2 = ipairs
  L4_2 = L15_1.attrib_names
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L2_2[L7_2]
    if not L8_2 then
      L8_2 = 0
    end
    if 0 < L8_2 then
      L9_2 = "+"
      L10_2 = L8_2
      L8_2 = L9_2 .. L10_2
      L9_2 = TRSTR
      L10_2 = "ATTR_"
      L11_2 = L7_2
      L10_2 = L10_2 .. L11_2
      L9_2 = L9_2[L10_2]
      L10_2 = " "
      L11_2 = L8_2
      L9_2 = L9_2 .. L10_2 .. L11_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L1_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  return L1_2
end

function L49_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L14_1.equip_items
  L2_2 = {}
  L3_2 = A0_2.hero_def
  L3_2 = L3_2.id
  L2_2.hero_id = L3_2
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.execute
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = pairs
    L3_2 = L1_2.equip_items
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = L15_1.spent_items_stat
      L8_2 = {}
      L9_2 = {}
      L10_2 = L6_2.id
      L9_2.id = L10_2
      L9_2.amount = 1
      L8_2[1] = L9_2
      L9_2 = {}
      L10_2 = "equip_hero"
      L11_2 = A0_2.hero_def
      L11_2 = L11_2.id
      L9_2.k1 = L11_2
      L9_2[1] = L10_2
      L7_2(L8_2, L9_2)
    end
    L3_2 = A0_2
    L2_2 = A0_2.fill_data
    L2_2(L3_2)
    L2_2 = ui_event_sound
    L3_2 = "get_item"
    L2_2(L3_2)
    L2_2 = ipairs
    L3_2 = L1_2.equip_items
    if not L3_2 then
      L3_2 = {}
    end
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = "a_equip_"
      L8_2 = L6_2.position
      L7_2 = L7_2 .. L8_2
      L8_2 = "equip_"
      L9_2 = L6_2.position
      L8_2 = L8_2 .. L9_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = L7_2
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = A0_2.root
      L11_2 = L10_2
      L10_2 = L10_2.findWidget
      L12_2 = L8_2
      L10_2 = L10_2(L11_2, L12_2)
      L11_2 = L48_1
      L12_2 = L6_2.id
      L11_2 = L11_2(L12_2)
      L13_2 = A0_2
      L12_2 = A0_2.show_upgrade_fly_popups
      L14_2 = L11_2
      L15_2 = L10_2
      L12_2(L13_2, L14_2, L15_2)
      L12_2 = L13_1.animate_widget
      L13_2 = L9_2
      L14_2 = nil
      L15_2 = 1.2
      L12_2(L13_2, L14_2, L15_2)
    end
  end
end

L41_1.equip_items = L49_1

function L49_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2
  L3_2 = A0_2.get_hero_model
  L3_2 = L3_2(L4_2)
  L5_2 = L3_2
  L4_2 = L3_2.get_runes
  L4_2 = L4_2(L5_2)
  L5_2 = A1_2.slot_def
  L5_2 = L5_2.slot_id
  L5_2 = L4_2[L5_2]
  if L5_2 then
    L6_2 = A0_2.rune_popup
    if not L6_2 then
      L6_2 = L37_1
      L7_2 = A0_2.root
      L8_2 = A0_2
      L6_2 = L6_2(L7_2, L8_2)
      A0_2.rune_popup = L6_2
    end
    L6_2 = A0_2.rune_popup
    L7_2 = L6_2
    L6_2 = L6_2.show
    L8_2 = A2_2
    L9_2 = {}
    L9_2.rune = L5_2
    L10_2 = A0_2.hero
    L9_2.battle_hero = L10_2
    L10_2 = A1_2.slot_def
    L10_2 = L10_2.slot_id
    L9_2.slot_id = L10_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2.thread
    L7_2 = L6_2
    L6_2 = L6_2.AddThread
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
      L0_3 = A0_2.hero
      L0_3 = L0_3.runes_attribs
      L1_3 = L5_1.instance
      L1_3 = L1_3.model
      L1_3 = L1_3.inventory
      L3_3 = L1_3
      L2_3 = L1_3.get_runes_by_type
      L4_3 = A1_2.slot_def
      L4_3 = L4_3.rune_type
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = next
      L4_3 = L2_3
      L3_3 = L3_3(L4_3)
      if not L3_3 then
        L3_3 = require
        L4_3 = "window.rune.rune_have_not"
        L3_3 = L3_3(L4_3)
        L4_3 = A1_2
        L3_3 = L3_3(L4_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
        L4_3 = L3_3.accepted
        if L4_3 then
          L4_3 = require
          L5_3 = "window.offers_shop.offers_shop_modal"
          L4_3 = L4_3(L5_3)
          L5_3 = L4_3
          L6_3 = "packs_collection"
          L7_3 = "offer_shop_rune_pack"
          L5_3 = L5_3(L6_3, L7_3)
          L7_3 = L5_3
          L6_3 = L5_3.show
          L6_3(L7_3)
          L7_3 = L5_3
          L6_3 = L5_3.wait_close
          L6_3(L7_3)
          L2_3 = nil
        end
      end
      if not L2_3 then
        L4_3 = L1_3
        L3_3 = L1_3.get_runes_by_type
        L5_3 = A1_2.slot_def
        L5_3 = L5_3.rune_type
        L3_3 = L3_3(L4_3, L5_3)
        L2_3 = L3_3
      end
      L3_3 = next
      L4_3 = L2_3
      L3_3 = L3_3(L4_3)
      if L3_3 then
        L3_3 = L36_1
        L4_3 = A1_2
        L3_3 = L3_3(L4_3)
        L5_3 = L3_3
        L4_3 = L3_3.show
        L4_3(L5_3)
        L5_3 = L3_3
        L4_3 = L3_3.wait_close
        L4_3(L5_3)
        L4_3 = L3_3.drop_rune
        if not L4_3 then
          L4_3 = L3_3.equip_rune
          if not L4_3 then
            goto lbl_70
          end
        end
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.on_rune_change
        L6_3 = L3_3.equip_rune
        L7_3 = A2_2
        L8_3 = L0_3
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
      ::lbl_70::
    end
    
    L6_2(L7_2, L8_2)
  end
end

L41_1.on_rune_slot_click = L49_1

function L49_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
  L4_2 = A0_2.hero
  L4_2 = L4_2.runes_attribs
  if A1_2 then
    L5_2 = {}
    L6_2 = pairs
    L7_2 = L4_2
    L6_2, L7_2, L8_2 = L6_2(L7_2)
    for L9_2, L10_2 in L6_2, L7_2, L8_2 do
      L11_2 = A3_2[L9_2]
      if L11_2 then
        L12_2 = L10_2.value
        L13_2 = L11_2.value
        if not (L12_2 > L13_2) then
          goto lbl_41
        end
      end
      L12_2 = L10_2.value
      if L11_2 then
        L13_2 = L11_2.value
        if L13_2 then
          goto lbl_26
        end
      end
      L13_2 = 0
      ::lbl_26::
      L12_2 = L12_2 - L13_2
      L13_2 = table
      L13_2 = L13_2.insert
      L14_2 = L5_2
      L15_2 = TRSTR
      L16_2 = "ATTR_"
      L17_2 = L9_2
      L16_2 = L16_2 .. L17_2
      L15_2 = L15_2[L16_2]
      L16_2 = " +"
      L17_2 = L11_1.float_to_string
      L18_2 = L12_2
      L17_2 = L17_2(L18_2)
      L15_2 = L15_2 .. L16_2 .. L17_2
      L13_2(L14_2, L15_2)
      ::lbl_41::
    end
    L6_2 = L13_1.animate_widget
    L7_2 = A2_2
    L8_2 = nil
    L9_2 = 1.2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.show_upgrade_fly_popups
    L8_2 = L5_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "hero_scene"
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L9_2(L10_2, L11_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.fill_data
  L5_2(L6_2)
end

L41_1.on_rune_change = L49_1

function L49_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = L14_1.use_rune
  L4_2 = {}
  L5_2 = A0_2.hero_def
  L5_2 = L5_2.id
  L4_2.hero_id = L5_2
  L4_2.id = nil
  L4_2.level = nil
  L4_2.slot = A1_2
  L3_2 = L3_2(L4_2)
  L4_2 = L5_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L4_2 = L15_1.stat_rewards
  L5_2 = {}
  L6_2 = {}
  L7_2 = L3_2.drop_rune
  L6_2.id = L7_2
  L6_2.amount = 1
  L7_2 = L1_1.reward_type
  L7_2 = L7_2.rune
  L6_2.type = L7_2
  L5_2[1] = L6_2
  L6_2 = {}
  L7_2 = "unequip_hero"
  L8_2 = A0_2.hero_def
  L8_2 = L8_2.id
  L6_2.k1 = L8_2
  L6_2[1] = L7_2
  L4_2(L5_2, L6_2)
  L4_2 = L12_1.drop_widget
  L5_2 = A2_2
  L6_2 = L38_1.current_scene
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_data
  L4_2(L5_2)
end

L41_1.deuse_rune = L49_1

function L49_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L39_1
    L1_3 = A0_2.hero_def
    L1_3 = L1_3.id
    L2_3 = A0_2.heroes_list
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.unit_id
    if L1_3 then
      L1_3 = L0_3.unit_id
      L2_3 = A0_2.hero_def
      L2_3 = L2_3.id
      if L1_3 ~= L2_3 then
        L1_3 = L0_1.ifind
        L2_3 = A0_2.heroes_list
        
        function L3_3(A0_4)
          local L1_4
          L1_4 = L0_3.unit_id
          L1_4 = A0_4 == L1_4
          return L1_4
        end
        
        L1_3 = L1_3(L2_3, L3_3)
        if L1_3 then
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.select_hero
          L4_3 = L1_3
          L2_3(L3_3, L4_3)
          L2_3 = A0_2
          L3_3 = L2_3
          L2_3 = L2_3.fill_data
          L2_3(L3_3)
        end
      end
    end
    L1_3 = L0_3.unit_id
    if L1_3 then
      L1_3 = L0_3.accepted_heroes
      L2_3 = L0_3.unit_id
      L1_3 = L1_3[L2_3]
      if L1_3 then
        L1_3 = A0_2.skeleton
        if L1_3 then
          L1_3 = L5_1.instance
          L2_3 = L1_3
          L1_3 = L1_3.server_time
          L1_3 = L1_3(L2_3)
          L2_3 = L3_1
          L3_3 = L2_3
          L2_3 = L2_3.get_unit_skelet
          L4_3 = A0_2.hero_def
          L4_3 = L4_3.id
          L5_3 = L1_3
          L2_3 = L2_3(L3_3, L4_3, L5_3)
          L3_3 = L3_1
          L4_3 = L3_3
          L3_3 = L3_3.get_animations_info
          L5_3 = L2_3
          L3_3 = L3_3(L4_3, L5_3)
          L4_3 = L3_3.anim
          L4_3 = L4_3.atk
          if L4_3 then
            L4_3 = "atk"
            if L4_3 then
              goto lbl_64
            end
          end
          L4_3 = A0_2.hero_def
          L4_3 = L4_3.tap_preview_anim
          ::lbl_64::
          L5_3 = A0_2.skeleton
          L5_3 = L5_3.controller
          L6_3 = L5_3
          L5_3 = L5_3.StartAnimation
          L7_3 = L4_3
          L8_3 = 1
          L5_3(L6_3, L7_3, L8_3)
          L5_3 = A0_2.skeleton
          L5_3 = L5_3.controller
          L6_3 = L5_3
          L5_3 = L5_3.AddAnimation
          L7_3 = "Idle"
          L8_3 = 0
          L5_3(L6_3, L7_3, L8_3)
        end
      end
    end
  end
  
  L2_2(L3_2, L4_2)
end

L41_1.open_potential_wnd = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = require
    L1_3 = "window.paragon.update_wnd"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L2_3 = A0_2.hero_def
    L2_3 = L2_3.id
    L3_3 = A0_2.heroes_list
    L1_3 = L1_3(L2_3, L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.show
    L2_3(L3_3)
    L3_3 = L1_3
    L2_3 = L1_3.wait_close
    L2_3(L3_3)
    L2_3 = L1_3.unit_id
    if L2_3 then
      L2_3 = L1_3.unit_id
      L3_3 = A0_2.hero_def
      L3_3 = L3_3.id
      if L2_3 ~= L3_3 then
        L2_3 = L0_1.ifind
        L3_3 = A0_2.heroes_list
        
        function L4_3(A0_4)
          local L1_4
          L1_4 = L1_3.unit_id
          L1_4 = A0_4 == L1_4
          return L1_4
        end
        
        L2_3 = L2_3(L3_3, L4_3)
        if L2_3 then
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.select_hero
          L5_3 = L2_3
          L3_3(L4_3, L5_3)
          L3_3 = A0_2
          L4_3 = L3_3
          L3_3 = L3_3.fill_data
          L3_3(L4_3)
        end
    end
    else
      L2_3 = A0_2.hero_info_panel
      L3_3 = L2_3
      L2_3 = L2_3.fill_paragon_info
      L2_3(L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L41_1.open_paragon_wnd = L49_1

function L49_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.old_hero
  L3_2 = A1_2.new_hero
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "hero_scene"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = root
  end
  L6_2 = A0_2
  L5_2 = A0_2.show_upgrade_fly_popups
  L8_2 = A0_2
  L7_2 = A0_2.get_heroes_diff_attribs
  L9_2 = L3_2
  L10_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2, L10_2)
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L41_1.show_promote_stat_up = L49_1

function L49_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L5_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.soulstone_sale
  L3_2 = L2_2
  L2_2 = L2_2.can_buy_hero
  L4_2 = A0_2.hero_def
  L4_2 = L4_2.id
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "soulstone_sale"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 and L2_2 then
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "evolution"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2.parent
    L6_2 = L5_2
    L5_2 = L5_2.createWidgetS
    L7_2 = MyGUI
    L7_2 = L7_2.WidgetStyle
    L7_2 = L7_2.Overlapped
    L8_2 = "XButton"
    L9_2 = "nx_common_animated_gold_button"
    L10_2 = L4_2.coord
    L11_2 = MyGUI
    L11_2 = L11_2.Align
    L11_2 = L11_2()
    L12_2 = ""
    L13_2 = "soulstone_sale"
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L3_2 = L5_2
    L5_2 = L12_1.setup_button_click
    L6_2 = L3_2
    
    function L7_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_how_get_hero
      L0_3(L1_3)
    end
    
    L5_2(L6_2, L7_2)
  end
  if L3_2 then
    L3_2.visible = L2_2
  end
  if L2_2 then
    L4_2 = L0_1.format
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["soulstone_sale.button"]
    L5_2[1] = L6_2
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "evolution"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "get_herostone"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "special_label_btn"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "special_label"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "evolution_line"
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = MyGUI
    L5_2 = L5_2.IntSize
    L6_2 = L3_2.left
    L6_2 = L6_2 + 2
    L7_2 = L4_2.left
    L6_2 = L6_2 - L7_2
    L7_2 = L4_2.height
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.size = L5_2
  end
end

L41_1.update_soulstone_sale = L49_1
return L41_1
