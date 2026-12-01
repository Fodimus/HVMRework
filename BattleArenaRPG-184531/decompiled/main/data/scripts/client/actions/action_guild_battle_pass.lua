local L0_83708, L3_83711 = require, "client.context"
L0_83708 = L0_83708(L3_83711)
L3_83711 = require
local L3_83711, L2_83710 = L3_83711("utils.common"), "utils.common"
L2_83710 = L3_83711.class
local L4_83712 = require("client.actions.action_with_btn")
L2_83710 = L2_83710(L4_83712, require("client.actions.action_with_btn"))
L2_83710.place_area = "right_actions"
L2_83710.main_btn_layout = "ui/main/guild_bp_icon.layout"
L2_83710.priority = -1
L2_83710.line = 1

function L4_83712(A0_83713)
  local L2_83714 = L2_83710.baseclass._init, A0_83713, "guild_battle_pass"
  L2_83714(A0_83713, "guild_battle_pass")
  local L3_83715 = A0_83713
end

L2_83710._init = L4_83712

function L4_83712(A0_83716)
  local L1_83717
  L1_83717 = L0_83708.instance
  local L2_83718 = L1_83717:server_time()
  local L3_83719, L4_83720 = A0_83716:get(), A0_83716
  L4_83720 = L1_83717.guild
  if L3_83719.active and L4_83720:is_joined() then
    local L5_83721 = L4_83720:is_valid()
    if L5_83721 then
      L5_83721 = L1_83717.model
      L5_83721 = L5_83721.guild_battle_pass
      if L5_83721:need_start_season(L2_83718) then
      elseif L5_83721:need_finish_season(L2_83718) then
      else
        local L6_83722 = L5_83721:is_active(L2_83718)
        if L5_83721:is_active(L2_83718) then
          L6_83722 = require
          L6_83722 = L6_83722("window.guild.battle_pass.guild_battle_pass_modal")
          local L7_83723 = L6_83722, "quests"
          L7_83723 = L7_83723("quests")
          L7_83723:show()
          local L8_83724, L9_83725 = L7_83723.show, L7_83723
        end
      end
    end
  end
end

L2_83710.on_click = L4_83712

function L4_83712(A0_83726)
  local L2_83727
  L2_83727 = L0_83708.instance
  do return L2_83727.guild:is_joined() end
  local L3_83728, L4_83729 = L2_83727.guild, L2_83727.guild.is_joined
end

L2_83710.need_show_btn = L4_83712

function L4_83712(A0_83730)
  local L5_83735, L6_83736 = L2_83710.baseclass.get, nil
  L6_83736 = A0_83730
  L5_83735 = L5_83735(L6_83736)
  L6_83736 = L0_83708.instance
  local L3_83733, L4_83734 = L6_83736:server_time(), L6_83736
  L4_83734 = L6_83736.model
  L4_83734 = L4_83734.guild_battle_pass_daily_quests
  L5_83735.need_notification = L6_83736.model.guild_battle_pass:need_start_season(L3_83733) or L6_83736.model.guild_battle_pass:need_finish_season(L3_83733) or L4_83734:has_complete(L3_83733) or L4_83734:need_reset(L3_83733)
  if not L5_83735.need_notification and L6_83736.model.guild_battle_pass:get_season_def() then
    local L12_83742 = L6_83736.model.guild_battle_pass_rewards, L6_83736.model.guild_battle_pass, L6_83736.model.guild_battle_pass:get_season_def(), L6_83736.guild and L6_83736.guild:get_guild_battle_pass_progress(L6_83736.model.guild_battle_pass:get_season_def().id) or 0, L6_83736.model.guild_battle_pass_rewards:has_complete(L6_83736, L6_83736.guild and L6_83736.guild:get_guild_battle_pass_progress(L6_83736.model.guild_battle_pass:get_season_def().id) or 0)
    L5_83735.need_notification = L6_83736.model.guild_battle_pass_rewards:has_complete(L6_83736, L6_83736.guild and L6_83736.guild:get_guild_battle_pass_progress(L6_83736.model.guild_battle_pass:get_season_def().id) or 0)
  end
  L5_83735.override_text = L1_83709.format(TRSTR["action." .. L5_83735.name .. ".text"])
  local L8_83738 = L6_83736.model.guild_battle_pass, L6_83736.model.guild_battle_pass:get_my_pass_level(), "actions/icon_guild_bp_", L6_83736.model.guild_battle_pass:get_my_pass_level()
  local L9_83739 = L6_83736.model.guild_battle_pass:get_my_pass_level(), "actions/icon_guild_bp_", L6_83736.model.guild_battle_pass:get_my_pass_level(), "_action.nxi"
  local L10_83740 = "actions/icon_guild_bp_" .. L6_83736.model.guild_battle_pass:get_my_pass_level() .. "_action.nxi"
  L5_83735.icon = L10_83740
  return L5_83735
end

L2_83710.get = L4_83712

function L4_83712(A0_83743, A1_83744, A2_83745)
  local L3_83746 = A1_83744.findWidget, A1_83744, "image"
  L3_83746 = L3_83746(A1_83744, "image")
  local L4_83747, L5_83748 = L3_83746.findSkinWidget, L3_83746, "icon"
  L4_83747 = L4_83747(L5_83748, "icon")
  L5_83748 = A2_83745.icon
  local L6_83749, L7_83750 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  local L9_83752 = "gamedata/art/" .. L5_83748
  L6_83749 = L6_83749(L7_83750, L9_83752)
  L4_83747.image = L6_83749
end

L2_83710.additional_gui_update = L4_83712
return L2_83710
