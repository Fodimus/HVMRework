local L0_84739, L3_84742 = require, "client.context"
L0_84739 = L0_84739(L3_84742)
L3_84742 = require
local L3_84742, L2_84741 = L3_84742("utils.common"), "utils.common"
L2_84741 = L3_84742.class
local L4_84743 = require("client.actions.action_with_btn")
L2_84741 = L2_84741(L4_84743, require("client.actions.action_with_btn"))
L2_84741.main_btn_layout = "ui/main/action_icon.layout"
L2_84741.priority = 12

function L4_84743(A0_84744)
  local L2_84745 = L2_84741.baseclass._init, A0_84744, "rune_pack"
  L2_84745(A0_84744, "rune_pack")
  local L3_84746 = A0_84744
end

L2_84741._init = L4_84743

function L4_84743(A0_84747)
  local L1_84748 = L2_84741.baseclass.get, A0_84747
  local L1_84748, L2_84749 = L1_84748(A0_84747), A0_84747
  return L1_84748
end

L2_84741.get = L4_84743

function L4_84743(A0_84750)
  local L1_84751, L2_84752 = A0_84750:get(), A0_84750
  L2_84752 = L1_84751.active
  if L2_84752 then
    L2_84752 = L0_84739.instance
    local L6_84756 = L2_84752.model.actions.rune_pack.have_free_pack
    L6_84756 = L6_84756(L2_84752.model.actions.rune_pack, L2_84752:server_time())
    if L6_84756 then
      L6_84756 = require
      L6_84756 = L6_84756("window.actions.rune_pack.rune_pack_free")
      L6_84756 = L6_84756()
      L6_84756:show()
    else
      L6_84756 = require
      L6_84756 = L6_84756("window.actions.rune_pack.rune_pack_wnd")
      L6_84756 = L6_84756()
      L6_84756:show()
      local L4_84754, L5_84755 = L6_84756.show, L6_84756
    end
  end
end

L2_84741.on_click = L4_84743

function L4_84743(A0_84757)
  local L1_84758, L2_84759 = A0_84757:get(), A0_84757
  L2_84759 = L1_84758.active
  return L2_84759
end

L2_84741.need_show_btn = L4_84743
return L2_84741
