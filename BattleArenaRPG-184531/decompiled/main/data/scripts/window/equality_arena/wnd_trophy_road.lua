local L0_243706 = require, "utils.common"
local L0_243706, L1_243707 = L0_243706("utils.common"), "utils.common"
L1_243707 = require
local L1_243707, L2_243708 = L1_243707("client.context"), "client.context"
L2_243708 = require
local L2_243708, L3_243709 = L2_243708("model.commands"), "model.commands"
L3_243709 = require
local L3_243709, L4_243710 = L3_243709("model.defs"), "model.defs"
L4_243710 = require
L4_243710 = L4_243710("window.trophy_road_base")
local L5_243711 = L0_243706.class, L4_243710
local L5_243711, L6_243712 = L5_243711(L4_243710), L4_243710

function L6_243712(A0_243713, A1_243714, A2_243715)
  A0_243713.text_pref = "eq_arena"
  A0_243713._mechanics = "eq_arena_road"
  A0_243713._popup_mechanics = "eq_arena"
  local L3_243716 = L5_243711.baseclass._init, A0_243713
  local L4_243717 = A0_243713, A1_243714
  local L5_243718 = A1_243714, A2_243715
  L3_243716(L4_243717, L5_243718, A2_243715)
  local L6_243719 = A2_243715
  A0_243713.item_size = 40
  A0_243713.is_mini = nil
  A0_243713.is_small = true
end

L5_243711._init = L6_243712

function L6_243712(A0_243720, A1_243721)
  local L2_243722 = L2_243708.event_take_trophy_reward, {
    reward_id = A1_243721.item_id
  }
  local L4_243724 = {
    reward_id = A1_243721.item_id
  }
  L4_243724.road = "equality_arena_road"
  return L2_243722(L4_243724)
end

L5_243711.create_take_reward_command = L6_243712

function L6_243712(A0_243725)
  local L1_243726
  L1_243726 = A0_243725.root
  L1_243726:findWidget("reward").image = A0_243725:get_pass_image()
  local L2_243727 = L1_243726.findWidget, L1_243726, "trophy_bg"
  L2_243727 = L2_243727(L1_243726, "trophy_bg")
  local L3_243728, L4_243729 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/trophy_bg.nxi"
  local L3_243728, L5_243730 = L3_243728(L4_243729, "gamedata/art/eq_arena/trophy_bg.nxi"), "gamedata/art/eq_arena/trophy_bg.nxi"
  L2_243727.image = L3_243728
end

L5_243711.load_bg = L6_243712

function L6_243712(A0_243731)
  local L2_243732 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass.nxi"
  do return L2_243732(application.resources, "gamedata/art/eq_arena/icon_pass.nxi") end
  local L3_243733 = application.resources
end

L5_243711.get_pass_image = L6_243712

function L6_243712(A0_243734)
  local L2_243735 = application.resources.GetDelayedImage, application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi"
  do return L2_243735(application.resources, "gamedata/art/eq_arena/icon_pass_mini.nxi") end
  local L3_243736 = application.resources
end

L5_243711.get_pass_badge_image = L6_243712

function L6_243712(A0_243737)
  local L1_243738
  L1_243738 = L3_243709.eq_arena_settings
  L1_243738 = L1_243738.pass_donate_id
  return L1_243738
end

L5_243711.get_common_pass = L6_243712

function L6_243712(A0_243739)
  local L1_243740
  L1_243740 = L1_243707.instance
  L1_243740 = L1_243740.model
  L1_243740 = L1_243740.equality_arena_road
  return L1_243740
end

L5_243711.get_trophy_road_model = L6_243712

function L6_243712(A0_243741)
  local L1_243742
  L1_243742 = L1_243707.instance
  L1_243742 = L1_243742.model
  L1_243742 = L1_243742.equality_arena
  return L1_243742
end

L5_243711.get_model = L6_243712

function L6_243712(A0_243743)
  local L1_243744 = L1_243707.instance:server_time()
  local L2_243745, L3_243746 = A0_243743:get_trophy_road_model().has_avail_trophy_reward, A0_243743:get_trophy_road_model(), L1_243744
  do return L2_243745(L3_243746, L1_243744) end
  local L4_243747 = L1_243744
end

L5_243711.need_notification = L6_243712
return L5_243711
