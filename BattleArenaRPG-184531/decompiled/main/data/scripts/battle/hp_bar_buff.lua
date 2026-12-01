local L0_78063, L10_78073, L11_78074 = require, "utils.common", nil
L0_78063 = L0_78063(L10_78073)
L10_78073 = require
L11_78074 = "model.defs"
L10_78073 = L10_78073(L11_78074)
L11_78074 = require
local L11_78074, L3_78066 = L11_78074("model.constants"), "model.constants"
L3_78066 = require
local L3_78066, L4_78067 = L3_78066("battle.hp_bar"), "battle.hp_bar"
L4_78067 = 30
local L5_78068 = L0_78063.class, L3_78066
local L5_78068, L6_78069 = L5_78068(L3_78066), L3_78066
L6_78069 = Sandbox
L6_78069 = L6_78069.Vector2f
local L7_78070 = Sandbox.Color, "#ff0000"
L7_78070 = L7_78070("#ff0000")
local L8_78071 = Sandbox.Color, "#299e0e"
local L8_78071, L9_78072 = L8_78071("#299e0e"), "#299e0e"

function L9_78072(A0_78075)
  local L1_78076, L2_78077
  L1_78076 = "#7fd55a"
  L2_78077 = L2_78065.shield_type
  L2_78077 = L2_78077.all
  if A0_78075 == L2_78077 then
    L1_78076 = "#7fd55a"
  else
    L2_78077 = L2_78065.shield_type
    L2_78077 = L2_78077.phisical
    if A0_78075 == L2_78077 then
      L1_78076 = "#d5d25a"
    else
      L1_78076 = "#d681fc"
    end
  end
  return L1_78076
end

function L5_78068._init(A0_78078, A1_78079, A2_78080, A3_78081)
  local L4_78082 = L9_78072, A3_78081[2]
  L4_78082 = L4_78082(A3_78081[2])
  A0_78078._is_player = true
  A0_78078.buff = A1_78079
  A0_78078.buff_id = A3_78081[3]
  A0_78078.unit = A2_78080
  A0_78078._container = Sandbox.Container()
  A0_78078._transform = A0_78078._container:GetTransformModificator()
  A0_78078._color = A0_78078._container:GetColorModificator()
  A0_78078._hp_visible_time = L1_78064.settings.time_hp_visible or 1
  A0_78078._hp_fade_time = L1_78064.settings.time_hp_fade or 0.5
  A0_78078._hp_percent = 0.99
  A0_78078._hp_target = 0.99
  A0_78078._hp_update_speed = 0.5
  A0_78078._hp_update_boost = 0
  A0_78078._hp_percent = 0.99
  A0_78078._hp_update_speed = 0.5
  A0_78078._bg = L0_78063.new({
    Sandbox.SpriteBox(),
    Image = images.battle.bar_bg_r,
    Pos = L6_78069(-L4_78067 * 0.5, -images.battle.bar_bg_r.Height * 0.5),
    Size = {
      L4_78067,
      images.battle.bar_bg_r.Height
    }
  })
  A0_78078._fg = L0_78063.new({
    battle.HPBar(),
    color1 = L4_78082,
    Pos = L6_78069(-L4_78067 * 0.5 + 1, -images.battle.bar_fg_mask.Height * 0.5),
    image = images.battle.bar_fg_mask
  })
  local L8_78086 = L0_78063.new, {
    L10_78088,
    Image = images.battle.bar_fg_overlay,
    Pos = L6_78069(-L4_78067 * 0.5 + 1, -images.battle.bar_fg_overlay.Height * 0.5)
  }, Sandbox.SpriteBox(), {
    5,
    images.battle.bar_fg_overlay.Height
  }, 5
  local L9_78087 = {
    L10_78088,
    Image = images.battle.bar_fg_overlay,
    Pos = L6_78069(-L4_78067 * 0.5 + 1, -images.battle.bar_fg_overlay.Height * 0.5)
  }, Sandbox.SpriteBox(), {
    5,
    images.battle.bar_fg_overlay.Height
  }, 5, images
  local L10_78088 = Sandbox.SpriteBox()
  L9_78087.Size = {
    5,
    images.battle.bar_fg_overlay.Height
  }
  L8_78086 = L8_78086(L9_78087)
  A0_78078._fg_overlay = L8_78086
  L8_78086 = A0_78078._container
  L9_78087 = L8_78086
  L8_78086 = L8_78086.AddObject
  L10_78088 = A0_78078._bg
  L8_78086(L9_78087, L10_78088)
  L8_78086 = A0_78078._container
  L9_78087 = L8_78086
  L8_78086 = L8_78086.AddObject
  L10_78088 = A0_78078._fg
  L8_78086(L9_78087, L10_78088)
  L8_78086 = A0_78078._container
  L9_78087 = L8_78086
  L8_78086 = L8_78086.AddObject
  L10_78088 = A0_78078._fg_overlay
  L8_78086(L9_78087, L10_78088)
  L8_78086 = L4_78067
  A0_78078.hp_bar_width = L8_78086
  L8_78086 = Sandbox
  L8_78086 = L8_78086.Vector2f
  L8_78086 = L8_78086()
  A0_78078._position = L8_78086
end

function L5_78068.update_visual(A0_78089)
  local L1_78090, L2_78091, L3_78092, L4_78093, L5_78094, L6_78095, L7_78096, L8_78097, L9_78098
  L1_78090 = A0_78089._hp_target
  L1_78090 = L1_78090 or A0_78089._hp_percent
  L2_78091 = A0_78089._hp_percent
  L3_78092 = A0_78089.hp_bar_width
  L3_78092 = L3_78092 - 2
  L3_78092 = L3_78092 * L1_78090
  L4_78093 = A0_78089.hp_bar_width
  L4_78093 = L4_78093 - 2
  L4_78093 = L4_78093 * L2_78091
  L5_78094 = L4_78093
  if L3_78092 < L4_78093 then
    L6_78095 = A0_78089._fg
    L7_78096 = A0_78089._is_player
    L7_78096 = L7_78096 and L7_78070
    L6_78095.color2 = L7_78096
    L6_78095 = A0_78089._fg
    L6_78095.width1 = L3_78092
    L6_78095 = A0_78089._fg
    L7_78096 = L4_78093 - L3_78092
    L6_78095.width2 = L7_78096
  elseif L3_78092 > L4_78093 then
    L6_78095 = A0_78089._fg
    L7_78096 = A0_78089._is_player
    L7_78096 = L7_78096 and L8_78071
    L6_78095.color2 = L7_78096
    L6_78095 = A0_78089._fg
    L6_78095.width1 = L4_78093
    L6_78095 = A0_78089._fg
    L7_78096 = L3_78092 - L4_78093
    L6_78095.width2 = L7_78096
    L5_78094 = L3_78092
  else
    L6_78095 = A0_78089._fg
    L6_78095.width1 = L3_78092
    L6_78095 = A0_78089._fg
    L6_78095.width2 = 0
  end
  L6_78095 = A0_78089._fg_overlay
  L7_78096 = {L8_78097, L9_78098}
  L8_78097 = L5_78094
  L9_78098 = images
  L9_78098 = L9_78098.battle
  L9_78098 = L9_78098.bar_fg_overlay
  L9_78098 = L9_78098.Height
  L6_78095.Size = L7_78096
  L6_78095 = A0_78089._fg_overlay
  L7_78096 = 1 < L5_78094
  L6_78095.Visible = L7_78096
end

return L5_78068
