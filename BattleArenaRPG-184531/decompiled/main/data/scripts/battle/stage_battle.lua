local L0_79917, L6_79923 = require, "utils.common"
L0_79917 = L0_79917(L6_79923)
L6_79923 = require
local L6_79923, L2_79919 = L6_79923("battle.battle"), "battle.battle"
L2_79919 = require
local L2_79919, L3_79920 = L2_79919("utils.animation"), "utils.animation"
L3_79920 = require
L3_79920 = L3_79920("ui.utils")
local L4_79921 = L0_79917.class, L6_79923
local L4_79921, L5_79922 = L4_79921(L6_79923), L6_79923
L5_79922 = 3

function L4_79921.create_background(A0_79924)
  A0_79924.background_anim_container = L3_79920.create_delayed_container({
    pos = {
      application.size.width / 2,
      application.size.height / 2
    }
  })
  local L4_79928 = L3_79920.create_delayed_container, {}, {
    application.size.width / 2,
    application.size.height / 2
  }, application.size.width / 2, application
  local L5_79929 = {}
  L5_79929.pos = {
    application.size.width / 2,
    application.size.height / 2
  }
  L4_79928 = L4_79928(L5_79929)
  A0_79924.background_top_anim_container = L4_79928
  L4_79928 = L4_79921.baseclass
  L4_79928 = L4_79928.create_background
  L5_79929 = A0_79924
  L4_79928(L5_79929)
  L4_79928 = A0_79924.background_container
  L5_79929 = L4_79928
  L4_79928 = L4_79928.AddObject
  L4_79928(L5_79929, A0_79924.background_anim_container)
  L5_79929 = A0_79924
  L4_79928 = A0_79924.align_top_to_background
  L4_79928(L5_79929)
  L5_79929 = A0_79924
  L4_79928 = A0_79924.setup_background_offset
  L4_79928(L5_79929)
end

function L4_79921.setup_background_offset(A0_79930)
  local L1_79931, L2_79932, L3_79933
  L1_79931 = A0_79930.model
  L1_79931 = L1_79931.battle_def
  L1_79931 = L1_79931.waves
  L1_79931 = #L1_79931
  L1_79931 = L1_79931 - 1
  L2_79932 = 0
  L3_79933 = A0_79930.background
  L3_79933 = L3_79933.Width
  L3_79933 = L3_79933 * A0_79930.background_container:GetTransformModificator().ScaleX
  if L1_79931 ~= 0 then
    local L4_79934 = A0_79930:get_screen_step()
    L2_79932 = L4_79934
  end
  L4_79934 = application
  L4_79934 = L4_79934.size
  L4_79934 = L4_79934.width
  L4_79934 = L3_79933 - L4_79934
  L4_79934 = L4_79934 - L2_79932 * L1_79931
  local L5_79935, L6_79936 = A0_79930.background_container:GetTransformModificator(), A0_79930.background_container
  L6_79936 = -L4_79934
  L5_79935.TranslateX = L6_79936
  L5_79935 = -L4_79934
  A0_79930.start_offset = L5_79935
end

function L4_79921.get_screen_step(A0_79937)
  local L1_79938
  L1_79938 = A0_79937.background
  L1_79938 = L1_79938.Width
  local L2_79939, L3_79940 = A0_79937.background_container:GetTransformModificator(), A0_79937.background_container
  L2_79939 = L2_79939.ScaleX
  L1_79938 = L1_79938 * L2_79939
  L2_79939 = application
  L2_79939 = L2_79939.size
  L2_79939 = L2_79939.width
  L2_79939 = L1_79938 - L2_79939
  L3_79940 = L5_79922
  L3_79940 = L3_79940 - 1
  L2_79939 = L2_79939 / L3_79940
  return L2_79939
end

function L4_79921.move_heroes_forward(A0_79941, A1_79942)
  local L2_79943 = require, "battle.transition_wave"
  L2_79943 = L2_79943("battle.transition_wave")
  local L3_79944, L4_79945 = L2_79943().move_heroes_forward, L2_79943(), A0_79941
  L3_79944(L4_79945, A0_79941)
  local L5_79946 = A0_79941
end

function L4_79921.get_background_anim(A0_79947, A1_79948, A2_79949)
  local L3_79950 = L2_79919.load_skeleton_animation, {}
  local L6_79953 = {}, "/images/animations/", A1_79948, ".nxa"
  local L7_79954 = "/images/animations/" .. A1_79948 .. ".nxa"
  L6_79953.skelet = L7_79954
  L7_79954 = A2_79949 or 1
  L6_79953.scale = L7_79954
  L6_79953.shared = true
  L3_79950 = L3_79950(L6_79953)
  return L3_79950
end

function L4_79921.load_background(A0_79955)
  local L1_79956
  L1_79956 = A0_79955.model
  L1_79956 = L1_79956.wave_def
  L1_79956 = L1_79956.anim_bg
  L4_79921.baseclass.load_background(A0_79955)
  if not L1_79956 or L1_79956 == "" then
    return
  end
  local L2_79957 = A0_79955.get_background_anim, A0_79955, L1_79956
  L2_79957 = L2_79957(A0_79955, L1_79956 .. "_back")
  A0_79955.background_anim_container:AddObject(L2_79957.container)
  L2_79957.controller:StartAnimation("Loop", true)
  A0_79955.thread:AddThread(L2_79957.controller)
  local L3_79958 = A0_79955.get_background_anim, A0_79955, L1_79956
  L3_79958 = L3_79958(A0_79955, L1_79956 .. "_front")
  A0_79955.background_top_anim_container:AddObject(L3_79958.container, 2)
  L3_79958.controller:StartAnimation("Loop", true)
  local L7_79962 = L3_79958.controller.StartAnimation
  L7_79962 = A0_79955.thread
  L7_79962 = L7_79962.AddThread
  local L5_79960 = L7_79962, L3_79958.controller
  L7_79962(L5_79960, L3_79958.controller)
  local L6_79961 = L3_79958.controller
end

function L4_79921.align_top_to_background(A0_79963)
  L6_79969 = A0_79963.container
  local L5_79968, L6_79969, L7_79970 = A0_79963.container.GetTransformModificator, A0_79963.container, nil
  L5_79968 = L5_79968(L6_79969)
  L6_79969 = A0_79963.background_container
  L7_79970 = L6_79969
  L6_79969 = L6_79969.GetTransformModificator
  L6_79969 = L6_79969(L7_79970)
  L7_79970 = A0_79963.background_top_anim_container
  L7_79970 = L7_79970.GetTransformModificator
  local L7_79970, L4_79967 = L7_79970(L7_79970), L7_79970
  L4_79967 = L5_79968.ScaleX
  if L4_79967 == 0 then
    L4_79967 = 1
    if L4_79967 then
      goto lbl_17
    end
  end
  L4_79967 = L5_79968.ScaleX
  ::lbl_17::
  L7_79970.ScaleX = L6_79969.ScaleX / L4_79967
  L7_79970.ScaleY = L6_79969.ScaleY / (L5_79968.ScaleY == 0 and 1 or L5_79968.ScaleY)
  L7_79970.TranslateX = (L6_79969.TranslateX - L5_79968.TranslateX) / L4_79967
  L7_79970.TranslateY = (L6_79969.TranslateY - L5_79968.TranslateY) / (L5_79968.ScaleY == 0 and 1 or L5_79968.ScaleY)
end

function L4_79921.on_screen_resize(A0_79971)
  L4_79921.baseclass.on_screen_resize(A0_79971)
  A0_79971:align_top_to_background()
  local L2_79972 = A0_79971.align_top_to_background
end

return L4_79921
