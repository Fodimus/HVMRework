local L0_80937, L4_80941, L5_80942, L6_80943, L7_80944 = require, "utils.common", nil, nil, nil
L0_80937 = L0_80937(L4_80941)
L4_80941 = require
L5_80942 = "utils.animation"
L4_80941 = L4_80941(L5_80942)
L5_80942 = require
L6_80943 = "model.defs"
L5_80942 = L5_80942(L6_80943)
L6_80943 = {}
L7_80944 = {}
L6_80943._hard_animation_cache = L7_80944
L7_80944 = 0
L6_80943.Popups = require("battle.popups")
L6_80943.default_skelet_scale = 0.09
L6_80943.gravity = -1800
L6_80943.deepProjectionY, L6_80943.deepProjectionX = 1, L7_80944
local L8_80945 = 1, Sandbox.Vector2f, 370, Sandbox.Vector2f, 0
local L10_80947 = Sandbox.Vector2f, 370, Sandbox.Vector2f(0, 0)

function L6_80943.transform_world(A0_80948, A1_80949, A2_80950)
  local L3_80951
  L3_80951 = nil
  local L7_80955 = type
  L7_80955 = L7_80955(A1_80949)
  if L7_80955 == "table" then
    L7_80955 = L6_80943
    local L5_80953 = A1_80949[1], A1_80949[2]
    local L7_80955, L6_80954 = L7_80955(L5_80953, A1_80949[2]), A1_80949[2]
    repeat
      L3_80951 = L7_80955
      do break end -- pseudo-goto
      L3_80951 = A1_80949
    until true
  end
  L7_80955 = A2_80950 or 0
  L5_80953 = L3_80951.x
  L6_80954 = L3_80951.y
  L6_80954 = L6_80954 * L4_80941
  L5_80953 = L5_80953 + L6_80954
  L8_80945.x = L5_80953
  L5_80953 = L7_80944
  L5_80953 = L5_80953 - L7_80955
  L6_80954 = L3_80951.y
  L6_80954 = L6_80954 * L5_80942
  L5_80953 = L5_80953 + L6_80954
  L8_80945.y = L5_80953
  L5_80953 = L8_80945
  return L5_80953
end

function L6_80943.untransform_world(A0_80956, A1_80957, A2_80958)
  local L3_80959, L4_80960, L5_80961
  L3_80959 = A2_80958 or 0
  L4_80960 = A1_80957.y
  L5_80961 = L7_80944
  L4_80960 = L4_80960 - L5_80961
  L4_80960 = L4_80960 + L3_80959
  L5_80961 = L5_80942
  L4_80960 = L4_80960 / L5_80961
  L5_80961 = {
    L6_80962,
    L7_80963,
    L8_80964
  }
  local L6_80962 = math.floor, A1_80957.x
  L6_80962 = L6_80962(A1_80957.x)
  local L7_80963 = math.floor, L4_80960
  local L7_80963, L8_80964 = L7_80963(L4_80960)
  return L5_80961
end

function L6_80943.load_animation(A0_80965, A1_80966)
  local L2_80967 = L2_80939.get_animations_info, L2_80939, A1_80966
  L2_80967 = L2_80967(L2_80939, A1_80966)
  if not L2_80967 then
    if not A0_80965._anim_rename then
      A0_80965._anim_rename = json.load("gamedata/tables/anim_map.json", application.resources)
    end
    local L3_80968 = A0_80965._anim_rename[A1_80966]
    A1_80966 = A0_80965._anim_rename[A1_80966] or A1_80966
  end
  L3_80968 = L1_80938.load_shared_spine_skeleton
  local L4_80969 = A1_80966, application.resources
  local L5_80970 = L2_80967 and L2_80967.anim, A0_80965._hard_animation_cache
  do return L3_80968(L4_80969, L5_80970, A0_80965._hard_animation_cache) end
  local L6_80971 = A0_80965._hard_animation_cache
end

function L6_80943.get_animation_filename(A0_80972, A1_80973)
  local L2_80974 = L2_80939.get_animations_info, L2_80939, A1_80973
  L2_80974 = L2_80974(L2_80939, A1_80973)
  if not L2_80974 then
    if not A0_80972._anim_rename then
      local L5_80977 = json.load("gamedata/tables/anim_map.json", application.resources)
      A0_80972._anim_rename = L5_80977
    end
    L5_80977 = A0_80972._anim_rename
    L5_80977 = L5_80977[A1_80973]
    A1_80973 = L5_80977 or A1_80973
  end
  L5_80977 = L1_80938.get_shared_spine_filename
  do return L5_80977(A1_80973) end
  local L4_80976 = A1_80973
end

function L6_80943.drop_cache(A0_80978)
  log.info("[battle]", "drop_cache")
  local L3_80981 = log.info
  L3_80981 = {}
  A0_80978._hard_animation_cache = L3_80981
  L3_80981 = Sandbox
  L3_80981 = L3_80981.SoundManager
  L3_80981 = L3_80981[3]
  L3_80981 = L3_80981.ClearCache
  if L3_80981 then
    L3_80981 = application
    L3_80981 = L3_80981.sound
    L3_80981 = L3_80981.ClearCache
    L3_80981(L3_80981)
    local L2_80980 = L3_80981
  end
end

L0_80937.class()._init = function(A0_80982, A1_80983)
  A0_80982.color = A1_80983:GetColorModificator()
  A0_80982.value = 0
  A0_80982.target = 0
  A0_80982.speed = 4
end
L0_80937.class().apply = function(A0_80984)
  local L1_80985, L2_80986
  L1_80985 = A0_80984.value
  L1_80985 = L1_80985 * 0.5
  L1_80985 = 1 - L1_80985
  L2_80986 = A0_80984.color
  local L3_80987 = Sandbox.Color, L1_80985
  local L4_80988 = L1_80985, L1_80985
  local L5_80989 = L1_80985, L1_80985
  local L6_80990 = L1_80985, 1
  local L3_80987, L7_80991 = L3_80987(L4_80988, L5_80989, L6_80990, 1), 1
  L2_80986.Color = L3_80987
end
L0_80937.class().set = function(A0_80992, A1_80993)
  A0_80992.target = A1_80993
end
L0_80937.class().set_visible = function(A0_80994, A1_80995)
  local L2_80996
  A0_80994.target = 0
  A0_80994.value = 0
  L2_80996 = A0_80994.color
  local L3_80997 = Sandbox.Color, 1
  local L4_80998 = 1, 1
  local L5_80999 = 1, 1
  local L6_81000 = 1
  local L3_80997, L7_81001 = L3_80997(L4_80998, L5_80999, L6_81000, A1_80995 and 1 or 0), A1_80995 and 1 or 0
  L2_80996.Color = L3_80997
end
L6_80943.Fader, L0_80937.class().update = L0_80937.class(), function(A0_81002, A1_81003)
  if A0_81002.target > A0_81002.value then
    A0_81002.value = A0_81002.value + A0_81002.speed * A1_81003
    if A0_81002.value > A0_81002.target then
      A0_81002.value = A0_81002.target
    end
    A0_81002:apply()
  elseif A0_81002.target < A0_81002.value then
    A0_81002.value = A0_81002.value - A0_81002.speed * A1_81003
    if A0_81002.value < A0_81002.target then
      A0_81002.value = A0_81002.target
    end
    A0_81002:apply()
    local L3_81004 = A0_81002.apply
  end
end
return L6_80943
