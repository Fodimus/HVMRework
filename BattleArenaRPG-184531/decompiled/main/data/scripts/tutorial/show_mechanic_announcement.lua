local L0_186709 = require, "utils.common"
local L0_186709, L1_186710 = L0_186709("utils.common"), "utils.common"
L1_186710 = require
local L1_186710, L2_186711 = L1_186710("tutorial.mehanics_stage"), "tutorial.mehanics_stage"
L2_186711 = require
local L2_186711, L3_186712 = L2_186711("ui.scene_manager"), "ui.scene_manager"
L3_186712 = require
local L3_186712, L4_186713 = L3_186712("model.defs"), "model.defs"
L4_186713 = require
L4_186713 = L4_186713("client.utils")
local L5_186714 = L0_186709.class, L1_186710
local L5_186714, L6_186715 = L5_186714(L1_186710), L1_186710

function L6_186715(A0_186716, A1_186717)
  L5_186714.baseclass._init(A0_186716)
  local L3_186718 = L5_186714.baseclass._init
  A0_186716._data = A1_186717
end

L5_186714._init = L6_186715

function L6_186715(A0_186719, A1_186720)
  local L3_186721 = A1_186720.model.user.check_area_unlock, A1_186720.model.user, A0_186719._line
  do return L3_186721(A1_186720.model.user, A0_186719._line) end
  local L4_186722 = A1_186720.model.user
end

L5_186714.check_mehanics_ready = L6_186715

function L6_186715(A0_186723, A1_186724)
  A1_186724.mechanics = A0_186723._line
end

L5_186714.fill_data = L6_186715

function L6_186715(A0_186725)
  local L5_186730 = L5_186714.baseclass.start
  L5_186730(A0_186725)
  L5_186730 = log
  L5_186730 = L5_186730.debug
  L5_186730("stage unlock_mechanics", A0_186725._line, A0_186725._next_stage)
  L5_186730 = require
  local L5_186730, L2_186727 = L5_186730("alerts.mechanics_unlock"), "alerts.mechanics_unlock"
  L2_186727 = A0_186725._line
  local L3_186728, L4_186729 = application.thread.AddThread, application.thread, function()
    local L0_186731
    L0_186731 = nil
    if A0_186725._data then
      L0_186731 = L0_186709.copy(A0_186725._data)
    else
      L0_186731 = {}
    end
    if L2_186727 == "guild" then
      require("client.context").instance.guild:preload_random_guilds_for_join()
    end
    A0_186725:fill_data(L0_186731)
    local L1_186732 = L1_186726, L0_186731
    L1_186732 = L1_186732(L0_186731)
    L1_186732:show()
    L1_186732:wait_close()
    if L1_186732.show_mechanics then
      application.stat:send_event("tutorial", {
        L0_186731.mechanics,
        k1 = "start"
      })
      if L2_186711.current_scene.name == "MainScene" then
        L2_186711.current_scene:drop_modals()
      else
        L2_186711.current_scene:drop_modals()
        L2_186711.current_scene:close_scene_to_main()
      end
      local L4_186735 = assert(L4_186713.get_building_id(L2_186727)), application.stat.send_event, application.stat, "tutorial"
      local L5_186736 = application.stat.send_event, application.stat, "tutorial", {
        L0_186731.mechanics,
        k1 = "end"
      }
      local L7_186738 = application.stat
      L5_186736(L7_186738, "tutorial", {
        L0_186731.mechanics,
        k1 = "end"
      })
    end
    L4_186735 = A0_186725
    L5_186736 = L4_186735
    L4_186735 = L4_186735.complete
    L4_186735(L5_186736)
  end
  L3_186728(L4_186729, function()
    local L0_186731
    L0_186731 = nil
    if A0_186725._data then
      L0_186731 = L0_186709.copy(A0_186725._data)
    else
      L0_186731 = {}
    end
    if L2_186727 == "guild" then
      require("client.context").instance.guild:preload_random_guilds_for_join()
    end
    A0_186725:fill_data(L0_186731)
    local L1_186732 = L1_186726, L0_186731
    L1_186732 = L1_186732(L0_186731)
    L1_186732:show()
    L1_186732:wait_close()
    if L1_186732.show_mechanics then
      application.stat:send_event("tutorial", {
        L0_186731.mechanics,
        k1 = "start"
      })
      if L2_186711.current_scene.name == "MainScene" then
        L2_186711.current_scene:drop_modals()
      else
        L2_186711.current_scene:drop_modals()
        L2_186711.current_scene:close_scene_to_main()
      end
      local L4_186735 = assert(L4_186713.get_building_id(L2_186727)), application.stat.send_event, application.stat, "tutorial"
      local L5_186736 = application.stat.send_event, application.stat, "tutorial", {
        L0_186731.mechanics,
        k1 = "end"
      }
      local L7_186738 = application.stat
      L5_186736(L7_186738, "tutorial", {
        L0_186731.mechanics,
        k1 = "end"
      })
    end
    L4_186735 = A0_186725
    L5_186736 = L4_186735
    L4_186735 = L4_186735.complete
    L4_186735(L5_186736)
  end)
end

L5_186714.start = L6_186715

function L6_186715(A0_186739, A1_186740)
  local L2_186741, L3_186742, L4_186743
  L2_186741 = L3_186712.settings
  L2_186741 = L2_186741.campaign_task_available
  if L2_186741 then
    L2_186741 = A1_186740.model
    L2_186741 = L2_186741.user
    L2_186741 = L2_186741.team
    L2_186741 = L2_186741.level
    L3_186742 = L3_186712.settings
    L3_186742 = L3_186742.campaign_mechanics_hide_level
    if L2_186741 <= L3_186742 then
      L2_186741 = {L3_186742}
      L3_186742 = "MainScene"
      return L2_186741
  end
  else
    L2_186741 = {L3_186742, L4_186743}
    L3_186742 = "MainScene"
    L4_186743 = "CampaignScene"
    return L2_186741
  end
end

L5_186714.patch_scenes = L6_186715
return L5_186714
