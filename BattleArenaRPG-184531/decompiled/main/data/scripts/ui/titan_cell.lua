local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "client.config"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.unit_utils"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = L0_1.class
L10_1 = L10_1()
L11_1 = L5_1.set_alive
L10_1.set_alive = L11_1
L11_1 = L5_1.get_mp_progress
L10_1.get_mp_progress = L11_1
L11_1 = L5_1.get_hp_progress
L10_1.get_hp_progress = L11_1
L11_1 = "#969696"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L4_2 = A0_2
  L3_2 = A0_2.getUserString
  L5_2 = "StarsSkin"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.getUserString
  L6_2 = "StarsSize"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = string
  L5_2 = L5_2.match
  L6_2 = L4_2
  L7_2 = "(%d+) (%d+)"
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = tonumber
  L9_2 = L5_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 * A2_2
  L7_2 = L7_2(L8_2)
  L5_2 = L7_2
  L7_2 = math
  L7_2 = L7_2.floor
  L8_2 = tonumber
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2 * A2_2
  L7_2 = L7_2(L8_2)
  L6_2 = L7_2
  L7_2 = 1
  L8_2 = L6_1.gui_show_stars
  L8_2 = L8_2.titan_max
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A0_2
    L11_2 = A0_2.findWidget
    L13_2 = "star_"
    L14_2 = L10_2
    L13_2 = L13_2 .. L14_2
    L11_2 = L11_2(L12_2, L13_2)
    if L11_2 then
      L12_2 = MyGUI
      L12_2 = L12_2.Gui
      L12_2 = L12_2.getInstancePtr
      L12_2 = L12_2()
      L13_2 = L12_2
      L12_2 = L12_2.destroyWidget
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = 1
  L8_2 = L1_1.titan_stars_count_in_level
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L9_2 = 1
  for L10_2 = L7_2, L8_2, L9_2 do
    L12_2 = A0_2
    L11_2 = A0_2.createWidget
    L13_2 = "Widget"
    L14_2 = L3_2
    L15_2 = MyGUI
    L15_2 = L15_2.IntCoord
    L16_2 = 0
    L17_2 = A0_2.height
    L17_2 = L17_2 - L6_2
    L18_2 = L5_2
    L19_2 = L6_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L16_2 = MyGUI
    L16_2 = L16_2.Align
    L16_2 = L16_2()
    L17_2 = "star_"
    L18_2 = L10_2
    L17_2 = L17_2 .. L18_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    L11_2.inheritsPick = true
    L11_2.inheritsState = true
  end
end

function L13_1(A0_2)
  local L1_2
  L1_2 = L6_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L6_1.gui_show_stars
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

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = nil
  L3_2 = L1_1.get_stars_level
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 == 3 then
    if A1_2 then
      L4_2 = "nx_common_hero_up_gold_star"
      if L4_2 then
        goto lbl_13
        L2_2 = L4_2 or L2_2
      end
    end
    L2_2 = "nx_common_item_up_gold_star"
    ::lbl_13::
  elseif L3_2 == 2 then
    if A1_2 then
      L4_2 = "nx_common_hero_upgrade_star"
      if L4_2 then
        goto lbl_22
        L2_2 = L4_2 or L2_2
      end
    end
    L2_2 = "nx_common_item_upgrade_star"
    ::lbl_22::
  else
    if A1_2 then
      L4_2 = "nx_common_hero_star"
      if L4_2 then
        goto lbl_29
        L2_2 = L4_2 or L2_2
      end
    end
    L2_2 = "nx_common_item_star"
  end
  ::lbl_29::
  return L2_2
end

L10_1.choose_stars_skin = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "hero_stars"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.findSkinWidget
    L7_2 = "hero_stars"
    L5_2 = L5_2(L6_2, L7_2)
  end
  if L5_2 then
    L6_2 = A1_2.stars
    if L6_2 then
      L5_2.visible = true
      L6_2 = L10_1.choose_stars_skin
      L7_2 = A1_2.stars
      L8_2 = A4_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L5_2
      L7_2 = L5_2.setUserString
      L9_2 = "StarsSkin"
      L10_2 = L6_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L13_1
      L8_2 = A1_2.stars
      L7_2 = L7_2(L8_2)
      L8_2 = L12_1
      L9_2 = L5_2
      L10_2 = A1_2.stars
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = L1_1.titan_stars_count_in_level
      L9_2 = A1_2.stars
      L8_2, L9_2 = L8_2(L9_2)
      L10_2 = assert
      L12_2 = L5_2
      L11_2 = L5_2.findWidget
      L13_2 = "star_1"
      L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L11_2(L12_2, L13_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
      L11_2 = nil
      L13_2 = L5_2
      L12_2 = L5_2.isUserString
      L14_2 = "StarsStep"
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L12_2 = math
        L12_2 = L12_2.floor
        L13_2 = tonumber
        L15_2 = L5_2
        L14_2 = L5_2.getUserString
        L16_2 = "StarsStep"
        L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L14_2(L15_2, L16_2)
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
        L13_2 = L7_2 * L13_2
        L12_2 = L12_2(L13_2)
        L11_2 = L12_2
      else
        L12_2 = L5_2.width
        L13_2 = L10_2.width
        L13_2 = 5 * L13_2
        L12_2 = L12_2 - L13_2
        L12_2 = L12_2 / 4
        if 0 <= L12_2 then
          L13_2 = math
          L13_2 = L13_2.floor
          L14_2 = L5_2.width
          L15_2 = L10_2.width
          L14_2 = L14_2 - L15_2
          L14_2 = L14_2 / 4
          L13_2 = L13_2(L14_2)
          L11_2 = L13_2
        else
          L13_2 = math
          L13_2 = L13_2.ceil
          L14_2 = -L12_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
          L13_2 = L10_2.width
          L11_2 = L13_2 - L12_2
        end
      end
      L12_2 = L8_2 or L12_2
      if not A3_2 or not L8_2 then
        L12_2 = L1_1.titan_stars_in_level
        L13_2 = A1_2.stars
        L12_2 = L12_2(L13_2)
      end
      L13_2 = math
      L13_2 = L13_2.floor
      L14_2 = L5_2.width
      L15_2 = L10_2.width
      L16_2 = L12_2 - 1
      L16_2 = L16_2 * L11_2
      L15_2 = L15_2 + L16_2
      L14_2 = L14_2 - L15_2
      L14_2 = L14_2 / 2
      L13_2 = L13_2(L14_2)
      L14_2 = 1
      L15_2 = L8_2
      L16_2 = 1
      for L17_2 = L14_2, L15_2, L16_2 do
        L19_2 = L5_2
        L18_2 = L5_2.findWidget
        L20_2 = "star_"
        L21_2 = L17_2
        L20_2 = L20_2 .. L21_2
        L18_2 = L18_2(L19_2, L20_2)
        L19_2 = L1_1.titan_stars_in_level
        L20_2 = A1_2.stars
        L19_2 = L19_2(L20_2)
        if L17_2 <= L19_2 or A3_2 then
          L19_2 = L18_2.position
          L19_2.left = L13_2
          L18_2.position = L19_2
          L18_2.visible = true
          L20_2 = not A2_2
          L18_2.enabled = L20_2
          L13_2 = L13_2 + L11_2
        else
          L18_2.visible = false
        end
      end
    else
      L5_2.visible = false
    end
  end
end

L10_1.fill_stars = L14_1
L14_1 = {}
L14_1.use = "nx_common_green_dot"
L14_1.get = "nx_common_blue_dot"
L14_1.lvl = "nx_common_yellow_dot"
L14_1.red = "nx_common_red_dot"

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = A2_2.disabled
  L4_2 = A2_2.mirror
  L5_2 = A2_2.frame_color
  if not L5_2 then
    L5_2 = L1_1.titan_rank_to_color
    L6_2 = A1_2.rank
    L5_2 = L5_2(L6_2)
  end
  L6_2 = A1_2.def
  if not L6_2 then
    L7_2 = L2_1.units
    L7_2 = L7_2.by_id
    L8_2 = A1_2.id
    L6_2 = L7_2[L8_2]
  end
  L7_2 = L2_1
  L8_2 = L7_2
  L7_2 = L7_2.get_unit_icon
  L9_2 = L6_2.id
  L10_2 = L9_1.instance
  L11_2 = L10_2
  L10_2 = L10_2.server_time
  L10_2 = L10_2(L11_2)
  L11_2 = A1_2.active_skin
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L8_2 = application
  L8_2 = L8_2.resources
  L9_2 = L8_2
  L8_2 = L8_2.GetImage
  L10_2 = "gamedata/art/avatar/"
  L11_2 = L7_2
  L12_2 = ".jpg"
  L10_2 = L10_2 .. L11_2 .. L12_2
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = {}
    L10_2 = math
    L10_2 = L10_2.abs
    L11_2 = math
    L11_2 = L11_2.min
    L12_2 = 0
    L13_2 = L8_2.TextureH
    L14_2 = L8_2.TextureW
    L13_2 = L13_2 - L14_2
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
    L11_2 = math
    L11_2 = L11_2.max
    L12_2 = 0
    L13_2 = L8_2.TextureH
    L14_2 = L8_2.TextureW
    L13_2 = L13_2 - L14_2
    L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L11_2(L12_2, L13_2)
    L9_2[1] = L10_2
    L9_2[2] = L11_2
    L9_2[3] = L12_2
    L9_2[4] = L13_2
    L9_2[5] = L14_2
    L9_2[6] = L15_2
    L9_2[7] = L16_2
    L9_2[8] = L17_2
    L9_2[9] = L18_2
    L11_2 = L8_2
    L10_2 = L8_2.SetTextureRect
    L12_2 = L8_2.TextureX
    L13_2 = L9_2[1]
    L13_2 = L13_2 / 2
    L12_2 = L12_2 + L13_2
    L13_2 = L8_2.TextureY
    L14_2 = L9_2[2]
    L14_2 = L14_2 / 2
    L13_2 = L13_2 + L14_2
    L14_2 = L8_2.TextureW
    L15_2 = L9_2[1]
    L14_2 = L14_2 - L15_2
    L15_2 = L8_2.TextureH
    L16_2 = L9_2[2]
    L15_2 = L15_2 - L16_2
    L10_2(L11_2, L12_2, L13_2, L14_2, L15_2)
  end
  if L8_2 then
    L9_2 = L8_2.Texture
    if L9_2 then
      L9_2 = L8_2.Texture
      L9_2.Filtered = true
    end
  end
  if L8_2 and L4_2 then
    L9_2 = L4_1.image_mirror
    L10_2 = L8_2
    L9_2(L10_2)
  end
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "hero_icon"
  L9_2 = L9_2(L10_2, L11_2)
  if not L9_2 then
    L10_2 = A0_2
    L9_2 = A0_2.findSkinWidget
    L11_2 = "hero_icon"
    L9_2 = L9_2(L10_2, L11_2)
  end
  L11_2 = L9_2
  L10_2 = L9_2.isTypeOf
  L12_2 = "ImageWidgetBase"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L9_2.image = L8_2
  end
  L10_2 = L0_1.iif
  L11_2 = L3_2
  L12_2 = "#808080"
  L13_2 = "#ffffff"
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L9_2.colour = L10_2
  if L3_2 then
    L11_2 = Sandbox
    L11_2 = L11_2.Color
    L12_2 = L5_2
    L11_2 = L11_2(L12_2)
    L11_2 = L11_2 * 0.5
    L13_2 = L11_2
    L12_2 = L11_2.ToStringRGB
    L12_2 = L12_2(L13_2)
    L5_2 = L12_2
  end
  L11_2 = A2_2.shader
  if not L11_2 then
    L11_2 = A2_2.reset_shader
    if not L11_2 then
      goto lbl_125
    end
  end
  L11_2 = A2_2.shader
  L9_2.shader = L11_2
  ::lbl_125::
  L12_2 = L9_2
  L11_2 = L9_2.findSkinWidget
  L13_2 = "hero_frame"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    L11_2.colour = L5_2
    L12_2 = not L3_2
    L11_2.enabled = L12_2
  end
  L13_2 = A0_2
  L12_2 = A0_2.findWidget
  L14_2 = "level_icon"
  L12_2 = L12_2(L13_2, L14_2)
  if not L12_2 then
    L13_2 = A0_2
    L12_2 = A0_2.findSkinWidget
    L14_2 = "level_icon"
    L12_2 = L12_2(L13_2, L14_2)
  end
  if L12_2 then
    L13_2 = not L3_2
    L12_2.enabled = L13_2
    L13_2 = A1_2.level
    if L13_2 then
      L12_2.visible = true
      L14_2 = L12_2
      L13_2 = L12_2.findWidget
      L15_2 = "level_tb"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L14_2 = tostring
        L15_2 = A1_2.level
        L14_2 = L14_2(L15_2)
        L13_2.caption = L14_2
      else
        L14_2 = tostring
        L15_2 = A1_2.level
        L14_2 = L14_2(L15_2)
        L12_2.caption = L14_2
      end
    else
      L12_2.visible = false
    end
  end
  L13_2 = L10_1.fill_stars
  L14_2 = A0_2
  L15_2 = A1_2
  L16_2 = L3_2
  L17_2 = false
  L18_2 = true
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
end

L10_1.fill_layout = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L10_1.fill_layout
  L3_2 = A0_2
  L4_2 = {}
  L4_2.id = A1_2
  L4_2.rank = 1
  L4_2.level = 1
  L5_2 = L2_1.units
  L5_2 = L5_2.by_id
  L5_2 = L5_2[A1_2]
  L5_2 = L5_2.initial_stars
  L4_2.stars = L5_2
  L2_2(L3_2, L4_2)
  L2_2 = L7_1.is_premium
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = L1_1.get_legend_hero_color
    L2_2 = L2_2()
    L4_2 = A0_2
    L3_2 = A0_2.findWidget
    L5_2 = "hero_icon"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.findSkinWidget
      L5_2 = "hero_icon"
      L3_2 = L3_2(L4_2, L5_2)
    end
    L5_2 = L3_2
    L4_2 = L3_2.findSkinWidget
    L6_2 = "hero_frame"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2.colour = L2_2
    end
  end
end

L10_1.fill_reward = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = L9_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.titans
  L4_2 = ipairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = L8_2.id
    L11_2 = L3_2[L11_2]
    L12_2 = L11_2
    L11_2 = L11_2.dump
    L11_2, L12_2 = L11_2(L12_2)
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = {}
  L4_2.items = L2_2
  
  function L5_2(A0_3)
    local L1_3
    L1_3 = A0_3.items
    L1_3 = #L1_3
    return L1_3
  end
  
  L4_2.getItemsCount = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.items
    L3_3 = A1_3 + 1
    L2_3 = L2_3[L3_3]
    return L2_3
  end
  
  L4_2.getItemData = L5_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L3_3 = A1_3
    L2_3 = A1_3.createWidget
    L4_3 = "Widget"
    L5_3 = "PanelEmpty"
    L6_3 = MyGUI
    L6_3 = L6_3.IntCoord
    L7_3 = 2
    L8_3 = 2
    L9_3 = 54
    L10_3 = 50
    L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3)
    L7_3 = MyGUI
    L7_3 = L7_3.Align
    L7_3 = L7_3()
    L8_3 = "hero_cell_root"
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3)
    L3_3 = MyGUI
    L3_3 = L3_3.LayoutManager
    L3_3 = L3_3.getInstancePtr
    L3_3 = L3_3()
    L4_3 = L3_3
    L3_3 = L3_3.loadLayout
    L5_3 = "ui/titans/titan_mini.layout"
    L6_3 = ""
    L7_3 = L2_3
    L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
    L4_3 = assert
    L5_3 = L3_3[1]
    L4_3 = L4_3(L5_3)
    return L4_3
  end
  
  L4_2.createWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3, A3_3)
    local L4_3, L5_3, L6_3, L7_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = L10_1.fill_layout
    L6_3 = A1_3
    L5_3 = A1_3.findWidget
    L7_3 = "hero_cell"
    L5_3 = L5_3(L6_3, L7_3)
    L6_3 = A2_3
    L4_3(L5_3, L6_3)
  end
  
  L4_2.updateWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
  end
  
  L4_2.onItemClick = L5_2
  A0_2.delegate = L4_2
end

L10_1.fill_titans = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if 5 < A1_2 then
    L2_2 = A0_2 - 5
    L3_2 = A1_2 - 5
    return L2_2, L3_2
  else
    L2_2 = math
    L2_2 = L2_2.min
    L3_2 = A0_2
    L4_2 = 5
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A1_2
    return L2_2, L3_2
  end
end

L10_1.path_titan_item_show_stars = L15_1

function L15_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  if A0_2 then
    L5_2 = A0_2
    L4_2 = A0_2.destroyAllChilds
    L4_2(L5_2)
    L4_2 = L10_1.choose_stars_skin
    L5_2 = A1_2.star
    L6_2 = nil
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L13_1
    L6_2 = A1_2.star
    L5_2 = L5_2(L6_2)
    L7_2 = A0_2
    L6_2 = A0_2.getUserString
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
    L9_2 = A1_2.max_stars
    L10_2 = A1_2.star
    L11_2 = 0
    L12_2 = 0
    L13_2 = L10_1.path_titan_item_show_stars
    L14_2 = L9_2
    L15_2 = L10_2
    L13_2, L14_2 = L13_2(L14_2, L15_2)
    L15_2 = A0_2.width
    L16_2 = L13_2 * L7_2
    L15_2 = L15_2 - L16_2
    L17_2 = A0_2
    L16_2 = A0_2.isUserString
    L18_2 = "StarsStep"
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = tonumber
      L19_2 = A0_2
      L18_2 = A0_2.getUserString
      L20_2 = "StarsStep"
      L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2 = L18_2(L19_2, L20_2)
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2)
      L17_2 = L5_2 * L17_2
      L16_2 = L16_2(L17_2)
      L12_2 = L16_2
      L16_2 = L13_2 - 1
      L16_2 = L12_2 * L16_2
      L16_2 = L15_2 - L16_2
      L11_2 = L16_2 / 2
    elseif 0 <= L15_2 then
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = L7_2 * 0.5
      L16_2 = L16_2(L17_2)
      L12_2 = -L16_2
      L16_2 = L13_2 - 1
      L16_2 = L12_2 * L16_2
      L16_2 = L15_2 - L16_2
      L11_2 = L16_2 / 2
      L12_2 = L12_2 + L7_2
    else
      L16_2 = math
      L16_2 = L16_2.ceil
      L17_2 = -L15_2
      L18_2 = L13_2 - 1
      L17_2 = L17_2 / L18_2
      L16_2 = L16_2(L17_2)
      L12_2 = L7_2 - L16_2
      L11_2 = 0
    end
    L16_2 = L13_2 - 1
    L16_2 = L16_2 * L12_2
    L11_2 = L11_2 + L16_2
    L16_2 = L13_2
    L17_2 = 1
    L18_2 = -1
    for L19_2 = L16_2, L17_2, L18_2 do
      L21_2 = A0_2
      L20_2 = A0_2.createWidget
      L22_2 = "Widget"
      L23_2 = L4_2
      L24_2 = MyGUI
      L24_2 = L24_2.IntCoord
      L25_2 = L11_2
      L26_2 = 0
      L27_2 = L7_2
      L28_2 = L8_2
      L24_2 = L24_2(L25_2, L26_2, L27_2, L28_2)
      L25_2 = MyGUI
      L25_2 = L25_2.Align
      L25_2 = L25_2()
      L26_2 = "star_"
      L27_2 = L19_2
      L26_2 = L26_2 .. L27_2
      L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2)
      L20_2.inheritsPick = true
      L21_2 = L14_2 >= L19_2
      L20_2.enabled = L21_2
      L11_2 = L11_2 - L12_2
    end
  end
end

L10_1.fill_item_stars = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L2_2 = A1_2.id
  L3_2 = L2_1.titans_items
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L5_2 = A0_2
  L4_2 = A0_2.isTypeOf
  L6_2 = "ItemWidget"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = A0_2 or L4_2
  if not L4_2 or not A0_2 then
    L5_2 = A0_2
    L4_2 = A0_2.findSkinWidget
    L6_2 = "item_container"
    L4_2 = L4_2(L5_2, L6_2)
  end
  L4_2.is_stone = false
  L5_2 = "gamedata/art/item_icon/"
  L6_2 = L3_2.icon
  L7_2 = ".jpg"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.debug
    L8_2 = "not found item icon"
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
    L7_2 = images
    L7_2 = L7_2.item_stub
    L6_2 = L7_2 or L6_2
    if not L7_2 then
      L7_2 = Sandbox
      L7_2 = L7_2.Image
      L8_2 = nil
      L7_2 = L7_2(L8_2)
      L6_2 = L7_2
    end
  else
    L7_2 = L6_2.Texture
    if L7_2 then
      L7_2 = L6_2.Texture
      L7_2.Filtered = true
    end
  end
  L4_2.image = L6_2
  L7_2 = L1_1.quality_to_color
  L8_2 = L3_2.quality
  L7_2 = L7_2(L8_2)
  L4_2.frame_color = L7_2
  L7_2 = A1_2.level
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = A1_2.star
  if not L8_2 then
    L8_2 = 0
  end
  L9_2 = A1_2.max_stars
  if not L9_2 then
    L9_2 = 0
  end
  L11_2 = A0_2
  L10_2 = A0_2.findSkinWidget
  L12_2 = "level_slot"
  L10_2 = L10_2(L11_2, L12_2)
  if 0 < L7_2 then
    L4_2.shader = nil
    L4_2.item_color = "#ffffff"
    if L10_2 then
      L10_2.visible = true
      L12_2 = L10_2
      L11_2 = L10_2.findWidget
      L13_2 = "level_icon"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = TRSTR
      L14_2 = L14_2["titans_item.level_format"]
      L13_2.level = L7_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L11_2.caption = L12_2
    end
  else
    L11_2 = shaders
    L11_2 = L11_2.grayscaled
    L4_2.shader = L11_2
    L4_2.item_color = "#969696"
    if L10_2 then
      L10_2.visible = false
    end
  end
  L12_2 = A0_2
  L11_2 = A0_2.findSkinWidget
  L13_2 = "item_stars"
  L11_2 = L11_2(L12_2, L13_2)
  if L11_2 then
    if 0 < L9_2 then
      L11_2.visible = true
      L12_2 = L10_1.fill_item_stars
      L13_2 = L11_2
      L14_2 = A1_2
      L15_2 = nil
      L16_2 = nil
      L12_2(L13_2, L14_2, L15_2, L16_2)
    else
      L11_2.visible = false
    end
  end
end

L10_1.fill_item_slot = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L5_1.set_dead
  L3_2 = A0_2
  L2_2(L3_2)
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.findSkinWidget
    L4_2 = "died"
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.findWidget
      L4_2 = "died"
      L2_2 = L2_2(L3_2, L4_2)
    end
    if L2_2 then
      L2_2.caption = A1_2
    end
  end
end

L10_1.set_dead = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "died"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.findWidget
    L4_2 = "died"
    L2_2 = L2_2(L3_2, L4_2)
  end
  L2_2.enabled = false
  L2_2.visible = A1_2
end

L10_1.set_dead_visible = L15_1
L15_1 = nil

function L16_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = {}
  L1_2 = L3_1.item_category_types
  L1_2 = L1_2.titan_soul_stone
  L0_2[L1_2] = "icon_titan_stone"
  L1_2 = L3_1.item_category_types
  L1_2 = L1_2.titan_fragment
  L0_2[L1_2] = "icon_fragment"
  L1_2 = {}
  L1_2._defaults = L0_2
  L15_1 = L1_2
  L1_2 = setmetatable
  L2_2 = L15_1
  L3_2 = {}
  
  function L4_2(A0_3, A1_3)
    local L2_3
    if A1_3 == "legend" then
      L2_3 = "icon_legend_titan_stone"
      return L2_3
    end
    if A1_3 == "unic" then
      L2_3 = "icon_legend_titan_stone"
      return L2_3
    end
    L2_3 = L15_1._defaults
    L2_3 = L2_3[A1_3]
    return L2_3
  end
  
  L3_2.__index = L4_2
  L1_2(L2_2, L3_2)
end

function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = L1_2
  L1_2 = L1_2.get_titan_with_stone
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L7_1.is_premium
    L3_2 = L1_2.id
    L2_2, L3_2 = L2_2(L3_2)
    L4_2 = L3_2 or L4_2
    if not L2_2 or not L3_2 then
      L4_2 = nil
    end
    return L4_2
  end
  L2_2 = nil
  return L2_2
end

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2
  L3_2 = L15_1
  if not L3_2 then
    L3_2 = L16_1
    L3_2()
  end
  L3_2 = {}
  L4_2 = nil
  L5_2 = nil
  L6_2 = type
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  if L6_2 == "number" then
    L3_2.id = A1_2
  else
    L3_2 = A1_2
    L4_2 = A1_2.level
    L5_2 = A1_2.max_level
  end
  L6_2 = L3_2.def
  if not L6_2 then
    L6_2 = L2_1.titans_items
    L6_2 = L6_2.by_id
    L7_2 = L3_2.id
    L6_2 = L6_2[L7_2]
  end
  if not L6_2 then
    L7_2 = log
    L7_2 = L7_2.error
    L8_2 = "not found def for item"
    L9_2 = L3_2.id
    L10_2 = type
    L11_2 = L3_2.id
    L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2 = L10_2(L11_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.isTypeOf
  L9_2 = "ItemWidget"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2 = A0_2 or L7_2
  if not L7_2 or not A0_2 then
    L8_2 = A0_2
    L7_2 = A0_2.findSkinWidget
    L9_2 = "item_container"
    L7_2 = L7_2(L8_2, L9_2)
  end
  L8_2 = L6_2 or L8_2
  if L6_2 then
    L8_2 = L6_2.category
    L9_2 = L3_1.item_category_types
    L9_2 = L9_2.titan_soul_stone
    L8_2 = L8_2 == L9_2
  end
  L9_2 = L8_2 or L9_2
  if L8_2 then
    L9_2 = L17_1
    L10_2 = L6_2.id
    L9_2 = L9_2(L10_2)
  end
  L10_2 = L1_1.get_legend_hero_color
  L10_2 = L10_2()
  L7_2.is_stone = L8_2
  L11_2 = L3_2.image
  if not L11_2 then
    L11_2 = L1_1.get_item_icon
    L12_2 = L6_2
    L11_2 = L11_2(L12_2)
  end
  L7_2.image = L11_2
  if A2_2 then
    L11_2 = shaders
    L11_2 = L11_2.grayscaled
    L7_2.shader = L11_2
    L11_2 = L11_1
    L7_2.item_color = L11_2
    L11_2 = L11_1
    L7_2.frame_color = L11_2
  else
    L7_2.shader = nil
    L7_2.item_color = "#ffffff"
    L11_2 = L10_2 or L11_2
    if not L9_2 or not L10_2 then
      L11_2 = L1_1.quality_to_color
      L12_2 = L6_2.quality
      L11_2 = L11_2(L12_2)
    end
    L7_2.frame_color = L11_2
  end
  L12_2 = A0_2
  L11_2 = A0_2.findWidget
  L13_2 = "stone_icon"
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L12_2 = A0_2
    L11_2 = A0_2.findSkinWidget
    L13_2 = "type"
    L11_2 = L11_2(L12_2, L13_2)
  end
  if L11_2 and L6_2 then
    L12_2 = L9_2 or L12_2
    if not L9_2 then
      L12_2 = L6_2.category
    end
    L13_2 = L15_1[L12_2]
    if L13_2 then
      L14_2 = images
      L14_2 = L14_2.icons
      L14_2 = L14_2.loot
      L14_2 = L14_2[L13_2]
      L11_2.image = L14_2
      if A2_2 then
        L14_2 = shaders
        L14_2 = L14_2.grayscaled_s
        if L14_2 then
          goto lbl_120
        end
      end
      L14_2 = nil
      ::lbl_120::
      L11_2.shader = L14_2
    else
      L11_2.image = nil
    end
  end
  L13_2 = A0_2
  L12_2 = A0_2.setUserString
  L14_2 = "drop_to"
  L15_2 = "titans"
  L12_2(L13_2, L14_2, L15_2)
  L13_2 = A0_2
  L12_2 = A0_2.findSkinWidget
  L14_2 = "legend_stone_frame"
  L12_2 = L12_2(L13_2, L14_2)
  if L12_2 then
    if L9_2 and not A2_2 then
      L12_2.visible = true
      L14_2 = A0_2
      L13_2 = A0_2.findSkinWidget
      L15_2 = "stone_frame"
      L13_2 = L13_2(L14_2, L15_2)
      L13_2.visible = false
    else
      L12_2.visible = false
    end
  end
  L14_2 = A0_2
  L13_2 = A0_2.findSkinWidget
  L15_2 = "item_stars"
  L13_2 = L13_2(L14_2, L15_2)
  if L13_2 then
    if L4_2 and L5_2 then
      L13_2.visible = true
      L15_2 = L13_2
      L14_2 = L13_2.findWidget
      L16_2 = "star_1"
      L14_2 = L14_2(L15_2, L16_2)
      if not L14_2 then
        L16_2 = L13_2
        L15_2 = L13_2.findWidget
        L17_2 = "star_1"
        L15_2 = L15_2(L16_2, L17_2)
        L14_2 = L15_2
      end
      L15_2 = math
      L15_2 = L15_2.floor
      L16_2 = L13_2.width
      L17_2 = L14_2.width
      L16_2 = L16_2 - L17_2
      L16_2 = L16_2 / 4
      L15_2 = L15_2(L16_2)
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = L13_2.width
      L18_2 = L14_2.width
      L19_2 = L5_2 - 1
      L19_2 = L19_2 * L15_2
      L18_2 = L18_2 + L19_2
      L17_2 = L17_2 - L18_2
      L17_2 = L17_2 / 2
      L16_2 = L16_2(L17_2)
      L17_2 = 1
      L18_2 = L5_2
      L19_2 = 1
      for L20_2 = L17_2, L18_2, L19_2 do
        L22_2 = L13_2
        L21_2 = L13_2.findWidget
        L23_2 = "star_"
        L24_2 = L20_2
        L23_2 = L23_2 .. L24_2
        L21_2 = L21_2(L22_2, L23_2)
        L22_2 = L21_2.position
        L22_2.left = L16_2
        L21_2.position = L22_2
        L21_2.visible = true
        L23_2 = L4_2 >= L20_2
        L21_2.enabled = L23_2
        L16_2 = L16_2 + L15_2
      end
      L17_2 = L5_2 + 1
      L18_2 = 5
      L19_2 = 1
      for L20_2 = L17_2, L18_2, L19_2 do
        L22_2 = L13_2
        L21_2 = L13_2.findWidget
        L23_2 = "star_"
        L24_2 = L20_2
        L23_2 = L23_2 .. L24_2
        L21_2 = L21_2(L22_2, L23_2)
        L21_2.visible = false
      end
    else
      L13_2.visible = false
    end
  end
  L15_2 = A0_2
  L14_2 = A0_2.findSkinWidget
  L16_2 = "notification"
  L14_2 = L14_2(L15_2, L16_2)
  if L14_2 then
    L15_2 = L3_2.notification
    if L15_2 then
      L14_2.visible = true
      L16_2 = L14_2
      L15_2 = L14_2.changeWidgetSkin
      L17_2 = L3_2.notification
      L17_2 = L14_1[L17_2]
      L15_2(L16_2, L17_2)
    else
      L14_2.visible = false
    end
  end
  L16_2 = A0_2
  L15_2 = A0_2.findSkinWidget
  L17_2 = "x_value"
  L15_2 = L15_2(L16_2, L17_2)
  if L15_2 then
    L16_2 = L3_2.amount
    if L16_2 then
      L16_2 = L3_2.max_amount
      if L16_2 then
        L16_2 = L3_2.amount
        if 1 <= L16_2 then
          L16_2 = L3_2.max_amount
          L17_2 = L3_2.amount
          if L16_2 > L17_2 then
            L16_2 = "x"
            L17_2 = L3_2.amount
            L18_2 = " - "
            L19_2 = L3_2.max_amount
            L16_2 = L16_2 .. L17_2 .. L18_2 .. L19_2
            L15_2.caption = L16_2
        end
      end
    end
    else
      L16_2 = L3_2.amount
      if L16_2 then
        L16_2 = L3_2.amount
        if 1 < L16_2 then
          if A2_2 then
            L16_2 = L11_1
          end
          L16_2 = L10_2 or L16_2
          if not L16_2 and (not L9_2 or not L10_2) then
            L16_2 = "#ffffff"
          end
          L17_2 = L16_2
          L18_2 = "x"
          L19_2 = L8_1.int_to_string
          L20_2 = L3_2.amount
          L19_2 = L19_2(L20_2)
          L17_2 = L17_2 .. L18_2 .. L19_2
          L15_2.caption = L17_2
      end
      else
        L16_2 = L3_2.always_show_amount
        if L16_2 then
          L16_2 = L3_2.amount
          if L16_2 == 1 then
            L15_2.caption = "x1"
          else
            L15_2.caption = "#FF4C4Cx0"
          end
        else
          L15_2.caption = ""
        end
      end
    end
  end
end

L10_1.fill_item_layout = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.isTypeOf
  L3_2 = "ItemWidget"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2 = A0_2 or L1_2
  if not L1_2 or not A0_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findSkinWidget
    L3_2 = "item_container"
    L1_2 = L1_2(L2_2, L3_2)
  end
  L1_2.item_color = "#000000"
  L1_2.frame_color = "#969696"
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "level_slot"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = false
  end
end

L10_1.empty_slot = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L15_1
  if not L2_2 then
    L2_2 = L16_1
    L2_2()
  end
  L3_2 = A0_2
  L2_2 = A0_2.isTypeOf
  L4_2 = "ItemWidget"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = A0_2 or L2_2
  if not L2_2 or not A0_2 then
    L3_2 = A0_2
    L2_2 = A0_2.findSkinWidget
    L4_2 = "item_container"
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = L1_1.quality_to_color
  L4_2 = A1_2.quality
  L3_2 = L3_2(L4_2)
  L2_2.shader = nil
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/item_icon/unknown_item.jpg"
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.image = L4_2
  L2_2.frame_color = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "type"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = images
    L5_2 = L5_2.icons
    L5_2 = L5_2.loot
    L6_2 = A1_2.category
    L6_2 = L15_1[L6_2]
    L5_2 = L5_2[L6_2]
    L4_2.image = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "item_stars"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.visible = false
  end
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "notification"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "x_value"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A1_2.amount
    if L8_2 then
      L7_2.visible = true
      L8_2 = "x"
      L9_2 = A1_2.amount
      L8_2 = L8_2 .. L9_2
      L7_2.caption = L8_2
  end
  elseif L7_2 then
    L7_2.visible = false
  end
end

L10_1.fill_variant_layout = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = assert
  L2_2 = A0_2.units
  L1_2 = L1_2(L2_2)
  L2_2 = assert
  L3_2 = A0_2.container
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.flags
  if not L3_2 then
    L3_2 = {}
  end
  L4_2 = L3_2.mirror
  if L4_2 == nil then
    L5_2 = L2_2
    L4_2 = L2_2.getUserString
    L6_2 = "mirror"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2 = L4_2 == "true"
    L3_2.mirror = L4_2
  end
  L4_2 = L3_2.mirror
  L5_2 = A0_2.space
  if not L5_2 then
    L5_2 = tonumber
    L7_2 = L2_2
    L6_2 = L2_2.getUserString
    L8_2 = "space"
    L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
    if not L5_2 then
      L5_2 = 0
    end
  end
  L6_2 = assert
  L7_2 = A0_2.layout
  L6_2 = L6_2(L7_2)
  L7_2 = A0_2.setup_item
  if not L7_2 then
    L7_2 = L10_1.fill_layout
  end
  L8_2 = 0
  L9_2 = 0
  L10_2 = {}
  L11_2 = ipairs
  L12_2 = L1_2
  L11_2, L12_2, L13_2 = L11_2(L12_2)
  for L14_2, L15_2 in L11_2, L12_2, L13_2 do
    L16_2 = MyGUI
    L16_2 = L16_2.LayoutManager
    L16_2 = L16_2.getInstancePtr
    L16_2 = L16_2()
    L17_2 = L16_2
    L16_2 = L16_2.loadLayout
    L18_2 = L6_2
    L19_2 = ""
    L20_2 = L2_2
    L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2)
    L16_2 = L16_2[1]
    L17_2 = L16_2.width
    if L14_2 == 1 then
      if not L4_2 then
        L18_2 = -L17_2
        L9_2 = L18_2 - L5_2
        L18_2 = L17_2 + L5_2
        L8_2 = 4 * L18_2
      else
        L9_2 = L17_2 + L5_2
      end
    end
    L18_2 = MyGUI
    L18_2 = L18_2.IntPoint
    L19_2 = L8_2
    L20_2 = 0
    L18_2 = L18_2(L19_2, L20_2)
    L16_2.position = L18_2
    L8_2 = L8_2 + L9_2
    L18_2 = L7_2
    L19_2 = L16_2
    L20_2 = L15_2
    L21_2 = L3_2
    L18_2(L19_2, L20_2, L21_2)
    L18_2 = A0_2.on_unit_click
    if L18_2 then
      L19_2 = L16_2
      L18_2 = L16_2.eventMouseButtonClick
      
      function L20_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = A0_2.on_unit_click
        L2_3 = L15_2.id
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
      
      L18_2(L19_2, L20_2)
    end
    L18_2 = table
    L18_2 = L18_2.insert
    L19_2 = L10_2
    L20_2 = {}
    L20_2.layout = L16_2
    L20_2.unit = L15_2
    L18_2(L19_2, L20_2)
  end
  return L10_2
end

L10_1.setup_units_panel = L18_1
L18_1 = L0_1.class
L19_1 = L5_1.update_exp
L18_1 = L18_1(L19_1)

function L19_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.dump
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_max_exp
  L3_2 = L3_2(L4_2)
  L2_2.max_exp = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.max_level
  L3_2 = L3_2(L4_2)
  L2_2.max_level = L3_2
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    A0_2[L6_2] = L7_2
  end
end

L18_1.set_actual = L19_1

function L19_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    return A1_2
  end
  L4_2 = L3_2.exp
  return L4_2
end

L18_1.get_max_exp = L19_1

function L19_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.level
  L2_2 = L2_1.titans_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.exp
  L4_2 = L2_2.exp
  L3_2 = L3_2 - L4_2
  A0_2.exp = L3_2
  L3_2 = A0_2.level
  L3_2 = L3_2 + 1
  A0_2.level = L3_2
  L3_2 = L2_1.titans_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.level
  L2_2 = L3_2[L4_2]
  L3_2 = L2_2.exp
  A0_2.max_exp = L3_2
end

L18_1.level_up = L19_1
L10_1.update_exp = L18_1
return L10_1
