local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.commands"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "loader.version"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.popup"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.string"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.guild_base_tab"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.tab_page_base"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.guild_cell"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L12_1
L14_1 = L14_1(L15_1)

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.guild
  L3_2 = L2_2.region
  if not L3_2 then
    L3_2 = "any"
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "flag_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = "#FFFFFF"
  L6_2 = TRSTR
  L6_2 = L6_2["guild.preferred_language"]
  L5_2 = L5_2 .. L6_2
  L4_2.caption = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.IntSize
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2.textSize
  L7_2 = L7_2.width
  L8_2 = 45
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.size
  L7_2 = L7_2.height
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.size = L5_2
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "region_caption"
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = " #5CC6FF"
    L7_2 = TRSTR
    L8_2 = "regions."
    L9_2 = L3_2
    L8_2 = L8_2 .. L9_2
    L7_2 = L7_2[L8_2]
    L6_2 = L6_2 .. L7_2
    L5_2.caption = L6_2
  end
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L4_2.position
  L7_2 = L7_2.left
  L8_2 = L4_2.textSize
  L8_2 = L8_2.width
  L7_2 = L7_2 + L8_2
  L8_2 = L5_2.top
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = L8_1.get_guild_name_or_banned_name
  L7_2 = L2_2.name
  L9_2 = A1_2
  L8_2 = A1_2.is_my_guild
  L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "name"
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.caption = L6_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "type"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#FFFFFF"
  L9_2 = TRSTR
  L9_2 = L9_2["guild.type"]
  L10_2 = " #5CC6FF"
  L11_2 = L13_1.get_guild_type
  L12_2 = L2_2.type
  L11_2 = L11_2(L12_2)
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "min_rating"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#FFFFFF"
  L9_2 = TRSTR
  L9_2 = L9_2["guild.minimum_rating"]
  L10_2 = " #5CC6FF"
  L11_2 = L10_1.int_to_string
  L12_2 = L2_2.min_fame
  if not L12_2 then
    L12_2 = 0
  end
  L11_2 = L11_2(L12_2)
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2
  L7_2.caption = L8_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "member_count"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "#FFFFFF"
  L9_2 = TRSTR
  L9_2 = L9_2["guild.members_count"]
  L10_2 = " #5CC6FF"
  L11_2 = L2_2.members_count
  L12_2 = "/"
  L13_2 = L5_1.max_guild_members
  L8_2 = L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
  L7_2.caption = L8_2
  L8_2 = A1_2
  L7_2 = A1_2.is_my_guild
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "description"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_2.description
    L7_2.caption = L8_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "description"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
  else
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "description"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
  end
  L7_2 = L13_1.setup_guild_icon
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "icon"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L2_2.badge
  L10_2 = false
  L11_2 = L2_2.id
  L7_2(L8_2, L9_2, L10_2, L11_2)
end

L14_1.update_guild_info = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "icon"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2.visible = true
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "header"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "member_list"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "in_guild_buttons_bg"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "enter"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "edit"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "leave"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "invite"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "message"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A1_2
  L12_2 = A1_2.entered
  if not L12_2 then
    if L3_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["guild.guild_info"]
      L3_2.caption = L12_2
    end
    if L5_2 then
      L5_2.visible = false
    end
    if L7_2 then
      L7_2.visible = false
    end
    if L8_2 then
      L8_2.visible = false
    end
    if not L6_2 then
      goto lbl_187
    end
    L12_2 = L4_1.instance
    L12_2 = L12_2.model
    L12_2 = L12_2.user
    L13_2 = L12_2
    L12_2 = L12_2.check_area_unlock
    L14_2 = "guild"
    L12_2, L13_2, L14_2 = L12_2(L13_2, L14_2)
    if L12_2 then
      L15_2 = L11_2.type
      L16_2 = L5_1.guild_type
      L16_2 = L16_2.close
      if L15_2 ~= L16_2 then
        goto lbl_79
      end
    end
    L6_2.visible = true
    L15_2 = L8_1.change_button_skin
    L16_2 = L6_2
    L17_2 = "nx_common_gray_button"
    L15_2(L16_2, L17_2)
    goto lbl_187
    ::lbl_79::
    L15_2 = L11_2.type
    L16_2 = L5_1.guild_type
    L16_2 = L16_2.invite
    if L15_2 == L16_2 then
      L6_2.visible = true
      L15_2 = L4_1.instance
      L15_2 = L15_2.model
      L15_2 = L15_2.user
      L15_2 = L15_2.pvp_arena
      L15_2 = L15_2.rating
      L16_2 = L11_2.min_fame
      if not (L15_2 < L16_2) then
        L15_2 = L11_2.members_count
        L16_2 = L5_1.max_guild_members
        if not (L15_2 >= L16_2) then
          L15_2 = L4_1.instance
          L15_2 = L15_2.guild
          L15_2 = L15_2.id
          if not L15_2 then
            goto lbl_115
          end
          L15_2 = L4_1.instance
          L15_2 = L15_2.guild
          L15_2 = L15_2.id
          if L15_2 == 0 then
            goto lbl_115
          end
        end
      end
      L15_2 = L8_1.change_button_skin
      L16_2 = L6_2
      L17_2 = "nx_common_gray_button"
      L15_2(L16_2, L17_2)
      L15_2 = TRSTR
      L15_2 = L15_2["guild.req_join_button"]
      L6_2.caption = L15_2
      goto lbl_187
      ::lbl_115::
      L15_2 = TRSTR
      L15_2 = L15_2["guild.req_join_button"]
      L6_2.caption = L15_2
    else
      L15_2 = L11_2.type
      L16_2 = L5_1.guild_type
      L16_2 = L16_2.open
      if L15_2 == L16_2 then
        L6_2.visible = true
        L15_2 = L4_1.instance
        L15_2 = L15_2.model
        L15_2 = L15_2.user
        L15_2 = L15_2.pvp_arena
        L15_2 = L15_2.rating
        L16_2 = L11_2.min_fame
        if not (L15_2 < L16_2) then
          L15_2 = L11_2.members_count
          L16_2 = L5_1.max_guild_members
          if not (L15_2 >= L16_2) then
            L15_2 = L4_1.instance
            L15_2 = L15_2.guild
            L15_2 = L15_2.id
            if L15_2 then
              L15_2 = L4_1.instance
              L15_2 = L15_2.guild
              L15_2 = L15_2.id
              if L15_2 ~= 0 then
                L15_2 = L8_1.change_button_skin
                L16_2 = L6_2
                L17_2 = "nx_common_gray_button"
                L15_2(L16_2, L17_2)
              else
              end
            end
          end
        end
      end
    end
  else
    if L3_2 then
      L12_2 = TRSTR
      L12_2 = L12_2["guild.guild_info"]
      L3_2.caption = L12_2
    end
    if L5_2 then
      L5_2.visible = true
    end
    if L6_2 then
      L6_2.visible = false
    end
    if L7_2 then
      L13_2 = A1_2
      L12_2 = A1_2.can_edit_settings
      L12_2 = L12_2(L13_2)
      L7_2.visible = L12_2
    end
    if L8_2 then
      L8_2.visible = true
    end
    if L9_2 then
      L12_2 = L11_2.type
      L13_2 = L5_1.guild_type
      L13_2 = L13_2.close
      L12_2 = L12_2 ~= L13_2
      L9_2.visible = L12_2
    end
    if L10_2 then
      L13_2 = A1_2
      L12_2 = A1_2.can_send_message
      L12_2 = L12_2(L13_2)
      L10_2.visible = L12_2
    end
  end
  ::lbl_187::
end

L14_1.update_buttons_panel = L15_1
return L14_1
