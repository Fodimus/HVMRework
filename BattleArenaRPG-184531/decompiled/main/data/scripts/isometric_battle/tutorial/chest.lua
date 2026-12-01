local L0_99971 = require, "utils.common"
local L0_99971, L1_99972 = L0_99971("utils.common"), "utils.common"
L1_99972 = require
local L1_99972, L2_99973 = L1_99972("isometric_battle.map_decor"), "isometric_battle.map_decor"
L2_99973 = require
local L2_99973, L3_99974 = L2_99973("isometric_battle.collectable_map_decor"), "isometric_battle.collectable_map_decor"
L3_99974 = require
local L3_99974, L4_99975 = L3_99974("isometric_battle.tutorial.hp_bar"), "isometric_battle.tutorial.hp_bar"
L4_99975 = require
L4_99975 = L4_99975("isometric_battle.tutorial.hover_class")
local L5_99976 = L0_99971.class, L1_99972
local L5_99976, L6_99977 = L5_99976(L1_99972), L1_99972
L6_99977 = Sandbox
L6_99977 = L6_99977.ContainerShader
L5_99976.container_class = L6_99977
L6_99977 = L2_99973.do_highligt
L5_99976.do_highligt = L6_99977
L6_99977 = L4_99975.check_touch
L5_99976.check_touch = L6_99977
L6_99977 = L4_99975.set_hover
L5_99976.set_hover = L6_99977
L6_99977 = L4_99975.start_selection
L5_99976.start_selection = L6_99977
L6_99977 = L4_99975.build_outline
L5_99976.build_outline = L6_99977
L6_99977 = L4_99975.clear_hover
L5_99976.clear_hover = L6_99977
L6_99977 = L4_99975.on_up
L5_99976.on_up = L6_99977

function L6_99977(A0_99978, ...)
  local L1_99979, L2_99980, L3_99981
  L1_99979 = L5_99976.baseclass
  L1_99979 = L1_99979._init
  L2_99980 = A0_99978
  L3_99981 = ...
  L1_99979(L2_99980, L3_99981)
  A0_99978.animation_prefix = "/images/animations/isometric_common_"
end

L5_99976._init = L6_99977

function L6_99977(A0_99982, A1_99983)
  L5_99976.baseclass.load_visual(A0_99982, A1_99983)
  if A0_99982.model.sp > 0 then
    A0_99982.bars = L3_99974({
      hp = A0_99982.model.sp,
      is_player = true,
      with_plus = true
    }, A0_99982)
    local L6_99988, L7_99989 = {
      hp = A0_99982.model.sp,
      is_player = true,
      with_plus = true
    }, A0_99982.bars.update_pos
    L7_99989(A0_99982.bars, {
      x = A0_99982.pos_transform.TranslateX,
      y = A0_99982.pos_transform.TranslateY
    }, A0_99982:get_hp_pos())
  end
  L6_99988 = A0_99982.object_container
  L7_99989 = shaders
  L7_99989 = L7_99989.fade
  L7_99989 = L7_99989.Clone
  L7_99989 = L7_99989(L7_99989)
  L6_99988.Shader = L7_99989
  L6_99988 = A0_99982.object_container
  L6_99988 = L6_99988.Shader
  L7_99989 = L6_99988
  L6_99988 = L6_99988.GetFloatUniform
  L6_99988 = L6_99988(L7_99989, "highligt")
  A0_99982.highligt = L6_99988
  L6_99988 = A0_99982.highligt
  L6_99988.Value = 0
  L6_99988 = Sandbox
  L6_99988 = L6_99988.ControllerUniformFloat
  L7_99989 = A0_99982.highligt
  L6_99988 = L6_99988(L7_99989)
  A0_99982.highligt_ctr = L6_99988
  L6_99988 = L0_99971.new
  L7_99989 = {
    (Sandbox.Processor())
  }
  L7_99989.Controller = A0_99982.highligt_ctr
  L6_99988 = L6_99988(L7_99989)
  A0_99982.highligt_pr = L6_99988
  L6_99988 = L4_99975
  L7_99989 = L6_99988
  L6_99988 = L6_99988.init
  L6_99988(L7_99989, A0_99982)
  local L4_99986 = A0_99982
end

L5_99976.load_visual = L6_99977

function L6_99977(A0_99990, A1_99991, A2_99992)
  L5_99976.baseclass.update(A0_99990, A1_99991, A2_99992)
  if A0_99990.bars then
    A0_99990.bars:do_update(A1_99991)
  end
  local L4_99993 = L4_99975.update, L4_99975, A0_99990
  local L5_99994 = L4_99975, A0_99990, A1_99991
  L4_99993(L5_99994, A0_99990, A1_99991)
  local L6_99995 = A0_99990
end

L5_99976.update = L6_99977

function L6_99977(A0_99996, A1_99997)
  local L2_99998, L4_100000 = A0_99996.bars, nil
  if not A0_99996.bars then
    return
  end
  L2_99998 = tonumber
  L4_100000 = A0_99996.bars
  L4_100000 = L4_100000._lable
  L4_100000 = L4_100000.Text
  L2_99998 = L2_99998(L4_100000)
  L4_100000 = A1_99997.sp
  if L4_100000 == L2_99998 then
    return
  end
  L4_100000 = {}
  L4_100000.diff = A1_99997.sp - L2_99998
  L4_100000.time = 0
  L4_100000.length = 0.5
  L4_100000.start_value = L2_99998
  L4_100000.with_plus = true
  A0_99996._hp_animation = L4_100000
end

L5_99976.update_hp_info = L6_99977

function L6_99977(A0_100001, A1_100002)
  A1_100002 = A1_100002 or 0.5
  L5_99976.baseclass.on_dead(A0_100001, A1_100002)
  local L2_100003, L3_100004 = A0_100001.update_hp_info, A0_100001, A0_100001.model
  L2_100003(L3_100004, A0_100001.model)
  local L4_100005 = A0_100001.model
end

L5_99976.on_dead = L6_99977

function L6_99977(A0_100006, A1_100007)
  L5_99976.baseclass.destroy(A0_100006, A1_100007)
  if A0_100006.bars then
    A0_100006.bars:destroy()
  end
  if A0_100006.highligt_pr then
    A0_100006.highligt_pr.OnEnd = nil
  end
  local L2_100008, L3_100009 = L4_99975.discard, L4_99975, A0_100006
  L2_100008(L3_100009, A0_100006)
  local L4_100010 = A0_100006
end

L5_99976.destroy = L6_99977

function L6_99977(A0_100011)
  local L1_100012
  L1_100012 = {}
  L1_100012.x = 10
  L1_100012.y = -120
  return L1_100012
end

L5_99976.get_hp_pos = L6_99977
return L5_99976
