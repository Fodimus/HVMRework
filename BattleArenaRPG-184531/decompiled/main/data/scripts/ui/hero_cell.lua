local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.money_get"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.anim.icon"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.utils"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.config"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L11_1 = L11_1()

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
  L8_2 = L10_1.gui_show_stars
  L8_2 = L8_2.hero_max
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
  L8_2 = L3_1.hero_stars_count_in_level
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

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = nil
  L4_2 = L3_1.get_stars_level
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if A2_2 then
    if L4_2 == 3 then
      L5_2 = "nx_common_item_up_gold_star"
      return L5_2
    elseif L4_2 == 2 then
      L5_2 = "nx_common_item_upgrade_star"
      return L5_2
    else
      L5_2 = "nx_common_item_star"
      return L5_2
    end
  end
  if L4_2 == 3 then
    if A1_2 then
      L5_2 = "nx_common_hero_up_gold_star"
      if L5_2 then
        goto lbl_27
        L3_2 = L5_2 or L3_2
      end
    end
    L3_2 = "nx_common_up_gold_star"
    ::lbl_27::
  elseif L4_2 == 2 then
    if A1_2 then
      L5_2 = "nx_common_hero_upgrade_star"
      if L5_2 then
        goto lbl_36
        L3_2 = L5_2 or L3_2
      end
    end
    L3_2 = "nx_common_upgrade_star"
    ::lbl_36::
  else
    if A1_2 then
      L5_2 = "nx_common_hero_star"
      if L5_2 then
        goto lbl_43
        L3_2 = L5_2 or L3_2
      end
    end
    L3_2 = "nx_common_star"
  end
  ::lbl_43::
  return L3_2
end

L11_1.choose_stars_skin = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L10_1.gui_show_stars
  L1_2 = L1_2.middle_stars
  if A0_2 > L1_2 then
    L1_2 = 1.15
    return L1_2
  else
    L1_2 = L10_1.gui_show_stars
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

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_stars"
  L5_2 = L5_2(L6_2, L7_2)
  if A0_2 then
    L6_2 = L3_1.hero_stars_count_in_level
    L7_2 = A0_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      goto lbl_13
    end
  end
  L6_2 = L10_1.gui_show_stars
  L6_2 = L6_2.small_stars
  ::lbl_13::
  if L5_2 then
    L7_2 = 1
    L8_2 = L6_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = L5_2
      L11_2 = L5_2.createWidget
      L13_2 = "Widget"
      L14_2 = A2_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntCoord
      L16_2 = 0
      L17_2 = 0
      L18_2 = A3_2
      L19_2 = A4_2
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
end

L11_1.make_stars = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "hero_stars"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.findWidget
  L4_2 = "level_icon"
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.findSkinWidget
    L4_2 = "level_icon"
    L2_2 = L2_2(L3_2, L4_2)
  end
  L1_2.visible = false
  L2_2.visible = false
end

L11_1.hide_parameters = L14_1

function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "hero_stars"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "hero_stars"
    L6_2 = L6_2(L7_2, L8_2)
  end
  if L6_2 then
    L7_2 = A1_2.stars
    if L7_2 then
      L6_2.visible = true
      L7_2 = L11_1.choose_stars_skin
      L8_2 = A1_2.stars
      L9_2 = A4_2
      L10_2 = A5_2
      L7_2 = L7_2(L8_2, L9_2, L10_2)
      L9_2 = L6_2
      L8_2 = L6_2.setUserString
      L10_2 = "StarsSkin"
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = L13_1
      L9_2 = A1_2.stars
      L8_2 = L8_2(L9_2)
      L9_2 = L12_1
      L10_2 = L6_2
      L11_2 = A1_2.stars
      L12_2 = L8_2
      L9_2(L10_2, L11_2, L12_2)
      L9_2 = L3_1.hero_stars_count_in_level
      L10_2 = A1_2.stars
      L9_2, L10_2 = L9_2(L10_2)
      L11_2 = assert
      L13_2 = L6_2
      L12_2 = L6_2.findWidget
      L14_2 = "star_1"
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L12_2(L13_2, L14_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
      L12_2 = nil
      L14_2 = L6_2
      L13_2 = L6_2.isUserString
      L15_2 = "StarsStep"
      L13_2 = L13_2(L14_2, L15_2)
      if L13_2 then
        L13_2 = math
        L13_2 = L13_2.floor
        L14_2 = tonumber
        L16_2 = L6_2
        L15_2 = L6_2.getUserString
        L17_2 = "StarsStep"
        L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2 = L15_2(L16_2, L17_2)
        L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
        L14_2 = L8_2 * L14_2
        L13_2 = L13_2(L14_2)
        L12_2 = L13_2
      else
        L13_2 = L6_2.width
        L14_2 = L11_2.width
        L14_2 = 5 * L14_2
        L13_2 = L13_2 - L14_2
        L13_2 = L13_2 / 4
        if 0 <= L13_2 then
          L14_2 = math
          L14_2 = L14_2.floor
          L15_2 = L6_2.width
          L16_2 = L11_2.width
          L15_2 = L15_2 - L16_2
          L15_2 = L15_2 / 4
          L14_2 = L14_2(L15_2)
          L12_2 = L14_2
        else
          L14_2 = math
          L14_2 = L14_2.ceil
          L15_2 = -L13_2
          L14_2 = L14_2(L15_2)
          L13_2 = L14_2
          L14_2 = L11_2.width
          L12_2 = L14_2 - L13_2
        end
      end
      L13_2 = L9_2 or L13_2
      if not (A3_2 or A5_2) or not L9_2 then
        L13_2 = L3_1.hero_stars_in_level
        L14_2 = A1_2.stars
        L13_2 = L13_2(L14_2)
      end
      L14_2 = math
      L14_2 = L14_2.floor
      L15_2 = L6_2.width
      L16_2 = L11_2.width
      L17_2 = L13_2 - 1
      L17_2 = L17_2 * L12_2
      L16_2 = L16_2 + L17_2
      L15_2 = L15_2 - L16_2
      L15_2 = L15_2 / 2
      L14_2 = L14_2(L15_2)
      L15_2 = 1
      L16_2 = L9_2
      L17_2 = 1
      for L18_2 = L15_2, L16_2, L17_2 do
        L20_2 = L6_2
        L19_2 = L6_2.findWidget
        L21_2 = "star_"
        L22_2 = L18_2
        L21_2 = L21_2 .. L22_2
        L19_2 = L19_2(L20_2, L21_2)
        L20_2 = L3_1.hero_stars_in_level
        L21_2 = A1_2.stars
        L20_2 = L20_2(L21_2)
        if L18_2 <= L20_2 or A3_2 then
          L20_2 = L19_2.position
          L20_2.left = L14_2
          L19_2.position = L20_2
          L19_2.visible = true
          L21_2 = not A2_2
          L19_2.enabled = L21_2
          L14_2 = L14_2 + L12_2
        elseif A5_2 then
          L20_2 = L19_2.position
          L20_2.left = L14_2
          L19_2.position = L20_2
          L19_2.enabled = false
          L19_2.visible = true
          L14_2 = L14_2 + L12_2
        else
          L19_2.visible = false
        end
      end
    else
      L6_2.visible = false
    end
  end
end

L11_1.fill_stars = L14_1

function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = application
  L2_2 = L2_2.resources
  L3_2 = L2_2
  L2_2 = L2_2.GetDelayedImage
  L4_2 = "gamedata/art/avatar/"
  L5_2 = A0_2
  L6_2 = ".jpg"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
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
  end
  if L2_2 then
    L3_2 = L2_2.Texture
    if L3_2 then
      L3_2 = L2_2.Texture
      L3_2.Filtered = true
    end
  end
  if L2_2 and A1_2 then
    L3_2 = L9_1.image_mirror
    L4_2 = L2_2
    L3_2(L4_2)
  end
  return L2_2
end

L11_1.get_avatar_image = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = A2_2.disabled
  L4_2 = A2_2.mirror
  L6_2 = A0_2
  L5_2 = A0_2.setUserString
  L7_2 = "drop_to"
  L8_2 = "heroes"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A2_2.frame_color
  if not L5_2 then
    L5_2 = L3_1.rank_to_color
    L6_2 = A1_2.rank
    L5_2 = L5_2(L6_2)
  end
  L6_2 = A1_2.def
  if not L6_2 then
    L7_2 = L4_1.units
    L7_2 = L7_2.by_id
    L8_2 = A1_2.id
    L6_2 = L7_2[L8_2]
  end
  L7_2 = ""
  L8_2 = A2_2.predefined_icon
  if L8_2 then
    L7_2 = A2_2.predefined_icon
  else
    L8_2 = L4_1
    L9_2 = L8_2
    L8_2 = L8_2.get_unit_icon
    L10_2 = L6_2.id
    L11_2 = L2_1.instance
    L12_2 = L11_2
    L11_2 = L11_2.server_time
    L11_2 = L11_2(L12_2)
    L12_2 = A1_2.active_skin
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L7_2 = L8_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "hero_icon"
  L8_2 = L8_2(L9_2, L10_2)
  if not L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.findSkinWidget
    L10_2 = "hero_icon"
    L8_2 = L8_2(L9_2, L10_2)
  end
  L10_2 = L8_2
  L9_2 = L8_2.isTypeOf
  L11_2 = "ImageWidgetBase"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2 = L11_1.get_avatar_image
    L10_2 = L7_2
    L11_2 = L4_2
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.image = L9_2
  end
  L9_2 = L0_1.iif
  L10_2 = L3_2
  L11_2 = "#808080"
  L12_2 = "#ffffff"
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L8_2.colour = L9_2
  if L3_2 then
    L10_2 = Sandbox
    L10_2 = L10_2.Color
    L11_2 = L5_2
    L10_2 = L10_2(L11_2)
    L10_2 = L10_2 * 0.5
    L12_2 = L10_2
    L11_2 = L10_2.ToStringRGB
    L11_2 = L11_2(L12_2)
    L5_2 = L11_2
  end
  L10_2 = A2_2.shader
  if not L10_2 then
    L10_2 = A2_2.reset_shader
    if not L10_2 then
      goto lbl_81
    end
  end
  L10_2 = A2_2.shader
  L8_2.shader = L10_2
  ::lbl_81::
  L11_2 = L8_2
  L10_2 = L8_2.findSkinWidget
  L12_2 = "hero_frame"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2.colour = L5_2
    L11_2 = not L3_2
    L10_2.enabled = L11_2
  end
  L12_2 = A0_2
  L11_2 = A0_2.findWidget
  L13_2 = "level_icon"
  L11_2 = L11_2(L12_2, L13_2)
  if not L11_2 then
    L12_2 = A0_2
    L11_2 = A0_2.findSkinWidget
    L13_2 = "level_icon"
    L11_2 = L11_2(L12_2, L13_2)
  end
  if L11_2 then
    L12_2 = not L3_2
    L11_2.enabled = L12_2
    L12_2 = A1_2.level
    if L12_2 then
      L11_2.visible = true
      L13_2 = L11_2
      L12_2 = L11_2.findWidget
      L14_2 = "level_tb"
      L12_2 = L12_2(L13_2, L14_2)
      if L12_2 then
        L13_2 = tostring
        L14_2 = A1_2.level
        L13_2 = L13_2(L14_2)
        L12_2.caption = L13_2
      else
        L13_2 = tostring
        L14_2 = A1_2.level
        L13_2 = L13_2(L14_2)
        L11_2.caption = L13_2
      end
    else
      L11_2.visible = false
    end
  end
  L12_2 = L11_1.fill_stars
  L13_2 = A0_2
  L14_2 = A1_2
  L15_2 = L3_2
  L16_2 = false
  L17_2 = true
  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2)
  L12_2 = nil
  L13_2 = A1_2.rank
  if L13_2 then
    L13_2 = L3_1.rank_to_frame
    L14_2 = A1_2.rank
    L13_2 = L13_2(L14_2)
    L12_2 = L13_2
  else
    L12_2 = 0
  end
  if L10_2 then
    L14_2 = L10_2
    L13_2 = L10_2.isTypeOf
    L15_2 = "MultistateWidget"
    L13_2 = L13_2(L14_2, L15_2)
    if L13_2 then
      L10_2.multistate = L12_2
    end
  end
  L14_2 = A0_2
  L13_2 = A0_2.findWidget
  L15_2 = "mercenary_icon"
  L13_2 = L13_2(L14_2, L15_2)
  if not L13_2 then
    L14_2 = A0_2
    L13_2 = A0_2.findSkinWidget
    L15_2 = "mercenary_icon"
    L13_2 = L13_2(L14_2, L15_2)
  end
  if L13_2 then
    L14_2 = A2_2.is_mercenary
    L13_2.visible = L14_2
    L14_2 = A2_2.is_mercenary
    if L14_2 then
      L14_2 = nil
      L16_2 = L13_2
      L15_2 = L13_2.isUserString
      L17_2 = "icon"
      L15_2 = L15_2(L16_2, L17_2)
      if L15_2 then
        L16_2 = L13_2
        L15_2 = L13_2.getUserString
        L17_2 = "icon"
        L15_2 = L15_2(L16_2, L17_2)
        L16_2 = images
        L17_2 = L16_2
        L16_2 = L16_2.get
        L18_2 = L15_2
        L16_2 = L16_2(L17_2, L18_2)
        L14_2 = L16_2 or L14_2
        if not L16_2 then
          L16_2 = error
          L17_2 = "not found "
          L18_2 = L15_2
          L17_2 = L17_2 .. L18_2
          L16_2 = L16_2(L17_2)
          L14_2 = L16_2
        end
      end
      if L14_2 then
        L13_2.image = L14_2
      end
    end
  end
end

L11_1.fill_layout = L14_1

function L14_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L11_1.fill_layout
  L4_2 = A0_2
  L5_2 = {}
  L5_2.id = A1_2
  L5_2.rank = 1
  L5_2.level = 1
  L6_2 = A2_2 or L6_2
  if not A2_2 then
    L6_2 = L4_1.units
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A1_2]
    L6_2 = L6_2.initial_stars
  end
  L5_2.stars = L6_2
  L3_2(L4_2, L5_2)
end

L11_1.fill_reward = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "hero_icon"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findSkinWidget
    L3_2 = "hero_icon"
    L1_2 = L1_2(L2_2, L3_2)
  end
  L1_2.shader = nil
  A0_2.enabled = true
  L2_2 = "#ffffff"
  L4_2 = A0_2
  L3_2 = A0_2.findWidget
  L5_2 = "level_icon"
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.findSkinWidget
    L5_2 = "level_icon"
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L3_2 then
    L3_2.colour = L2_2
    L5_2 = L3_2
    L4_2 = L3_2.findWidget
    L6_2 = "level_tb"
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2.textColour = L2_2
    else
      L3_2.textColour = L2_2
    end
  end
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "skill_object"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = true
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "died"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.visible = false
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "glow_object"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = true
  end
end

L11_1.set_alive = L14_1

function L14_1(A0_2, A1_2)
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

L11_1.set_dead_visible = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "hero_icon"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findSkinWidget
    L3_2 = "hero_icon"
    L1_2 = L1_2(L2_2, L3_2)
  end
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "hero_frame"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "#555555"
  L2_2.colour = L3_2
  L4_2 = shaders
  L4_2 = L4_2.grayscaled
  L1_2.shader = L4_2
  L1_2.colour = L3_2
  A0_2.enabled = false
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.progressPosition = 0
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.progressPosition = 0
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "level_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "level_icon"
    L6_2 = L6_2(L7_2, L8_2)
  end
  if L6_2 then
    L6_2.colour = L3_2
    L8_2 = L6_2
    L7_2 = L6_2.findWidget
    L9_2 = "level_tb"
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2.textColour = L3_2
    else
      L6_2.textColour = L3_2
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "died"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "died"
    L7_2 = L7_2(L8_2, L9_2)
  end
  if L7_2 then
    L7_2.visible = true
  end
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "glow_object"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2.visible = false
  end
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "skill_icon"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2.colour = L3_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.findWidget
  L12_2 = "skill_frame"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2.colour = L3_2
  end
end

L11_1.set_dead = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "hp_progress"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = {}
    
    function L3_2(A0_3)
      local L1_3
    end
    
    L2_2.update = L3_2
    
    function L3_2(A0_3)
      local L1_3
    end
    
    L2_2.force = L3_2
    
    function L3_2(A0_3)
      local L1_3
    end
    
    L2_2.set_value = L3_2
    return L2_2
  end
  L2_2 = L3_1.updater_boost
  L3_2 = L1_2
  L4_2 = "progressPosition"
  L5_2 = 10
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L3_1.updater_boost
    L2_3 = L2_3.set_value
    L3_3 = A0_3
    L4_3 = A1_3 * 100
    L2_3(L3_3, L4_3)
  end
  
  L2_2.set_value = L3_2
  return L2_2
end

L11_1.get_hp_progress = L14_1

function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "mp_progress"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L3_1.updater
  L3_2 = L1_2
  L4_2 = "progressPosition"
  L5_2 = 50
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L3_1.updater
    L2_3 = L2_3.set
    L3_3 = A0_3
    L4_3 = A1_3
    L2_3(L3_3, L4_3)
  end
  
  L2_2.set = L3_2
  
  function L3_2(A0_3, A1_3)
    local L2_3
    L2_3 = A1_3 * 100
    A0_3.value = L2_3
  end
  
  L2_2.set_value = L3_2
  return L2_2
end

L11_1.get_mp_progress = L14_1
L14_1 = L0_1.class
L14_1 = L14_1()

function L15_1(A0_2, A1_2, A2_2)
  A0_2.window = A1_2
  A0_2.progress_value_visible = true
  A0_2.level_up_on_finish = A2_2
end

L14_1._init = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.dump
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.get_max_exp
  L3_2 = L3_2(L4_2)
  L2_2.max_exp = L3_2
  L4_2 = A1_2
  L3_2 = A1_2.get_level_limit
  L3_2 = L3_2(L4_2)
  L2_2.max_level = L3_2
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    A0_2[L6_2] = L7_2
  end
end

L14_1.set_actual = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.target_exp
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.get_max_exp
    L3_2 = A0_2.target_exp
    L4_2 = A0_2.target_level
    L1_2 = L1_2(L2_2, L3_2, L4_2)
    A0_2.target_max_exp = L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.get_max_exp
  L3_2 = A0_2.exp
  L4_2 = A0_2.level
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.max_exp = L1_2
end

L14_1.init_max = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2.level
  A0_2.target_level = L2_2
  L2_2 = A1_2.exp
  A0_2.target_exp = L2_2
  L3_2 = A1_2
  L2_2 = A1_2.get_max_exp
  L2_2 = L2_2(L3_2)
  A0_2.target_max_exp = L2_2
  L2_2 = A0_2.max_level
  if not L2_2 then
    L3_2 = A1_2
    L2_2 = A1_2.get_level_limit
    L2_2 = L2_2(L3_2)
    A0_2.max_level = L2_2
  end
end

L14_1.set_target = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.exp
  L2_2 = A0_2.max_exp
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L14_1.is_max = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.target_exp
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.is_max
    return L1_2(L2_2)
  end
  L1_2 = A0_2.target_exp
  L2_2 = A0_2.target_max_exp
  L1_2 = L1_2 >= L2_2
  return L1_2
end

L14_1.is_target_max = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L4_1.hero_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    return A1_2
  end
  L4_2 = L3_2.exp
  return L4_2
end

L14_1.get_max_exp = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.level
  L2_2 = L4_1.hero_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.exp
  L4_2 = L2_2.exp
  L3_2 = L3_2 - L4_2
  A0_2.exp = L3_2
  L3_2 = A0_2.level
  L3_2 = L3_2 + 1
  A0_2.level = L3_2
  L3_2 = L4_1.hero_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.level
  L2_2 = L3_2[L4_2]
  L3_2 = L2_2.exp
  A0_2.max_exp = L3_2
end

L14_1.level_up = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.widget
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "hero_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "level_icon_star"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L5_2 = A0_2.window
  L6_2 = L5_2
  L5_2 = L5_2.get_effects_scene
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.load_skeleton_animation
  L7_2 = {}
  L7_2.skelet = "/images/animations/levelup.nxa"
  L8_2 = A0_2.window
  L8_2 = L8_2.thread
  L7_2.thread = L8_2
  L7_2.scene = L4_2
  L7_2.scale = 1.3
  L6_2 = L6_2(L7_2)
  L8_2 = L2_2
  L7_2 = L2_2.findWidget
  L9_2 = "hero_icon"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = L2_2
    L7_2 = L2_2.findSkinWidget
    L9_2 = "hero_icon"
    L7_2 = L7_2(L8_2, L9_2)
  end
  L8_2 = {}
  L9_2 = L7_2.absolutePosition
  L9_2 = L9_2.left
  L10_2 = L7_2.absolutePosition
  L10_2 = L10_2.top
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L4_2.Translate = L8_2
  L10_2 = L5_2
  L9_2 = L5_2.AddObject
  L11_2 = L4_2
  L9_2(L10_2, L11_2)
  L10_2 = L6_2
  L9_2 = L6_2.play
  L11_2 = "Start"
  L9_2(L10_2, L11_2)
  L9_2 = ui_event_sound
  L10_2 = "snd_healing_1"
  L9_2(L10_2)
  L9_2 = TRSTR
  L9_2 = L9_2.hero_level_up_popup
  L10_2 = {}
  L11_2 = L7_2.absolutePosition
  L11_2 = L11_2.left
  L12_2 = L7_2.size
  L12_2 = L12_2.width
  L12_2 = L12_2 / 2
  L11_2 = L11_2 + L12_2
  L12_2 = L7_2.absolutePosition
  L12_2 = L12_2.top
  L13_2 = L7_2.size
  L13_2 = L13_2.height
  L12_2 = L12_2 + L13_2
  L12_2 = L12_2 - 5
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = L6_1.number_effect
  L12_2 = A0_2.window
  L12_2 = L12_2.thread
  L13_2 = L5_2
  L14_2 = nil
  L15_2 = L9_2
  L16_2 = L10_2
  L17_2 = Sandbox
  L17_2 = L17_2.Color
  L18_2 = 0.2
  L19_2 = 0.8
  L20_2 = 1
  L21_2 = 1
  L17_2, L18_2, L19_2, L20_2, L21_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
  L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2)
  if L3_2 then
    L11_2 = L7_1.animate_widget
    L12_2 = L3_2
    L11_2(L12_2)
  end
end

L14_1.show_level_up = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A0_2.target_exp
  if not L2_2 then
    return
  end
  L2_2 = A0_2.max_exp
  L2_2 = L2_2 / 1
  L3_2 = A0_2.target_level
  L3_2 = 1 + L3_2
  L4_2 = A0_2.level
  L3_2 = L3_2 - L4_2
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.speeder
  if not L3_2 then
    L3_2 = 1
  end
  L2_2 = L2_2 * L3_2
  L3_2 = A0_2.level
  L4_2 = A0_2.target_level
  if L3_2 == L4_2 then
    L3_2 = A0_2.target_exp
    if L3_2 then
      goto lbl_25
    end
  end
  L3_2 = A0_2.max_exp
  ::lbl_25::
  L4_2 = A0_2.widget
  L5_2 = A0_2.exp
  L6_2 = L2_2 * A1_2
  L5_2 = L5_2 + L6_2
  A0_2.exp = L5_2
  L5_2 = A0_2.exp
  if L3_2 < L5_2 then
    L5_2 = A0_2.level
    L6_2 = A0_2.target_level
    if L5_2 < L6_2 then
      L6_2 = A0_2
      L5_2 = A0_2.level_up
      L5_2(L6_2)
      L5_2 = A0_2.level_up_on_finish
      if L5_2 then
        L6_2 = A0_2
        L5_2 = A0_2.show_level_up
        L5_2(L6_2)
      end
    else
      L5_2 = A0_2.target_exp
      A0_2.exp = L5_2
      L5_2 = A0_2.target_max_exp
      A0_2.max_exp = L5_2
      L5_2 = A0_2.target_level
      A0_2.level = L5_2
      A0_2.target_exp = nil
    end
  end
  if L4_2 then
    L6_2 = A0_2
    L5_2 = A0_2.update_hero_widget
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
  end
end

L14_1.update = L15_1

function L15_1(A0_2)
  local L1_2
end

L14_1.on_finish_animations = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A0_2.max_exp
  L3_2 = A0_2.exp
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "progress"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L2_2 * 10
  L4_2.progressRange = L5_2
  L5_2 = L3_2 * 10
  L4_2.progressPosition = L5_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "progress_label"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.is_max
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L6_2 = A0_2.progress_value_visible
    if L6_2 then
      L6_2 = math
      L6_2 = L6_2.floor
      L7_2 = L3_2
      L6_2 = L6_2(L7_2)
      L7_2 = L8_1.int_to_string
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      L8_2 = " / "
      L9_2 = L8_1.int_to_string
      L10_2 = L2_2
      L9_2 = L9_2(L10_2)
      L7_2 = L7_2 .. L8_2 .. L9_2
      L5_2.caption = L7_2
    else
      L5_2.visible = false
    end
  else
    L5_2.visible = true
    L6_2 = TRSTR
    L6_2 = L6_2["inventory.MAXIMUM"]
    L5_2.caption = L6_2
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "level_icon"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findSkinWidget
    L8_2 = "level_icon"
    L6_2 = L6_2(L7_2, L8_2)
  end
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "level_tb"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A0_2.level
    L7_2.caption = L8_2
  else
    L8_2 = A0_2.level
    L6_2.caption = L8_2
  end
end

L14_1.update_hero_widget = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  A0_2.widget = A1_2
  if A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_hero_widget
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = Sandbox
  L2_2 = L2_2.LuaThread
  
  function L3_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = A0_2.target_exp
      if not L0_3 then
        break
      end
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update
      L2_3 = coroutine
      L2_3 = L2_3.yield
      L2_3 = L2_3()
      L0_3(L1_3, L2_3)
    end
  end
  
  L2_2 = L2_2(L3_2)
  A0_2.update_thread = L2_2
  L2_2 = A0_2.window
  L2_2 = L2_2.thread
  L3_2 = L2_2
  L2_2 = L2_2.AddThread
  L4_2 = A0_2.update_thread
  L2_2(L3_2, L4_2)
end

L14_1.start = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.is_completed
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = A0_2.update_thread
    if L1_2 then
      L1_2 = A0_2.window
      L1_2 = L1_2.thread
      L2_2 = L1_2
      L1_2 = L1_2.RemoveThread
      L3_2 = A0_2.update_thread
      L1_2(L2_2, L3_2)
    end
    L1_2 = A0_2.target_exp
    A0_2.exp = L1_2
    L1_2 = A0_2.target_max_exp
    A0_2.max_exp = L1_2
    L1_2 = A0_2.target_level
    A0_2.level = L1_2
    A0_2.target_exp = nil
    L1_2 = A0_2.widget
    if L1_2 then
      L2_2 = A0_2
      L1_2 = A0_2.update_hero_widget
      L3_2 = A0_2.widget
      L1_2(L2_2, L3_2)
    end
  end
end

L14_1.force = L15_1

function L15_1(A0_2)
  local L1_2
  L1_2 = A0_2.target_exp
  L1_2 = not L1_2
  return L1_2
end

L14_1.is_completed = L15_1
L11_1.update_exp = L14_1

function L15_1(A0_2)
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
    L7_2 = L11_1.fill_layout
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

L11_1.setup_units_panel = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = {}
  L3_2 = L2_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.heroes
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
    L5_3 = "ui/hero_cell/mini.layout"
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
    local L4_3, L5_3, L6_3, L7_3, L8_3
    L4_3 = A3_3.update
    if not L4_3 then
      return
    end
    L4_3 = L11_1.fill_layout
    L5_3 = assert
    L7_3 = A1_3
    L6_3 = A1_3.findWidget
    L8_3 = "hero_cell"
    L6_3, L7_3, L8_3 = L6_3(L7_3, L8_3)
    L5_3 = L5_3(L6_3, L7_3, L8_3)
    L6_3 = A2_3
    L4_3(L5_3, L6_3)
  end
  
  L4_2.updateWidget = L5_2
  
  function L5_2(A0_3, A1_3, A2_3)
  end
  
  L4_2.onItemClick = L5_2
  A0_2.delegate = L4_2
end

L11_1.fill_heroes = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2
  L1_2 = A0_2.findWidget
  L3_2 = "hero_icon"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findSkinWidget
    L3_2 = "hero_icon"
    L1_2 = L1_2(L2_2, L3_2)
  end
  L3_2 = L1_2
  L2_2 = L1_2.findSkinWidget
  L4_2 = "hero_frame"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = "#9e9e9e"
  L4_2 = shaders
  L4_2 = L4_2.grayscaled
  L1_2.shader = L4_2
  L1_2.colour = L3_2
  L5_2 = A0_2
  L4_2 = A0_2.setProperty
  L6_2 = "NeedMouse"
  L7_2 = "false"
  L4_2(L5_2, L6_2, L7_2)
  L5_2 = A0_2
  L4_2 = A0_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.progressPosition = 0
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.progressPosition = 0
  end
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "died"
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findWidget
    L8_2 = "died"
    L6_2 = L6_2(L7_2, L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "died_img"
  L7_2 = L7_2(L8_2, L9_2)
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "died_img"
    L7_2 = L7_2(L8_2, L9_2)
  end
  if L6_2 and not L7_2 then
    L6_2.visible = true
  elseif L7_2 then
    L7_2.visible = true
  end
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "glow_object"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L8_2.visible = false
  end
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "skill_icon"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L9_2.colour = L3_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.findWidget
  L12_2 = "skill_frame"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2.colour = L3_2
  end
end

L11_1.set_dead_with_img = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L11_1.set_alive
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.findSkinWidget
  L3_2 = "died_img"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.findWidget
    L3_2 = "died_img"
    L1_2 = L1_2(L2_2, L3_2)
  end
  if L1_2 then
    L1_2.visible = false
  end
end

L11_1.set_alive_with_img = L15_1
return L11_1
