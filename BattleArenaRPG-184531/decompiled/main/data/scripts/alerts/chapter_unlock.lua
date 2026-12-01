local L0_74170 = require, "utils.common"
local L0_74170, L1_74171 = L0_74170("utils.common"), "utils.common"
L1_74171 = require
local L1_74171, L2_74172 = L1_74171("ui.modal_base"), "ui.modal_base"
L2_74172 = require
local L2_74172, L3_74173 = L2_74172("model.defs"), "model.defs"
L3_74173 = require
local L3_74173, L4_74174 = L3_74173("client.context"), "client.context"
L4_74174 = require
local L4_74174, L5_74175 = L4_74174("model.commands"), "model.commands"
L5_74175 = require
local L5_74175, L6_74176 = L5_74175("model.constants"), "model.constants"
L6_74176 = require
local L6_74176, L7_74177 = L6_74176("ui.string"), "ui.string"
L7_74177 = require
L7_74177 = L7_74177("ui.scene_manager")
local L8_74178 = L0_74170.class, L1_74171
local L8_74178, L9_74179 = L8_74178(L1_74171), L1_74171
L8_74178.name = "chapter_unlock"

function L9_74179(A0_74180, A1_74181)
  L8_74178.baseclass._init(A0_74180)
  local L3_74182 = L8_74178.baseclass._init
  A0_74180.layout = "ui/alerts/mechanics_unlock.layout"
  L3_74182 = A1_74181.chapter_id
  A0_74180.chapter_id = L3_74182
  A0_74180.show_mechanics = nil
end

L8_74178._init = L9_74179

function L9_74179(A0_74183)
  L8_74178.baseclass.on_show(A0_74183)
  local L1_74184, L2_74185 = A0_74183.root.findWidget, A0_74183.root, "icon"
  L1_74184 = L1_74184(L2_74185, "icon")
  L2_74185 = "chapter"
  L2_74185 = L2_74185 .. "_next"
  local L3_74186 = "images/scenes/campaign/icons/map_", A0_74183.chapter_id
  L3_74186 = L3_74186 .. A0_74183.chapter_id .. "_icon.nxi"
  A0_74183.root.caption = TRSTR["alert.mechanics_unlock.header_" .. L2_74185]
  L1_74184.texture = L3_74186
  local L9_74192 = A0_74183.root:findWidget("description"), L0_74170.format, {
    TRSTR["alert.mechanics_unlock.description_" .. L2_74185],
    stage = A0_74183.chapter_id
  }, TRSTR, "alert.mechanics_unlock.description_" .. L2_74185
  local L8_74191 = L0_74170.format
  L8_74191 = L8_74191({
    TRSTR["alert.mechanics_unlock.description_" .. L2_74185],
    stage = A0_74183.chapter_id
  })
  L9_74192.caption = L8_74191
  L8_74191 = A0_74183
  L9_74192 = A0_74183.align_window_title
  L9_74192(L8_74191)
end

L8_74178.on_show = L9_74179

function L9_74179(A0_74193)
  L8_74178.baseclass.on_close(A0_74193)
  local L2_74194 = L8_74178.baseclass.on_close
end

L8_74178.on_close = L9_74179

function L9_74179(A0_74195)
  A0_74195.show_mechanics = true
  A0_74195:close()
  local L1_74196, L2_74197 = A0_74195.close, A0_74195
end

L8_74178.on_goto_MouseButtonClick = L9_74179
return L8_74178
