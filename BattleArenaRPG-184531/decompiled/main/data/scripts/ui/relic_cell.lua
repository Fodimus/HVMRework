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
L5_1 = "ui.anim.effects"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = "#969696"
L8_1 = "#91ff1c"
L9_1 = "#ffbc1c"

function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L4_2 = {}
  L5_2 = type
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if L5_2 == "table" then
    L4_2 = A1_2
  else
    L4_2.id = A1_2
  end
  L5_2 = L4_2.def
  if not L5_2 then
    if not A3_2 then
      L5_2 = L2_1.relics
      L5_2 = L5_2.by_id
      L6_2 = L4_2.id
      L5_2 = L5_2[L6_2]
      if L5_2 then
        goto lbl_25
      end
    end
    L5_2 = L2_1.titans_relics
    L5_2 = L5_2.by_id
    L6_2 = L4_2.id
    L5_2 = L5_2[L6_2]
  end
  ::lbl_25::
  if not L5_2 then
    L6_2 = log
    L6_2 = L6_2.error
    L7_2 = "not found def for relic"
    L8_2 = L4_2.id
    L9_2 = type
    L10_2 = L4_2.id
    L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
    return
  end
  L7_2 = A0_2
  L6_2 = A0_2.isTypeOf
  L8_2 = "ItemWidget"
  L6_2 = L6_2(L7_2, L8_2)
  L6_2 = A0_2 or L6_2
  if not L6_2 or not A0_2 then
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "item_container"
    L6_2 = L6_2(L7_2, L8_2)
  end
  L7_2 = L1_1.get_relic_icon
  L8_2 = L5_2.skill
  L8_2 = L8_2.icon
  L7_2 = L7_2(L8_2)
  L6_2.image = L7_2
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "item_stars"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.findSkinWidget
  L10_2 = "tag"
  L8_2 = L8_2(L9_2, L10_2)
  if A2_2 then
    L9_2 = shaders
    L9_2 = L9_2.grayscaled
    L6_2.shader = L9_2
    L9_2 = L7_1
    L6_2.item_color = L9_2
    L9_2 = L7_1
    L6_2.frame_color = L9_2
    L7_2.visible = false
    if L8_2 then
      L8_2.visible = false
    end
  else
    L6_2.shader = nil
    L6_2.item_color = "#ffffff"
    L9_2 = L1_1.quality_to_color
    L10_2 = L5_2.quality
    L9_2 = L9_2(L10_2)
    L6_2.frame_color = L9_2
    if L8_2 then
      L9_2 = L4_2.tag
      if L9_2 then
        L9_2 = L4_2.tag
        if L9_2 ~= "any" then
          L9_2 = L4_2.tag
          if L9_2 ~= "" then
            L8_2.visible = true
            L9_2 = images
            L9_2 = L9_2.icons
            L9_2 = L9_2.tags
            L10_2 = L4_2.tag
            L9_2 = L9_2[L10_2]
            if A3_2 then
              L10_2 = application
              L10_2 = L10_2.resources
              L11_2 = L10_2
              L10_2 = L10_2.GetDelayedImage
              L12_2 = "gamedata/art/titans/elements/"
              L13_2 = L4_2.tag
              L14_2 = ".nxi"
              L12_2 = L12_2 .. L13_2 .. L14_2
              L10_2 = L10_2(L11_2, L12_2)
              L9_2 = L10_2
            end
            L8_2.image = L9_2
            if not L9_2 then
              L10_2 = log
              L10_2 = L10_2.warning
              L11_2 = "[relic]"
              L12_2 = "not found tag image: "
              L13_2 = L4_2.tag
              L10_2(L11_2, L12_2, L13_2)
            end
        end
      end
      else
        L9_2 = L4_2.tag
        if L9_2 then
          L9_2 = L4_2.tag
          if L9_2 == "" then
            L8_2.visible = true
            L9_2 = images
            L9_2 = L9_2.icons
            L9_2 = L9_2.tags
            L9_2 = L9_2.unknow
            L8_2.image = L9_2
        end
        else
          L8_2.visible = false
        end
      end
    else
      L9_2 = log
      L9_2 = L9_2.debug
      L10_2 = "[relic]"
      L11_2 = "not found tag subwidget"
      L9_2(L10_2, L11_2)
    end
    L7_2.visible = true
    L10_2 = L7_2
    L9_2 = L7_2.findWidget
    L11_2 = "star_1"
    L9_2 = L9_2(L10_2, L11_2)
    if not L9_2 then
      L10_2 = L5_1.make_stars
      L11_2 = A0_2
      L10_2(L11_2)
      L11_2 = L7_2
      L10_2 = L7_2.findWidget
      L12_2 = "star_1"
      L10_2 = L10_2(L11_2, L12_2)
      L9_2 = L10_2
    end
    L10_2 = L5_2.stars
    L11_2 = math
    L11_2 = L11_2.floor
    L12_2 = L7_2.width
    L13_2 = L9_2.width
    L12_2 = L12_2 - L13_2
    L12_2 = L12_2 / 4
    L11_2 = L11_2(L12_2)
    L12_2 = math
    L12_2 = L12_2.floor
    L13_2 = L7_2.width
    L14_2 = L9_2.width
    L15_2 = L10_2 - 1
    L15_2 = L15_2 * L11_2
    L14_2 = L14_2 + L15_2
    L13_2 = L13_2 - L14_2
    L13_2 = L13_2 / 2
    L12_2 = L12_2(L13_2)
    L13_2 = 1
    L14_2 = L10_2
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L18_2 = L7_2
      L17_2 = L7_2.findWidget
      L19_2 = "star_"
      L20_2 = L16_2
      L19_2 = L19_2 .. L20_2
      L17_2 = L17_2(L18_2, L19_2)
      L18_2 = L17_2.position
      L18_2.left = L12_2
      L17_2.position = L18_2
      L17_2.visible = true
      L17_2.enabled = true
      L12_2 = L12_2 + L11_2
    end
    L13_2 = L10_2 + 1
    L14_2 = 5
    L15_2 = 1
    for L16_2 = L13_2, L14_2, L15_2 do
      L18_2 = L7_2
      L17_2 = L7_2.findWidget
      L19_2 = "star_"
      L20_2 = L16_2
      L19_2 = L19_2 .. L20_2
      L17_2 = L17_2(L18_2, L19_2)
      L17_2.visible = false
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.setUserString
  L11_2 = "drop_to"
  L12_2 = "items"
  L9_2(L10_2, L11_2, L12_2)
  L10_2 = A0_2
  L9_2 = A0_2.findSkinWidget
  L11_2 = "x_value"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = L4_2.amount
    if L10_2 then
      L10_2 = L4_2.max_amount
      if L10_2 then
        L10_2 = L4_2.amount
        if 1 <= L10_2 then
          L10_2 = L4_2.max_amount
          L11_2 = L4_2.amount
          if L10_2 > L11_2 then
            L10_2 = "x"
            L11_2 = L4_2.amount
            L12_2 = " - "
            L13_2 = L4_2.max_amount
            L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
            L9_2.caption = L10_2
        end
      end
    end
    else
      L10_2 = L4_2.amount
      if L10_2 then
        L10_2 = L4_2.amount
        if 1 < L10_2 then
          L10_2 = "x"
          L11_2 = L4_2.amount
          L10_2 = L10_2 .. L11_2
          L9_2.caption = L10_2
      end
      else
        L10_2 = L4_2.always_show_amount
        if L10_2 then
          L10_2 = L4_2.amount
          if L10_2 == 1 then
            L9_2.caption = "x1"
          else
            L9_2.caption = "#FF4C4Cx0"
          end
        else
          L9_2.caption = ""
        end
      end
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.findSkinWidget
  L12_2 = "plus"
  L10_2 = L10_2(L11_2, L12_2)
  if L10_2 then
    L10_2.visible = A2_2
    if A2_2 then
      L11_2 = L8_1
      L10_2.colour = L11_2
    else
      L11_2 = L9_1
      L10_2.colour = L11_2
    end
  end
end

L6_1.fill_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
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
  if A1_2 then
    L3_2 = L1_1.quality_to_color
    L4_2 = A1_2.max_quality
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_19
    end
  end
  L3_2 = L7_1
  ::lbl_19::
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
  L6_2 = "tag"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = nil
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
  L8_2 = "x_value"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
end

L6_1.fill_slot_layout = L10_1

function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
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
  L3_2 = application
  L3_2 = L3_2.resources
  L4_2 = L3_2
  L3_2 = L3_2.GetDelayedImage
  L5_2 = "gamedata/art/item_icon/unknown_relic.jpg"
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.image = L3_2
  L3_2 = shaders
  L3_2 = L3_2.grayscaled
  L2_2.shader = L3_2
  L3_2 = L7_1
  L2_2.item_color = L3_2
  L3_2 = L7_1
  L2_2.frame_color = L3_2
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "tag"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "item_stars"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "plus"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.visible = true
    if A1_2 then
      L6_2 = L8_1
      L5_2.colour = L6_2
    else
      L6_2 = L9_1
      L5_2.colour = L6_2
    end
  end
end

L6_1.empty_slot = L10_1
L10_1 = {}
L10_1[5] = "#ff861a"
L10_1[6] = "#ff2400"
L10_1[7] = "#ffd700"

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "relic"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = false
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "socket_frame"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "plus"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "socket_color"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2.visible = false
  end
  L7_2 = A0_2
  L6_2 = A0_2.findSkinWidget
  L8_2 = "lock"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2.visible = false
  end
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "socket"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2.unlocked
  if L8_2 then
    L8_2 = A1_2.quality
    if not L8_2 then
      L8_2 = 1
    end
    L9_2 = application
    L9_2 = L9_2.resources
    L10_2 = L9_2
    L9_2 = L9_2.GetDelayedImage
    L11_2 = "gamedata/art/common/hero_relic/socket_"
    L12_2 = L8_2
    L13_2 = ".nxi"
    L11_2 = L11_2 .. L12_2 .. L13_2
    L9_2 = L9_2(L10_2, L11_2)
    L7_2.image = L9_2
    L2_2.visible = true
    L9_2 = L6_1.empty_slot
    L10_2 = L2_2
    L9_2(L10_2)
    if not L4_2 then
      goto lbl_97
    end
    L9_2 = A1_2.show_plus
    L9_2 = not L9_2
    L9_2 = not L9_2
    L4_2.visible = L9_2
    L9_2 = A1_2.has_relic
    if L9_2 then
      L9_2 = L8_1
      if L9_2 then
        goto lbl_65
      end
    end
    L9_2 = L9_1
    ::lbl_65::
    L4_2.colour = L9_2
  else
    L8_2 = application
    L8_2 = L8_2.resources
    L9_2 = L8_2
    L8_2 = L8_2.GetDelayedImage
    L10_2 = "gamedata/art/common/hero_relic/socket_0.nxi"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.image = L8_2
    if L3_2 then
      L8_2 = A1_2.frame
      if L8_2 then
        L3_2.visible = true
        L8_2 = L1_1.quality_to_color
        L9_2 = A1_2.frame
        L8_2 = L8_2(L9_2)
        L3_2.colour = L8_2
        L8_2 = A1_2.frame
        L8_2 = L10_1[L8_2]
        if L8_2 and L5_2 then
          L9_2 = application
          L9_2 = L9_2.resources
          L10_2 = L9_2
          L9_2 = L9_2.GetDelayedImage
          L11_2 = "gamedata/art/common/hero_relic/socket_0.nxi"
          L9_2 = L9_2(L10_2, L11_2)
          L5_2.image = L9_2
          L5_2.colour = L8_2
          L5_2.visible = true
        end
      end
    end
  end
  ::lbl_97::
end

L6_1.empty_socket_slot = L11_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = A0_2
  L2_2 = A0_2.findSkinWidget
  L4_2 = "relic"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.visible = true
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "socket_frame"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.visible = false
  end
  L5_2 = A0_2
  L4_2 = A0_2.findSkinWidget
  L6_2 = "plus"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L6_2 = A0_2
  L5_2 = A0_2.findSkinWidget
  L7_2 = "socket"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A1_2.quality
  if not L6_2 then
    L6_2 = 1
  end
  L7_2 = application
  L7_2 = L7_2.resources
  L8_2 = L7_2
  L7_2 = L7_2.GetDelayedImage
  L9_2 = "gamedata/art/common/hero_relic/socket_"
  L10_2 = L6_2
  L11_2 = ".nxi"
  L9_2 = L9_2 .. L10_2 .. L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L5_2.image = L7_2
  L7_2 = L6_1.fill_layout
  L8_2 = L2_2
  L9_2 = A1_2
  L10_2 = nil
  L11_2 = nil
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L6_1.fill_socket_slot_relic = L11_1
return L6_1
