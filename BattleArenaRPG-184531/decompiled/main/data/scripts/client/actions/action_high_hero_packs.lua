local L0_83979, L3_83982 = require, "client.context"
L0_83979 = L0_83979(L3_83982)
L3_83982 = require
local L3_83982, L2_83981 = L3_83982("utils.common"), "utils.common"
L2_83981 = L3_83982.class
local L4_83983 = require("client.actions.action_with_btn")
L2_83981 = L2_83981(L4_83983, require("client.actions.action_with_btn"))
L2_83981.main_btn_layout = "ui/main/action_icon.layout"
L2_83981.priority = 8

function L4_83983(A0_83984)
  local L2_83985 = L2_83981.baseclass._init, A0_83984, "high_hero_packs"
  L2_83985(A0_83984, "high_hero_packs")
  local L3_83986 = A0_83984
end

L2_83981._init = L4_83983

function L4_83983(A0_83987)
  local L1_83988 = A0_83987:get()
  local L2_83989 = L1_83988.active
  if L1_83988.active then
    L2_83989 = require
    L2_83989 = L2_83989("window.actions.high_hero_packs")
    local L3_83990 = L2_83989()
    L3_83990:show()
    local L4_83991, L5_83992 = L3_83990.show, L3_83990
  end
end

L2_83981.on_click = L4_83983

function L4_83983(A0_83993)
  local L1_83994 = L2_83981.baseclass.get, A0_83993
  L1_83994 = L1_83994(A0_83993)
  local L2_83995 = L1_83994.active
  if not L1_83994.active then
    L2_83995 = L1_83980.format
    local L3_83996 = {
      TRSTR["action.high_hero_packs.anonce.title"]
    }, TRSTR
    L2_83995 = L2_83995(L3_83996)
    L1_83994.override_title = L2_83995
    return L1_83994
  end
  L2_83995 = L0_83979.instance
  L3_83996 = L2_83995.model
  L3_83996 = L3_83996.actions
  L3_83996 = L3_83996.high_hero_packs
  local L4_83997 = L2_83995:server_time()
  local L5_83998, L6_83999 = L3_83996.get_curr_pack, L3_83996, L4_83997
  L5_83998, L6_83999 = L5_83998(L6_83999, L4_83997)
  L1_83994.active = L1_83994.active and L5_83998
  if not L5_83998 and L4_83997 >= L1_83994.start_at then
    L1_83994.start_at = nil
  end
  if L5_83998 then
    local L7_84000 = require("window.actions.high_hero_packs")().calc_stars_for_pack, L6_83999.id
    local L8_84001 = L6_83999.id, L1_83994.def
    L7_84000 = L7_84000(L8_84001, L1_83994.def.pack)
    if L7_84000 then
      goto lbl_50
    end
  end
  L7_84000 = 3
  ::lbl_50::
  L8_84001 = L1_83980.format
  local L9_84002 = {L12_84005}, TRSTR
  local L12_84005 = TRSTR, "action.high_hero_packs.", L7_84000, ".title"
  local L13_84006 = "action.high_hero_packs." .. L7_84000 .. ".title"
  L12_84005 = L12_84005[L13_84006]
  L8_84001 = L8_84001(L9_84002)
  L1_83994.override_title = L8_84001
  return L1_83994
end

L2_83981.get = L4_83983

function L4_83983(A0_84007)
  local L1_84008, L2_84009 = A0_84007:get(), A0_84007
  L2_84009 = L1_84008.active
  return L2_84009
end

L2_83981.need_show_btn = L4_83983
return L2_83981
