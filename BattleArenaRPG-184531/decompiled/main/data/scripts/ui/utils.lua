local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.string"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.anim.money_get"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.anim.icon"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "utils.unit_utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.md5"
L7_1 = L7_1(L8_1)
L8_1 = {}
L9_1 = "HeroThunder_rare_1"
L10_1 = "MonsShooter2"
L11_1 = "..."
L12_1 = "\226\129\160"
L13_1 = {}
L13_1.HeroScythe = "HeroIris"
L13_1.HeroClement = "HeroRichard"
L13_1.HeroTyphoon = "HeroRichard"
L13_1.HeroGaige = "HeroSteampunk"
L13_1.HeroOkdell = "HeroRichard"
L13_1.HeroDame = "HeroRichard"
L13_1.HeroPlagueDoctor = "HeroSteampunk"
L13_1.HeroPunchGirl = "HeroAlice"
L13_1.HeroRober = "HeroRichard"
L13_1.HeroCrowbar = "HeroSteampunk"
L13_1.HeroDuck = "HeroSteampunk"
L13_1.HeroGideon = "HeroSteampunk"
L13_1.HeroEnchantress = "HeroAlice"
L13_1.HeroDoctor = "HeroSteampunk"
L13_1.HeroTalos = "HeroSteampunk"
L13_1.HeroVeronika = "HeroSteampunk"
L13_1.HeroCannoneer = "HeroSteampunk"

function L14_1(A0_2)
  local L1_2
  L1_2 = L13_1[A0_2]
  return L1_2
end

L8_1.get_hero_offer_back = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/collection/"
  L5_2 = A0_2
  L6_2 = "_"
  L7_2 = A1_2 or L7_2
  if not A1_2 then
    L7_2 = "common"
  end
  L8_2 = ".nxi"
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
  return L2_2(L3_2, L4_2)
end

L8_1.get_collection_reskin_image = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = application
  L1_2 = L1_2.resources
  L2_2 = L1_2
  L1_2 = L1_2.GetDelayedImage
  L3_2 = "gamedata/art/collection/cards/card_"
  L4_2 = A0_2
  L5_2 = ".nxi"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/collection/cards/card_"
    L5_2 = A0_2
    L6_2 = "_.nxi"
    L4_2 = L4_2 .. L5_2 .. L6_2
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  end
  return L1_2
end

L8_1.get_collection_card_image = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if A0_2 then
    L1_2 = L1_1.split
    L2_2 = L12_1
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = #L1_2
    L2_2 = 1 < L2_2
    L3_2 = table
    L3_2 = L3_2.concat
    L4_2 = L1_2
    L5_2 = ""
    L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
    return L2_2, L3_2, L4_2, L5_2
  end
  L1_2 = false
  L2_2 = A0_2
  return L1_2, L2_2
end

L8_1.get_name_ban_info = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if A1_2 and A0_2 then
    L2_2 = L1_1.split
    L3_2 = L12_1
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = table
    L3_2 = L3_2.concat
    L4_2 = L2_2
    L5_2 = ""
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L12_1
    L3_2 = L3_2 .. L4_2
    return L3_2
  end
  return A1_2
end

L8_1.get_banned_name = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  if not A0_2 or A0_2 == "" then
    return A0_2
  end
  if A2_2 then
    return A0_2
  end
  L3_2 = application
  L3_2 = L3_2.hide_banned_names
  if not L3_2 then
    return A0_2
  end
  L3_2 = L8_1.get_name_ban_info
  L4_2 = A0_2
  L3_2, L4_2 = L3_2(L4_2)
  if not L3_2 then
    return A0_2
  end
  L5_2 = L7_1.sum
  L6_2 = A0_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  L9_2 = A1_2
  L10_2 = "_"
  L11_2 = string
  L11_2 = L11_2.format
  L12_2 = "%08x"
  L13_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2)
  L9_2 = L9_2 .. L10_2 .. L11_2
  return L9_2
end

L8_1.get_view_name_with_ban = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.get_view_name_with_ban
  L3_2 = A0_2
  L4_2 = "alliance"
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L8_1.get_guild_name_or_banned_name = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L8_1.get_view_name_with_ban
  L3_2 = A0_2
  L4_2 = "user"
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end

L8_1.get_name_or_banned_name = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L4_2 = fonts
  L5_2 = A0_2.fontName
  L4_2 = L4_2[L5_2]
  if not L4_2 then
    L4_2 = fonts
    L4_2 = L4_2.default
  end
  L5_2 = A0_2.width
  if A2_2 then
    L6_2 = string
    L6_2 = L6_2.gsub
    L7_2 = A2_2
    L8_2 = "#......"
    L9_2 = ""
    L6_2 = L6_2(L7_2, L8_2, L9_2)
    L8_2 = L4_2
    L7_2 = L4_2.GetTextWidth
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    L5_2 = L5_2 - L7_2
  end
  if A3_2 then
    L7_2 = L4_2
    L6_2 = L4_2.GetTextWidth
    L8_2 = A3_2
    L6_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2 - L6_2
  end
  if L5_2 <= 0 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "[ui]"
    L8_2 = "too small widget"
    L9_2 = A0_2.name
    L6_2(L7_2, L8_2, L9_2)
    L5_2 = A0_2.width
  end
  L6_2 = MyGUI
  L6_2 = L6_2.LanguageManager
  L6_2 = L6_2.getInstancePtr
  L6_2 = L6_2()
  L7_2 = L6_2
  L6_2 = L6_2.replaceTags
  L8_2 = A1_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = MyGUI
  L7_2 = L7_2.LanguageManager
  L7_2 = L7_2.getOnlyText
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.GetTextWidth
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L5_2 < L7_2 then
    L7_2 = ""
    L8_2 = UTF8
    L8_2 = L8_2.CharIterate
    if L8_2 then
      L8_2 = 1
      L9_2 = nil
      L10_2 = UTF8
      L10_2 = L10_2.CharIterate
      L11_2 = L6_2
      L12_2 = L8_2
      L10_2, L11_2 = L10_2(L11_2, L12_2)
      L8_2 = L11_2
      L9_2 = L10_2
      while L9_2 do
        L10_2 = L7_2
        L11_2 = L9_2
        L10_2 = L10_2 .. L11_2
        L12_2 = L4_2
        L11_2 = L4_2.GetTextWidth
        L13_2 = L10_2
        L14_2 = L11_1
        L13_2 = L13_2 .. L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if L5_2 < L11_2 then
          break
        end
        L7_2 = L10_2
        L11_2 = UTF8
        L11_2 = L11_2.CharIterate
        L12_2 = L6_2
        L13_2 = L8_2
        L11_2, L12_2 = L11_2(L12_2, L13_2)
        L8_2 = L12_2
        L9_2 = L11_2
      end
    else
      L8_2 = L0_1.utf8_list
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      L9_2 = ipairs
      L10_2 = L8_2
      L9_2, L10_2, L11_2 = L9_2(L10_2)
      for L12_2, L13_2 in L9_2, L10_2, L11_2 do
        L14_2 = L7_2
        L15_2 = L13_2
        L14_2 = L14_2 .. L15_2
        L16_2 = L4_2
        L15_2 = L4_2.GetTextWidth
        L17_2 = L14_2
        L18_2 = L11_1
        L17_2 = L17_2 .. L18_2
        L15_2 = L15_2(L16_2, L17_2)
        if L5_2 < L15_2 then
          break
        end
        L7_2 = L14_2
      end
    end
    L8_2 = L7_2
    L9_2 = L11_1
    L6_2 = L8_2 .. L9_2
  end
  return L6_2
end

L8_1.name_shrinker = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L8_1.name_shrinker
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  A1_2 = L4_2
  if A2_2 then
    L4_2 = A2_2
    L5_2 = A1_2
    A1_2 = L4_2 .. L5_2
  end
  if A3_2 then
    L4_2 = A1_2
    L5_2 = A3_2
    A1_2 = L4_2 .. L5_2
  end
  A0_2.caption = A1_2
end

L8_1.set_shrinked_name = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 1
  L2_2 = 1
  if A0_2 <= 50 then
    L2_2 = A0_2 / 50
  else
    L3_2 = 100 - A0_2
    L1_2 = L3_2 / 50
  end
  L3_2 = Sandbox
  L3_2 = L3_2.Color
  L4_2 = L1_2
  L5_2 = L2_2
  L6_2 = 0
  L7_2 = 1
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L5_2 = L3_2
  L4_2 = L3_2.ToStringRGB
  return L4_2(L5_2)
end

L8_1.red_green_percent_color = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = 0
  L2_2 = A0_2.gs
  if L2_2 then
    L2_2 = A0_2.max_gs
    if L2_2 then
      L2_2 = A0_2.max_gs
      if 0 < L2_2 then
        L2_2 = math
        L2_2 = L2_2.floor
        L3_2 = A0_2.gs
        L4_2 = A0_2.max_gs
        L3_2 = L3_2 / L4_2
        L3_2 = L3_2 * 100
        L2_2 = L2_2(L3_2)
        L1_2 = L2_2
      end
    end
  end
  L2_2 = math
  L2_2 = L2_2.min
  L3_2 = L1_2
  L4_2 = 100
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L0_1.format
  L4_2 = {}
  L5_2 = TRSTR
  L5_2 = L5_2.power_percent_format
  L6_2 = L8_1.red_green_percent_color
  L7_2 = L2_2
  L6_2 = L6_2(L7_2)
  L4_2.color = L6_2
  L4_2.percent = L1_2
  L4_2[1] = L5_2
  return L3_2(L4_2)
end

L8_1.get_power_percent_label = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = nil
  L2_2 = nil
  L3_2 = A0_2.max_gs
  if 0 < L3_2 then
    L3_2 = math
    L3_2 = L3_2.min
    L4_2 = math
    L4_2 = L4_2.floor
    L5_2 = A0_2.gs
    L6_2 = A0_2.max_gs
    L5_2 = L5_2 / L6_2
    L5_2 = L5_2 * 100
    L4_2 = L4_2(L5_2)
    L5_2 = 100
    L3_2 = L3_2(L4_2, L5_2)
    L1_2 = L3_2
    L3_2 = L8_1.get_power_percent_label
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
  else
    L1_2 = 50
    L2_2 = ""
  end
  L3_2 = A0_2.label
  L3_2.caption = L2_2
  L3_2 = A0_2.progress_w
  L3_2.visible = true
  L3_2 = A0_2.progress_w
  L4_2 = L3_2
  L3_2 = L3_2.findSkinWidget
  L5_2 = "power_progress_fg"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = {}
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 4
  L7_2 = A0_2.progress_w
  L7_2 = L7_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 * L1_2
  L7_2 = L7_2 * 0.01
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.progress_w
  L6_2 = L6_2.size
  L6_2 = L6_2.height
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
end

L8_1.setup_power_percent = L14_1

function L14_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = assert
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = type
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2 ~= "table"
  L2_2(L3_2)
  L2_2 = ""
  L3_2 = ipairs
  L4_2 = table
  L4_2 = L4_2.pack
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = ...
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = assert
    L10_2 = L1_2
    L9_2 = L1_2.findWidget
    L11_2 = L7_2
    L9_2, L10_2, L11_2, L12_2 = L9_2(L10_2, L11_2)
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    if L8_2 then
      L9_2 = L2_2
      L10_2 = "."
      L11_2 = L7_2
      L2_2 = L9_2 .. L10_2 .. L11_2
      L1_2 = L8_2
      L9_2 = assert
      L10_2 = type
      L11_2 = L1_2
      L10_2 = L10_2(L11_2)
      L10_2 = L10_2 ~= "table"
      L9_2(L10_2)
    else
      L9_2 = log
      L9_2 = L9_2.error
      L10_2 = "[tutorial]"
      L11_2 = "not found widget"
      L12_2 = L2_2
      L9_2(L10_2, L11_2, L12_2)
      break
    end
  end
  L3_2 = assert
  L4_2 = L1_2
  L3_2(L4_2)
  L3_2 = assert
  L4_2 = type
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2 ~= "table"
  L3_2(L4_2)
  return L1_2
end

L8_1.get_view = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A1_2.height
  L4_2 = A0_2.absoluteRect
  L5_2 = A0_2.height
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2.bottom
  L8_2 = A1_2.bottom
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = math
  L7_2 = L7_2.max
  L8_2 = L4_2.top
  L9_2 = A1_2.top
  L7_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2 - L7_2
  L7_2 = A2_2 <= L6_2
  return L7_2
end

L8_1.is_widget_visisble_min_v = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L8_1.is_widget_visisble_min_v
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A0_2.height
  L6_2 = L6_2 * A2_2
  return L3_2(L4_2, L5_2, L6_2)
end

L8_1.is_widget_visisble_part_v = L14_1

function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = require
  L1_2 = "model.defs"
  L0_2 = L0_2(L1_2)
  L1_2 = L0_2.initial_world_heroes
  L1_2 = L1_2.by_no
  L1_2 = L1_2[1]
  if L1_2 then
    L1_2 = L0_2.initial_world_heroes
    L1_2 = L1_2.by_no
    L1_2 = L1_2[1]
    L1_2 = L1_2.id
    if L1_2 then
      goto lbl_16
    end
  end
  L1_2 = nil
  ::lbl_16::
  if L1_2 then
    L2_2 = L0_2.units
    L2_2 = L2_2.by_id
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L3_2 = L0_2
      L2_2 = L0_2.get_unit_icon
      L4_2 = L1_2
      L5_2 = nil
      return L2_2(L3_2, L4_2, L5_2)
  end
  else
    L2_2 = L9_1
    return L2_2
  end
end

function L15_1(A0_2)
  local L1_2
  if not A0_2 then
    L1_2 = L14_1
    return L1_2()
  end
  if A0_2 == "" then
    L1_2 = L14_1
    return L1_2()
  end
  return A0_2
end

L8_1.get_avatar_name = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2 or nil
  if not A0_2 then
    L1_2 = L14_1
    L1_2 = L1_2()
  end
  L2_2 = type
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 ~= "string" then
    return L1_2
  end
  if L1_2 == "bot" then
    L1_2 = L10_1
  end
  if L1_2 == "" then
    L2_2 = L14_1
    L2_2 = L2_2()
    L1_2 = L2_2
  end
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/avatar/"
  L5_2 = L1_2
  L6_2 = ".jpg"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/avatar/"
    L6_2 = L14_1
    L6_2 = L6_2()
    L7_2 = ".jpg"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  end
  L3_2 = {}
  L4_2 = math
  L4_2 = L4_2.abs
  L5_2 = math
  L5_2 = L5_2.min
  L6_2 = 0
  L7_2 = L2_2.TextureH
  L8_2 = L2_2.TextureW
  L7_2 = L7_2 - L8_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 0
  L7_2 = L2_2.TextureH
  L8_2 = L2_2.TextureW
  L7_2 = L7_2 - L8_2
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2)
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L5_2 = L2_2
  L4_2 = L2_2.SetTextureRect
  L6_2 = L2_2.TextureX
  L7_2 = L3_2[1]
  L7_2 = L7_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = L2_2.TextureY
  L8_2 = L3_2[2]
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L8_2 = L2_2.TextureW
  L9_2 = L3_2[1]
  L8_2 = L8_2 - L9_2
  L9_2 = L2_2.TextureH
  L10_2 = L3_2[2]
  L9_2 = L9_2 - L10_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  return L2_2
end

L8_1.get_avatar_image = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.SetTextureRect
  L3_2 = A0_2.TextureX
  L4_2 = A0_2.TextureW
  L3_2 = L3_2 + L4_2
  L4_2 = A0_2.TextureY
  L5_2 = A0_2.TextureW
  L5_2 = -L5_2
  L6_2 = A0_2.TextureH
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
end

L8_1.image_mirror = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L0_1.nil_if_empty
  L5_2 = A0_2
  L4_2 = A0_2.getUserString
  L6_2 = "PressSound"
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 or A2_2 then
    L5_2 = A0_2
    L4_2 = A0_2.eventMouseButtonPressed
    
    function L6_2(A0_3)
      local L1_3, L2_3
      L1_3 = ui_event_sound
      L2_3 = L3_2
      L1_3(L2_3)
      L1_3 = A2_2
      if L1_3 then
        L1_3 = A2_2
        L2_3 = A0_3
        L1_3(L2_3)
      end
    end
    
    L4_2(L5_2, L6_2)
  end
  L4_2 = L0_1.nil_if_empty
  L6_2 = A0_2
  L5_2 = A0_2.getUserString
  L7_2 = "ClickSound"
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  if L4_2 or A1_2 then
    L6_2 = A0_2
    L5_2 = A0_2.eventMouseButtonClick
    
    function L7_2(A0_3)
      local L1_3, L2_3
      L1_3 = ui_event_sound
      L2_3 = L4_2
      L1_3(L2_3)
      L1_3 = A1_2
      if L1_3 then
        L1_3 = A1_2
        L2_3 = A0_3
        L1_3(L2_3)
      end
    end
    
    L5_2(L6_2, L7_2)
  end
end

L8_1.setup_button_click = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = ui_event_sound
  L3_2 = A0_2
  L2_2 = A0_2.getUserString
  L4_2 = "PressSound"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L8_1.check_play_press_sound = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = ui_event_sound
  L3_2 = A0_2
  L2_2 = A0_2.getUserString
  L4_2 = "ClickSound"
  L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
  L1_2(L2_2, L3_2, L4_2)
end

L8_1.check_play_click_sound = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A0_2
  L2_2 = A0_2.getUserString
  L4_2 = "PressSound"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = "ClickSound"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.fontName
  L5_2 = A0_2.caption
  L7_2 = A0_2
  L6_2 = A0_2.changeWidgetSkin
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L7_2 = A0_2
  L6_2 = A0_2.setUserString
  L8_2 = "PressSound"
  L9_2 = L2_2
  L6_2(L7_2, L8_2, L9_2)
  L7_2 = A0_2
  L6_2 = A0_2.setUserString
  L8_2 = "ClickSound"
  L9_2 = L3_2
  L6_2(L7_2, L8_2, L9_2)
  A0_2.caption = L5_2
  A0_2.fontName = L4_2
end

L8_1.change_button_skin = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if not A0_2 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = A0_2.absolutePosition
  L2_2 = {}
  L3_2 = L1_2.left
  L4_2 = A0_2.width
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L4_2 = L1_2.top
  L5_2 = A0_2.height
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L8_1.absolute_center = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if not A0_2 then
    L1_2 = {}
    return L1_2
  end
  L1_2 = A0_2.absolutePosition
  L2_2 = Sandbox
  L2_2 = L2_2.Vector2f
  L3_2 = L1_2.left
  L4_2 = A0_2.width
  L4_2 = L4_2 / 2
  L3_2 = L3_2 + L4_2
  L4_2 = L1_2.top
  L5_2 = A0_2.height
  L5_2 = L5_2 / 2
  L4_2 = L4_2 + L5_2
  return L2_2(L3_2, L4_2)
end

L8_1.absolute_center_v2 = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  if A0_2 and 0 < A0_2 then
    L1_2 = L0_1.format
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["chest.level_format"]
    L4_2 = L1_1.int_to_string
    L5_2 = A0_2
    L4_2 = L4_2(L5_2)
    L2_2.level = L4_2
    L2_2[1] = L3_2
    return L1_2(L2_2)
  else
    L1_2 = ""
    return L1_2
  end
end

L8_1.format_chest_level = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.parent
  L2_2 = A0_2.position
  L3_2 = Sandbox
  L3_2 = L3_2.mygui
  L3_2 = L3_2.WidgetRender
  L4_2 = A0_2.size
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.attachToWidget
  L6_2 = L3_2
  L7_2 = A0_2.widgetStyle
  L8_2 = ""
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = {}
  L5_2 = 0
  L6_2 = 0
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  A0_2.position = L4_2
  L5_2 = L3_2
  L4_2 = L3_2.render
  L4_2(L5_2)
  L4_2 = L3_2.image
  L5_2 = {}
  L6_2 = A0_2.width
  L6_2 = L6_2 / 2
  L7_2 = A0_2.height
  L7_2 = L7_2 / 2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.Hotspot = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.isUserString
  L7_2 = "dnt_destroy"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "dnt_destroy"
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 == "true" then
      L6_2 = A0_2
      L5_2 = A0_2.attachToWidget
      L7_2 = L1_2
      L8_2 = A0_2.widgetStyle
      L9_2 = ""
      L5_2(L6_2, L7_2, L8_2, L9_2)
      A0_2.position = L2_2
    end
  end
  return L4_2
end

L8_1.widget_to_sprite = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L8_1.absolute_center
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L8_1.widget_to_sprite
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = 1
  L4_2 = A0_2.width
  L4_2 = L4_2 / 50
  if L4_2 < 1 then
    L3_2 = 2
  end
  L4_2 = {}
  L4_2.from = L1_2
  L4_2.image = L2_2
  L6_2 = A0_2
  L5_2 = A0_2.isUserString
  L7_2 = "drop_to"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "drop_to"
    L5_2 = L5_2(L6_2, L7_2)
  end
  L4_2.drop_to = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.isUserString
  L7_2 = "hidden_drop_to"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "hidden_drop_to"
    L5_2 = L5_2(L6_2, L7_2)
  end
  L4_2.hidden_drop_to = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.isUserString
  L7_2 = "hidden_drop_action"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "hidden_drop_action"
    L5_2 = L5_2(L6_2, L7_2)
  end
  L4_2.hidden_drop_action = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.isUserString
  L7_2 = "image_scale"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = tonumber
    L7_2 = A0_2
    L6_2 = A0_2.getUserString
    L8_2 = "image_scale"
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      goto lbl_56
    end
  end
  L5_2 = L3_2
  ::lbl_56::
  L4_2.image_scale = L5_2
  return L4_2
end

L8_1.widget_to_drop = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L8_1.drop_item
    L8_2 = L6_2
    L9_2 = A1_2
    L10_2 = L6_2.on_end
    L7_2(L8_2, L9_2, L10_2)
  end
end

L8_1.drop_items = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = require
  L2_2 = "ui.scene_manager"
  L1_2 = L1_2(L2_2)
  L2_2 = require
  L3_2 = "ui.drop_target"
  L2_2 = L2_2(L3_2)
  L3_2 = require
  L4_2 = "ui.hidden_drop_target"
  L3_2 = L3_2(L4_2)
  L4_2 = nil
  L5_2 = L1_2.current_scene
  if L5_2 then
    L5_2 = L1_2.current_scene
    L5_2 = L5_2.gui
    if L5_2 and A0_2 then
      L5_2 = "drop_target_"
      L6_2 = A0_2
      L5_2 = L5_2 .. L6_2
      L6_2 = L1_2.current_scene
      L4_2 = L6_2[L5_2]
      if not L4_2 then
        L6_2 = L1_2.current_scene
        L6_2 = L6_2.gui
        L7_2 = L6_2
        L6_2 = L6_2.findWidget
        L8_2 = L5_2
        L6_2 = L6_2(L7_2, L8_2)
        if L6_2 then
          L8_2 = L6_2
          L7_2 = L6_2.isUserString
          L9_2 = "hidden"
          L7_2 = L7_2(L8_2, L9_2)
          if L7_2 then
            L8_2 = L3_2
            L9_2 = L6_2
            L8_2 = L8_2(L9_2)
            L4_2 = L8_2
          else
            L8_2 = L2_2
            L9_2 = L6_2
            L8_2 = L8_2(L9_2)
            L4_2 = L8_2
          end
          L8_2 = L1_2.current_scene
          L8_2[L5_2] = L4_2
          L8_2 = L1_2.current_scene
          L8_2 = L8_2._reset_on_discard
          L8_2[L5_2] = true
        end
      end
    end
  end
  return L4_2
end

L8_1.get_drop_target = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = nil
  L4_2 = nil
  L5_2 = require
  L6_2 = "ui.scene_manager"
  L5_2 = L5_2(L6_2)
  L6_2 = A1_2
  L7_2 = A0_2.drop_target
  L4_2 = L7_2 or L4_2
  if not L7_2 then
    L7_2 = L8_1.get_drop_target
    L8_2 = A0_2.drop_to
    L7_2 = L7_2(L8_2)
    L4_2 = L7_2
  end
  L7_2 = L5_2.current_scene
  if L7_2 then
    L7_2 = L5_2.current_scene
    L7_2 = L7_2.gui
    if L7_2 then
      L7_2 = A0_2.drop_to
      if L7_2 then
        L6_2 = L5_2.current_scene
      end
    end
  end
  if not L4_2 then
    L7_2 = {}
    L8_2 = application
    L8_2 = L8_2.size
    L8_2 = L8_2.width
    L8_2 = L8_2 / 2
    L9_2 = application
    L9_2 = L9_2.size
    L9_2 = L9_2.height
    L9_2 = L9_2 + 50
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L3_2 = L7_2
  else
    L8_2 = L4_2
    L7_2 = L4_2.get_target_pos
    L7_2 = L7_2(L8_2)
    L3_2 = L7_2
    L8_2 = L4_2
    L7_2 = L4_2.start_drop
    L9_2 = L5_2.current_scene
    L7_2(L8_2, L9_2)
  end
  L7_2 = A0_2.image_scale
  if not L7_2 then
    A0_2.image_scale = 1
  end
  L7_2 = L3_1.play
  L8_2 = {}
  L8_2.modal = L6_2
  L9_2 = A0_2.image
  L8_2.icon = L9_2
  L9_2 = A0_2.from
  L8_2.start_pos = L9_2
  L8_2.end_pos = L3_2
  L8_2.time = 0.8
  L8_2.hide_time = 0.05
  L9_2 = A0_2.image_scale
  L8_2.end_scale = L9_2
  L9_2 = {}
  L10_2 = 0
  L11_2 = -50
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.delta = L9_2
  
  function L9_2()
    local L0_3, L1_3
    L0_3 = L4_2
    if L0_3 then
      L0_3 = L4_2
      L1_3 = L0_3
      L0_3 = L0_3.end_drop
      L0_3(L1_3)
    end
    L0_3 = A2_2
    if L0_3 then
      L0_3 = A2_2
      L0_3()
    end
  end
  
  L8_2.on_end = L9_2
  L7_2(L8_2)
end

L8_1.drop_item = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1.drop_item
  L3_2 = L8_1.widget_to_drop
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L8_1.drop_widget = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = require
  L6_2 = "ui.rewards_fill"
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.get_reward_icon
  L7_2 = L2_1.reward_type
  L7_2 = L7_2[A4_2]
  L6_2, L7_2 = L6_2(L7_2)
  L9_2 = A2_2
  L8_2 = A2_2.get_locker
  L10_2 = L7_2 or L10_2
  if not L7_2 then
    L10_2 = L6_2
  end
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = A0_2
  L9_2 = A0_2.drop_resource
  L11_2 = {}
  L11_2.locker = L8_2
  L12_2 = {}
  L13_2 = A1_2.absolutePosition
  L13_2 = L13_2.left
  L14_2 = A1_2.absolutePosition
  L14_2 = L14_2.top
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L11_2.start_pos = L12_2
  L11_2.count = A3_2
  L9_2(L10_2, L11_2)
  L10_2 = A2_2
  L9_2 = A2_2.remove_locker
  L11_2 = L8_2
  L9_2(L10_2, L11_2)
end

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = require
  L3_2 = "ui.scene_manager"
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.current_scene
  L5_2 = A0_2
  L4_2 = A0_2.isUserString
  L6_2 = "drop_to"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = L8_1.drop_widget
    L5_2 = A0_2
    L6_2 = L3_2
    L4_2(L5_2, L6_2)
    L5_2 = A0_2
    L4_2 = A0_2.isUserString
    L6_2 = "free_locker"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.getUserString
      L6_2 = "free_locker"
      L4_2 = L4_2(L5_2, L6_2)
      L6_2 = A1_2
      L5_2 = A1_2.get_locker
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
      if L5_2 then
        L7_2 = L5_2
        L6_2 = L5_2.free
        L6_2(L7_2)
        L7_2 = A1_2
        L6_2 = A1_2.remove_locker
        L8_2 = L5_2
        L6_2(L7_2, L8_2)
      end
    end
  else
    L5_2 = A0_2
    L4_2 = A0_2.isUserString
    L6_2 = "create_fireworks"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.getUserString
      L6_2 = "create_fireworks"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = tonumber
      L7_2 = A0_2
      L6_2 = A0_2.getUserString
      L8_2 = "item_amount"
      L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L6_2(L7_2, L8_2)
      L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L6_2 = L2_1.reward_type
      L6_2 = L6_2[L4_2]
      L7_2 = L2_1.reward_type
      L7_2 = L7_2.skin_coins
      if L6_2 == L7_2 then
        L6_2 = ipairs
        L7_2 = L2_1.skin_currency
        L6_2, L7_2, L8_2 = L6_2(L7_2)
        for L9_2, L10_2 in L6_2, L7_2, L8_2 do
          L11_2 = L15_1
          L12_2 = L3_2
          L13_2 = A0_2
          L14_2 = A1_2
          L15_2 = math
          L15_2 = L15_2.floor
          L16_2 = L2_1.skin_currency
          L16_2 = #L16_2
          L16_2 = L5_2 / L16_2
          L15_2 = L15_2(L16_2)
          L16_2 = L10_2
          L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
        end
      else
        L6_2 = L2_1.reward_type
        L6_2 = L6_2[L4_2]
        L7_2 = L2_1.reward_type
        L7_2 = L7_2.titans_sign_coins_rnd
        if L6_2 == L7_2 then
          L6_2 = ipairs
          L7_2 = L2_1.titans_skin_currency
          L6_2, L7_2, L8_2 = L6_2(L7_2)
          for L9_2, L10_2 in L6_2, L7_2, L8_2 do
            L11_2 = L15_1
            L12_2 = L3_2
            L13_2 = A0_2
            L14_2 = A1_2
            L15_2 = math
            L15_2 = L15_2.floor
            L16_2 = L2_1.titans_skin_currency
            L16_2 = #L16_2
            L16_2 = L5_2 / L16_2
            L15_2 = L15_2(L16_2)
            L16_2 = L10_2
            L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
          end
        else
          L6_2 = L2_1.reward_type
          L6_2 = L6_2[L4_2]
          L7_2 = L2_1.reward_type
          L7_2 = L7_2.elemental_stone
          if L6_2 == L7_2 then
            L6_2 = L2_1.elemental_stones
            L6_2 = #L6_2
            L7_2 = 1
            L8_2 = L6_2
            L9_2 = 1
            for L10_2 = L7_2, L8_2, L9_2 do
              L11_2 = L15_1
              L12_2 = L3_2
              L13_2 = A0_2
              L14_2 = A1_2
              L15_2 = math
              L15_2 = L15_2.floor
              L16_2 = L5_2 / L6_2
              L15_2 = L15_2(L16_2)
              L16_2 = "elemental_stone_"
              L17_2 = L10_2
              L16_2 = L16_2 .. L17_2
              L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
            end
          else
            L6_2 = L2_1.reward_type
            L6_2 = L6_2[L4_2]
            L7_2 = L2_1.reward_type
            L7_2 = L7_2.elemental_stone_rnd
            if L6_2 == L7_2 then
              L6_2 = L2_1.elemental_stones
              L6_2 = #L6_2
              L7_2 = 1
              L8_2 = L6_2
              L9_2 = 1
              for L10_2 = L7_2, L8_2, L9_2 do
                L12_2 = A1_2
                L11_2 = A1_2.get_locker
                L13_2 = "elemental_stone_"
                L14_2 = L10_2
                L13_2 = L13_2 .. L14_2
                L11_2 = L11_2(L12_2, L13_2)
                if L11_2 then
                  L12_2 = L15_1
                  L13_2 = L3_2
                  L14_2 = A0_2
                  L15_2 = A1_2
                  L16_2 = L5_2
                  L17_2 = "elemental_stone_"
                  L18_2 = L10_2
                  L17_2 = L17_2 .. L18_2
                  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
                end
              end
            else
              L6_2 = L15_1
              L7_2 = L3_2
              L8_2 = A0_2
              L9_2 = A1_2
              L10_2 = L5_2
              L11_2 = L4_2
              L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
            end
          end
        end
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.isUserString
    L6_2 = "dnt_destroy"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = MyGUI
      L4_2 = L4_2.Gui
      L5_2 = L4_2
      L4_2 = L4_2.getInstancePtr
      L4_2 = L4_2(L5_2)
      L5_2 = L4_2
      L4_2 = L4_2.destroyWidget
      L6_2 = A0_2
      L4_2(L5_2, L6_2)
    end
  end
end

L8_1.drop_rewards_widget = L16_1

function L16_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.getChildCount
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = 1
  L5_2 = L2_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = L3_2
    L11_2 = A0_2
    L10_2 = A0_2.getChildAt
    L12_2 = L7_2 - 1
    L10_2, L11_2, L12_2 = L10_2(L11_2, L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = L8_1.drop_rewards_widget
    L10_2 = L8_2
    L11_2 = A1_2
    L9_2(L10_2, L11_2)
  end
end

L8_1.drop_rewards = L16_1

function L16_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = "#FFEF98VIP#F22222"
  L2_2 = A0_2
  L3_2 = "#FFFFFF"
  L1_2 = L1_2 .. L2_2 .. L3_2
  return L1_2
end

L8_1.format_vip = L16_1

function L16_1()
  local L0_2, L1_2
  L0_2 = "#FFEF98VIP#FFFFFF"
  return L0_2
end

L8_1.format_vip_name = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L3_2 = require
  L4_2 = "ui.scene_manager"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "client.utils"
  L4_2 = L4_2(L5_2)
  L5_2 = L3_2.current_scene
  L5_2 = L5_2.top_modal
  L6_2 = "ui/common/skill_icon.layout"
  if A1_2 then
    L7_2 = A1_2.skill_layout
    if L7_2 then
      L6_2 = A1_2.skill_layout
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    A2_2 = L5_2 or A2_2
    if not A2_2 and L5_2 then
      L12_2 = L5_2.root
      L13_2 = L12_2
      L12_2 = L12_2.findWidget
      L14_2 = "skill_container"
      L12_2 = L12_2(L13_2, L14_2)
      A2_2 = L12_2
    end
    if A2_2 then
      L12_2 = 30
      L14_2 = A2_2
      L13_2 = A2_2.isUserString
      L15_2 = "item_width"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = tonumber
        L15_2 = A2_2
        L14_2 = A2_2.getUserString
        L16_2 = "item_width"
        L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2, L16_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L12_2 = L13_2 or L12_2
        if not L13_2 then
        end
      end
      L13_2 = tonumber
      L15_2 = A2_2
      L14_2 = A2_2.getUserString
      L16_2 = "y_offset"
      L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2, L16_2)
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      if not L13_2 then
        L13_2 = 20
      end
      L14_2 = nil
      L16_2 = A2_2
      L15_2 = A2_2.isUserString
      L17_2 = "position_x"
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L15_2 = tonumber
        L17_2 = A2_2
        L16_2 = A2_2.getUserString
        L18_2 = "position_x"
        L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2, L18_2)
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        L16_2 = L10_2 - 1
        L16_2 = L16_2 * L12_2
        L14_2 = L15_2 + L16_2
      else
        L15_2 = A2_2.width
        L16_2 = #A0_2
        L16_2 = L12_2 * L16_2
        L15_2 = L15_2 - L16_2
        L15_2 = L15_2 + 5
        L15_2 = L15_2 / 2
        L16_2 = L10_2 - 1
        L16_2 = L16_2 * L12_2
        L14_2 = L15_2 + L16_2
      end
      L15_2 = MyGUI
      L15_2 = L15_2.LayoutManager
      L15_2 = L15_2.getInstancePtr
      L15_2 = L15_2()
      L16_2 = L15_2
      L15_2 = L15_2.loadLayout
      L17_2 = L6_2
      L18_2 = ""
      L19_2 = A2_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L15_2 = L15_2[1]
      L16_2 = MyGUI
      L16_2 = L16_2.IntPoint
      L17_2 = L14_2
      L18_2 = L13_2
      L16_2 = L16_2(L17_2, L18_2)
      L15_2.position = L16_2
      L15_2.visible = true
      L11_2.widget = L15_2
      L16_2 = L4_2.get_skill_icon
      L17_2 = L11_2.icon
      L16_2 = L16_2(L17_2)
      L15_2.image = L16_2
      if A1_2 then
        L16_2 = A1_2.anim_off
        if L16_2 then
          goto lbl_106
        end
      end
      L16_2 = L4_1.animate_widget
      L17_2 = L15_2
      L16_2(L17_2)
      ::lbl_106::
      L17_2 = L15_2
      L16_2 = L15_2.eventMouseButtonPressed
      
      function L18_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
        L1_3 = A1_2
        if L1_3 then
          L1_3 = A1_2.show_popup
          if L1_3 then
            L1_3 = A1_2.show_popup
            L2_3 = A0_3
            L3_3 = L11_2
            L1_3(L2_3, L3_3)
        end
        else
          L1_3 = L5_2.skill_popup
          L2_3 = L1_3
          L1_3 = L1_3.show_on_widget
          L3_3 = A0_3
          L4_3 = {}
          L5_3 = TRSTR
          L6_3 = "skill."
          L7_3 = L11_2.id
          L8_3 = ".name"
          L6_3 = L6_3 .. L7_3 .. L8_3
          L5_3 = L5_3[L6_3]
          L4_3.name = L5_3
          L5_3 = TRSTR
          L6_3 = "skill."
          L7_3 = L11_2.id
          L8_3 = ".descr"
          L6_3 = L6_3 .. L7_3 .. L8_3
          L5_3 = L5_3[L6_3]
          L4_3.description = L5_3
          L1_3(L2_3, L3_3, L4_3)
        end
      end
      
      L16_2(L17_2, L18_2)
    end
  end
end

L8_1.setup_skill_panel = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2
  L3_2 = require
  L4_2 = "client.utils"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "ui.scene_manager"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.current_scene
  L5_2 = L5_2.top_modal
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    if L5_2 then
      L6_2 = L5_2.root
      if L6_2 then
        goto lbl_17
      end
    end
    L6_2 = nil
  end
  ::lbl_17::
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "tag_container"
    L7_2 = L7_2(L8_2, L9_2)
  end
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.destroyAllChilds
    L8_2(L9_2)
    if A2_2 then
      L8_2 = L7_2.size
      L8_2 = L8_2.height
      if L8_2 then
        goto lbl_34
      end
    end
    L8_2 = L7_2.size
    L8_2 = L8_2.width
    ::lbl_34::
    L9_2 = 1
    L10_2 = #A0_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      if A2_2 then
        L13_2 = #A0_2
        if L13_2 == 1 then
          L13_2 = L8_2 / 2
          if L13_2 then
            goto lbl_52
          end
        end
        L13_2 = L12_2 - 1
        L14_2 = L8_2 + 2
        L13_2 = L13_2 * L14_2
        if L13_2 then
          goto lbl_52
        end
      end
      L13_2 = 0
      ::lbl_52::
      if A2_2 then
        L14_2 = 0
        if L14_2 then
          goto lbl_60
        end
      end
      L14_2 = L12_2 - 1
      L15_2 = L8_2 + 4
      L14_2 = L14_2 * L15_2
      ::lbl_60::
      L16_2 = L7_2
      L15_2 = L7_2.createWidget
      L17_2 = "ImageWidget"
      L18_2 = "ng_common_image_keep_aspect"
      L19_2 = MyGUI
      L19_2 = L19_2.IntCoord
      L20_2 = L13_2
      L21_2 = L14_2
      L22_2 = L8_2
      L23_2 = L8_2
      L19_2 = L19_2(L20_2, L21_2, L22_2, L23_2)
      L20_2 = MyGUI
      L20_2 = L20_2.Align
      L20_2 = L20_2()
      L21_2 = ""
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L16_2 = images
      L16_2 = L16_2.icons
      L16_2 = L16_2.tags
      L17_2 = A0_2[L12_2]
      L16_2 = L16_2[L17_2]
      L15_2.image = L16_2
      L15_2.visible = true
      L17_2 = L15_2
      L16_2 = L15_2.eventMouseButtonClick
      
      function L18_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = L5_2.tags_popup
        if L0_3 then
          L0_3 = L5_2.tags_popup
          L1_3 = L0_3
          L0_3 = L0_3.show_on_widget
          L2_3 = L15_2
          L3_3 = L0_1.format
          L4_3 = {}
          L5_3 = L3_2.get_tag_name
          L6_3 = L12_2
          L6_3 = A0_2[L6_3]
          L5_3, L6_3 = L5_3(L6_3)
          L4_3[1] = L5_3
          L4_3[2] = L6_3
          L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
        end
      end
      
      L16_2(L17_2, L18_2)
    end
  end
end

L8_1.setup_tags_panel = L16_1

function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L3_2 = require
  L4_2 = "client.utils"
  L3_2 = L3_2(L4_2)
  L4_2 = require
  L5_2 = "ui.scene_manager"
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.current_scene
  L5_2 = L5_2.top_modal
  L6_2 = A1_2 or L6_2
  if not A1_2 then
    if L5_2 then
      L6_2 = L5_2.root
      if L6_2 then
        goto lbl_17
      end
    end
    L6_2 = nil
  end
  ::lbl_17::
  L7_2 = L6_2 or L7_2
  if L6_2 then
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "elements_container"
    L7_2 = L7_2(L8_2, L9_2)
  end
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.destroyAllChilds
    L8_2(L9_2)
    if A2_2 then
      L8_2 = L7_2.size
      L8_2 = L8_2.height
      if L8_2 then
        goto lbl_34
      end
    end
    L8_2 = L7_2.size
    L8_2 = L8_2.width
    ::lbl_34::
    L9_2 = 1
    L10_2 = #A0_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L13_2 = MyGUI
      L13_2 = L13_2.LayoutManager
      L13_2 = L13_2.getInstancePtr
      L13_2 = L13_2()
      L14_2 = L13_2
      L13_2 = L13_2.loadLayout
      L15_2 = "ui/common/image_cell.layout"
      L16_2 = ""
      L17_2 = L7_2
      L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
      L13_2 = L13_2[1]
      L14_2 = MyGUI
      L14_2 = L14_2.IntSize
      L15_2 = L8_2
      L16_2 = L8_2
      L14_2 = L14_2(L15_2, L16_2)
      L13_2.size = L14_2
      if A2_2 then
        L14_2 = #A0_2
        if L14_2 == 1 then
          L14_2 = L8_2 / 2
          if L14_2 then
            goto lbl_68
          end
        end
        L14_2 = L12_2 - 1
        L15_2 = L8_2 + 2
        L14_2 = L14_2 * L15_2
        if L14_2 then
          goto lbl_68
        end
      end
      L14_2 = 0
      ::lbl_68::
      if A2_2 then
        L15_2 = 0
        if L15_2 then
          goto lbl_76
        end
      end
      L15_2 = L12_2 - 1
      L16_2 = L8_2 + 4
      L15_2 = L15_2 * L16_2
      ::lbl_76::
      L16_2 = MyGUI
      L16_2 = L16_2.IntPoint
      L17_2 = L14_2
      L18_2 = L15_2
      L16_2 = L16_2(L17_2, L18_2)
      L13_2.position = L16_2
      L16_2 = application
      L16_2 = L16_2.resources
      L17_2 = L16_2
      L16_2 = L16_2.GetDelayedImage
      L18_2 = "gamedata/art/titans/elements/"
      L19_2 = A0_2[L12_2]
      L20_2 = ".nxi"
      L18_2 = L18_2 .. L19_2 .. L20_2
      L16_2 = L16_2(L17_2, L18_2)
      L13_2.image = L16_2
      L13_2.visible = true
      L13_2.inheritsPick = false
      L17_2 = L13_2
      L16_2 = L13_2.eventMouseButtonClick
      
      function L18_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L0_3 = L5_2.element_popup
        if L0_3 then
          L0_3 = L5_2.element_popup
          L1_3 = L0_3
          L0_3 = L0_3.show_on_widget
          L2_3 = L13_2
          L3_3 = L0_1.format
          L4_3 = {}
          L5_3 = L3_2.get_element_name
          L6_3 = L12_2
          L6_3 = A0_2[L6_3]
          L5_3, L6_3 = L5_3(L6_3)
          L4_3[1] = L5_3
          L4_3[2] = L6_3
          L3_3, L4_3, L5_3, L6_3 = L3_3(L4_3)
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
        end
      end
      
      L16_2(L17_2, L18_2)
    end
  end
end

L8_1.setup_elements_panel = L16_1
L16_1 = L0_1.class
L16_1 = L16_1()

function L17_1(A0_2, A1_2)
  A0_2._list = A1_2
end

L16_1._init = L17_1

function L17_1(A0_2, A1_2, A2_2)
end

L16_1.show_popup = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A0_2._list
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2._list
    L5_2 = L4_2
    L4_2 = L4_2.isWidgetFullVisible
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = L3_2
      L7_2 = A1_2
      L4_2(L5_2, L6_2, L7_2)
  end
  else
    A0_2._show_popup_at = A2_2
  end
end

L16_1.onItemPressed = L17_1

function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2._list
  L4_2 = L3_2
  L3_2 = L3_2.getWidgetByIndex
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = A0_2._list
    L5_2 = L4_2
    L4_2 = L4_2.isWidgetFullVisible
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      A0_2._show_popup_at = nil
    end
  end
end

L16_1.onItemClick = L17_1

function L17_1(A0_2)
  local L1_2
  A0_2._show_popup_at = nil
end

L16_1.onBeginScroll = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2._show_popup_at
  if L1_2 then
    L1_2 = A0_2._list
    L2_2 = L1_2
    L1_2 = L1_2.getWidgetByIndex
    L3_2 = A0_2._show_popup_at
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_popup
      L4_2 = L1_2
      L6_2 = A0_2
      L5_2 = A0_2.getItemData
      L7_2 = A0_2._show_popup_at
      L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
    end
    A0_2._show_popup_at = nil
  end
end

L16_1.onEndScroll = L17_1
L8_1.scroll_list_with_popup_delegate = L16_1

function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.eventMouseButtonPressed
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A1_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_down
    L6_3 = Sandbox
    L6_3 = L6_3.Vector2f
    L7_3 = A1_3
    L8_3 = A2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.eventMouseButtonReleased
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = MyGUI
    L4_3 = L4_3.InputManager
    L4_3 = L4_3.getInstancePtr
    L4_3 = L4_3()
    L4_3 = L4_3.mouseFocusWidget
    if A0_3 == L4_3 then
      L4_3 = A1_2
      L5_3 = L4_3
      L4_3 = L4_3.on_mouse_up
      L6_3 = Sandbox
      L6_3 = L6_3.Vector2f
      L7_3 = A1_3
      L8_3 = A2_3
      L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
      L4_3(L5_3, L6_3, L7_3, L8_3)
    else
      L4_3 = A1_2
      L5_3 = L4_3
      L4_3 = L4_3.on_mouse_lost_focus
      L4_3(L5_3)
    end
  end
  
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.eventMouseDrag
  
  function L4_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A1_2
    L5_3 = L4_3
    L4_3 = L4_3.on_mouse_move
    L6_3 = Sandbox
    L6_3 = L6_3.Vector2f
    L7_3 = A1_3
    L8_3 = A2_3
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L4_3(L5_3, L6_3, L7_3, L8_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = MyGUI
  L2_2 = L2_2.Widget
  L2_2 = L2_2[3]
  L2_2 = L2_2.eventMouseMove
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.eventMouseMove
    
    function L4_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3
      L3_3 = A1_2
      L4_3 = L3_3
      L3_3 = L3_3.on_mouse_move_inactive
      L5_3 = Sandbox
      L5_3 = L5_3.Vector2f
      L6_3 = A1_3
      L7_3 = A2_3
      L5_3, L6_3, L7_3 = L5_3(L6_3, L7_3)
      L3_3(L4_3, L5_3, L6_3, L7_3)
    end
    
    L2_2(L3_2, L4_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.eventMouseLostFocus
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A1_2
    L1_3 = L0_3
    L0_3 = L0_3.on_mouse_lost_focus
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = application
  L2_2 = L2_2.desktop_ui
  if L2_2 then
    L2_2 = MyGUI
    L2_2 = L2_2.Widget
    L2_2 = L2_2[3]
    L2_2 = L2_2.eventMouseWheel
    if L2_2 then
      L2_2 = A1_2.on_mouse_wheel
      if L2_2 then
        A0_2.needWheel = true
        L3_2 = A0_2
        L2_2 = A0_2.eventMouseWheel
        
        function L4_2(A0_3, A1_3)
          local L2_3, L3_3, L4_3
          L2_3 = A1_2
          L3_3 = L2_3
          L2_3 = L2_3.on_mouse_wheel
          L4_3 = A1_3
          L2_3(L3_3, L4_3)
        end
        
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L8_1.setup_mouse_handling = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = MyGUI
  L1_2 = L1_2.Widget
  L1_2 = L1_2[2]
  L1_2 = L1_2.needWheel
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findSkinWidget
    L3_2 = "Client"
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      L1_2.needWheel = false
      L3_2 = L1_2
      L2_2 = L1_2.getChildAt
      L4_2 = 0
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        L2_2.needWheel = false
      end
    end
  end
end

L8_1.setup_scroll_list_as_static_container = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.widget
  L2_2 = A0_2.length
  if not L2_2 then
    L2_2 = L1_2.width
  end
  L3_2 = A0_2.total_progress
  L4_2 = A0_2.old_progress
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = math
  L6_2 = L6_2.floor
  L7_2 = L2_2 * L4_2
  L7_2 = L7_2 / 100
  L6_2 = L6_2(L7_2)
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L1_2
  L6_2 = L1_2.findWidget
  L8_2 = "full_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "progress_overlay"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L1_2
  L8_2 = L1_2.findWidget
  L10_2 = "additional_progress"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L5_2
  L12_2 = L1_2.width
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L6_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L6_2.size = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = math
  L10_2 = L10_2.min
  L11_2 = L5_2
  L12_2 = L1_2.width
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L7_2.height
  L9_2 = L9_2(L10_2, L11_2)
  L7_2.size = L9_2
  L9_2 = L4_2 - L3_2
  if 0 < L9_2 then
    L8_2.visible = true
    L9_2 = math
    L9_2 = L9_2.max
    L10_2 = math
    L10_2 = L10_2.floor
    L11_2 = L2_2 * L3_2
    L11_2 = L11_2 / 100
    L10_2 = L10_2(L11_2)
    L11_2 = 0
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L5_2 - L9_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = L10_2
    L13_2 = L8_2.height
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.size = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = L9_2
    L13_2 = L8_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L8_2.position = L11_2
  else
    L8_2.visible = false
  end
end

L8_1.setup_progress_overlay_widget = L17_1

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2
  L1_2 = A0_2.getChildCount
  L1_2 = L1_2(L2_2)
  L2_2 = {}
  L3_2 = 1
  L4_2 = L1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L10_2 = A0_2
    L9_2 = A0_2.getChildAt
    L11_2 = L6_2 - 1
    L9_2, L10_2, L11_2 = L9_2(L10_2, L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  return L2_2
end

L8_1.get_childs = L17_1
L17_1 = L0_1.class
L17_1 = L17_1()

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.absolutePosition
  A0_2.absolutePosition = L2_2
  L2_2 = A1_2.size
  A0_2.size = L2_2
end

L17_1._init = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  L2_2 = nil
  return L2_2
end

L17_1.findWidget = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = L17_1
  L2_2 = A0_2
  return L1_2(L2_2)
end

L8_1.create_fake_widget = L18_1

function L18_1(A0_2, A1_2)
  local L2_2
  if A1_2 then
    L2_2 = 3
    if L2_2 then
      goto lbl_7
    end
  end
  L2_2 = 0
  ::lbl_7::
  A0_2.multistate = L2_2
  A0_2.selected = A1_2
end

L8_1.setup_top_element_bg = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1.is_premium
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  if L1_2 then
    L3_2 = "icon_"
    L4_2 = L2_2
    L5_2 = "_sphere"
    L3_2 = L3_2 .. L4_2 .. L5_2
    return L3_2
  else
    L3_2 = "icon_sphere"
    return L3_2
  end
end

L8_1.get_sphere_image = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = require
  L4_2 = "utils.animation"
  L3_2 = L3_2(L4_2)
  L4_2 = Sandbox
  L4_2 = L4_2.ContainerBlend
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "item_animation"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  if A2_2 then
    L7_2 = A2_2.scale
    if L7_2 then
      goto lbl_21
    end
  end
  L7_2 = 0.5
  ::lbl_21::
  L8_2 = L6_2.width
  L9_2 = L6_2.height
  L10_2 = Sandbox
  L10_2 = L10_2.Vector2f
  L11_2 = L8_2 * 0.5
  L12_2 = L9_2 * 0.5
  L10_2 = L10_2(L11_2, L12_2)
  L5_2.Translate = L10_2
  L10_2 = L3_2.load_skeleton_animation
  L11_2 = {}
  L11_2.skelet = "/images/animations/legend_item_back.nxa"
  L11_2.scale = L7_2
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2.controller
  L12_2 = L11_2
  L11_2 = L11_2.StartAnimation
  L13_2 = "Loop"
  L14_2 = true
  L11_2(L12_2, L13_2, L14_2)
  L12_2 = A1_2
  L11_2 = A1_2.AddThread
  L13_2 = L10_2.controller
  L11_2(L12_2, L13_2)
  L6_2.object = L4_2
  L12_2 = L4_2
  L11_2 = L4_2.AddObject
  L13_2 = L10_2.container
  L11_2(L12_2, L13_2)
  return L4_2
end

L8_1.create_legend_animation = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    L2_2 = require
    L3_2 = "client.context"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.actions
    L4_2 = L3_2
    L3_2 = L3_2.get_exp_modifier
    L3_2 = L3_2(L4_2)
    A1_2 = 0 < L3_2
  end
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.isTypeOf
    L4_2 = "TextBox"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.isTypeOf
      L4_2 = "TextWidget"
      L2_2 = L2_2(L3_2, L4_2)
      if not L2_2 then
        goto lbl_31
      end
    end
    L3_2 = A0_2
    L2_2 = A0_2.setProperty
    L4_2 = "TextColour"
    L5_2 = "#67EF54"
    L2_2(L3_2, L4_2, L5_2)
  end
  ::lbl_31::
end

L8_1.setup_exp_color = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "ui.task_boss_renderer"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L3_2 = A0_2
  return L2_2(L3_2)
end

L8_1.create_task_boss_obj = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L1_2 = A0_2.challenges
  L2_2 = A0_2.boss
  L3_2 = A0_2.clanwar
  L4_2 = A0_2.festive
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = L1_2 or L7_2
  if not L1_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = {}
    L12_2 = ipairs
    L13_2 = L10_2.cups
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = L6_1.challenges
      L17_2 = L17_2.by_id_sorted
      L18_2 = L16_2.challenge_id
      L17_2 = L17_2[L18_2]
      L18_2 = table
      L18_2 = L18_2.insert
      L19_2 = L11_2
      L20_2 = {}
      L21_2 = L16_2.challenge_id
      L20_2.challenge_id = L21_2
      L21_2 = L16_2.league
      L20_2.league = L21_2
      L21_2 = L16_2.place
      L20_2.place = L21_2
      L20_2.type = "challenge"
      L20_2.sort_type = 1
      L21_2 = L8_1.is_champion_cup
      L22_2 = L17_2
      L23_2 = L16_2.place
      L24_2 = L16_2.league
      L21_2 = L21_2(L22_2, L23_2, L24_2)
      if L21_2 then
        L21_2 = 1
        if L21_2 then
          goto lbl_44
        end
      end
      L21_2 = 0
      ::lbl_44::
      L20_2.champion = L21_2
      L18_2(L19_2, L20_2)
    end
    L12_2 = L10_2.season_id
    L5_2[L12_2] = L11_2
  end
  L6_2 = ipairs
  L7_2 = L2_2 or L7_2
  if not L2_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.season_id
    L11_2 = L5_2[L11_2]
    if not L11_2 then
      L11_2 = {}
      L12_2 = ipairs
      L13_2 = L10_2.cups
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L11_2
        L19_2 = {}
        L20_2 = L16_2.challenge_id
        L19_2.challenge_id = L20_2
        L20_2 = L16_2.league
        L19_2.league = L20_2
        L20_2 = L16_2.place
        L19_2.place = L20_2
        L19_2.type = "boss"
        L19_2.sort_type = 1
        L19_2.champion = 0
        L17_2(L18_2, L19_2)
      end
      L12_2 = L10_2.season_id
      L5_2[L12_2] = L11_2
    else
      L11_2 = ipairs
      L12_2 = L10_2.cups
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L10_2.season_id
        L17_2 = L5_2[L17_2]
        L18_2 = {}
        L19_2 = L15_2.challenge_id
        L18_2.challenge_id = L19_2
        L19_2 = L15_2.league
        L18_2.league = L19_2
        L19_2 = L15_2.place
        L18_2.place = L19_2
        L18_2.type = "boss"
        L18_2.sort_type = 1
        L18_2.champion = 0
        L16_2(L17_2, L18_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = L3_2 or L7_2
  if not L3_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.season_id
    L11_2 = L5_2[L11_2]
    if not L11_2 then
      L11_2 = {}
      L12_2 = ipairs
      L13_2 = L10_2.cups
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L11_2
        L19_2 = {}
        L20_2 = L16_2.challenge_id
        L19_2.challenge_id = L20_2
        L20_2 = L16_2.league
        L19_2.league = L20_2
        L20_2 = L16_2.place
        L19_2.place = L20_2
        L19_2.type = "clanwar"
        L19_2.sort_type = 2
        L19_2.champion = 0
        L17_2(L18_2, L19_2)
      end
      L12_2 = L10_2.season_id
      L5_2[L12_2] = L11_2
    else
      L11_2 = ipairs
      L12_2 = L10_2.cups
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = table
        L16_2 = L16_2.insert
        L17_2 = L10_2.season_id
        L17_2 = L5_2[L17_2]
        L18_2 = {}
        L19_2 = L15_2.challenge_id
        L18_2.challenge_id = L19_2
        L19_2 = L15_2.league
        L18_2.league = L19_2
        L19_2 = L15_2.place
        L18_2.place = L19_2
        L18_2.type = "clanwar"
        L18_2.sort_type = 2
        L18_2.champion = 0
        L16_2(L17_2, L18_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = L4_2 or L7_2
  if not L4_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.season_id
    L11_2 = L5_2[L11_2]
    if not L11_2 then
      L11_2 = {}
      L12_2 = ipairs
      L13_2 = L10_2.cups
      L12_2, L13_2, L14_2 = L12_2(L13_2)
      for L15_2, L16_2 in L12_2, L13_2, L14_2 do
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L11_2
        L19_2 = {}
        L20_2 = L16_2.challenge_id
        if not L20_2 then
          L20_2 = 1
        end
        L19_2.challenge_id = L20_2
        L20_2 = L16_2.league
        L19_2.league = L20_2
        L20_2 = L16_2.place
        L19_2.place = L20_2
        L19_2.type = "festive"
        L19_2.sort_type = 2
        L19_2.champion = 0
        L17_2(L18_2, L19_2)
      end
      L12_2 = L10_2.season_id
      L5_2[L12_2] = L11_2
    else
      L11_2 = ipairs
      L12_2 = L10_2.cups
      L11_2, L12_2, L13_2 = L11_2(L12_2)
      for L14_2, L15_2 in L11_2, L12_2, L13_2 do
        L16_2 = L6_1.festive_event
        L16_2 = L16_2.by_id
        L17_2 = L15_2.challenge_id
        if not L17_2 then
          L17_2 = 1
        end
        L16_2 = L16_2[L17_2]
        L17_2 = table
        L17_2 = L17_2.insert
        L18_2 = L10_2.season_id
        L18_2 = L5_2[L18_2]
        L19_2 = {}
        L20_2 = L15_2.challenge_id
        if not L20_2 then
          L20_2 = 1
        end
        L19_2.challenge_id = L20_2
        L20_2 = L15_2.league
        L19_2.league = L20_2
        L20_2 = L15_2.place
        L19_2.place = L20_2
        L19_2.type = "festive"
        L19_2.sort_type = 2
        L19_2.champion = 0
        L20_2 = L16_2.reskin
        L19_2.reskin = L20_2
        L17_2(L18_2, L19_2)
      end
    end
  end
  L6_2 = ipairs
  L7_2 = A0_2.depths_chaos_event
  if not L7_2 then
    L7_2 = {}
  end
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = L10_2.season_id
    L11_2 = L5_2[L11_2]
    if not L11_2 then
      L11_2 = {}
    end
    L12_2 = L10_2.season_id
    L5_2[L12_2] = L11_2
    L12_2 = ipairs
    L13_2 = L10_2.cups
    L12_2, L13_2, L14_2 = L12_2(L13_2)
    for L15_2, L16_2 in L12_2, L13_2, L14_2 do
      L17_2 = table
      L17_2 = L17_2.insert
      L18_2 = L11_2
      L19_2 = {}
      L20_2 = L16_2.challenge_id
      L19_2.challenge_id = L20_2
      L20_2 = L16_2.league
      L19_2.league = L20_2
      L20_2 = L16_2.place
      L19_2.place = L20_2
      L19_2.type = "depths_chaos_event"
      L19_2.sort_type = 2
      L19_2.champion = 0
      L20_2 = L16_2.reskin
      L19_2.reskin = L20_2
      L17_2(L18_2, L19_2)
    end
  end
  L6_2 = {}
  L7_2 = pairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = table
    L12_2 = L12_2.sort
    L13_2 = L11_2
    
    function L14_2(A0_3, A1_3)
      local L2_3, L3_3
      L2_3 = A0_3.sort_type
      L3_3 = A1_3.sort_type
      if L2_3 == L3_3 then
        L2_3 = A0_3.league
        L3_3 = A1_3.league
        if L2_3 == L3_3 then
          L2_3 = A0_3.champion
          L3_3 = A1_3.champion
          if L2_3 == L3_3 then
            L2_3 = A0_3.place
            L3_3 = A1_3.place
            if L2_3 == L3_3 then
              L2_3 = A0_3.type
              L3_3 = A1_3.type
              if L2_3 == L3_3 then
                L2_3 = A0_3.challenge_id
                L3_3 = A1_3.challenge_id
                L2_3 = L2_3 > L3_3
                return L2_3
              else
                L2_3 = A0_3.type
                L2_3 = L2_3 == "challenge"
                return L2_3
              end
            else
              L2_3 = A0_3.place
              L3_3 = A1_3.place
              L2_3 = L2_3 < L3_3
              return L2_3
            end
          else
            L2_3 = A0_3.champion
            L3_3 = A1_3.champion
            L2_3 = L2_3 > L3_3
            return L2_3
          end
        else
          L2_3 = A0_3.league
          L3_3 = A1_3.league
          L2_3 = L2_3 < L3_3
          return L2_3
        end
      else
        L2_3 = A0_3.sort_type
        L3_3 = A1_3.sort_type
        L2_3 = L2_3 > L3_3
        return L2_3
      end
    end
    
    L12_2(L13_2, L14_2)
    L12_2 = table
    L12_2 = L12_2.insert
    L13_2 = L6_2
    L14_2 = {}
    L14_2.season_id = L10_2
    L14_2.cups = L11_2
    L12_2(L13_2, L14_2)
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L6_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.season_id
    L3_3 = A1_3.season_id
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  return L6_2
end

L8_1.merge_guild_cups = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2
  L3_2 = A0_2.is_champion
  if L3_2 and A1_2 == 1 then
    L3_2 = A2_2 <= 3
    return L3_2
  end
  L3_2 = false
  return L3_2
end

L8_1.is_champion_cup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = true
    L8_2 = ipairs
    L9_2 = L1_2
    L8_2, L9_2, L10_2 = L8_2(L9_2)
    for L11_2, L12_2 in L8_2, L9_2, L10_2 do
      L13_2 = L6_2.type
      L14_2 = L12_2.type
      if L13_2 == L14_2 then
        L13_2 = L6_2.league
        L14_2 = L12_2.league
        if L13_2 == L14_2 then
          L13_2 = L6_2.place
          L14_2 = L12_2.place
          if L13_2 == L14_2 then
            L13_2 = L6_2.type
            if L13_2 == "challenge" then
              L13_2 = L6_2.champion
              L14_2 = L12_2.champion
              if L13_2 ~= L14_2 then
                goto lbl_39
              end
            end
            L13_2 = L6_2.reskin
            L14_2 = L12_2.reskin
            if L13_2 == L14_2 then
              L13_2 = L12_2.cups_count
              L13_2 = L13_2 + 1
              L12_2.cups_count = L13_2
              L7_2 = false
              break
            end
          end
        end
      end
      ::lbl_39::
    end
    if L7_2 then
      L6_2.cups_count = 1
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L6_2
      L8_2(L9_2, L10_2)
    end
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.sort_type
    L3_3 = A1_3.sort_type
    if L2_3 == L3_3 then
      L2_3 = A0_3.league
      L3_3 = A1_3.league
      if L2_3 == L3_3 then
        L2_3 = A0_3.champion
        L3_3 = A1_3.champion
        if L2_3 == L3_3 then
          L2_3 = A0_3.place
          L3_3 = A1_3.place
          if L2_3 == L3_3 then
            L2_3 = A0_3.type
            L3_3 = A1_3.type
            if L2_3 == L3_3 then
              L2_3 = A0_3.challenge_id
              L3_3 = A1_3.challenge_id
              L2_3 = L2_3 > L3_3
              return L2_3
            else
              L2_3 = A0_3.type
              L2_3 = L2_3 == "challenge"
              return L2_3
            end
          else
            L2_3 = A0_3.place
            L3_3 = A1_3.place
            L2_3 = L2_3 < L3_3
            return L2_3
          end
        else
          L2_3 = A0_3.champion
          L3_3 = A1_3.champion
          L2_3 = L2_3 > L3_3
          return L2_3
        end
      else
        L2_3 = A0_3.league
        L3_3 = A1_3.league
        L2_3 = L2_3 < L3_3
        return L2_3
      end
    else
      L2_3 = A0_3.sort_type
      L3_3 = A1_3.sort_type
      L2_3 = L2_3 > L3_3
      return L2_3
    end
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L8_1.merge_same_cups_array = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = nil
  L3_2 = A1_2.cup
  L3_2 = L3_2.type
  if L3_2 == "clanwar" then
    L3_2 = A1_2.size
    L3_2 = L3_2[2]
    L4_2 = A1_2.size
    L4_2 = L4_2[1]
    if L4_2 == 26 then
      L3_2 = 28
    else
      L4_2 = A1_2.size
      L4_2 = L4_2[1]
      if L4_2 == 36 then
        L3_2 = 36
      end
    end
    L5_2 = A0_2
    L4_2 = A0_2.createWidget
    L6_2 = "Widget"
    L7_2 = A1_2.skin
    if not L7_2 then
      L7_2 = "nx_delay_cup_league"
    end
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = A1_2.pos
    L9_2 = L9_2[1]
    L10_2 = A1_2.pos
    L10_2 = L10_2[2]
    L11_2 = A1_2.size
    L11_2 = L11_2[1]
    L12_2 = L3_2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L10_2 = "Center"
    L9_2 = L9_2(L10_2)
    L10_2 = ""
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L2_2 = L4_2
  else
    L4_2 = A0_2
    L3_2 = A0_2.createWidget
    L5_2 = "Widget"
    L6_2 = A1_2.skin
    if not L6_2 then
      L6_2 = "nx_guild_challenge_top_cup_league"
    end
    L7_2 = MyGUI
    L7_2 = L7_2.IntCoord
    L8_2 = A1_2.pos
    L8_2 = L8_2[1]
    L9_2 = A1_2.pos
    L9_2 = L9_2[2]
    L10_2 = A1_2.size
    L10_2 = L10_2[1]
    L11_2 = A1_2.size
    L11_2 = L11_2[2]
    L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
    L8_2 = MyGUI
    L8_2 = L8_2.Align
    L9_2 = "Center"
    L8_2 = L8_2(L9_2)
    L9_2 = ""
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    L2_2 = L3_2
  end
  L3_2 = A1_2.cup
  L3_2 = L3_2.cups_count
  if not L3_2 then
    L3_2 = 0
  end
  if 1 < L3_2 then
    L5_2 = A0_2
    L4_2 = A0_2.createWidget
    L6_2 = "TextWidget"
    L7_2 = A1_2.text_size
    if not L7_2 then
      L7_2 = "nx_label_h2"
    end
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = A1_2.pos
    L9_2 = L9_2[1]
    L10_2 = A1_2.size
    L10_2 = L10_2[1]
    L10_2 = L10_2 / 1.5
    L9_2 = L9_2 + L10_2
    L10_2 = A1_2.pos
    L10_2 = L10_2[2]
    L11_2 = A1_2.size
    L11_2 = L11_2[2]
    L11_2 = L11_2 / 1.7
    L10_2 = L10_2 + L11_2
    L11_2 = A1_2.size
    L11_2 = L11_2[1]
    L11_2 = L11_2 / 2
    L12_2 = A1_2.size
    L12_2 = L12_2[2]
    L12_2 = L12_2 / 2
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L10_2 = "Center"
    L9_2 = L9_2(L10_2)
    L10_2 = ""
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = "x"
    L6_2 = L3_2
    L5_2 = L5_2 .. L6_2
    L4_2.caption = L5_2
    L4_2.visible = true
  end
  L4_2 = A1_2.cup
  L4_2 = L4_2.type
  if L4_2 == "challenge" then
    L4_2 = L6_1.challenges
    L4_2 = L4_2.by_id_sorted
    L5_2 = A1_2.cup
    L5_2 = L5_2.challenge_id
    L4_2 = L4_2[L5_2]
    L5_2 = L8_1.is_champion_cup
    L6_2 = L4_2
    L7_2 = A1_2.cup
    L7_2 = L7_2.place
    L8_2 = A1_2.cup
    L8_2 = L8_2.league
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      L6_2 = "guild_cup_champion"
      if L6_2 then
        goto lbl_137
      end
    end
    L6_2 = "guild_cup_"
    L7_2 = A1_2.cup
    L7_2 = L7_2.place
    L6_2 = L6_2 .. L7_2
    ::lbl_137::
    L8_2 = L2_2
    L7_2 = L2_2.findSkinWidget
    L9_2 = "cup_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.challenge
    L8_2 = L8_2[L6_2]
    L7_2.image = L8_2
    L8_2 = L2_2
    L7_2 = L2_2.findSkinWidget
    L9_2 = "league_icon"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.challenge
    L9_2 = "league_"
    L10_2 = A1_2.cup
    L10_2 = L10_2.league
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L7_2.image = L8_2
    L2_2.visible = true
    L7_2 = A1_2.popup
    if L7_2 then
      L7_2 = L4_2.task_id
      L9_2 = L2_2
      L8_2 = L2_2.eventMouseButtonClick
      
      function L10_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
        L0_3 = A1_2.popup
        L1_3 = L0_3
        L0_3 = L0_3.show_on_widget
        L2_3 = L2_2
        L3_3 = L0_1.format
        L4_3 = {}
        L5_3 = TRSTR
        L5_3 = L5_3["challenge.info.popup_text"]
        L6_3 = L5_2
        if L6_3 then
          L6_3 = TRSTR
          L6_3 = L6_3["champion_challenge.task.1.name"]
          if L6_3 then
            goto lbl_21
          end
        end
        L6_3 = TRSTR
        L7_3 = "challenge.task."
        L8_3 = L7_2
        L9_3 = ".name"
        L7_3 = L7_3 .. L8_3 .. L9_3
        L6_3 = L6_3[L7_3]
        ::lbl_21::
        L4_3.challenge_name = L6_3
        L6_3 = TRSTR
        L7_3 = "challenge.league."
        L8_3 = A1_2.cup
        L8_3 = L8_3.league
        L9_3 = ".name"
        L7_3 = L7_3 .. L8_3 .. L9_3
        L6_3 = L6_3[L7_3]
        L4_3.league_name = L6_3
        L6_3 = A1_2.cup
        L6_3 = L6_3.place
        L4_3.place_num = L6_3
        L4_3[1] = L5_3
        L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
      end
      
      L8_2(L9_2, L10_2)
    end
  else
    L4_2 = A1_2.cup
    L4_2 = L4_2.type
    if L4_2 == "boss" then
      L5_2 = L2_2
      L4_2 = L2_2.findSkinWidget
      L6_2 = "cup_icon"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = images
      L5_2 = L5_2.icons
      L6_2 = "cup_boss_"
      L7_2 = A1_2.cup
      L7_2 = L7_2.place
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L4_2.image = L5_2
      L5_2 = L2_2
      L4_2 = L2_2.findSkinWidget
      L6_2 = "league_icon"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = images
      L5_2 = L5_2.icons
      L5_2 = L5_2.challenge
      L6_2 = "league_"
      L7_2 = A1_2.cup
      L7_2 = L7_2.league
      L6_2 = L6_2 .. L7_2
      L5_2 = L5_2[L6_2]
      L4_2.image = L5_2
      L2_2.visible = true
      L4_2 = A1_2.popup
      if L4_2 then
        L5_2 = L2_2
        L4_2 = L2_2.eventMouseButtonClick
        
        function L6_2()
          local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
          L0_3 = A1_2.popup
          L1_3 = L0_3
          L0_3 = L0_3.show_on_widget
          L2_3 = L2_2
          L3_3 = L0_1.format
          L4_3 = {}
          L5_3 = TRSTR
          L5_3 = L5_3["challenge.info.popup_text"]
          L6_3 = TRSTR
          L6_3 = L6_3["guild_boss.name"]
          L4_3.challenge_name = L6_3
          L6_3 = TRSTR
          L7_3 = "challenge.league."
          L8_3 = A1_2.cup
          L8_3 = L8_3.league
          L9_3 = ".name"
          L7_3 = L7_3 .. L8_3 .. L9_3
          L6_3 = L6_3[L7_3]
          L4_3.league_name = L6_3
          L6_3 = A1_2.cup
          L6_3 = L6_3.place
          L4_3.place_num = L6_3
          L4_3[1] = L5_3
          L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
          L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
        end
        
        L4_2(L5_2, L6_2)
      end
    else
      L4_2 = A1_2.cup
      L4_2 = L4_2.type
      if L4_2 == "clanwar" then
        L4_2 = application
        L4_2 = L4_2.resources
        L5_2 = L4_2
        L4_2 = L4_2.GetDelayedImage
        L6_2 = "gamedata/art/clanwars/cup_"
        L7_2 = A1_2.cup
        L7_2 = L7_2.place
        L8_2 = ".nxi"
        L6_2 = L6_2 .. L7_2 .. L8_2
        L4_2 = L4_2(L5_2, L6_2)
        L6_2 = L2_2
        L5_2 = L2_2.findSkinWidget
        L7_2 = "cup_icon"
        L5_2 = L5_2(L6_2, L7_2)
        L5_2.image = L4_2
        L6_2 = L2_2
        L5_2 = L2_2.findSkinWidget
        L7_2 = "league_icon"
        L5_2 = L5_2(L6_2, L7_2)
        L6_2 = images
        L6_2 = L6_2.icons
        L6_2 = L6_2.challenge
        L7_2 = "league_"
        L8_2 = A1_2.cup
        L8_2 = L8_2.league
        L7_2 = L7_2 .. L8_2
        L6_2 = L6_2[L7_2]
        L5_2.image = L6_2
        L2_2.visible = true
        L5_2 = A1_2.popup
        if L5_2 then
          L6_2 = L2_2
          L5_2 = L2_2.eventMouseButtonClick
          
          function L7_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
            L0_3 = A1_2.popup
            L1_3 = L0_3
            L0_3 = L0_3.show_on_widget
            L2_3 = L2_2
            L3_3 = L0_1.format
            L4_3 = {}
            L5_3 = TRSTR
            L5_3 = L5_3["challenge.info.popup_text"]
            L6_3 = TRSTR
            L6_3 = L6_3["clanwar.leave.reward_mail_title"]
            L4_3.challenge_name = L6_3
            L6_3 = TRSTR
            L7_3 = "challenge.league."
            L8_3 = A1_2.cup
            L8_3 = L8_3.league
            L9_3 = ".name"
            L7_3 = L7_3 .. L8_3 .. L9_3
            L6_3 = L6_3[L7_3]
            L4_3.league_name = L6_3
            L6_3 = A1_2.cup
            L6_3 = L6_3.place
            L4_3.place_num = L6_3
            L4_3[1] = L5_3
            L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
            L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
          end
          
          L5_2(L6_2, L7_2)
        end
      else
        L4_2 = A1_2.cup
        L4_2 = L4_2.type
        if L4_2 == "depths_chaos_event" then
          L4_2 = A1_2.cup
          L4_2 = L4_2.reskin
          if not L4_2 or L4_2 == "" then
            return
          end
          L6_2 = L2_2
          L5_2 = L2_2.findSkinWidget
          L7_2 = "cup_icon"
          L5_2 = L5_2(L6_2, L7_2)
          L6_2 = application
          L6_2 = L6_2.resources
          L7_2 = L6_2
          L6_2 = L6_2.GetDelayedImage
          L8_2 = "gamedata/art/depths_chaos_event/"
          L9_2 = L4_2
          L10_2 = "/cup_"
          L11_2 = A1_2.cup
          L11_2 = L11_2.place
          L12_2 = ".nxi"
          L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
          L6_2 = L6_2(L7_2, L8_2)
          L5_2.image = L6_2
          L6_2 = L2_2
          L5_2 = L2_2.findSkinWidget
          L7_2 = "league_icon"
          L5_2 = L5_2(L6_2, L7_2)
          L6_2 = images
          L6_2 = L6_2.icons
          L6_2 = L6_2.challenge
          L7_2 = "league_"
          L8_2 = A1_2.cup
          L8_2 = L8_2.league
          L7_2 = L7_2 .. L8_2
          L6_2 = L6_2[L7_2]
          L5_2.image = L6_2
          L2_2.visible = true
          L5_2 = A1_2.popup
          if L5_2 then
            L6_2 = L2_2
            L5_2 = L2_2.eventMouseButtonClick
            
            function L7_2()
              local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
              L0_3 = TRSTR
              L1_3 = "depths_chaos_event."
              L2_3 = L4_2
              L3_3 = ".cup_title"
              L1_3 = L1_3 .. L2_3 .. L3_3
              L0_3 = L0_3[L1_3]
              L1_3 = A1_2.popup
              L2_3 = L1_3
              L1_3 = L1_3.show_on_widget
              L3_3 = L2_2
              L4_3 = L0_1.format
              L5_3 = {}
              L6_3 = TRSTR
              L6_3 = L6_3["challenge.info.popup_text"]
              L5_3.challenge_name = L0_3
              L7_3 = TRSTR
              L8_3 = "challenge.league."
              L9_3 = A1_2.cup
              L9_3 = L9_3.league
              L10_3 = ".name"
              L8_3 = L8_3 .. L9_3 .. L10_3
              L7_3 = L7_3[L8_3]
              L5_3.league_name = L7_3
              L7_3 = A1_2.cup
              L7_3 = L7_3.place
              L5_3.place_num = L7_3
              L5_3[1] = L6_3
              L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3 = L4_3(L5_3)
              L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
            end
            
            L5_2(L6_2, L7_2)
          end
        else
          L4_2 = A1_2.cup
          L4_2 = L4_2.type
          if L4_2 == "festive" then
            L4_2 = L6_1.festive_event
            L4_2 = L4_2.by_id
            L5_2 = A1_2.cup
            L5_2 = L5_2.challenge_id
            L4_2 = L4_2[L5_2]
            if L4_2 then
              L5_2 = L4_2.reskin
              if L5_2 then
                goto lbl_302
              end
            end
            L5_2 = "halloween"
            ::lbl_302::
            L6_2 = application
            L6_2 = L6_2.resources
            L7_2 = L6_2
            L6_2 = L6_2.GetDelayedImage
            L8_2 = "gamedata/art/festive_event/"
            L9_2 = L5_2
            L10_2 = "/cup_"
            L11_2 = A1_2.cup
            L11_2 = L11_2.place
            L12_2 = ".nxi"
            L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2
            L6_2 = L6_2(L7_2, L8_2)
            L8_2 = L2_2
            L7_2 = L2_2.findSkinWidget
            L9_2 = "cup_icon"
            L7_2 = L7_2(L8_2, L9_2)
            L7_2.image = L6_2
            L8_2 = L2_2
            L7_2 = L2_2.findSkinWidget
            L9_2 = "league_icon"
            L7_2 = L7_2(L8_2, L9_2)
            L8_2 = images
            L8_2 = L8_2.icons
            L8_2 = L8_2.challenge
            L9_2 = "league_"
            L10_2 = A1_2.cup
            L10_2 = L10_2.league
            L9_2 = L9_2 .. L10_2
            L8_2 = L8_2[L9_2]
            L7_2.image = L8_2
            L2_2.visible = true
            L7_2 = A1_2.popup
            if L7_2 then
              L8_2 = L2_2
              L7_2 = L2_2.eventMouseButtonClick
              
              function L9_2()
                local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
                L0_3 = A1_2.popup
                L1_3 = L0_3
                L0_3 = L0_3.show_on_widget
                L2_3 = L2_2
                L3_3 = L0_1.format
                L4_3 = {}
                L5_3 = TRSTR
                L5_3 = L5_3["challenge.info.popup_text"]
                L6_3 = TRSTR
                L7_3 = "festive_event."
                L8_3 = L5_2
                L7_3 = L7_3 .. L8_3
                L6_3 = L6_3[L7_3]
                L4_3.challenge_name = L6_3
                L6_3 = TRSTR
                L7_3 = "challenge.league."
                L8_3 = A1_2.cup
                L8_3 = L8_3.league
                L9_3 = ".name"
                L7_3 = L7_3 .. L8_3 .. L9_3
                L6_3 = L6_3[L7_3]
                L4_3.league_name = L6_3
                L6_3 = A1_2.cup
                L6_3 = L6_3.place
                L4_3.place_num = L6_3
                L4_3[1] = L5_3
                L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3 = L3_3(L4_3)
                L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
              end
              
              L7_2(L8_2, L9_2)
            end
          end
        end
      end
    end
  end
end

L8_1.create_guild_cup_widget = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.isUserString
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.getUserString
    L4_2 = A1_2
    return L2_2(L3_2, L4_2)
  end
  L2_2 = nil
  return L2_2
end

L8_1.get_user_string = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = A0_2
  L5_2 = ""
  L6_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L2_2[1]
  return L3_2
end

L8_1.load_layout = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ""
  if A1_2 and A1_2 ~= "" then
    L3_2 = "_"
    L4_2 = A1_2
    L2_2 = L3_2 .. L4_2
  end
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/cyber/items/"
  L6_2 = A0_2
  L7_2 = L2_2
  L8_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  return L3_2(L4_2, L5_2)
end

L8_1.get_cyber_item_reskin_image = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = ""
  if A1_2 and A1_2 ~= "" then
    L3_2 = "_"
    L4_2 = A1_2
    L2_2 = L3_2 .. L4_2
  end
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/cyber/"
  L6_2 = A0_2
  L7_2 = L2_2
  L8_2 = ".nxi"
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  return L3_2(L4_2, L5_2)
end

L8_1.get_cyber_reskin_image = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A1_2 then
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/treasure/"
    L5_2 = A0_2
    L6_2 = "_"
    L7_2 = A1_2
    L8_2 = ".nxi"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2 .. L8_2
    return L2_2(L3_2, L4_2)
  else
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/treasure/"
    L5_2 = A0_2
    L6_2 = ".nxi"
    L4_2 = L4_2 .. L5_2 .. L6_2
    return L2_2(L3_2, L4_2)
  end
end

L8_1.get_treasure_image = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = A0_2.textSize
  L5_2 = L5_2.width
  L6_2 = A1_2.textSize
  L6_2 = L6_2.width
  if A4_2 then
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L6_2
    L9_2 = A1_2.width
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    L7_2 = math
    L7_2 = L7_2.min
    L8_2 = L5_2
    L9_2 = A1_2.width
    L7_2 = L7_2(L8_2, L9_2)
    L5_2 = L7_2
  end
  L7_2 = L5_2 + L6_2
  L8_2 = A2_2.width
  L7_2 = L7_2 + L8_2
  L8_2 = 0
  if A3_2 > L7_2 then
    L9_2 = math
    L9_2 = L9_2.ceil
    L10_2 = A3_2 - L7_2
    L10_2 = L10_2 / 2
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
  end
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L5_2
  L11_2 = A0_2.height
  L9_2 = L9_2(L10_2, L11_2)
  A0_2.size = L9_2
  L9_2 = MyGUI
  L9_2 = L9_2.IntSize
  L10_2 = L6_2
  L11_2 = A1_2.height
  L9_2 = L9_2(L10_2, L11_2)
  A1_2.size = L9_2
  L9_2 = {}
  L10_2 = L8_2
  L11_2 = A0_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  A0_2.position = L9_2
  L8_2 = L8_2 + L5_2
  L9_2 = {}
  L10_2 = L8_2
  L11_2 = A2_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  A2_2.position = L9_2
  L9_2 = A2_2.width
  L8_2 = L8_2 + L9_2
  L9_2 = {}
  L10_2 = L8_2
  L11_2 = A1_2.top
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  A1_2.position = L9_2
end

L8_1.set_icon_between_text = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  if not A3_2 then
    L4_2 = {}
    A3_2 = L4_2
  end
  L4_2 = A0_2.width
  L5_2 = 0
  L6_2 = 0
  L7_2 = ipairs
  L8_2 = A1_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = L11_2
    L12_2 = L11_2.isTypeOf
    L14_2 = "XButton"
    L12_2 = L12_2(L13_2, L14_2)
    if L12_2 then
    else
      L13_2 = L11_2
      L12_2 = L11_2.isTypeOf
      L14_2 = "TextWidget"
      L12_2 = L12_2(L13_2, L14_2)
      if not L12_2 then
        L13_2 = L11_2
        L12_2 = L11_2.isTypeOf
        L14_2 = "TextBox"
        L12_2 = L12_2(L13_2, L14_2)
        if not L12_2 then
          goto lbl_49
        end
      end
      L12_2 = L11_2.textSize
      L12_2 = L12_2.width
      L14_2 = L11_2
      L13_2 = L11_2.isUserString
      L15_2 = "MaxWidth"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = math
        L13_2 = L13_2.min
        L14_2 = L12_2
        L16_2 = L11_2
        L15_2 = L11_2.getUserString
        L17_2 = "MaxWidth"
        L15_2, L16_2, L17_2 = L15_2(L16_2, L17_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L12_2 = L13_2
      end
      L13_2 = MyGUI
      L13_2 = L13_2.IntSize
      L14_2 = L12_2
      L15_2 = L11_2.height
      L13_2 = L13_2(L14_2, L15_2)
      L11_2.size = L13_2
    end
    ::lbl_49::
    L12_2 = L11_2.width
    L5_2 = L5_2 + L12_2
    L12_2 = A3_2[L10_2]
    if L12_2 then
      L6_2 = L6_2 + 1
    end
  end
  L7_2 = nil
  if not A2_2 then
    L8_2 = math
    L8_2 = L8_2.ceil
    L9_2 = L4_2 - L5_2
    L10_2 = #A1_2
    L10_2 = L10_2 + 1
    L10_2 = L10_2 - L6_2
    L9_2 = L9_2 / L10_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = math
    L8_2 = L8_2.ceil
    L9_2 = L4_2 - L5_2
    L10_2 = #A1_2
    L10_2 = L10_2 - 1
    L10_2 = L10_2 - L6_2
    L10_2 = L10_2 * A2_2
    L9_2 = L9_2 - L10_2
    L9_2 = L9_2 / 2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  end
  if L7_2 < 0 then
    L7_2 = 0
  end
  L8_2 = L7_2
  L9_2 = ipairs
  L10_2 = A1_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = {}
    L15_2 = L8_2
    L16_2 = L13_2.top
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.position = L14_2
    L14_2 = A2_2 or L14_2
    if not A2_2 then
      L14_2 = L7_2
    end
    L15_2 = L13_2.width
    L15_2 = L8_2 + L15_2
    L16_2 = L12_2 + 1
    L16_2 = A3_2[L16_2]
    if L16_2 then
      L16_2 = 0
      if L16_2 then
        goto lbl_107
      end
    end
    L16_2 = L14_2
    ::lbl_107::
    L8_2 = L15_2 + L16_2
  end
end

L8_1.center_widgets_in_container_h = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = require
  L2_2 = "ui.notification_popup"
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.class
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_3 = L2_2.baseclass
    L3_3 = L3_3._setup
    L4_3 = A0_3
    L5_3 = A1_3
    L6_3 = A2_3
    L3_3(L4_3, L5_3, L6_3)
  end
  
  L2_2._setup = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L2_3 = L2_2.baseclass
    L2_3 = L2_3.setup_text
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
    L2_3 = A0_3.widget
    L4_3 = L2_3
    L3_3 = L2_3.findWidget
    L5_3 = "button"
    L3_3 = L3_3(L4_3, L5_3)
    L4_3 = L3_3.visible
    if L4_3 then
      L4_3 = MyGUI
      L4_3 = L4_3.IntSize
      L5_3 = L2_3.width
      L6_3 = L2_3.height
      L6_3 = L6_3 + 30
      L4_3 = L4_3(L5_3, L6_3)
      L2_3.size = L4_3
      L5_3 = L2_3
      L4_3 = L2_3.findWidget
      L6_3 = "content"
      L4_3 = L4_3(L5_3, L6_3)
      L5_3 = MyGUI
      L5_3 = L5_3.IntSize
      L6_3 = L4_3.width
      L7_3 = L4_3.height
      L7_3 = L7_3 - 30
      L5_3 = L5_3(L6_3, L7_3)
      L4_3.size = L5_3
      L5_3 = MyGUI
      L5_3 = L5_3.IntPoint
      L6_3 = L3_3.left
      L7_3 = L4_3.top
      L8_3 = L4_3.height
      L7_3 = L7_3 + L8_3
      L7_3 = L7_3 + 2
      L5_3 = L5_3(L6_3, L7_3)
      L3_3.position = L5_3
    end
  end
  
  L2_2.setup_text = L3_2
  L3_2 = L2_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/common/notification_popup_with_btn.layout"
  L7_2 = ""
  L8_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = {}
  L5_2.resizable = true
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.widget
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "button"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["alert.mechanics_unlock.show"]
  L4_2.caption = L5_2
  L6_2 = L4_2
  L5_2 = L4_2.eventMouseButtonClick
  
  function L7_2()
    local L0_3, L1_3, L2_3
    L0_3 = L3_2
    L1_3 = L0_3
    L0_3 = L0_3.hide
    L0_3(L1_3)
    L0_3 = require
    L1_3 = "window.vip.vip_shop_modal"
    L0_3 = L0_3(L1_3)
    L1_3 = L0_3
    L1_3 = L1_3()
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
  end
  
  L5_2(L6_2, L7_2)
  return L3_2
end

L8_1.create_privileges_popup = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = A0_2.widget
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = 200
  L8_2 = 100
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.size = L6_2
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "content"
  L6_2 = L6_2(L7_2, L8_2)
  if A3_2 then
    L5_2.visible = true
  else
    L5_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.show_on_widget
  L9_2 = A1_2
  L10_2 = A2_2
  L7_2(L8_2, L9_2, L10_2)
end

L8_1.show_privileges_popup = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 < 1 then
    L3_2 = A0_2
    L2_2 = A0_2.changeWidgetSkin
    L4_2 = "nx_item_38x33_text"
    L2_2(L3_2, L4_2)
    L2_2 = MyGUI
    L2_2 = L2_2.IntSize
    L3_2 = A0_2.size
    L3_2 = L3_2.width
    L3_2 = L3_2 * A1_2
    L4_2 = A0_2.size
    L4_2 = L4_2.height
    L4_2 = L4_2 * A1_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.size = L2_2
  end
end

L8_1.scale_item_widget = L18_1
L18_1 = battle
L18_1 = L18_1.BusyIndicator
if L18_1 then
  function L18_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    
    L1_2 = L0_1.new
    L2_2 = {}
    L3_2 = battle
    L3_2 = L3_2.BusyIndicator
    L3_2 = L3_2()
    L4_2 = images
    L4_2 = L4_2.busy
    L4_2 = L4_2.indicator
    L2_2.img = L4_2
    L2_2.r1 = 30
    L2_2.r2 = 40
    L2_2.period = 0.1
    L4_2 = {}
    L5_2 = A0_2.width
    L5_2 = L5_2 / 2
    L6_2 = A0_2.height
    L6_2 = L6_2 / 2
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L2_2.pos = L4_2
    L4_2 = math
    L4_2 = L4_2.min
    L5_2 = A0_2.width
    L6_2 = A0_2.height
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2 / 140
    L2_2.scale = L4_2
    L4_2 = L8_1.get_user_string
    L5_2 = A0_2
    L6_2 = "BusyColor"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L4_2 = "#6DBCE5"
    end
    L2_2.clr = L4_2
    L2_2.appear_time = 0
    L2_2[1] = L3_2
    return L1_2(L2_2)
  end
  
  L8_1.create_busy_scene = L18_1
else
  function L18_1(A0_2)
    local L1_2
    
    L1_2 = nil
    return L1_2
  end
  
  L8_1.create_busy_scene = L18_1
end
L18_1 = {}
L18_1.__index = L18_1

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1.new
  L3_2 = {}
  L4_2 = battle
  L4_2 = L4_2.BusyIndicator
  L4_2 = L4_2()
  L5_2 = images
  L5_2 = L5_2.busy
  L5_2 = L5_2.indicator
  L3_2.img = L5_2
  L3_2.r1 = 30
  L3_2.r2 = 40
  L3_2.period = 0.1
  L5_2 = A0_2.pos
  if not L5_2 then
    L5_2 = {}
    L6_2 = 0
    L7_2 = 0
    L5_2[1] = L6_2
    L5_2[2] = L7_2
  end
  L3_2.pos = L5_2
  L5_2 = A0_2.scale
  if not L5_2 then
    L5_2 = 1
  end
  L3_2.scale = L5_2
  L5_2 = A0_2.color
  if not L5_2 then
    L5_2 = "#6DBCE5"
  end
  L3_2.clr = L5_2
  L3_2.appear_time = 0
  L3_2[1] = L4_2
  return L2_2(L3_2)
end

L18_1.create_busy = L19_1
L19_1 = nx
L19_1 = L19_1.DelayedContainer
if L19_1 then
  L8_1.game_image_widget_name = "DelayedImageWidget"
  
  function L19_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2
    L1_2 = nx
    L1_2 = L1_2.DelayedContainer
    L2_2 = setmetatable
    L3_2 = A0_2
    L4_2 = L18_1
    L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
    return L1_2(L2_2, L3_2, L4_2)
  end
  
  L8_1.create_delayed_container = L19_1
else
  L8_1.game_image_widget_name = "ImageWidget"
  
  function L19_1(A0_2)
    local L1_2
    L1_2 = Sandbox
    L1_2 = L1_2.Container
    return L1_2()
  end
  
  L8_1.create_delayed_container = L19_1
end

function L19_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L4_2 = 0
  L5_2 = 0
  if A1_2 then
    L6_2 = A1_2.Image
    L6_2 = L6_2.TextureW
    L7_2 = A0_2 * 2
    L6_2 = L6_2 + L7_2
    L7_2 = A1_2.Image
    L7_2 = L7_2.TextureH
    L8_2 = A0_2 * 2
    L5_2 = L7_2 + L8_2
    L4_2 = L6_2
  end
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = A0_2
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = 0
  if A2_2 then
    L8_2 = require
    L9_2 = "utils.animation"
    L8_2 = L8_2(L9_2)
    L9_2 = L8_2.apply_skip_attribute
    L10_2 = A2_2.data
    L9_2(L10_2)
    L10_2 = A2_2
    L9_2 = A2_2.calc_bounding_box
    L9_2 = L9_2(L10_2)
    L10_2 = A2_2.container
    L11_2 = L10_2
    L10_2 = L10_2.GetTransformModificator
    L10_2 = L10_2(L11_2)
    L11_2 = Sandbox
    L11_2 = L11_2.Vector2f
    L12_2 = L9_2.x
    L13_2 = L9_2.y
    L11_2 = L11_2(L12_2, L13_2)
    L13_2 = L10_2
    L12_2 = L10_2.Transform
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
    L12_2 = Sandbox
    L12_2 = L12_2.Vector2f
    L13_2 = L9_2.x
    L14_2 = L9_2.w
    L13_2 = L13_2 + L14_2
    L14_2 = L9_2.y
    L15_2 = L9_2.h
    L14_2 = L14_2 + L15_2
    L12_2 = L12_2(L13_2, L14_2)
    L14_2 = L10_2
    L13_2 = L10_2.Transform
    L15_2 = L12_2
    L13_2(L14_2, L15_2)
    L13_2 = L11_2.x
    L9_2.x = L13_2
    L13_2 = L11_2.y
    L9_2.y = L13_2
    L13_2 = L12_2.x
    L14_2 = L11_2.x
    L13_2 = L13_2 - L14_2
    L9_2.w = L13_2
    L13_2 = L12_2.y
    L14_2 = L11_2.y
    L13_2 = L13_2 - L14_2
    L9_2.h = L13_2
    if A3_2 then
      L9_2.x = 0
      L9_2.y = 0
      L13_2 = L12_2.x
      L14_2 = L11_2.x
      L13_2 = L13_2 - L14_2
      L13_2 = L13_2 / A3_2
      L9_2.w = L13_2
      L13_2 = L12_2.y
      L14_2 = L11_2.y
      L13_2 = L13_2 - L14_2
      L13_2 = L13_2 / A3_2
      L9_2.h = L13_2
    end
    L13_2 = L9_2.w
    if 0 < L13_2 then
      L13_2 = L9_2.h
      if 0 < L13_2 then
        L13_2 = L9_2.w
        L14_2 = A0_2 * 2
        L4_2 = L13_2 + L14_2
        L13_2 = L9_2.h
        L14_2 = A0_2 * 2
        L5_2 = L13_2 + L14_2
      end
    end
  end
  L8_2 = nil
  L9_2 = application
  L9_2 = L9_2.resources
  L10_2 = L9_2
  L9_2 = L9_2.CreateRenderTarget
  L11_2 = L4_2
  L12_2 = L5_2
  L13_2 = 1
  L14_2 = true
  L15_2 = false
  L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L10_2 = application
  L10_2 = L10_2.resources
  L11_2 = L10_2
  L10_2 = L10_2.CreateRenderTarget
  L12_2 = L4_2
  L13_2 = L5_2
  L14_2 = 1
  L15_2 = true
  L16_2 = false
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  if not L9_2 or not L10_2 then
    L11_2 = nil
    return L11_2
  end
  L11_2 = L9_2.Texture
  L11_2.Filtered = true
  L11_2 = L10_2.Texture
  L11_2.Filtered = true
  L11_2 = Sandbox
  L11_2 = L11_2.Image
  L12_2 = L9_2.Texture
  L13_2 = 0
  L14_2 = 0
  L15_2 = L4_2
  L16_2 = L5_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Image
  L13_2 = L10_2.Texture
  L14_2 = 0
  L15_2 = 0
  L16_2 = L4_2
  L17_2 = L5_2
  L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L13_2 = 1.2
  L14_2 = math
  L14_2 = L14_2.floor
  L15_2 = A0_2 / L13_2
  L14_2 = L14_2(L15_2)
  L14_2 = L14_2 - 2
  L15_2 = 0
  if A2_2 then
    L16_2 = {}
    L16_2._skeleton = A2_2
    L16_2.passes = 0
    L16_2.time = 0
    
    function L17_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_object_outline
      L4_3 = L9_2
      L5_3 = A2_2.container
      L6_3 = L6_2
      L7_3 = L13_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = application
      L2_3 = L2_3.app
      L3_3 = L2_3
      L2_3 = L2_3.build_outline
      L4_3 = L10_2
      L5_3 = Sandbox
      L5_3 = L5_3.Image
      L6_3 = L9_2.Texture
      L7_3 = 0
      L8_3 = 0
      L9_3 = L4_2
      L10_3 = L5_2
      L5_3 = L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      L6_3 = 0
      L7_3 = L13_2
      L8_3 = true
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
      L2_3 = 1
      L3_3 = L15_2
      L4_3 = 1
      for L5_3 = L2_3, L3_3, L4_3 do
        L6_3 = application
        L6_3 = L6_3.app
        L7_3 = L6_3
        L6_3 = L6_3.build_outline
        L8_3 = L9_2
        L9_3 = Sandbox
        L9_3 = L9_3.Image
        L10_3 = L10_2.Texture
        L11_3 = 0
        L12_3 = 0
        L13_3 = L4_2
        L14_3 = L5_2
        L9_3 = L9_3(L10_3, L11_3, L12_3, L13_3, L14_3)
        L10_3 = 0
        L11_3 = L13_2
        L12_3 = false
        L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3)
        L6_3 = L10_2
        L7_3 = L9_2
        L10_2 = L7_3
        L9_2 = L6_3
      end
      L2_3 = L10_2.Texture
      L12_2.Texture = L2_3
      L2_3 = L7_2
      L2_3 = L2_3 + A1_3
      L7_2 = L2_3
      L2_3 = L7_2
      if 0.1 < L2_3 then
        L2_3 = L15_2
        L3_3 = L14_2
        if L2_3 < L3_3 then
          L2_3 = L15_2
          L2_3 = L2_3 + 1
          L15_2 = L2_3
          L2_3 = L7_2
          L2_3 = L2_3 + 0.1
          L7_2 = L2_3
        end
      end
    end
    
    L16_2.update = L17_2
    
    function L17_2(A0_3, A1_3)
      local L2_3
      L2_3 = 0
      L15_2 = L2_3
      L2_3 = 0
      L7_2 = L2_3
    end
    
    L16_2.start = L17_2
    
    function L17_2(A0_3)
      local L1_3, L2_3
      L1_3 = L9_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
      L1_3 = L10_2
      L2_3 = L1_3
      L1_3 = L1_3.Discard
      L1_3(L2_3)
    end
    
    L16_2.discard = L17_2
    L8_2 = L16_2
    L18_2 = L16_2
    L17_2 = L16_2.update
    L19_2 = 0
    L17_2(L18_2, L19_2)
  else
    L16_2 = application
    L16_2 = L16_2.app
    L17_2 = L16_2
    L16_2 = L16_2.build_object_outline
    L18_2 = L9_2
    L19_2 = A1_2
    L20_2 = L6_2
    L21_2 = L13_2
    L22_2 = true
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L16_2 = application
    L16_2 = L16_2.app
    L17_2 = L16_2
    L16_2 = L16_2.build_outline
    L18_2 = L10_2
    L19_2 = L11_2
    L20_2 = 0
    L21_2 = L13_2
    L22_2 = true
    L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
    L16_2 = application
    L16_2 = L16_2.thread
    L17_2 = L16_2
    L16_2 = L16_2.AddThread
    
    function L18_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L0_3 = 1
      L1_3 = L14_2
      L2_3 = 1
      for L3_3 = L0_3, L1_3, L2_3 do
        L4_3 = coroutine
        L4_3 = L4_3.yield
        L4_3()
        L4_3 = application
        L4_3 = L4_3.app
        L5_3 = L4_3
        L4_3 = L4_3.build_outline
        L6_3 = L9_2
        L7_3 = L12_2
        L8_3 = 0
        L9_3 = L13_2
        L10_3 = false
        L4_3(L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
        L4_3 = L10_2
        L5_3 = L9_2
        L10_2 = L5_3
        L9_2 = L4_3
        L4_3 = L12_2
        L5_3 = L11_2
        L12_2 = L5_3
        L11_2 = L4_3
      end
      L0_3 = L9_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
      L0_3 = L10_2
      L1_3 = L0_3
      L0_3 = L0_3.Discard
      L0_3(L1_3)
    end
    
    L16_2(L17_2, L18_2)
  end
  L16_2 = require
  L17_2 = "client.utils"
  L16_2 = L16_2(L17_2)
  L17_2 = Sandbox
  L17_2 = L17_2.Container
  L17_2 = L17_2()
  L19_2 = L17_2
  L18_2 = L17_2.GetColorModificator
  L18_2 = L18_2(L19_2)
  L19_2 = L16_2.colors
  L19_2 = L19_2.selection
  L18_2.Color = L19_2
  L19_2 = L17_2
  L18_2 = L17_2.AddObject
  L20_2 = L0_1.new
  L21_2 = {}
  L22_2 = Sandbox
  L22_2 = L22_2.Sprite
  L22_2 = L22_2()
  L21_2.Image = L12_2
  L21_2[1] = L22_2
  L20_2, L21_2, L22_2 = L20_2(L21_2)
  L18_2(L19_2, L20_2, L21_2, L22_2)
  L17_2.Visible = false
  L18_2 = L17_2
  L19_2 = L8_2
  return L18_2, L19_2
end

L8_1.create_hover = L19_1

function L19_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2
  L5_2 = L8_1.create_hover
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2, L6_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    return
  end
  L8_2 = A2_2
  L7_2 = A2_2.eventMouseMove
  
  function L9_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    L3_3 = L5_2.Visible
    if not L3_3 then
      L3_3 = L6_2
      if L3_3 then
        L3_3 = L6_2
        L4_3 = L3_3
        L3_3 = L3_3.start
        L3_3(L4_3)
      end
      L5_2.Visible = true
    end
  end
  
  L7_2(L8_2, L9_2)
  L8_2 = A2_2
  L7_2 = A2_2.eventMouseLostFocus
  
  function L9_2(A0_3)
    local L1_3
    L1_3 = L5_2.Visible
    if L1_3 then
      L5_2.Visible = false
    end
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = L5_2
  L8_2 = L6_2
  return L7_2, L8_2
end

L8_1.setup_hover_with_outline = L19_1
return L8_1
