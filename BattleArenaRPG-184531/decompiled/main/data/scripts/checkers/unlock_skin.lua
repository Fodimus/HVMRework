local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "checkers.base"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L1_1.class
L9_1 = L0_1
L8_1 = L8_1(L9_1)
L8_1.name = "unlock_skin"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = {}
  L1_2.hero = L2_2
  L2_2 = {}
  L1_2.titan = L2_2
  A0_2.dropped = L1_2
end

L8_1._init = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = L8_1.baseclass
  L3_2 = L3_2.process
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = pairs
  L4_2 = A1_2.model
  L4_2 = L4_2.inventory
  L4_2 = L4_2.skins
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.dropped
    L8_2 = L8_2.hero
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2[L9_2] = true
    L8_2 = log
    L8_2 = L8_2.debug
    L9_2 = "[unlock_skin hero]"
    L10_2 = "schedule "
    L11_2 = tonumber
    L12_2 = L6_2
    L11_2, L12_2 = L11_2(L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
    A0_2.triggered = true
  end
  L3_2 = pairs
  L4_2 = A1_2.model
  L4_2 = L4_2.inventory
  L4_2 = L4_2.titans_skins
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = A0_2.dropped
    L8_2 = L8_2.titan
    L9_2 = tonumber
    L10_2 = L6_2
    L9_2 = L9_2(L10_2)
    L8_2[L9_2] = true
    L8_2 = log
    L8_2 = L8_2.debug
    L9_2 = "[unlock_skin titan]"
    L10_2 = "schedule "
    L11_2 = tonumber
    L12_2 = L6_2
    L11_2, L12_2 = L11_2(L12_2)
    L8_2(L9_2, L10_2, L11_2, L12_2)
    A0_2.triggered = true
  end
end

L8_1.process = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L6_1.current_scene
  if L1_2 then
    L1_2 = L6_1.current_scene
    L1_2 = L1_2.top_modal
    if L1_2 then
      L1_2 = L6_1.current_scene
      L1_2 = L1_2.top_modal
      L1_2 = L1_2.name
      if L1_2 then
        L1_2 = L6_1.current_scene
        L1_2 = L1_2.top_modal
        L1_2 = L1_2.name
        if L1_2 ~= "fortune_chest_opening_modal" then
          L1_2 = L6_1.current_scene
          L1_2 = L1_2.top_modal
          L1_2 = L1_2.name
          if L1_2 ~= "collection_chest_opening_modal" then
            goto lbl_24
          end
        end
        return
      end
    end
  end
  ::lbl_24::
  L1_2 = L4_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.get_checker
  L3_2 = "new_hero"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = L1_2.triggered
    if L2_2 then
      return
    end
  end
  L2_2 = L8_1.baseclass
  L2_2 = L2_2.present
  L3_2 = A0_2
  L2_2(L3_2)
  
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L1_3 = nil
    L2_3 = A0_2.dropped
    L2_3 = L2_3[A0_3]
    if not L2_3 then
      L2_3 = {}
    end
    while not L1_3 do
      L3_3 = pairs
      L4_3 = L2_3
      L3_3, L4_3, L5_3 = L3_3(L4_3)
      for L6_3, L7_3 in L3_3, L4_3, L5_3 do
        L1_3 = L6_3
        break
      end
      if not L1_3 then
        L3_3 = {}
        L2_3 = L3_3
        return
      end
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.skin_ready
      L5_3 = L1_3
      L6_3 = A0_3
      L3_3 = L3_3(L4_3, L5_3, L6_3)
      if not L3_3 then
        L2_3[L1_3] = nil
        L1_3 = nil
      end
    end
    return L1_3
  end
  
  L3_2 = "titan"
  L4_2 = L2_2
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L3_2 = "hero"
    L5_2 = L2_2
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  if not L4_2 then
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.accept_skin
  L7_2 = L4_2
  L8_2 = L3_2
  L5_2(L6_2, L7_2, L8_2)
end

L8_1.present = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = {}
  L3_2.hero = "skins"
  L3_2.titan = "titans_skins"
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.inventory
  L5_2 = L3_2[A2_2]
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2[A1_2]
  if L5_2 < 1 then
    L6_2 = false
    return L6_2
  end
  if A2_2 == "titan" then
    L6_2 = L3_1.titans_skins
    L6_2 = L6_2.by_id
    L6_2 = L6_2[A1_2]
    if L6_2 then
      goto lbl_24
    end
  end
  L6_2 = L3_1.skins
  L6_2 = L6_2.by_id
  L6_2 = L6_2[A1_2]
  ::lbl_24::
  if L6_2 then
    L7_2 = true
    return L7_2
  end
  L7_2 = false
  return L7_2
end

L8_1.skin_ready = L9_1

function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.dropped
  L3_2 = L3_2[A2_2]
  L3_2[A1_2] = nil
  L3_2 = next
  L4_2 = A0_2.dropped
  L4_2 = L4_2.hero
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = next
    L4_2 = A0_2.dropped
    L4_2 = L4_2.titan
    L3_2 = L3_2(L4_2)
  end
  A0_2.triggered = L3_2
  L3_2 = log
  L3_2 = L3_2.debug
  L4_2 = "[unlock_skin]"
  L5_2 = "exec accept for "
  L6_2 = A2_2
  L7_2 = A1_2
  L8_2 = A0_2.triggered
  L3_2(L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  if A2_2 == "titan" then
    L6_2 = L7_1.unit_type
    L3_2 = L6_2.titan
    L6_2 = L3_1.titans_skins
    L6_2 = L6_2.by_id
    L4_2 = L6_2[A1_2]
    L5_2 = "titans_skin"
  else
    L6_2 = L7_1.unit_type
    L3_2 = L6_2.hero
    L6_2 = L3_1.skins
    L6_2 = L6_2.by_id
    L4_2 = L6_2[A1_2]
    L5_2 = "skins"
  end
  L6_2 = L2_1.skin_accept
  L7_2 = {}
  L7_2.skin_id = A1_2
  L7_2.unit_type = L3_2
  L6_2 = L6_2(L7_2)
  L7_2 = L4_1.instance
  L8_2 = L7_2
  L7_2 = L7_2.execute_drop
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  if L7_2 then
    L8_2 = L6_2.accepted
    if L8_2 then
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.send_event
      L10_2 = "unlock_skin"
      L11_2 = {}
      L12_2 = L5_2
      L13_2 = L4_2.hero_id
      L11_2.k1 = L13_2
      L11_2.k2 = A1_2
      L11_2[1] = L12_2
      L8_2(L9_2, L10_2, L11_2)
      if A2_2 == "titan" then
        L8_2 = require
        L9_2 = "window.titans.info.new_skin_modal"
        L8_2 = L8_2(L9_2)
        L9_2 = A1_2
        L8_2 = L8_2(L9_2)
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
      else
        L8_2 = require
        L9_2 = "window.new_skin_modal"
        L8_2 = L8_2(L9_2)
        L9_2 = A1_2
        L8_2 = L8_2(L9_2)
        L10_2 = L8_2
        L9_2 = L8_2.show
        L9_2(L10_2)
      end
      L9_2 = L7_2
      L8_2 = L7_2.free
      L8_2(L9_2)
    else
      L8_2 = L5_1.send_skin_coins_gain_stat
      L9_2 = L6_2.currency
      L10_2 = L6_2.currency_count
      L11_2 = {}
      L11_2.stat_name = L5_2
      L11_2.mechanics = "compensation"
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = require
      L9_2 = "alerts.already_have_skin"
      L8_2 = L8_2(L9_2)
      L9_2 = {}
      L9_2.unit_type = L3_2
      L9_2.skin_id = A1_2
      L10_2 = L6_2.currency
      L9_2.currency = L10_2
      L10_2 = L6_2.currency_count
      L9_2.currency_count = L10_2
      L9_2.drop = L7_2
      L8_2 = L8_2(L9_2)
      L10_2 = L8_2
      L9_2 = L8_2.show
      L9_2(L10_2)
    end
  end
end

L8_1.accept_skin = L9_1
return L8_1
