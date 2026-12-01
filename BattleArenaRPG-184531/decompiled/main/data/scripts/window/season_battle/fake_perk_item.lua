local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.season_battle.perk_item"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.string"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L2_1
L5_1 = L5_1(L6_1)
L5_1.widgetType = 1
L5_1.size = 103

function L6_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2._tab = A1_2
  A0_2.name = A2_2
  A0_2.level = A3_2
  A0_2.is_fake = true
  L5_2 = A0_2
  L4_2 = A0_2.setup_notification
  L4_2 = L4_2(L5_2)
  A0_2.notification = L4_2
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = nil
  L2_2 = L1_1.instance
  L3_2 = A0_2.level
  L4_2 = L2_2.model
  L4_2 = L4_2.season_battle_safe
  L5_2 = L4_2
  L4_2 = L4_2.get_progress_target
  L4_2 = L4_2(L5_2)
  L5_2 = L2_2.model
  L5_2 = L5_2.season_battle
  L6_2 = L5_2
  L5_2 = L5_2.has_battle_pass
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = ""
    L6_2 = A0_2.name
    if L6_2 == "battle_pass_safe" then
      L6_2 = L2_2.model
      L6_2 = L6_2.season_battle_safe
      L7_2 = L6_2
      L6_2 = L6_2.is_active
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L6_2 = [[


]]
        L7_2 = TRSTR
        L7_2 = L7_2["perks.battle_pass_safe.description.info"]
        L5_2 = L6_2 .. L7_2
      end
    end
    L6_2 = L5_2
    L7_2 = [[


#f2db22]]
    L8_2 = TRSTR
    L8_2 = L8_2["season_battle.current_upgrade"]
    L5_2 = L6_2 .. L7_2 .. L8_2
    L6_2 = L5_2
    L7_2 = [[

#ffffff]]
    L8_2 = TRSTR
    L8_2 = L8_2["season_battle.max_perk_level"]
    L5_2 = L6_2 .. L7_2 .. L8_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L9_2 = "perks."
    L10_2 = A0_2.name
    L11_2 = ".description"
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2 = L8_2[L9_2]
    L9_2 = L4_1.int_to_string
    L10_2 = L4_2
    L9_2 = L9_2(L10_2)
    L7_2.progress_count = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L7_2 = L5_2
    L1_2 = L6_2 .. L7_2
  else
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L8_2 = "perks."
    L9_2 = A0_2.name
    L10_2 = ".description.initial"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2 = L7_2[L8_2]
    L8_2 = L4_1.int_to_string
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L6_2.progress_count = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L1_2 = L5_2
  end
  return L1_2
end

L5_1.get_popup_text = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  A0_2.visible = true
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetImage
  L5_2 = "gamedata/art/"
  L6_2 = A1_2
  L5_2 = L5_2 .. L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
end

function L7_1(A0_2, A1_2)
end

L5_1.format_modifier = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.season_battle
  L2_2 = L1_2
  L1_2 = L1_2.get_battle_pass_donate_def
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.by_level
  L3_2 = A0_2.level
  L2_2 = L2_2[L3_2]
  L2_2 = L2_2.donate_id
  L3_2 = L1_2.by_level
  L4_2 = A0_2.level
  L3_2 = L3_2[L4_2]
  L3_2 = L3_2.advanced_donate_id
  if not L2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L1_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.get_user_profile_data
  L6_2 = "last_perks_view_at"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = true
    return L5_2
  end
  L5_2 = L1_1.instance
  L6_2 = L5_2.model
  L6_2 = L6_2.donate
  L6_2 = L6_2[L2_2]
  L7_2 = L6_2
  L6_2 = L6_2.get_last_purchased_at
  L6_2 = L6_2(L7_2)
  L7_2 = L5_2.model
  L7_2 = L7_2.donate
  L7_2 = L7_2[L3_2]
  L8_2 = L7_2
  L7_2 = L7_2.get_last_purchased_at
  L7_2 = L7_2(L8_2)
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = L6_2
  L10_2 = L7_2
  L8_2 = L8_2(L9_2, L10_2)
  L8_2 = L4_2 < L8_2
  return L8_2
end

L5_1.setup_notification = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L1_1.instance
  L2_2 = L1_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_profile_data
  L4_2 = "last_perks_view_at"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L2_2 = 0
  end
  L4_2 = L1_2
  L3_2 = L1_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2 + 3
  L3_2 = L3_2 < L4_2
  return L3_2
end

L5_1.need_notification = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "image"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "title"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "details"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "perk_value"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "battle_pass_icon"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "notification"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L1_1.instance
  L9_2 = TRSTR
  L10_2 = "perks."
  L11_2 = A0_2.name
  L12_2 = ".title"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L9_2 = L9_2[L10_2]
  L3_2.caption = L9_2
  L9_2 = "season_battle/icon_"
  L10_2 = A0_2.name
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L10_2 = L6_1
  L11_2 = L2_2
  L12_2 = L9_2
  L10_2(L11_2, L12_2)
  L10_2 = A0_2.level
  L11_2 = L8_2.model
  L11_2 = L11_2.season_battle
  L12_2 = L11_2
  L11_2 = L11_2.has_battle_pass
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L6_2.visible = false
    L11_2 = A0_2.notification
    if L11_2 then
      L12_2 = A0_2
      L11_2 = A0_2.need_notification
      L11_2 = L11_2(L12_2)
    end
    L7_2.visible = L11_2
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L14_2 = "perks."
    L15_2 = A0_2.name
    L16_2 = ".perk_value"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2 = L13_2[L14_2]
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L5_2.caption = L11_2
    L11_2 = A0_2.name
    if L11_2 == "battle_pass_safe" then
      L5_2.fontName = "ng_main_12_ol"
      L11_2 = L8_2.model
      L11_2 = L11_2.season_battle_safe
      L13_2 = L11_2
      L12_2 = L11_2.is_active
      L12_2 = L12_2(L13_2)
      if L12_2 then
        L12_2 = L0_1.format
        L13_2 = {}
        L14_2 = TRSTR
        L15_2 = "perks."
        L16_2 = A0_2.name
        L17_2 = ".perk_value.active"
        L15_2 = L15_2 .. L16_2 .. L17_2
        L14_2 = L14_2[L15_2]
        L16_2 = L11_2
        L15_2 = L11_2.get_loot
        L15_2 = L15_2(L16_2)
        L13_2.stone_count = L15_2
        L13_2[1] = L14_2
        L12_2 = L12_2(L13_2)
        L5_2.caption = L12_2
        L12_2 = MyGUI
        L12_2 = L12_2.Align
        L12_2 = L12_2.parse
        L13_2 = "Center"
        L12_2 = L12_2(L13_2)
        L5_2.textAlign = L12_2
      else
        L12_2 = L0_1.format
        L13_2 = {}
        L14_2 = TRSTR
        L15_2 = "perks."
        L16_2 = A0_2.name
        L17_2 = ".perk_value.no_active"
        L15_2 = L15_2 .. L16_2 .. L17_2
        L14_2 = L14_2[L15_2]
        L15_2 = L3_1.season_battle_settings
        L15_2 = L15_2.battle_pass_safe_coef
        L13_2.stone_count = L15_2
        L13_2[1] = L14_2
        L12_2 = L12_2(L13_2)
        L5_2.caption = L12_2
        L12_2 = MyGUI
        L12_2 = L12_2.Align
        L12_2 = L12_2.parse
        L13_2 = "Right VCenter"
        L12_2 = L12_2(L13_2)
        L5_2.textAlign = L12_2
      end
    else
      L5_2.fontName = "ng_main_14_ol"
      L11_2 = MyGUI
      L11_2 = L11_2.Align
      L11_2 = L11_2.parse
      L12_2 = "Center"
      L11_2 = L11_2(L12_2)
      L5_2.textAlign = L11_2
    end
    L4_2.textColour = "#0fe7ff"
    L11_2 = TRSTR
    L11_2 = L11_2["season_battle.max_perk_level"]
    L4_2.caption = L11_2
  else
    L6_2.visible = true
    L11_2 = images
    L11_2 = L11_2.icons
    L11_2 = L11_2.season_battle
    L12_2 = L10_2
    L13_2 = "_pass"
    L12_2 = L12_2 .. L13_2
    L11_2 = L11_2[L12_2]
    L6_2.image = L11_2
    L5_2.caption = ""
    L7_2.visible = false
    L11_2 = L0_1.format
    L12_2 = {}
    L13_2 = TRSTR
    L13_2 = L13_2["season_battle.unlocks_perks"]
    L14_2 = TRSTR
    L15_2 = "season_battle."
    L16_2 = L10_2
    L15_2 = L15_2 .. L16_2
    L14_2 = L14_2[L15_2]
    L12_2.pass = L14_2
    L12_2[1] = L13_2
    L11_2 = L11_2(L12_2)
    L4_2.caption = L11_2
    L4_2.textColour = "#f2db22"
  end
end

L5_1.updateWidget = L7_1
return L5_1
