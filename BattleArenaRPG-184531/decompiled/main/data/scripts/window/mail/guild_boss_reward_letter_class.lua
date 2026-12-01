local L0_269041, L5_269046 = require, "utils.common"
L0_269041 = L0_269041(L5_269046)
L5_269046 = require
local L5_269046, L2_269043 = L5_269046("window.mail.letter"), "window.mail.letter"
L2_269043 = require
L2_269043 = L2_269043("client.utils")
local L3_269044 = L0_269041.class, L5_269046
local L3_269044, L4_269045 = L3_269044(L5_269046), L5_269046

function L4_269045(A0_269047, A1_269048)
  local L3_269049 = L3_269044.baseclass._init, A0_269047, A1_269048
  L3_269049(A0_269047, A1_269048)
  local L4_269050 = A0_269047
  A0_269047._layout_name = "guild_boss_mail_cell.layout"
end

L3_269044._init = L4_269045

function L4_269045(A0_269051)
  local L1_269052 = A0_269051.findSkinWidget, A0_269051, "item_icon"
  local L1_269052, L3_269053 = L1_269052(A0_269051, "item_icon"), A0_269051
  return L1_269052
end

function L3_269044.build_icon(A0_269054)
  local L1_269055 = L4_269045, A0_269054.layout
  L1_269055 = L1_269055(A0_269054.layout)
  L1_269055.visible = true
  L1_269055.image = images.icons.loot.icon_legend_sphere
  A0_269054.chest_drop_pos = {
    L1_269055.absolutePosition.left,
    L1_269055.absolutePosition.top
  }
  local L2_269056, L3_269057 = A0_269054:get_rewards(), A0_269054
  L3_269057 = L2_269056[1]
  if L3_269057 then
    local L4_269058, L5_269059 = L1_269055.findWidget, L1_269055, "item_lb"
    L4_269058 = L4_269058(L5_269059, "item_lb")
    L5_269059 = L2_269043.get_legend_hero_color
    L5_269059 = L5_269059()
    local L6_269060 = L5_269059, "x"
    local L7_269061 = "x", L3_269057.amount
    local L6_269060, L8_269062 = L6_269060 .. L7_269061 .. L3_269057.amount, L3_269057.amount
    L4_269058.caption = L6_269060
  end
end

return L3_269044
