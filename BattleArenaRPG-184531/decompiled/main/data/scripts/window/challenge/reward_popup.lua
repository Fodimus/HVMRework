local L0_230982, L6_230988 = require, "utils.common"
L0_230982 = L0_230982(L6_230988)
L6_230988 = require
local L6_230988, L2_230984 = L6_230988("client.context"), "client.context"
L2_230984 = require
local L2_230984, L3_230985 = L2_230984("ui.guild_cell"), "ui.guild_cell"
L3_230985 = require
local L3_230985, L4_230986 = L3_230985("ui.player_cell"), "ui.player_cell"
L4_230986 = require
L4_230986 = L4_230986("ui.notification_popup")
local L5_230987 = L0_230982.class()

function L5_230987._init(A0_230989, A1_230990)
  local L2_230991 = MyGUI.LayoutManager.getInstancePtr()
  local L3_230992 = L4_230986
  local L5_230994 = L2_230991.loadLayout, L2_230991, "ui/challenge/reward_popup.layout"
  local L6_230995 = L2_230991, "ui/challenge/reward_popup.layout", ""
  local L7_230996 = "ui/challenge/reward_popup.layout", "", A1_230990
  local L5_230994, L8_230997 = L5_230994(L6_230995, L7_230996, "", A1_230990), ""
  L5_230994 = L5_230994[1]
  L3_230992 = L3_230992(L5_230994)
  A0_230989.root = L3_230992
end

function L5_230987.show_on_widget(A0_230998, A1_230999, A2_231000)
  local L3_231001
  if A2_231000 then
    L3_231001 = A2_231000.frame
    if L3_231001 then
      L3_231001 = L1_230983.instance
      local L4_231002 = L3_231001.guild:get_badge()
      if not L4_231002 then
        L4_231002 = _G
        L4_231002 = L4_231002.default_guild_badge
      end
      local L9_231007 = L2_230984.setup_guild_icon, A0_230998.root:findWidget("guild_icon"), L4_231002, false, nil, A2_231000.frame
      L9_231007(A0_230998.root:findWidget("guild_icon"), L4_231002, false, nil, A2_231000.frame)
      local L10_231008 = A0_230998.root:findWidget("guild_icon")
      L9_231007 = L3_230985.fill_player_cell
      L10_231008 = A0_230998.root
      L10_231008 = L10_231008.findWidget
      L10_231008 = L10_231008(L10_231008, "user_icon")
      L9_231007(L10_231008, {
        avatar = L3_231001.avatar,
        vip_level = L3_231001.model.user.stats.vip_level
      }, A2_231000.frame)
      L9_231007 = A0_230998.root
      L10_231008 = L9_231007
      L9_231007 = L9_231007.show_on_widget
      L9_231007(L10_231008, A1_230999)
      local L7_231005 = A1_230999
    end
  end
end

function L5_230987.close(A0_231009)
  A0_231009.root:close()
  local L2_231010 = A0_231009.root.close
end

return L5_230987
