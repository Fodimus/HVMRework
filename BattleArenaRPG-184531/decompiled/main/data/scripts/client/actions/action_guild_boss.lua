local L0_83753, L4_83757 = require, "utils.common"
L0_83753 = L0_83753(L4_83757)
L4_83757 = require
local L4_83757, L2_83755 = L4_83757("client.context"), "client.context"
L2_83755 = require
local L2_83755, L3_83756 = L2_83755("model.defs"), "model.defs"
L3_83756 = L0_83753.class
local L5_83758 = require("client.actions.action_base")
L3_83756 = L3_83756(L5_83758, require("client.actions.action_base"))

function L5_83758(A0_83759)
  local L2_83760 = L3_83756.baseclass._init, A0_83759, "guild_boss"
  L2_83760(A0_83759, "guild_boss")
  local L3_83761 = A0_83759
end

L3_83756._init = L5_83758

function L5_83758(A0_83762)
  local L1_83763
  L1_83763 = L1_83754.instance
  L1_83763 = L1_83763.guild
  if L1_83763:is_joined() then
    local L2_83764 = A0_83762:get()
    local L3_83765 = L2_83764.active
    if L2_83764.active then
      L3_83765 = require
      L3_83765 = L3_83765("window.guild.guild_modal")
      local L4_83766 = L3_83765, "events"
      L4_83766 = L4_83766("events")
      L4_83766:show()
      local L5_83767, L6_83768 = L4_83766.show, L4_83766
    end
  end
end

L3_83756.on_click = L5_83758

function L5_83758(A0_83769)
  local L3_83772 = L3_83756.baseclass.get
  local L3_83772, L2_83771 = L3_83772(A0_83769), A0_83769
  L2_83771 = L3_83772.def
  if L2_83771 then
    L2_83771 = L3_83772.def
    L2_83771 = L2_83771.boss_config
    if L2_83771 then
      L2_83771 = L3_83772.def
      L2_83771 = L2_83771.boss_config
      L2_83771 = L2_83771.boss_id
      local L4_83773 = L1_83754.instance, L1_83754.instance:server_time()
      local L5_83774 = L1_83754.instance:server_time(), L2_83755.get_unit_icon, L2_83755, L2_83771
      local L6_83775 = L2_83755:get_unit_icon(L2_83771, L5_83774), "avatar/", L2_83755:get_unit_icon(L2_83771, L5_83774)
      local L7_83776 = "avatar/", L2_83755:get_unit_icon(L2_83771, L5_83774), ".jpg"
      local L7_83776, L8_83777 = L7_83776 .. L2_83755:get_unit_icon(L2_83771, L5_83774) .. ".jpg", L2_83755:get_unit_icon(L2_83771, L5_83774)
      L3_83772.icon = L7_83776
    end
  end
  return L3_83772
end

L3_83756.get = L5_83758
return L3_83756
