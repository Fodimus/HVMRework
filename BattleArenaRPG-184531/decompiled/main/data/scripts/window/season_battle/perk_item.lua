local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L4_1 = L4_1()
L4_1.widgetType = 1
L4_1.size = 103

function L5_1(A0_2, A1_2, A2_2)
  local L3_2
  A0_2._tab = A1_2
  L3_2 = A2_2.def
  A0_2.def = L3_2
  L3_2 = A0_2.def
  L3_2 = L3_2.name
  A0_2.name = L3_2
  A0_2.need_notification = false
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/season_battle/perk_item.layout"
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = nil
    return L3_2
  end
  L3_2 = L2_2[1]
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "bg"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1.setup_button_click
  L6_2 = L4_2
  
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.get_popup_text
    L0_3 = L0_3(L1_3)
    L1_3 = A0_2._tab
    L2_3 = L1_3
    L1_3 = L1_3.show_perk_popup
    L3_3 = L4_2
    L4_3 = L0_3
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L4_1.createWidget = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = nil
  L2_2 = L1_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.perks
  L4_2 = L3_2
  L3_2 = L3_2.get
  L5_2 = A0_2.name
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.perks
  L5_2 = L4_2
  L4_2 = L4_2.get_max_level
  L6_2 = A0_2.name
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_1.format_modifier
  L6_2 = A0_2.def
  L7_2 = L3_2.level
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = ""
  L7_2 = L2_2.model
  L7_2 = L7_2.season_battle
  L8_2 = L7_2
  L7_2 = L7_2.has_battle_pass
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = L3_2.level
    if 0 < L7_2 then
      L7_2 = L3_2.level
      if L4_2 > L7_2 then
        L7_2 = L4_1.format_modifier
        L8_2 = A0_2.def
        L9_2 = L3_2.level
        L9_2 = L9_2 + 1
        L7_2 = L7_2(L8_2, L9_2)
        L8_2 = L2_2.model
        L8_2 = L8_2.season_battle
        L9_2 = L8_2
        L8_2 = L8_2.find_perk_level_progress_target
        L10_2 = L3_2.def
        L10_2 = L10_2.id
        L11_2 = L3_2.level
        L11_2 = L11_2 + 1
        L8_2, L9_2 = L8_2(L9_2, L10_2, L11_2)
        L10_2 = "#ffffff"
        L11_2 = TRSTR
        L11_2 = L11_2.icon_season_progress
        L12_2 = L2_1.int_to_string
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L10_2 = L10_2 .. L11_2 .. L12_2
        L11_2 = [[


#f2db22]]
        L12_2 = TRSTR
        L12_2 = L12_2["season_battle.next_upgrade"]
        L13_2 = " +"
        L14_2 = L7_2
        L6_2 = L11_2 .. L12_2 .. L13_2 .. L14_2
        L11_2 = L2_2.model
        L11_2 = L11_2.season_battle
        L12_2 = L11_2
        L11_2 = L11_2.has_battle_pass
        L13_2 = L9_2
        L11_2 = L11_2(L12_2, L13_2)
        if L11_2 then
          L11_2 = L6_2
          L12_2 = [[

#ffffff]]
          L13_2 = L0_1.format
          L14_2 = {}
          L15_2 = TRSTR
          L15_2 = L15_2["season_battle.upgrade_price"]
          L14_2.price = L10_2
          L14_2[1] = L15_2
          L13_2 = L13_2(L14_2)
          L6_2 = L11_2 .. L12_2 .. L13_2
        else
          L11_2 = L6_2
          L12_2 = [[

#f2db22]]
          L13_2 = L0_1.format
          L14_2 = {}
          L15_2 = TRSTR
          L15_2 = L15_2["season_battle.unlocks_perks"]
          L16_2 = TRSTR
          L17_2 = "season_battle."
          L18_2 = L9_2
          L17_2 = L17_2 .. L18_2
          L16_2 = L16_2[L17_2]
          L14_2.pass = L16_2
          L14_2[1] = L15_2
          L13_2 = L13_2(L14_2)
          L6_2 = L11_2 .. L12_2 .. L13_2
        end
      else
        L7_2 = [[


#f2db22]]
        L8_2 = TRSTR
        L8_2 = L8_2["season_battle.current_upgrade"]
        L6_2 = L7_2 .. L8_2
        L7_2 = L6_2
        L8_2 = [[

#ffffff]]
        L9_2 = TRSTR
        L9_2 = L9_2["season_battle.max_perk_level"]
        L6_2 = L7_2 .. L8_2 .. L9_2
      end
    end
  end
  L7_2 = L3_2.level
  if L7_2 == 0 then
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "perks."
    L11_2 = A0_2.name
    L12_2 = ".description.initial"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2
    L1_2 = L7_2 .. L8_2
  else
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "perks."
    L11_2 = A0_2.name
    L12_2 = ".description_mod"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L8_2.modifier = L5_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = L6_2
    L1_2 = L7_2 .. L8_2
  end
  return L1_2
end

L4_1.get_popup_text = L5_1

function L5_1(A0_2, A1_2)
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

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = L1_1.instance
  L3_2 = A0_2.name
  if L3_2 == "bank_capacity" then
    L3_2 = ""
    L4_2 = ipairs
    L5_2 = {}
    L6_2 = "gold"
    L7_2 = "relic_coins"
    L8_2 = "elixir"
    L5_2[1] = L6_2
    L5_2[2] = L7_2
    L5_2[3] = L8_2
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L3_2
      L10_2 = [[

#ffffff]]
      L11_2 = TRSTR
      L12_2 = "icon_"
      L13_2 = L8_2
      L12_2 = L12_2 .. L13_2
      L11_2 = L11_2[L12_2]
      L12_2 = L2_1.int_to_string
      L13_2 = L2_2.model
      L13_2 = L13_2.season_battle
      L13_2 = L13_2.bank
      L14_2 = L13_2
      L13_2 = L13_2.get_capacity
      L15_2 = L8_2
      L16_2 = A1_2
      L13_2, L14_2, L15_2, L16_2 = L13_2(L14_2, L15_2, L16_2)
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L3_2 = L9_2 .. L10_2 .. L11_2 .. L12_2
    end
    return L3_2
  end
  L3_2 = L2_2.model
  L3_2 = L3_2.perks
  L4_2 = L3_2
  L3_2 = L3_2.get_modifier
  L5_2 = A0_2.name
  L6_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2.action
  if L4_2 == "add" then
    return L3_2
  else
    L4_2 = A0_2.action
    if L4_2 == "multiply" then
      L4_2 = math
      L4_2 = L4_2.floor
      L5_2 = L3_2 - 100
      L5_2 = L5_2 + 0.5
      L4_2 = L4_2(L5_2)
      L5_2 = "%"
      L4_2 = L4_2 .. L5_2
      return L4_2
    end
  end
end

L4_1.format_modifier = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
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
  L9_2 = "bg"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "notification"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L1_1.instance
  L10_2 = TRSTR
  L11_2 = "perks."
  L12_2 = A0_2.name
  L13_2 = ".title"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L10_2 = L10_2[L11_2]
  L3_2.caption = L10_2
  L10_2 = L5_1
  L11_2 = L2_2
  L12_2 = A0_2.def
  L12_2 = L12_2.icon
  L10_2(L11_2, L12_2)
  L10_2 = L9_2.model
  L10_2 = L10_2.perks
  L11_2 = L10_2
  L10_2 = L10_2.get_request_pass
  L12_2 = A0_2.def
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2.model
  L11_2 = L11_2.season_battle
  L12_2 = L11_2
  L11_2 = L11_2.has_battle_pass
  L13_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L6_2.visible = false
    L11_2 = L1_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.get_user_profile_data
    L13_2 = "last_perks_view_at"
    L11_2 = L11_2(L12_2, L13_2)
    if not L11_2 then
      L11_2 = 0
    end
    L12_2 = A0_2.need_notification
    if L12_2 then
      L13_2 = L9_2
      L12_2 = L9_2.server_time
      L12_2 = L12_2(L13_2)
      L13_2 = L11_2 + 3
      L12_2 = L12_2 < L13_2
    end
    A0_2.need_notification = L12_2
    L12_2 = A0_2.need_notification
    L8_2.visible = L12_2
    L12_2 = L1_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.perks
    L14_2 = L12_2
    L13_2 = L12_2.get
    L15_2 = A0_2.name
    L13_2 = L13_2(L14_2, L15_2)
    L13_2 = L13_2.level
    L15_2 = L12_2
    L14_2 = L12_2.get_max_level
    L16_2 = A0_2.name
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = A0_2.def
    L15_2 = L15_2.action
    if L15_2 ~= "add" then
      L15_2 = A0_2.def
      L15_2 = L15_2.action
      if L15_2 ~= "multiply" then
        goto lbl_95
      end
    end
    L15_2 = "+"
    L16_2 = L4_1.format_modifier
    L17_2 = A0_2.def
    L18_2 = L13_2
    L16_2 = L16_2(L17_2, L18_2)
    L15_2 = L15_2 .. L16_2
    L5_2.caption = L15_2
    L5_2.fontName = "ng_main_14_ol"
    goto lbl_104
    ::lbl_95::
    L15_2 = L0_1.format
    L16_2 = {}
    L17_2 = TRSTR
    L17_2 = L17_2["season_battle.perk_level"]
    L16_2.level = L13_2
    L16_2[1] = L17_2
    L15_2 = L15_2(L16_2)
    L5_2.caption = L15_2
    L5_2.fontName = "ng_main_10_ol"
    ::lbl_104::
    L4_2.textColour = "#0fe7ff"
    if L13_2 < L14_2 then
      L15_2 = L1_1.instance
      L15_2 = L15_2.model
      L15_2 = L15_2.season_battle
      L16_2 = L15_2
      L15_2 = L15_2.find_perk_level_progress_target
      L17_2 = A0_2.def
      L17_2 = L17_2.id
      L18_2 = L13_2 + 1
      L15_2, L16_2 = L15_2(L16_2, L17_2, L18_2)
      L17_2 = "#ffffff"
      L18_2 = TRSTR
      L18_2 = L18_2.icon_season_progress
      L19_2 = L2_1.int_to_string
      L20_2 = L15_2
      L19_2 = L19_2(L20_2)
      L17_2 = L17_2 .. L18_2 .. L19_2
      L18_2 = L0_1.format
      L19_2 = {}
      L20_2 = TRSTR
      L20_2 = L20_2["season_battle.perk_upgrade"]
      L19_2.price = L17_2
      L19_2[1] = L20_2
      L18_2 = L18_2(L19_2)
      L4_2.caption = L18_2
    else
      L15_2 = TRSTR
      L15_2 = L15_2["season_battle.max_perk_level"]
      L4_2.caption = L15_2
    end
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

L4_1.updateWidget = L6_1
return L4_1
