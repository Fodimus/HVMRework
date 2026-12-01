local L0_44974, L1_44975, L2_44976, L3_44977, L4_44978, L5_44979

function L0_44974(A0_44983, A1_44984, A2_44985, A3_44986, A4_44987)
  local L7_44990 = A0_44983, A1_44984, A2_44985, A3_44986
  local L8_44991 = A1_44984, A2_44985, A3_44986, A4_44987
  L7_44990(L8_44991, A2_44985, A3_44986, A4_44987)
  local L9_44992 = A2_44985
  L7_44990 = relic
  L7_44990 = L7_44990.active_in_battle
  if not L7_44990 then
    L7_44990 = A1_44984.manually_casting
    if L7_44990 then
      L7_44990 = relic
      L8_44991 = L7_44990
      L7_44990 = L7_44990.activate
      L7_44990(L8_44991)
    end
  end
end

local L1_44975, L6_44980 = function(A0_44993)
  local L1_44994, L2_44995
  L1_44994 = A0_44993.current_skill
  if L1_44994 then
    L2_44995 = L1_44994.def
    L2_44995 = L2_44995.manual
    if L2_44995 then
      L2_44995 = L1_44994.casting
      if L2_44995 then
        L2_44995 = true
        return L2_44995
      end
    end
  end
end, nil

function L2_44976(A0_44996, A1_44997, A2_44998)
  local L3_44999
  L3_44999 = A1_44997.unit
  if L1_44975(L3_44999) then
    return false, "manually casting"
  end
  local L4_45000 = A0_44996, A1_44997
  local L5_45001 = A1_44997, A2_44998
  do return L4_45000(L5_45001, A2_44998) end
  local L6_45002 = A2_44998
end

function L3_44977(A0_45003, A1_45004)
  local L2_45005 = A0_45003, A1_45004
  L2_45005(A1_45004)
  local L3_45006 = A1_45004
  L2_45005 = A1_45004.unit
  if L2_45005 then
    L3_45006 = override_method
    local L4_45007 = L2_45005.cast_manual_skill, L0_44974
    L3_45006 = L3_45006(L4_45007, L0_44974)
    L2_45005.cast_manual_skill = L3_45006
    L3_45006 = L2_45005.manual_skill
    if L3_45006 then
      L3_45006 = L2_45005.manual_skill
      L4_45007 = override_method
      local L5_45008 = L3_45006.can_cast_with_target, L2_44976
      local L4_45007, L6_45009 = L4_45007(L5_45008, L2_44976), L2_44976
      L3_45006.can_cast_with_target = L4_45007
    end
  end
end

function L4_44978(A0_45010, A1_45011)
  local L2_45012
  L2_45012 = A0_45010.unit
  local L3_45013 = L2_45012:is_alive()
  if not L3_45013 then
    return
  end
  L3_45013 = L2_45012.mp
  L3_45013 = L3_45013 + A0_45010:get_arg0()
  local L4_45014 = L2_45012.set_mp, L2_45012, L3_45013
  L4_45014 = L4_45014(L2_45012, L3_45013)
  if L2_45012.delegate then
    if L4_45014 == 0 then
      L2_45012:add_info_popup({
        field = "mp",
        key = "battle.popup.energy_max"
      })
    else
      local L5_45015, L6_45016 = L2_45012.add_info_popup, L2_45012, {field = "mp"}
      local L9_45019 = {field = "mp"}, "+" .. L4_45014
      L9_45019.str = "+" .. L4_45014
      L5_45015(L6_45016, L9_45019)
    end
  end
end

L5_44979 = relic
L6_44980 = override_method
local L7_44981 = relic.apply_start_change, L3_44977
local L6_44980, L8_44982 = L6_44980(L7_44981, L3_44977), L3_44977
L5_44979.apply_start_change = L6_44980
L5_44979 = relic
L6_44980 = {L7_44981, L8_44982}
L7_44981 = {}
L7_44981.time = 0.5
L7_44981.name = "wait"
L8_44982 = {}
L8_44982.time = 0
L8_44982.name = "activate"
L8_44982.on_start = L4_44978
L5_44979.stages = L6_44980
