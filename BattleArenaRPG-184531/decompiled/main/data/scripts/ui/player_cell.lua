local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L5_1 = L5_1()

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  if A2_2 then
    L3_2 = A2_2.vip_level
    if not L3_2 then
      L3_2 = 0
    end
    if 0 < L3_2 then
      L4_2 = 1
      if L4_2 then
        goto lbl_13
      end
    end
    L4_2 = 0
    ::lbl_13::
    L5_2 = "nx_player_avatar_50"
    L6_2 = A2_2.special_frame
    if L6_2 then
      L5_2 = "nx_player_avatar_50_sq"
    end
    L7_2 = A0_2
    L6_2 = A0_2.changeWidgetSkin
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    A0_2.inheritsPick = false
    L7_2 = A0_2
    L6_2 = A0_2.findSkinWidget
    L8_2 = "_frame"
    L6_2 = L6_2(L7_2, L8_2)
    L6_2.multistate = L4_2
  end
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "_icon"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L3_2.image = A1_2
  end
end

L5_1.set_avatar = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = assert
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L3_1.get_avatar_image
  L4_2 = A1_2.avatar
  if not L4_2 then
    L4_2 = A1_2.icon
    if not L4_2 then
      L4_2 = A1_2.user_icon
    end
  end
  L3_2 = L3_2(L4_2)
  L5_2 = A0_2
  L4_2 = A0_2.getUserString
  L6_2 = "mirror"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2 = L4_2 == "true"
  if L4_2 and L3_2 then
    L6_2 = L3_2
    L5_2 = L3_2.SetTextureRect
    L7_2 = L3_2.TextureX
    L8_2 = L3_2.TextureW
    L7_2 = L7_2 + L8_2
    L8_2 = L3_2.TextureY
    L9_2 = L3_2.TextureW
    L9_2 = -L9_2
    L10_2 = L3_2.TextureH
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  end
  L5_2 = A1_2.vip
  if not L5_2 then
    L5_2 = A1_2.vip_level
    if not L5_2 then
      L5_2 = 0
    end
  end
  L6_2 = L4_1.get_user_frame
  L7_2 = A1_2.uid
  if not L7_2 then
    L7_2 = A1_2.user_id
  end
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L8_2 = A0_2
  L7_2 = A0_2.findSkinWidget
  L9_2 = "_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.image = L3_2
  L9_2 = A0_2
  L8_2 = A0_2.findSkinWidget
  L10_2 = "_icon_sq"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    if L6_2 then
      L7_2.visible = false
      L8_2.visible = true
      L8_2.image = L3_2
    else
      L7_2.visible = true
      L8_2.visible = false
      L8_2.image = nil
    end
  end
  L10_2 = A0_2
  L9_2 = A0_2.findSkinWidget
  L11_2 = "_frame"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L6_2 or L10_2
  if not L6_2 or not L6_2 then
    if 0 < L5_2 then
      L10_2 = 1
      if L10_2 then
        goto lbl_79
      end
    end
    L10_2 = 0
  end
  ::lbl_79::
  L9_2.multistate = L10_2
  L9_2 = A1_2.team_level
  if not L9_2 then
    L9_2 = A1_2.level
    if not L9_2 then
      L9_2 = A1_2.user_level
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.findSkinWidget
  L12_2 = "_level"
  L10_2 = L10_2(L11_2, L12_2)
  if L9_2 then
    L11_2 = tostring
    L12_2 = L9_2
    L11_2 = L11_2(L12_2)
    L10_2.caption = L11_2
    L10_2.visible = true
  else
    L10_2.visible = false
  end
  return L6_2
end

L5_1.fill_player_cell = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L3_2 = L5_1.fill_player_cell
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hero_name"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "guild_name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.name
  L4_2.caption = L6_2
  L6_2 = A0_2.skip_guild_name
  if L6_2 and L5_2 then
    L5_2.visible = false
    L6_2 = {}
    L7_2 = L4_2.position
    L7_2 = L7_2.left
    L8_2 = L4_2.position
    L8_2 = L8_2.top
    L9_2 = L5_2.height
    L9_2 = L9_2 * 0.5
    L8_2 = L8_2 + L9_2
    L6_2[1] = L7_2
    L6_2[2] = L8_2
    L4_2.position = L6_2
  else
    L6_2 = L5_1.setup_guild_name
    L7_2 = L5_2
    L8_2 = A0_2.guild_name
    if not L8_2 then
      L8_2 = A0_2.squad_name
    end
    L6_2(L7_2, L8_2)
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "rating"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A0_2.rating_diff
    if L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "rating"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = true
      L6_2 = A0_2.rating_diff
      if 0 < L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "rating"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = TRSTR
        L7_2 = L7_2["stat.rating"]
        L8_2 = "#ffffff "
        L9_2 = L2_1.int_to_string
        L10_2 = A0_2.rating
        L9_2 = L9_2(L10_2)
        L10_2 = "#34dd4d +"
        L11_2 = L2_1.int_to_string
        L12_2 = A0_2.rating_diff
        L11_2 = L11_2(L12_2)
        L12_2 = "#ffffff"
        L13_2 = TRSTR
        L13_2 = L13_2.icon_sword
        L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
        L6_2.caption = L7_2
      else
        L6_2 = A0_2.rating_diff
        if L6_2 < 0 then
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "rating"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = TRSTR
          L7_2 = L7_2["stat.rating"]
          L8_2 = "#ffffff "
          L9_2 = L2_1.int_to_string
          L10_2 = A0_2.rating
          L9_2 = L9_2(L10_2)
          L10_2 = "#fa4039 "
          L11_2 = L2_1.int_to_string
          L12_2 = A0_2.rating_diff
          L11_2 = L11_2(L12_2)
          L12_2 = "#ffffff"
          L13_2 = TRSTR
          L13_2 = L13_2.icon_sword
          L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
          L6_2.caption = L7_2
        else
          L7_2 = A1_2
          L6_2 = A1_2.findWidget
          L8_2 = "rating"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = TRSTR
          L7_2 = L7_2["stat.rating"]
          L8_2 = "#ffffff "
          L9_2 = L2_1.int_to_string
          L10_2 = A0_2.rating
          L9_2 = L9_2(L10_2)
          L10_2 = "#ffffff"
          L11_2 = TRSTR
          L11_2 = L11_2.icon_sword
          L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
          L6_2.caption = L7_2
        end
      end
    else
      L6_2 = A0_2.rating
      if L6_2 then
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "rating"
        L6_2 = L6_2(L7_2, L8_2)
        L7_2 = TRSTR
        L7_2 = L7_2["stat.rating"]
        L8_2 = "#ffffff "
        L9_2 = L2_1.int_to_string
        L10_2 = A0_2.rating
        L9_2 = L9_2(L10_2)
        L10_2 = "#ffffff"
        L11_2 = TRSTR
        L11_2 = L11_2.icon_sword
        L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
        L6_2.caption = L7_2
      else
        L7_2 = A1_2
        L6_2 = A1_2.findWidget
        L8_2 = "rating"
        L6_2 = L6_2(L7_2, L8_2)
        L6_2.visible = false
      end
    end
  else
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "rating_short"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "rating_short"
      L6_2 = L6_2(L7_2, L8_2)
      L7_2 = A0_2.rating
      L7_2 = L7_2 ~= nil
      L6_2.visible = L7_2
      L6_2 = type
      L7_2 = A0_2.rating
      L6_2 = L6_2(L7_2)
      if L6_2 == "string" then
        L6_2 = A0_2.rating
        if L6_2 then
          goto lbl_158
        end
      end
      L6_2 = L2_1.int_to_string
      L7_2 = A0_2.rating
      L6_2 = L6_2(L7_2)
      ::lbl_158::
      L8_2 = A1_2
      L7_2 = A1_2.findWidget
      L9_2 = "rating_short"
      L7_2 = L7_2(L8_2, L9_2)
      L8_2 = L6_2
      L9_2 = "#ffffff"
      L10_2 = TRSTR
      L10_2 = L10_2.icon_sword
      L8_2 = L8_2 .. L9_2 .. L10_2
      L7_2.caption = L8_2
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "flag"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = A0_2.rating
    if L6_2 == nil then
      L7_2 = A1_2
      L6_2 = A1_2.findWidget
      L8_2 = "flag"
      L6_2 = L6_2(L7_2, L8_2)
      L6_2.visible = false
    end
  end
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "win_lose"
  L6_2 = L6_2(L7_2, L8_2)
  if A2_2 then
    L7_2 = A0_2.win
    if not L7_2 and L6_2 then
      L8_2 = L6_2
      L7_2 = L6_2.changeWidgetSkin
      L9_2 = "ng_dark_blue_label"
      L7_2(L8_2, L9_2)
      L7_2 = TRSTR
      L7_2 = L7_2.LOSE
      L6_2.caption = L7_2
    else
    end
  else
    if L6_2 then
      L6_2.visible = false
    end
    L7_2 = 1
    L8_2 = 3
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L12_2 = A1_2
      L11_2 = A1_2.findWidget
      L13_2 = "star_"
      L14_2 = L10_2
      L13_2 = L13_2 .. L14_2
      L11_2 = L11_2(L12_2, L13_2)
      if L11_2 then
        L11_2.visible = false
      end
    end
  end
  L8_2 = A1_2
  L7_2 = A1_2.updateChilds
  L7_2(L8_2)
  return L3_2
end

L5_1.fill_info = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = nil
  L4_2 = A2_2 or L4_2
  if not A2_2 then
    L4_2 = ""
  end
  if A1_2 and A1_2 ~= "" then
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "active_color"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = ""
    end
    L6_2 = L3_1.set_shrinked_name
    L7_2 = A0_2
    L8_2 = A1_2
    L9_2 = L4_2
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L6_2(L7_2, L8_2, L9_2)
  else
    L6_2 = A0_2
    L5_2 = A0_2.getUserString
    L7_2 = "disable_color"
    L5_2 = L5_2(L6_2, L7_2)
    if not L5_2 then
      L5_2 = ""
    end
    L6_2 = L4_2
    L7_2 = L5_2
    L8_2 = TRSTR
    L8_2 = L8_2.Without_guild
    L6_2 = L6_2 .. L7_2 .. L8_2
    A0_2.caption = L6_2
  end
end

L5_1.setup_guild_name = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2 or nil
  if not A1_2 then
    L2_2 = "#808080"
  end
  A0_2.colour = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.colour = L2_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = "_level"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.textColour = L2_2
end

L5_1.disable_player_cell = L6_1
return L5_1
