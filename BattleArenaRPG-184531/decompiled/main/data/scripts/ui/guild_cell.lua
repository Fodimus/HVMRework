local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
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
L5_1 = {}

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L3_1.get_guild_name_or_banned_name
  L4_2 = A1_2.name
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.set_shrinked_name
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "name"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.region
  if not L4_2 then
    L4_2 = "any"
  end
  L6_2 = A0_2
  L5_2 = A0_2.findWidget
  L7_2 = "region_caption"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = TRSTR
    L7_2 = "regions."
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L6_2 = L6_2[L7_2]
    L5_2.caption = L6_2
  end
  L7_2 = A0_2
  L6_2 = A0_2.findWidget
  L8_2 = "type"
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = "#F2DB22"
    L8_2 = TRSTR
    L8_2 = L8_2["guild.type"]
    L9_2 = " #5CC6FF"
    L10_2 = L5_1.get_guild_type
    L11_2 = A1_2.type
    L10_2 = L10_2(L11_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2
    L6_2.caption = L7_2
  else
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "type_val"
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
    if L6_2 then
      L7_2 = L5_1.get_guild_type
      L8_2 = A1_2.type
      L7_2 = L7_2(L8_2)
      L6_2.caption = L7_2
    end
  end
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "member_count"
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = A1_2.members_count
    L9_2 = "/"
    L10_2 = L1_1.max_guild_members
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2.caption = L8_2
  end
  L8_2 = L5_1.setup_guild_icon
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "icon"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A1_2.badge
  L11_2 = false
  L12_2 = A1_2.id
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L9_2 = A0_2
  L8_2 = A0_2.findWidget
  L10_2 = "min_rating"
  L8_2 = L8_2(L9_2, L10_2)
  if L8_2 then
    L9_2 = L2_1.int_to_string
    L10_2 = A1_2.min_fame
    L9_2 = L9_2(L10_2)
    L10_2 = "#ffffff"
    L11_2 = TRSTR
    L11_2 = L11_2.icon_sword
    L9_2 = L9_2 .. L10_2 .. L11_2
    L8_2.caption = L9_2
  end
  L10_2 = A0_2
  L9_2 = A0_2.findWidget
  L11_2 = "rating"
  L9_2 = L9_2(L10_2, L11_2)
  if L9_2 then
    L10_2 = L2_1.int_to_string
    L11_2 = A1_2.fame
    L10_2 = L10_2(L11_2)
    L11_2 = "#ffffff"
    L12_2 = TRSTR
    L12_2 = L12_2.icon_sword
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2.caption = L10_2
  end
end

L5_1.fill_layout = L6_1
L6_1 = {}
L7_1 = {}
L7_1.property = "bg"
L7_1.ext = ".jpg"
L6_1.bg = L7_1
L7_1 = {}
L7_1.property = "fg"
L7_1.ext = ".nxi"
L6_1.fg = L7_1
L7_1 = L6_1.bg
L7_1 = L7_1.ext
L5_1.bg_ext = L7_1
L7_1 = L6_1.fg
L7_1 = L7_1.ext
L5_1.fg_ext = L7_1

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = A0_2
  L3_2 = A0_2.findSkinWidget
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if A2_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/guild_icon/"
    L7_2 = A2_2
    L8_2 = L6_1[A1_2]
    L8_2 = L8_2.ext
    L6_2 = L6_2 .. L7_2 .. L8_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L3_2.visible = true
      L3_2.image = L4_2
    else
      L3_2.visible = false
    end
  else
    L3_2.visible = false
  end
end

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L5_2 = L4_1.get_squad_frame
  L6_2 = A3_2
  L7_2 = A4_2
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.isUserString
  L8_2 = "is_mini"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = "ng_guild_icon"
  if L6_2 then
    L8_2 = "_mini"
    if L8_2 then
      goto lbl_15
    end
  end
  L8_2 = ""
  ::lbl_15::
  L7_2 = L7_2 .. L8_2
  if L5_2 then
    L8_2 = L7_2
    L9_2 = "_"
    L10_2 = L5_2
    L7_2 = L8_2 .. L9_2 .. L10_2
  end
  L9_2 = A0_2
  L8_2 = A0_2.changeWidgetSkin
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L8_2 = L7_1
  L9_2 = A0_2
  L10_2 = "bg"
  L11_2 = A1_2.bg
  if not L11_2 then
    if A2_2 then
      L11_2 = "bg_blue"
      if L11_2 then
        goto lbl_37
      end
    end
    L11_2 = nil
  end
  ::lbl_37::
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = L7_1
  L9_2 = A0_2
  L10_2 = "fg"
  L11_2 = A1_2.fg
  L8_2(L9_2, L10_2, L11_2)
  return L5_2
end

L5_1.setup_guild_icon = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = pairs
  L2_2 = L6_1
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2
    L5_2 = A0_2.findSkinWidget
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
end

L5_1.clear_guild_icon = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  if A0_2 == nil then
    L1_2 = TRSTR
    L1_2 = L1_2["guild.type_any"]
    return L1_2
  end
  L1_2 = TRSTR
  L2_2 = "guild.type_"
  L3_2 = L1_1.guild_type
  L3_2 = L3_2._tostring
  L3_2 = L3_2[A0_2]
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2[L2_2]
  return L1_2
end

L5_1.get_guild_type = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = L1_1.guild_member_role
  L1_2 = L1_2.commander
  if A0_2 == L1_2 then
    L1_2 = TRSTR
    L1_2 = L1_2["guild.commander"]
    return L1_2
  else
    L1_2 = L1_1.guild_member_role
    L1_2 = L1_2.coleader
    if A0_2 == L1_2 then
      L1_2 = TRSTR
      L1_2 = L1_2["guild.coleader"]
      return L1_2
    else
      L1_2 = L1_1.guild_member_role
      L1_2 = L1_2.sergeant
      if A0_2 == L1_2 then
        L1_2 = TRSTR
        L1_2 = L1_2["guild.sergeant"]
        return L1_2
      else
        L1_2 = L1_1.guild_member_role
        L1_2 = L1_2.recruit
        if A0_2 == L1_2 then
          L1_2 = TRSTR
          L1_2 = L1_2["guild.recruit"]
          return L1_2
        end
      end
    end
  end
  L1_2 = ""
  return L1_2
end

L5_1.get_hq_member_role = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  if not A0_2 then
    L1_2 = ""
    return L1_2
  end
  L1_2 = L1_1.guild_member_role
  L1_2 = L1_2._tostring
  L1_2 = L1_2[A0_2]
  if L1_2 then
    L2_2 = TRSTR
    L3_2 = "guild."
    L4_2 = L1_2
    L3_2 = L3_2 .. L4_2
    L2_2 = L2_2[L3_2]
    return L2_2
  end
  L2_2 = ""
  return L2_2
end

L5_1.get_member_role = L8_1
return L5_1
