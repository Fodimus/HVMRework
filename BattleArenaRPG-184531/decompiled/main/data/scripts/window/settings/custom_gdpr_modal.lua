local L0_284839 = require, "utils.common"
local L0_284839, L1_284840 = L0_284839("utils.common"), "utils.common"
L1_284840 = require
local L1_284840, L2_284841 = L1_284840("ui.modal_base"), "ui.modal_base"
L2_284841 = require
local L2_284841, L3_284842 = L2_284841("model.defs"), "model.defs"
L3_284842 = require
local L3_284842, L4_284843 = L3_284842("ui.string"), "ui.string"
L4_284843 = require
local L4_284843, L5_284844 = L4_284843("client.context"), "client.context"
L5_284844 = require
L5_284844 = L5_284844("model.commands")
local L6_284845 = L0_284839.class, L1_284840
local L6_284845, L7_284846 = L6_284845(L1_284840), L1_284840
L6_284845.name = "custom_gdpr_window"

function L7_284846(A0_284847)
  L6_284845.baseclass._init(A0_284847)
  local L2_284848 = L6_284845.baseclass._init
  A0_284847.layout = "ui/settings/custom_gdpr_window.layout"
end

L6_284845._init = L7_284846

function L7_284846(A0_284849)
  L6_284845.baseclass.on_show(A0_284849)
  local L1_284850 = L4_284843.instance:get_platform()
  A0_284849._custom_gdpr = L2_284841.custom_gdpr.by_platform[L1_284850]
  A0_284849.root:findWidget("age_icon").image = application.resources:GetDelayedImage("gamedata/art/common/rating_6.nxi")
  local L2_284851 = A0_284849.root.findWidget, A0_284849.root, "terms"
  L2_284851 = L2_284851(A0_284849.root, "terms")
  local L3_284852, L4_284853 = A0_284849.root.findWidget, A0_284849.root, "privacy"
  L3_284852 = L3_284852(L4_284853, "privacy")
  L4_284853 = L3_284842.format_underline_text_button
  L4_284853(L3_284852, {
    text = TRSTR["settings.privacy_policy"],
    align = "Center",
    font = "ng_main_10"
  })
  L4_284853 = L3_284842.format_underline_text_button
  local L5_284854 = L2_284851, {
    text = TRSTR["settings.terms_of_usage"]
  }
  local L7_284856 = {
    text = TRSTR["settings.terms_of_usage"]
  }
  L7_284856.align = "Center"
  L7_284856.font = "ng_main_10"
  L4_284853(L5_284854, L7_284856)
end

L6_284845.on_show = L7_284846

function L7_284846(A0_284857)
  local L1_284858, L2_284859, L3_284860
  L1_284858 = A0_284857._custom_gdpr
  if L1_284858 then
    L1_284858 = A0_284857._custom_gdpr
    L1_284858 = L1_284858.privacy_link
    if L1_284858 then
      L1_284858 = application
      L1_284858 = L1_284858.app
      L2_284859 = L1_284858
      L1_284858 = L1_284858.CallExtension
      L3_284860 = "show_terms_window"
      local L4_284861 = json.encode, {
        link = A0_284857._custom_gdpr.privacy_link
      }
      local L6_284863 = {
        link = A0_284857._custom_gdpr.privacy_link
      }
      L4_284861, L6_284863 = L4_284861(L6_284863)
      L1_284858(L2_284859, L3_284860, L4_284861, L6_284863, L4_284861(L6_284863))
    end
  end
end

L6_284845.on_privacy_MouseButtonClick = L7_284846

function L7_284846(A0_284864)
  local L1_284865, L2_284866, L3_284867
  L1_284865 = A0_284864._custom_gdpr
  if L1_284865 then
    L1_284865 = A0_284864._custom_gdpr
    L1_284865 = L1_284865.terms_link
    if L1_284865 then
      L1_284865 = application
      L1_284865 = L1_284865.app
      L2_284866 = L1_284865
      L1_284865 = L1_284865.CallExtension
      L3_284867 = "show_terms_window"
      local L4_284868 = json.encode, {
        link = A0_284864._custom_gdpr.terms_link
      }
      local L6_284870 = {
        link = A0_284864._custom_gdpr.terms_link
      }
      L4_284868, L6_284870 = L4_284868(L6_284870)
      L1_284865(L2_284866, L3_284867, L4_284868, L6_284870, L4_284868(L6_284870))
    end
  end
end

L6_284845.on_terms_MouseButtonClick = L7_284846

function L7_284846(A0_284871)
  local L1_284872
  L1_284872 = A0_284871._accept_pressed
  local L2_284873
  if L1_284872 then
    return
  end
  L1_284872 = L4_284843.instance
  L2_284873 = L5_284844.accept_custom_gdpr
  L2_284873 = L2_284873({
    platform = L1_284872:get_platform()
  })
  local L5_284876 = L1_284872:execute(L2_284873)
  if L5_284876 then
    A0_284871._accept_pressed = true
    L5_284876 = L1_284872.force_commit
    L5_284876(L1_284872)
    L5_284876 = A0_284871.close
    L5_284876(A0_284871)
    local L4_284875 = A0_284871
  end
end

L6_284845.on_ok_MouseButtonClick = L7_284846
return L6_284845
