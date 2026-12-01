local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1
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
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = L5_1.set_alive
L7_1.set_alive = L8_1

function L8_1(A0_2, A1_2, A2_2)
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
  L8_2 = L8_2.pet_max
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
  L8_2 = L1_1.pet_stars_count_in_level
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

function L9_1(A0_2)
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

function L10_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = nil
  L4_2 = L1_1.get_stars_level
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

L7_1.choose_stars_skin = L10_1

function L10_1(A0_2, A1_2, A2_2, A3_2, A4_2)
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
      L6_2 = L7_1.choose_stars_skin
      L7_2 = A1_2.stars
      L8_2 = A4_2
      L6_2 = L6_2(L7_2, L8_2)
      L8_2 = L5_2
      L7_2 = L5_2.setUserString
      L9_2 = "StarsSkin"
      L10_2 = L6_2
      L7_2(L8_2, L9_2, L10_2)
      L7_2 = L9_1
      L8_2 = A1_2.stars
      L7_2 = L7_2(L8_2)
      L8_2 = L8_1
      L9_2 = L5_2
      L10_2 = A1_2.stars
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = L1_1.hero_stars_count_in_level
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
        L12_2 = L1_1.pet_stars_in_level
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
        L19_2 = L1_1.pet_stars_in_level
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

L7_1.fill_stars = L10_1

function L10_1(A0_2, A1_2, A2_2)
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
  L8_2 = "pets"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = A2_2.frame_color
  if not L5_2 then
    L5_2 = L1_1.rank_to_color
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
  L7_2 = L6_2.name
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
      goto lbl_122
    end
  end
  L11_2 = A2_2.shader
  L9_2.shader = L11_2
  ::lbl_122::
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
  L13_2 = L7_1.fill_stars
  L14_2 = A0_2
  L15_2 = A1_2
  L16_2 = L3_2
  L17_2 = false
  L18_2 = true
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  L13_2 = nil
  L14_2 = A1_2.rank
  if L14_2 then
    L14_2 = L1_1.rank_to_frame
    L15_2 = A1_2.rank
    L14_2 = L14_2(L15_2)
    L13_2 = L14_2
  else
    L13_2 = 0
  end
  if L11_2 then
    L15_2 = L11_2
    L14_2 = L11_2.isTypeOf
    L16_2 = "MultistateWidget"
    L14_2 = L14_2(L15_2, L16_2)
    if L14_2 then
      L11_2.multistate = L13_2
    end
  end
end

L7_1.fill_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L7_1.fill_layout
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
end

L7_1.fill_reward = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A1_2.id
  L3_2 = L2_1.pets_slots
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
  L5_2 = "gamedata/art/pet_slot_icon/"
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
  if 0 < L7_2 then
    L4_2.shader = nil
    L4_2.item_color = "#ffffff"
  else
    L8_2 = shaders
    L8_2 = L8_2.grayscaled
    L4_2.shader = L8_2
    L4_2.item_color = "#969696"
  end
end

L7_1.fill_pet_slot = L10_1

function L10_1(A0_2, A1_2)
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

L7_1.set_dead = L10_1

function L10_1(A0_2, A1_2)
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

L7_1.set_dead_visible = L10_1
L10_1 = L0_1.class
L11_1 = L5_1.update_exp
L10_1 = L10_1(L11_1)

function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L2_1.pets_levels
  L3_2 = L3_2.by_level
  L3_2 = L3_2[A2_2]
  if not L3_2 then
    return A1_2
  end
  L4_2 = L3_2.exp
  return L4_2
end

L10_1.get_max_exp = L11_1

function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.level
  L2_2 = L2_1.pets_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[L1_2]
  L3_2 = A0_2.exp
  L4_2 = L2_2.exp
  L3_2 = L3_2 - L4_2
  A0_2.exp = L3_2
  L3_2 = A0_2.level
  L3_2 = L3_2 + 1
  A0_2.level = L3_2
  L3_2 = L2_1.pets_levels
  L3_2 = L3_2.by_level
  L4_2 = A0_2.level
  L2_2 = L3_2[L4_2]
  L3_2 = L2_2.exp
  A0_2.max_exp = L3_2
end

L10_1.level_up = L11_1
L7_1.update_exp = L10_1
return L7_1
