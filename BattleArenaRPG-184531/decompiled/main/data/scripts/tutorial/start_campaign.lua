local L0_186819, L10_186829 = require, "utils.common"
L0_186819 = L0_186819(L10_186829)
L10_186829 = require
local L10_186829, L2_186821 = L10_186829("ui.scene_manager"), "ui.scene_manager"
L2_186821 = require
local L2_186821, L3_186822 = L2_186821("ui.utils"), "ui.utils"
L3_186822 = require
local L3_186822, L4_186823 = L3_186822("client.context"), "client.context"
L4_186823 = require
local L4_186823, L5_186824 = L4_186823("model.battle.hero"), "model.battle.hero"
L5_186824 = require
local L5_186824, L6_186825 = L5_186824("tutorial.open_campaign"), "tutorial.open_campaign"
L6_186825 = require
local L6_186825, L7_186826 = L6_186825("ui.tutorial_sound_btn"), "ui.tutorial_sound_btn"
L7_186826 = require
L7_186826 = L7_186826("platform.social")
local L8_186827 = L0_186819.class, L5_186824
local L8_186827, L9_186828 = L8_186827(L5_186824), L5_186824

function L9_186828(A0_186830)
  L8_186827.baseclass._init(A0_186830)
  local L2_186831 = L8_186827.baseclass._init
  A0_186830.back_allow = false
end

L8_186827._init = L9_186828

function L9_186828(A0_186832, A1_186833)
  local L2_186834, L3_186835
  L2_186834 = A0_186832.width
  L3_186835 = A1_186833 - 1
  L2_186834 = L2_186834 * L3_186835
  L2_186834 = L2_186834 * 0.5
  L3_186835 = A0_186832.height
  L3_186835 = L3_186835 * (A1_186833 - 1)
  L3_186835 = L3_186835 * 0.5
  local L4_186836 = math.floor, A0_186832.left
  L4_186836 = L4_186836(A0_186832.left - L2_186834 + 0.5)
  local L5_186837 = math.floor, A0_186832.top
  local L5_186837, L6_186838 = L5_186837(A0_186832.top - L3_186835 + 0.5), A0_186832.top - L3_186835 + 0.5
  L6_186838 = {}
  L6_186838.x = L4_186836
  L6_186838.y = L5_186837
  L6_186838.width = math.floor(A0_186832.width * A1_186833 + 0.5)
  local L7_186839 = math.floor, A0_186832.height
  local L7_186839, L8_186840 = L7_186839(A0_186832.height * A1_186833 + 0.5), A0_186832.height * A1_186833 + 0.5
  L6_186838.height = L7_186839
  return L6_186838
end

function L8_186827.start(A0_186841)
  local L5_186846, L6_186847, L7_186848, L8_186849 = L8_186827.baseclass.baseclass, nil, nil, nil
  L5_186846 = L5_186846.start
  L6_186847 = A0_186841
  L5_186846(L6_186847)
  L5_186846 = require
  L6_186847 = "map.campaign_map"
  L5_186846 = L5_186846(L6_186847)
  L6_186847 = require
  L7_186848 = "window.campaign.battle_start_modal"
  L6_186847 = L6_186847(L7_186848)
  L7_186848 = require
  L8_186849 = "window.campaign.hero_choose_modal"
  L7_186848 = L7_186848(L8_186849)
  L8_186849 = nil
  
  function open_campaign_window()
    local L0_186855, L1_186856 = L1_186842(), nil
    L0_186855.disable_manual_scroll = true
    
    function L1_186856(A0_186861, A1_186862)
      if A1_186862 ~= 1 then
        return
      end
      local L3_186863 = L1_186842.on_chapter_selected, A0_186861, A1_186862
      L3_186863(A0_186861, A1_186862)
      local L4_186864 = A0_186861
    end
    
    L0_186855.on_chapter_selected = L1_186856
    
    function L1_186856(A0_186865, A1_186866)
      local L2_186867
      L2_186867 = A1_186866 == 1
      return L2_186867
    end
    
    L0_186855.check_chapter_unlock = L1_186856
    
    function L1_186856(A0_186868, A1_186869)
      local L2_186870
      local L3_186871
      if not A1_186869 or A1_186869 == 1 then
        L2_186870 = L3_186822.instance
        L2_186870 = L2_186870.model
        L2_186870 = L2_186870.stages
        L2_186870 = L2_186870[1]
        L3_186871 = setmetatable
        local L4_186872 = {stars = 0}, {__index = L2_186870}
        do return L3_186871(L4_186872, {__index = L2_186870}) end
        local L5_186873 = {__index = L2_186870}
        repeat
          do break end -- pseudo-goto
          L2_186870 = L3_186822.instance
          L2_186870 = L2_186870.model
          L2_186870 = L2_186870.stages
          L3_186871 = A1_186869 or 1
          L2_186870 = L2_186870[L3_186871]
          return L2_186870
        until true
      end
    end
    
    local L2_186857, L3_186858 = require("ui.scene_manager").present, require("ui.scene_manager"), "CampaignScene"
    local L4_186859 = "CampaignScene", {map = L0_186855}
    L2_186857(L3_186858, L4_186859, {map = L0_186855})
    local L5_186860 = {map = L0_186855}
    
    function L2_186857(A0_186874, A1_186875)
      local L2_186876
      L2_186876 = L1_186820.current_scene
      L2_186876 = L2_186876.select_stage_gui
      L5_186846 = L2_186876
      L2_186876 = L1_186856
      L5_186846.get_stage_info = L2_186876
      
      function L2_186876(A0_186877, A1_186878)
        local L2_186879
        L2_186879 = A1_186878 == 1
        return L2_186879
      end
      
      L5_186846.is_stage_unlocked = L2_186876
      
      function L2_186876(A0_186880, A1_186881)
        if A1_186881.id == 1 then
          local L2_186882 = L2_186843, {stage_id = 1}
          local L2_186882, L3_186883 = L2_186882({stage_id = 1}), {stage_id = 1}
          L6_186847 = L2_186882
          L2_186882 = L1_186856
          L6_186847.get_stage_info = L2_186882
          L2_186882 = A0_186880
          
          function L3_186883(A0_186884)
            A0_186884:close()
            L2_186882:close()
          end
          
          L6_186847.go_next = L3_186883
        end
      end
      
      L5_186846.show_detail = L2_186876
    end
    
    L0_186855.show_stage_select_popup = L2_186857
    L4_186845 = L0_186855
  end
  
  if L1_186820.current_scene.name ~= "CampaignScene" then
  end
  local L11_186852 = nil, nil, "select_stage_gui", L1_186820.current_scene.name ~= "CampaignScene", application.stat.send_event, application.stat, "tutorial", {"campaign", k1 = "1"}
  local L13_186854
end

function L8_186827.show_battle_dialog(A0_186918, A1_186919, A2_186920, A3_186921, A4_186922)
  local L5_186923, L6_186924 = A0_186918.scene.show_dialog, A0_186918.scene, {
    hero = A3_186921[A4_186922],
    enemy = A1_186919[A2_186920]
  }
  local L8_186926 = {
    hero = A3_186921[A4_186922],
    enemy = A1_186919[A2_186920]
  }
  L5_186923(L6_186924, L8_186926)
end

return L8_186827
