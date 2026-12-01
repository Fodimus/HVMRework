local L0_209737 = require, "utils.common"
local L0_209737, L1_209738 = L0_209737("utils.common"), "utils.common"
L1_209738 = require
local L1_209738, L2_209739 = L1_209738("window.actions.hero_event.choose_battle_buffs_base"), "window.actions.hero_event.choose_battle_buffs_base"
L2_209739 = require
local L2_209739, L3_209740 = L2_209739("model.commands"), "model.commands"
L3_209740 = require
local L3_209740, L4_209741 = L3_209740("client.context"), "client.context"
L4_209741 = require
local L4_209741, L5_209742 = L4_209741("model.defs"), "model.defs"
L5_209742 = require
local L5_209742, L6_209743 = L5_209742("window.actions.hero_event.prev_point_popup"), "window.actions.hero_event.prev_point_popup"
L6_209743 = require
local L6_209743, L7_209744 = L6_209743("client.utils"), "client.utils"
L7_209744 = require
local L7_209744, L8_209745 = L7_209744("model.constants"), "model.constants"
L8_209745 = require
L8_209745 = L8_209745("ui.string")
local L9_209746 = L0_209737.class, L1_209738
local L9_209746, L10_209747 = L9_209746(L1_209738), L1_209738
L9_209746.name = "he_choose_resourses_wnd"

function L10_209747(A0_209748, A1_209749)
  local L3_209750 = L9_209746.baseclass._init, A0_209748, A1_209749
  L3_209750(A0_209748, A1_209749)
  local L4_209751 = A0_209748
  A0_209748._battle_buff_type = "resources"
  A0_209748.layout = "ui/actions/hero_event/choose_resources_window.layout"
  A0_209748._drop_sync = nil
end

L9_209746._init = L10_209747

function L10_209747(A0_209752)
  L9_209746.baseclass.on_show(A0_209752)
  local L2_209753 = L5_209742, A0_209752.root, A0_209752
  local L2_209753, L3_209754 = L2_209753(A0_209752.root, A0_209752), A0_209752.root
  A0_209752.sp_popup = L2_209753
end

L9_209746.on_show = L10_209747

function L10_209747(A0_209755)
  A0_209755.battle_buffs_info = A0_209755:fill_battle_buffs()
  if not A0_209755.battle_buffs_info then
    A0_209755:close()
    local L1_209756 = A0_209755.close
    return
  end
  L1_209756 = L3_209740.instance
  local L4_209759, L5_209760 = L1_209756.model.actions.hero_event.get_modifier, L1_209756.model.actions.hero_event
  L4_209759 = L4_209759(L5_209760, L1_209756:server_time())
  L4_209759 = L4_209759 or 1
  A0_209755.modifier = L4_209759
  L5_209760 = A0_209755
  L4_209759 = A0_209755.setup_ui
  L4_209759(L5_209760)
end

L9_209746.setup_window = L10_209747

function L10_209747(A0_209761)
  local L1_209762, L2_209763, L3_209764, L4_209765
  L1_209762 = L3_209740.instance
  L2_209763 = L1_209762.model
  L2_209763 = L2_209763.hero_event_enemy_map
  L3_209764 = L2_209763.state
  L3_209764 = L3_209764.resources_point
  L4_209765 = L2_209763[L3_209764]
  if L4_209765:is_completed() then
    A0_209761._point_id = L3_209764
    A0_209761._point = L4_209765
    local L5_209766, L6_209767 = A0_209761._point:dump(), A0_209761._point
    A0_209761.point_data = L5_209766
    L5_209766 = L4_209741.hero_event_battle_resources
    L5_209766 = L5_209766.by_id_sorted
    return L5_209766
  end
end

L9_209746.fill_battle_buffs = L10_209747

function L10_209747(A0_209768, A1_209769, A2_209770)
  local L3_209771 = A1_209769.findWidget, A1_209769, "cell"
  L3_209771 = L3_209771(A1_209769, "cell")
  if not L3_209771 then
    return
  end
  L9_209746.fill_buff_layout(L3_209771, A2_209770)
  local L4_209772, L5_209773 = A1_209769.findWidget, A1_209769, "description"
  local L4_209772, L6_209774 = L4_209772(L5_209773, "description"), "description"
  L5_209773 = L6_209743.colors
  L5_209773 = L5_209773.attrib
  L6_209774 = A2_209770.amount
  if A2_209770.type == L7_209744.reward_type.he_coins and A0_209768.modifier > 1 then
    L5_209773 = L6_209743.colors.attrib_base
    L6_209774 = L6_209774 * A0_209768.modifier
  end
  local L11_209779 = L0_209737.format, {L13_209781}, TRSTR["hero_event.resoutces_" .. A2_209770.id .. ".descr"], L5_209773, "x", L8_209745.int_to_string
  local L12_209780 = {L13_209781}, TRSTR["hero_event.resoutces_" .. A2_209770.id .. ".descr"], L5_209773, "x", L8_209745.int_to_string(L6_209774), "#ffffff"
  local L13_209781 = TRSTR["hero_event.resoutces_" .. A2_209770.id .. ".descr"], L5_209773 .. "x" .. L8_209745.int_to_string(L6_209774) .. "#ffffff"
  L12_209780.arg = L5_209773 .. "x" .. L8_209745.int_to_string(L6_209774) .. "#ffffff"
  L11_209779 = L11_209779(L12_209780)
  L4_209772.caption = L11_209779
  L11_209779 = L9_209746.baseclass
  L11_209779 = L11_209779.fill_buff
  L12_209780 = A0_209768
  L13_209781 = A1_209769
  L11_209779(L12_209780, L13_209781, A2_209770)
  local L10_209778 = A2_209770
end

L9_209746.fill_buff = L10_209747

function L10_209747(A0_209782, A1_209783, A2_209784)
  local L3_209785
  L3_209785 = L7_209744.reward_type
  L3_209785 = L3_209785._tostring
  L3_209785 = L3_209785[A1_209783.type]
  local L4_209786 = A0_209782.findSkinWidget, A0_209782, "icon"
  L4_209786 = L4_209786(A0_209782, "icon")
  L4_209786.image = L6_209743.get_ressources_image(L3_209785)
  local L5_209787 = A0_209782.findSkinWidget, A0_209782, "hero_frame"
  L5_209787 = L5_209787(A0_209782, "hero_frame")
  L5_209787.colour = "#91ff1c"
  A0_209782:setUserString("create_fireworks", L3_209785)
  local L6_209788, L7_209789 = A0_209782.setUserString, A0_209782, "item_amount"
  local L8_209790 = "item_amount", A1_209783.amount
  L6_209788(L7_209789, L8_209790, A1_209783.amount)
  local L9_209791 = A1_209783.amount
end

L9_209746.fill_buff_layout = L10_209747

function L10_209747(A0_209792, A1_209793)
  local L2_209794 = L2_209739.hero_event_choose_buff, {
    type = A0_209792._battle_buff_type,
    buff_id = A1_209793.id,
    point_id = A0_209792._point_id
  }
  local L4_209796 = {
    type = A0_209792._battle_buff_type,
    buff_id = A1_209793.id,
    point_id = A0_209792._point_id
  }
  return L2_209794(L4_209796)
end

L9_209746.create_choose_cmd = L10_209747

function L10_209747(A0_209797, A1_209798, A2_209799)
  local L3_209800, L4_209801
  L3_209800 = L3_209740.instance
  L4_209801 = L3_209800.model
  L4_209801 = L4_209801.hero_event_enemy_map
  local L5_209802 = L4_209801:find_last_win_point()
  local L6_209803, L7_209804 = L4_209801[L5_209802]:dump(), L4_209801[L5_209802]
  L7_209804 = {}
  L7_209804.k1 = L4_209801:get_current_level()
  L7_209804.mechanics = "hero_event"
  L7_209804.amount = A2_209799.amount
  L7_209804.type = A0_209797._battle_buff_type
  L7_209804.sub_type = A2_209799.id
  L7_209804.k2 = L6_209803.type
  L7_209804.k3 = L6_209803.def.line
  local L8_209805 = application.stat.send_event, application.stat, "buff_choice"
  L8_209805(application.stat, "buff_choice", L7_209804)
  local L11_209808 = application.stat
  L8_209805 = L6_209743.stat_rewards
  L11_209808 = A1_209798.rewards
  L11_209808 = L11_209808 or {}
  L8_209805(L11_209808, {mechanics = "hero_event"})
  local L10_209807 = {mechanics = "hero_event"}
end

L9_209746.send_stat_mechanics = L10_209747
return L9_209746
