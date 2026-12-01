local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "tutorial.mehanics_stage"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2._data = A1_2
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.model
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.check_chapter_unlock
  L4_2 = A0_2._data
  L4_2 = L4_2.chapter_id
  L5_2 = 1
  L2_2, L3_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L4_2 = ipairs
    L5_2 = L3_1.stages
    L5_2 = L5_2.by_chapter_id_sorted
    L6_2 = A0_2._data
    L6_2 = L6_2.chapter_id
    L5_2 = L5_2[L6_2]
    L4_2, L5_2, L6_2 = L4_2(L5_2)
    for L7_2, L8_2 in L4_2, L5_2, L6_2 do
      L9_2 = L8_2.level
      if L9_2 == 1 then
        L9_2 = A1_2.model
        L9_2 = L9_2.stages
        L10_2 = L8_2.id
        L9_2 = L9_2[L10_2]
        L10_2 = L9_2
        L9_2 = L9_2.is_unlocked
        L9_2 = L9_2(L10_2)
        if L9_2 then
          L9_2 = A1_2.model
          L9_2 = L9_2.stages
          L10_2 = L8_2.id
          L9_2 = L9_2[L10_2]
          L10_2 = L9_2
          L9_2 = L9_2.is_available
          L9_2, L10_2 = L9_2(L10_2)
          L3_2 = L10_2
          L2_2 = L9_2
          break
        end
        L2_2 = false
        L3_2 = "prev"
        break
      end
    end
  else
    L4_2 = unlock_by_team_level
    L5_2 = L3_2
    return L4_2, L5_2
  end
  L4_2 = log
  L4_2 = L4_2.debug
  L5_2 = "[tutorial] cmapaign check_mehanics_ready"
  L6_2 = A0_2._data
  L6_2 = L6_2.chapter_id
  L7_2 = L2_2
  L8_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_2
  L5_2 = L3_2
  return L4_2, L5_2
end

L4_1.check_mehanics_ready = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.start
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = log
  L1_2 = L1_2.debug
  L2_2 = "stage chapter unlock"
  L3_2 = A0_2._line
  L4_2 = A0_2._next_stage
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L2_1.current_scene
  L1_2 = L1_2.name
  if L1_2 == "CampaignScene" then
    L2_2 = A0_2
    L1_2 = A0_2.complete
    L1_2(L2_2)
    L1_2 = L2_1.current_scene
    L1_2 = L1_2.map
    if L1_2 then
      L1_2 = L2_1.current_scene
      L1_2 = L1_2.map
      L2_2 = L1_2
      L1_2 = L1_2.find_building
      L3_2 = A0_2._data
      L3_2 = L3_2.chapter_id
      L1_2 = L1_2(L2_2, L3_2)
    end
    if L1_2 then
      L3_2 = L1_2
      L2_2 = L1_2.update_visual
      L2_2(L3_2)
    end
  else
    L1_2 = require
    L2_2 = "alerts.chapter_unlock"
    L1_2 = L1_2(L2_2)
    L2_2 = A0_2._line
    L3_2 = application
    L3_2 = L3_2.thread
    L4_2 = L3_2
    L3_2 = L3_2.AddThread
    
    function L5_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = L1_2
      L1_3 = {}
      L2_3 = A0_2._data
      L2_3 = L2_3.chapter_id
      L1_3.chapter_id = L2_3
      L0_3 = L0_3(L1_3)
      L2_3 = L0_3
      L1_3 = L0_3.show
      L1_3(L2_3)
      L2_3 = L0_3
      L1_3 = L0_3.wait_close
      L1_3(L2_3)
      L1_3 = L0_3.show_mechanics
      if L1_3 then
        L2_3 = L2_1
        L3_3 = L2_3
        L2_3 = L2_3.present
        L4_3 = "CampaignScene"
        L2_3(L3_3, L4_3)
        L2_3 = L2_1.current_scene
        L3_3 = L2_3
        L2_3 = L2_3.animate_open_chapter
        L4_3 = A0_2._data
        L4_3 = L4_3.chapter_id
        L5_3 = L1_3
        L2_3(L3_3, L4_3, L5_3)
      end
      L2_3 = A0_2
      L3_3 = L2_3
      L2_3 = L2_3.complete
      L2_3(L3_3)
    end
    
    L3_2(L4_2, L5_2)
  end
end

L4_1.start = L5_1
return L4_1
