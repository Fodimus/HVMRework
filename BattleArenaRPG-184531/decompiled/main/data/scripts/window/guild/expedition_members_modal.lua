local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.guild.guild_list_members_modal"
L1_1 = L1_1(L2_1)
L2_1 = L0_1.class
L3_1 = L1_1
L2_1 = L2_1(L3_1)
L2_1.name = "guild_expedition_members_modal"
L3_1 = L0_1.class
L4_1 = require
L5_1 = "window.guild.manage.guild_expedition_members_delegate"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2.layout = "ui/guild/expedition_members_window.layout"
  L2_2 = A1_2.guild
  A0_2.guild = L2_2
end

L2_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L2_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.guild
  L1_2 = L1_2.model
  L1_2 = L1_2.expedition
  L2_2 = L1_2
  L1_2 = L1_2.get_active
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = A0_2.guild
  L3_2 = L3_2.model
  L3_2 = L3_2.expedition_map
  L4_2 = L3_2
  L3_2 = L3_2.get_conquered_count
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "_Main"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["guild_expedition.members.caption"]
  L7_2.level = L2_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L7_2 = " ("
  L8_2 = tostring
  L9_2 = L3_2
  L8_2 = L8_2(L9_2)
  L9_2 = "/"
  L10_2 = tostring
  L11_2 = L4_2
  L10_2 = L10_2(L11_2)
  L11_2 = ")"
  L6_2 = L6_2 .. L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2
  L5_2.caption = L6_2
  L6_2 = A0_2
  L5_2 = A0_2.update_data
  L5_2(L6_2)
end

L2_1.on_show = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1
  L2_2 = A0_2
  L3_2 = A0_2.guild_controller
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.members_delegate = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "member_list"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.members_delegate
  L1_2.delegate = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.setup_user_panel
  L1_2(L2_2)
end

L2_1.update_data = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "user_attack"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "user_victory"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.user_data
  L4_2 = L4_2.attack
  if 0 < L4_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["guild_expedition.attack"]
    L5_2 = " "
    L6_2 = "#0fe7ff"
    L7_2 = tostring
    L8_2 = A0_2.user_data
    L8_2 = L8_2.attack
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L2_2.caption = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L2_2.textAlign = L4_2
  else
    L4_2 = TRSTR
    L4_2 = L4_2["guild_expedition.attack"]
    L5_2 = " "
    L6_2 = "#0fe7ff"
    L7_2 = "-"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L2_2.caption = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L2_2.textAlign = L4_2
  end
  L4_2 = A0_2.user_data
  L4_2 = L4_2.victory
  if 0 < L4_2 then
    L4_2 = TRSTR
    L4_2 = L4_2["guild_expedition.victory"]
    L5_2 = " "
    L6_2 = "#0fe7ff"
    L7_2 = tostring
    L8_2 = A0_2.user_data
    L8_2 = L8_2.victory
    L7_2 = L7_2(L8_2)
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L3_2.caption = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L3_2.textAlign = L4_2
  else
    L4_2 = TRSTR
    L4_2 = L4_2["guild_expedition.victory"]
    L5_2 = " "
    L6_2 = "#0fe7ff"
    L7_2 = "-"
    L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
    L3_2.caption = L4_2
    L4_2 = MyGUI
    L4_2 = L4_2.Align
    L4_2 = L4_2.parse
    L5_2 = "Center"
    L4_2 = L4_2(L5_2)
    L3_2.textAlign = L4_2
  end
end

L2_1.setup_sp_params = L4_1
return L2_1
