local L0_269713 = require, "utils.common"
local L0_269713, L1_269714 = L0_269713("utils.common"), "utils.common"
L1_269714 = require
local L1_269714, L2_269715 = L1_269714("window.settings.settings_language_modal"), "window.settings.settings_language_modal"
L2_269715 = require
L2_269715 = L2_269715("client.context")
local L3_269716 = L0_269713.class, L1_269714
local L3_269716, L4_269717 = L3_269716(L1_269714), L1_269714
L3_269716.name = "select_region"
L3_269716.parent_visible = true

function L4_269717()
  local L0_269718
  L0_269718 = {
    L4_269722,
    L5_269723,
    L6_269724,
    L7_269725,
    L8_269726,
    L9_269727,
    {loc = "ptbr", name = "Portugu\195\170s"},
    {loc = "id", name = "Bahasa"},
    {loc = "es", name = "Espa\195\177ol"},
    {
      loc = "uk",
      name = "\208\163\208\186\209\128\208\176\209\151\208\189\209\129\209\140\208\186\208\176"
    }
  }
  local L4_269722 = {
    loc = "intl",
    name = TRSTR["chat.international"]
  }, {loc = "en", name = "English"}, {
    loc = "ru",
    name = "\208\160\209\131\209\129\209\129\208\186\208\184\208\185"
  }, {loc = "de", name = "Deutsch"}, {loc = "fr", name = "Fran\195\167ais"}
  local L5_269723 = {loc = "en", name = "English"}, {
    loc = "ru",
    name = "\208\160\209\131\209\129\209\129\208\186\208\184\208\185"
  }, {loc = "de", name = "Deutsch"}, {loc = "fr", name = "Fran\195\167ais"}, {loc = "it", name = "Italiano"}
  local L6_269724 = {
    loc = "ru",
    name = "\208\160\209\131\209\129\209\129\208\186\208\184\208\185"
  }, {loc = "de", name = "Deutsch"}, {loc = "fr", name = "Fran\195\167ais"}, {loc = "it", name = "Italiano"}, {loc = "ptbr", name = "Portugu\195\170s"}
  local L7_269725 = {loc = "de", name = "Deutsch"}, {loc = "fr", name = "Fran\195\167ais"}, {loc = "it", name = "Italiano"}, {loc = "ptbr", name = "Portugu\195\170s"}, {loc = "id", name = "Bahasa"}
  local L8_269726 = {loc = "fr", name = "Fran\195\167ais"}, {loc = "it", name = "Italiano"}, {loc = "ptbr", name = "Portugu\195\170s"}, {loc = "id", name = "Bahasa"}, {loc = "es", name = "Espa\195\177ol"}
  local L9_269727 = {loc = "it", name = "Italiano"}, {loc = "ptbr", name = "Portugu\195\170s"}, {loc = "id", name = "Bahasa"}, {loc = "es", name = "Espa\195\177ol"}, {
    loc = "uk",
    name = "\208\163\208\186\209\128\208\176\209\151\208\189\209\129\209\140\208\186\208\176"
  }
  local L10_269728 = {loc = "ptbr", name = "Portugu\195\170s"}
  L4_269722 = Sandbox
  L4_269722 = L4_269722.SystemFont
  if L4_269722 then
    L4_269722 = table
    L4_269722 = L4_269722.insert
    L5_269723 = L0_269718
    L6_269724 = {}
    L6_269724.loc = "ko"
    L6_269724.name = "\237\149\156\234\181\173\236\150\180, \236\161\176\236\132\160\235\167\144"
    L4_269722(L5_269723, L6_269724)
    L4_269722 = table
    L4_269722 = L4_269722.insert
    L5_269723 = L0_269718
    L6_269724 = {}
    L6_269724.loc = "ja"
    L6_269724.name = "\230\151\165\230\156\172\232\170\158"
    L4_269722(L5_269723, L6_269724)
    L4_269722 = table
    L4_269722 = L4_269722.insert
    L5_269723 = L0_269718
    L6_269724 = {}
    L6_269724.loc = "zh"
    L6_269724.name = "\228\184\173\230\150\135"
    L4_269722(L5_269723, L6_269724)
  end
  return L0_269718
end

L3_269716.get_regions = L4_269717

function L4_269717(A0_269729)
  local L1_269730 = L3_269716.baseclass._init, A0_269729
  L1_269730(A0_269729)
  local L2_269731 = A0_269729
  L1_269730 = L3_269716.get_regions
  L1_269730 = L1_269730()
  A0_269729.localizations = L1_269730
  L1_269730 = L2_269715.instance
  L1_269730 = L1_269730.global_chat
  L1_269730 = L1_269730.language
  A0_269729.curr_lang = L1_269730
end

L3_269716._init = L4_269717

function L4_269717(A0_269732, A1_269733, A2_269734)
  A1_269733:findWidget("loc_cell").visible = true
  A1_269733:findWidget("frame").selected = A2_269734 == A0_269732.localization
  local L3_269735, L4_269736 = A1_269733.findWidget, A1_269733, "name"
  local L3_269735, L5_269737 = L3_269735(L4_269736, "name"), "name"
  L4_269736 = A2_269734.name
  L3_269735.caption = L4_269736
end

L3_269716.fill_element = L4_269717
return L3_269716
