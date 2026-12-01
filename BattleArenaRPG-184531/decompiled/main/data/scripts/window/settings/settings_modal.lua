local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.message_box"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box_timer"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.context"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.player_cell"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "window.settings.settings_language_modal"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.settings.settings_notification_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.settings.settings_select_avatar"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.string"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.anim.money_get"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "loader.protocol"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.actions"
L16_1 = L16_1(L17_1)
L17_1 = require
L18_1 = "loader.localization"
L17_1 = L17_1(L18_1)
L18_1 = require
L19_1 = "ui.string"
L18_1 = L18_1(L19_1)
L19_1 = require
L20_1 = "client.profanity"
L19_1 = L19_1(L20_1)
L20_1 = L0_1.class
L21_1 = L1_1
L20_1 = L20_1(L21_1)
L20_1.name = "settings_modal"
L21_1 = require
L22_1 = "client.social"
L21_1 = L21_1(L22_1)
L22_1 = {}
L23_1 = "fb"
L24_1 = "t"
L25_1 = "instagram"
L26_1 = "youtube"
L22_1[1] = L23_1
L22_1[2] = L24_1
L22_1[3] = L25_1
L22_1[4] = L26_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L20_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/settings/window.layout"
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.music_volume
  if not L1_2 then
    L1_2 = 70
  end
  A0_2.music_value = L1_2
  L1_2 = application
  L1_2 = L1_2.profile
  L1_2 = L1_2.sound_volume
  if not L1_2 then
    L1_2 = 70
  end
  A0_2.sound_value = L1_2
  L1_2 = L10_1.get_localisations
  L1_2 = L1_2()
  L2_2 = {}
  A0_2.localization = L2_2
  L2_2 = application
  L2_2 = L2_2.profile
  L2_2 = L2_2.language
  if not L2_2 then
    L2_2 = "auto"
  end
  L3_2 = 1
  L4_2 = #L1_2
  L5_2 = 1
  for L6_2 = L3_2, L4_2, L5_2 do
    L7_2 = L1_2[L6_2]
    L7_2 = L7_2.loc
    if L7_2 == L2_2 then
      L7_2 = L1_2[L6_2]
      A0_2.localization = L7_2
    end
  end
  L3_2 = application
  L3_2 = L3_2.is_china_build
  if not L3_2 then
    L3_2 = application
    L3_2 = L3_2.disable_language_change
  end
  A0_2._disable_language_change = L3_2
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "self._disable_language_change:"
  L5_2 = A0_2._disable_language_change
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.prepare_alpha_version
  L3_2(L4_2)
end

L20_1._init = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = L5_1
  L3_2 = L2_2
  L2_2 = L2_2.is_canvas
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.GetCanvasNetwork
    L2_2 = L2_2(L3_2)
    if L2_2 == "od" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt in OD (OK)"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_social_info
      L4_2 = L1_2
      L5_2 = "od"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_promo_info
      L4_2 = L1_2
      L3_2(L4_2)
      return L1_2
    elseif L2_2 == "mailru" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt in mailru"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_social_info_list
      L4_2 = L1_2
      L5_2 = {}
      L6_2 = "t"
      L7_2 = "youtube"
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_promo_info
      L4_2 = L1_2
      L3_2(L4_2)
      return L1_2
    elseif L2_2 == "vk" or L2_2 == "vk_fx" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt in yandex, vk and mailru"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_social_info_list
      L4_2 = L1_2
      L5_2 = {}
      L6_2 = "vk"
      L5_2[1] = L6_2
      L3_2(L4_2, L5_2)
      return L1_2
    elseif L2_2 == "esprit" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt in esprit"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_social_info_list
      L4_2 = L1_2
      L5_2 = {}
      L6_2 = "fb"
      L7_2 = "vk_esprit"
      L8_2 = "instagram"
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L5_2[3] = L8_2
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_promo_info
      L4_2 = L1_2
      L3_2(L4_2)
      return L1_2
    elseif L2_2 == "yandex" or L2_2 == "crazygames" or L2_2 == "fbgames" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt"
      L3_2(L4_2, L5_2)
      return L1_2
    elseif L2_2 == "fb" then
      L3_2 = log
      L3_2 = L3_2.info
      L4_2 = "[settings_modal]"
      L5_2 = "dont show all socials bnt in fb"
      L3_2(L4_2, L5_2)
      L3_2 = L20_1.add_social_info_list
      L4_2 = L1_2
      L5_2 = {}
      L6_2 = "fb"
      L7_2 = "t"
      L8_2 = "instagram"
      L9_2 = "youtube"
      L5_2[1] = L6_2
      L5_2[2] = L7_2
      L5_2[3] = L8_2
      L5_2[4] = L9_2
      L3_2(L4_2, L5_2)
      return L1_2
    end
  end
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_platform
  L2_2 = L2_2(L3_2)
  if L2_2 == "rustore" then
    return L1_2
  end
  L3_2 = ipairs
  L4_2 = L22_1
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L20_1.add_social_info
    L9_2 = L1_2
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
  return L1_2
end

L20_1.get_socials = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = ipairs
  L3_2 = A1_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L20_1.add_social_info
    L8_2 = A0_2
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L20_1.add_social_info_list = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = "social."
  L3_2 = A1_2
  L4_2 = ".url."
  L5_2 = platform
  L5_2 = L5_2.os
  L2_2 = L2_2 .. L3_2 .. L4_2 .. L5_2
  L3_2 = "social."
  L4_2 = A1_2
  L5_2 = ".url"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = L17_1
  L5_2 = L4_2
  L4_2 = L4_2.has_key
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = table
    L4_2 = L4_2.insert
    L5_2 = A0_2
    L6_2 = {}
    L6_2.social = A1_2
    L7_2 = TRSTR
    L8_2 = "social."
    L9_2 = A1_2
    L10_2 = ".name"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L7_2 = L7_2[L8_2]
    L6_2.name = L7_2
    L7_2 = images
    L7_2 = L7_2.icons
    L7_2 = L7_2[A1_2]
    L6_2.icon = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2[L3_2]
    L6_2.url = L7_2
    L7_2 = L17_1
    L8_2 = L7_2
    L7_2 = L7_2.has_key
    L9_2 = L2_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L7_2 = TRSTR
      L7_2 = L7_2[L2_2]
    end
    L6_2.platform_url = L7_2
    L4_2(L5_2, L6_2)
  end
end

L20_1.add_social_info = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = table
  L1_2 = L1_2.insert
  L2_2 = A0_2
  L3_2 = {}
  L3_2.social = "promo"
  L4_2 = TRSTR
  L4_2 = L4_2["promocode.button"]
  L3_2.name = L4_2
  L1_2(L2_2, L3_2)
end

L20_1.add_promo_info = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = L6_1.get_name_ban_info
  L2_2 = L5_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.get_user_name
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L2_2(L3_2)
  L1_2, L2_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  A0_2.name_banned = L1_2
  A0_2.prev_name = L2_2
  L3_2 = L5_1.instance
  L3_2 = L3_2.avatar
  A0_2.prev_avatar = L3_2
  L3_2 = A0_2.prev_avatar
  A0_2.avatar = L3_2
  L3_2 = L20_1.baseclass
  L3_2 = L3_2.on_show
  L4_2 = A0_2
  L3_2(L4_2)
  L3_2 = L5_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.get_platform
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.custom_gdpr
  L4_2 = L4_2.by_platform
  L4_2 = L4_2[L3_2]
  A0_2._custom_gdpr = L4_2
  L4_2 = application
  L4_2 = L4_2.sound
  L5_2 = L4_2
  L4_2 = L4_2.GetSound
  L6_2 = "sound/sample."
  L7_2 = application
  L7_2 = L7_2.sounds_ext
  if not L7_2 then
    L7_2 = "ogg"
  end
  L6_2 = L6_2 .. L7_2
  L4_2 = L4_2(L5_2, L6_2)
  A0_2.test_sound = L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "music"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "sound"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 100
  L7_2 = 100
  L8_2 = L6_2 + 1
  L4_2.scrollRange = L8_2
  L8_2 = L7_2 + 1
  L5_2.scrollRange = L8_2
  L8_2 = A0_2.music_value
  L4_2.scrollPosition = L8_2
  L8_2 = A0_2.sound_value
  L5_2.scrollPosition = L8_2
  L9_2 = L4_2
  L8_2 = L4_2.eventScrollChangePosition
  
  function L10_2(A0_3, A1_3)
    local L2_3
    if A1_3 < 5 then
      A1_3 = 0
    end
    L2_3 = application
    L2_3 = L2_3.sound
    L2_3.MusicVolume = A1_3
    L2_3 = application
    L2_3 = L2_3.profile
    L2_3.music_volume = A1_3
  end
  
  L8_2(L9_2, L10_2)
  L9_2 = L5_2
  L8_2 = L5_2.eventScrollChangePosition
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3
    if A1_3 < 5 then
      A1_3 = 0
    end
    L2_3 = application
    L2_3 = L2_3.sound
    L2_3.SoundsVolume = A1_3
    L2_3 = A0_2.test_sound
    L3_3 = L2_3
    L2_3 = L2_3.Play
    L2_3(L3_3)
    L2_3 = application
    L2_3 = L2_3.profile
    L2_3.sound_volume = A1_3
  end
  
  L8_2(L9_2, L10_2)
  L8_2 = A0_2._disable_language_change
  if L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.hide_language_panel
    L8_2(L9_2)
  else
    L9_2 = A0_2
    L8_2 = A0_2.configure_language
    L8_2(L9_2)
  end
  L8_2 = application
  L8_2 = L8_2.is_china_build
  if L8_2 then
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "feedback"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
  end
  L8_2 = L5_1.instance
  L8_2 = L8_2.model
  L8_2 = L8_2.user
  L8_2 = L8_2.stats
  L8_2 = L8_2.name_disabled
  if L8_2 == 0 then
    A0_2._name_change_enabled = true
  else
    A0_2._name_change_enabled = false
  end
  L9_2 = A0_2
  L8_2 = A0_2.configure_privacy_links
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.configure_platform_socials
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.configure_local_socials
  L8_2(L9_2)
  L9_2 = A0_2
  L8_2 = A0_2.update_window
  L8_2(L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "name_edit"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.prev_name
  L8_2.placeholder = L9_2
  L9_2 = A0_2.prev_name
  L8_2.caption = L9_2
  A0_2._name_edit_to_button = false
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "name_edit"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.eventKeyLostFocus
  
  function L11_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_2.root
    L3_3 = L2_3
    L2_3 = L2_3.findWidget
    L4_3 = "change_name"
    L2_3 = L2_3(L3_3, L4_3)
    btn = L2_3
    L2_3 = btn
    if A1_3 == L2_3 then
      A0_2._name_edit_to_button = true
    else
      A0_2._name_edit_to_button = false
    end
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = L5_1.instance
  L9_2 = L9_2.server_env
  L10_2 = L15_1.server
  if L10_2 == "https://preprod-server.battle.rbwtech.net" then
    L9_2 = "preprod"
  end
  L10_2 = require
  L11_2 = "loader.version"
  L10_2 = L10_2(L11_2)
  L11_2 = L10_2.is_prod
  L11_2 = L11_2()
  if not (not L9_2 or L11_2) or L11_2 and L9_2 ~= "prod" then
    L12_2 = A0_2.root
    L13_2 = A0_2.root
    L13_2 = L13_2.caption
    L14_2 = ": "
    L15_2 = L9_2
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
  end
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "version"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L10_2.host
  L13_2 = L13_2()
  L14_2 = "/"
  L15_2 = L10_2.static
  L15_2 = L15_2()
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.caption = L13_2
  L13_2 = A0_2
  L12_2 = A0_2.setup_alpha_version
  L12_2(L13_2)
end

L20_1.on_show = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "social_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = L21_1.get_social
  L3_2 = L3_2()
  L4_2 = L3_2.name
  if L4_2 then
    L4_2 = L3_2.connect_hidden
    if not L4_2 then
      L4_2 = L3_2.name
      L2_2[L4_2] = L3_2
    end
  end
  L4_2 = L21_1.get_additional_socials
  L4_2 = L4_2()
  L5_2 = pairs
  L6_2 = L4_2
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.social
    if L10_2 then
      L10_2 = L9_2.hidden
      if not L10_2 then
        L10_2 = L9_2.social
        L10_2 = L10_2.disabled
        if not L10_2 then
          L10_2 = L9_2.social
          L2_2[L8_2] = L10_2
        end
      end
    end
  end
  L5_2 = 0
  L6_2 = false
  L7_2 = pairs
  L8_2 = L2_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L14_2 = A0_2
    L13_2 = A0_2.build_social_button
    L15_2 = L1_2
    L16_2 = L11_2
    L17_2 = L5_2
    L13_2, L14_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L12_2 = L14_2
    L5_2 = L13_2
    if not L6_2 then
      L6_2 = L12_2
    end
  end
  L7_2 = next
  L8_2 = L2_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = A0_2
    L7_2 = A0_2.hide_social_panel
    L7_2(L8_2)
  else
    L8_2 = A0_2
    L7_2 = A0_2.align_social_panel
    L9_2 = L6_2
    L7_2(L8_2, L9_2)
  end
end

L20_1.configure_platform_socials = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "language_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L20_1.hide_language_panel = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "baha_social"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = "ui/settings/baha_social_button.layout"
  L4_2 = A0_2
  L3_2 = A0_2.get_socials
  L3_2 = L3_2(L4_2)
  L4_2 = ApplicationBase
  if L4_2 then
    L4_2 = ApplicationBase
    L4_2 = L4_2[3]
    L4_2 = L4_2.NeedShowCCPA
    if L4_2 then
      L4_2 = application
      L4_2 = L4_2.app
      L5_2 = L4_2
      L4_2 = L4_2.NeedShowCCPA
      L4_2 = L4_2(L5_2)
      if L4_2 then
        L4_2 = {}
        L5_2 = L1_2.width
        L5_2 = L5_2 - 160
        L5_2 = L5_2 - 4
        L6_2 = L1_2.height
        L4_2[1] = L5_2
        L4_2[2] = L6_2
        L1_2.size = L4_2
        L4_2 = L0_1.removeif
        L5_2 = L3_2
        
        function L6_2(A0_3)
          local L1_3
          L1_3 = A0_3.social
          L1_3 = L1_3 == "vk"
          return L1_3
        end
        
        L4_2(L5_2, L6_2)
        L4_2 = L0_1.removeif
        L5_2 = L3_2
        
        function L6_2(A0_3)
          local L1_3
          L1_3 = A0_3.social
          L1_3 = L1_3 == "t"
          return L1_3
        end
        
        L4_2(L5_2, L6_2)
        L4_2 = MyGUI
        L4_2 = L4_2.LayoutManager
        L4_2 = L4_2.getInstancePtr
        L4_2 = L4_2()
        L5_2 = L4_2
        L4_2 = L4_2.loadLayout
        L6_2 = "ui/settings/ccpa_panel.layout"
        L7_2 = ""
        L8_2 = A0_2.root
        L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
        L4_2 = L4_2[1]
        L6_2 = L4_2
        L5_2 = L4_2.findWidget
        L7_2 = "status"
        L5_2 = L5_2(L6_2, L7_2)
        
        function L6_2(A0_3)
          local L1_3, L2_3, L3_3
          L1_3 = L5_2
          L2_3 = L1_3
          L1_3 = L1_3.findSkinWidget
          L3_3 = "selector"
          L1_3 = L1_3(L2_3, L3_3)
          L2_3 = not A0_3
          L1_3.visible = L2_3
        end
        
        L7_2 = {}
        L8_2 = L1_2.position
        L8_2 = L8_2.left
        L9_2 = L1_2.width
        L8_2 = L8_2 + L9_2
        L8_2 = L8_2 + 4
        L9_2 = L1_2.position
        L9_2 = L9_2.top
        L7_2[1] = L8_2
        L7_2[2] = L9_2
        L4_2.position = L7_2
        L7_2 = L6_2
        L8_2 = application
        L8_2 = L8_2.app
        L9_2 = L8_2
        L8_2 = L8_2.GetCCPAStatus
        L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
        L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
        L8_2 = L4_2
        L7_2 = L4_2.eventMouseButtonClick
        
        function L9_2()
          local L0_3, L1_3, L2_3, L3_3
          L0_3 = application
          L0_3 = L0_3.app
          L1_3 = L0_3
          L0_3 = L0_3.GetCCPAStatus
          L0_3 = L0_3(L1_3)
          L0_3 = not L0_3
          L1_3 = application
          L1_3 = L1_3.app
          L2_3 = L1_3
          L1_3 = L1_3.SetCCPAStatus
          L3_3 = L0_3
          L1_3(L2_3, L3_3)
          L1_3 = L6_2
          L2_3 = L0_3
          L1_3(L2_3)
        end
        
        L7_2(L8_2, L9_2)
      end
    end
  end
  L4_2 = 120
  L5_2 = #L3_2
  if 1 < L5_2 then
    L5_2 = #L3_2
    L5_2 = 30 / L5_2
    if L5_2 then
      goto lbl_83
    end
  end
  L5_2 = L1_2.size
  L5_2 = L5_2.width
  L5_2 = L5_2 - L4_2
  L5_2 = L5_2 / 2
  ::lbl_83::
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L1_2.size
  L7_2 = L7_2.width
  L7_2 = L7_2 - L5_2
  L8_2 = #L3_2
  L7_2 = L7_2 / L8_2
  L7_2 = L7_2 - L5_2
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = ipairs
  L8_2 = L3_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = MyGUI
    L12_2 = L12_2.LayoutManager
    L12_2 = L12_2.getInstancePtr
    L12_2 = L12_2()
    L13_2 = L12_2
    L12_2 = L12_2.loadLayout
    L14_2 = L2_2
    L15_2 = ""
    L16_2 = L1_2
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L12_2 = L12_2[1]
    L14_2 = L12_2
    L13_2 = L12_2.changeWidgetSkin
    L15_2 = "nx_common_green_button"
    L13_2(L14_2, L15_2)
    L13_2 = L12_2.size
    L13_2.width = L6_2
    L12_2.size = L13_2
    L14_2 = L12_2.position
    L15_2 = L10_2 - 1
    L16_2 = L6_2 + L5_2
    L15_2 = L15_2 * L16_2
    L15_2 = L15_2 + L5_2
    L14_2.left = L15_2
    L12_2.position = L14_2
    L16_2 = L12_2
    L15_2 = L12_2.findWidget
    L17_2 = "label"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L13_2.width
    L16_2 = L16_2 - 19
    L13_2.width = L16_2
    L15_2.size = L13_2
    L17_2 = L12_2
    L16_2 = L12_2.findWidget
    L18_2 = "image"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L11_2.icon
    if L17_2 then
      L16_2.visible = true
      L17_2 = L11_2.icon
      L16_2.image = L17_2
      L17_2 = {}
      L18_2 = 19
      L19_2 = L15_2.position
      L19_2 = L19_2.top
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L15_2.position = L17_2
    else
      L16_2.visible = false
      L17_2 = {}
      L18_2 = L12_2.size
      L18_2 = L18_2.width
      L18_2 = L18_2 - 6
      L19_2 = L15_2.size
      L19_2 = L19_2.height
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L15_2.size = L17_2
      L17_2 = {}
      L18_2 = 3
      L19_2 = L15_2.position
      L19_2 = L19_2.top
      L17_2[1] = L18_2
      L17_2[2] = L19_2
      L15_2.position = L17_2
      L18_2 = L12_2
      L17_2 = L12_2.changeWidgetSkin
      L19_2 = "nx_common_gold_button"
      L17_2(L18_2, L19_2)
    end
    L17_2 = L11_2.name
    L15_2.caption = L17_2
    L18_2 = L12_2
    L17_2 = L12_2.eventMouseButtonClick
    
    function L19_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.on_link_button_action
      L2_3 = L11_2
      L0_3(L1_3, L2_3)
    end
    
    L17_2(L18_2, L19_2)
  end
  L7_2 = #L3_2
  if L7_2 == 0 then
    L1_2.visible = false
    L7_2 = A0_2.root
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = A0_2.root
    L9_2 = L9_2.size
    L9_2 = L9_2.width
    L10_2 = A0_2.root
    L10_2 = L10_2.height
    L11_2 = L1_2.size
    L11_2 = L11_2.height
    L10_2 = L10_2 - L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.size = L8_2
    L8_2 = A0_2
    L7_2 = A0_2.center_root
    L7_2(L8_2)
  end
end

L20_1.configure_local_socials = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = false
  L2_2 = application
  L2_2 = L2_2.didomi_supported
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.CallExtension
    L4_2 = "tcf_inited"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 == "true" then
      L1_2 = true
    end
  end
  L2_2 = application
  L2_2 = L2_2.didomi_supported
  if not L2_2 then
    L2_2 = application
    L2_2 = L2_2.app
    L3_2 = L2_2
    L2_2 = L2_2.CallExtension
    L4_2 = "video_ad_is_privacy_options_required"
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L1_2 = true
    end
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "terms"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "privacy"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "consent_btn"
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.visible = false
  L3_2.visible = false
  L4_2.visible = false
  L5_2 = platform
  L5_2 = L5_2.os
  if L5_2 ~= "android" then
    L5_2 = platform
    L5_2 = L5_2.os
    if L5_2 ~= "ios" then
      L5_2 = platform
      L5_2 = L5_2.os
      if L5_2 ~= "osx" then
        L5_2 = A0_2._custom_gdpr
        if not L5_2 then
          goto lbl_88
        end
      end
    end
  end
  L5_2 = L13_1.format_underline_text_button
  L6_2 = L3_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["settings.privacy_policy"]
  L7_2.text = L8_2
  L7_2.align = "Center"
  L7_2.font = "ng_main_8"
  L5_2(L6_2, L7_2)
  L5_2 = L13_1.format_underline_text_button
  L6_2 = L2_2
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["settings.terms_of_usage"]
  L7_2.text = L8_2
  L7_2.align = "Center"
  L7_2.font = "ng_main_8"
  L5_2(L6_2, L7_2)
  L2_2.visible = true
  L3_2.visible = true
  if L1_2 then
    L5_2 = L13_1.format_underline_text_button
    L6_2 = L4_2
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["settings.consent_btn_text"]
    L7_2.text = L8_2
    L7_2.align = "Center"
    L7_2.font = "ng_main_8"
    L5_2(L6_2, L7_2)
    L4_2.visible = true
  end
  ::lbl_88::
  L5_2 = {}
  if L1_2 then
    L6_2 = 6
    if L6_2 then
      goto lbl_95
    end
  end
  L6_2 = 82
  ::lbl_95::
  L7_2 = L3_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2.position = L5_2
  L5_2 = {}
  if L1_2 then
    L6_2 = 116
    if L6_2 then
      goto lbl_106
    end
  end
  L6_2 = 192
  ::lbl_106::
  L7_2 = L2_2.position
  L7_2 = L7_2.top
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L2_2.position = L5_2
end

L20_1.configure_privacy_links = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "change_language"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.localization
  L2_2 = L2_2.name
  L1_2.caption = L2_2
  L1_2 = A0_2.localization
  L1_2 = L1_2.name
  if L1_2 == "AUTO" then
    L1_2 = A0_2.root
    L2_2 = L1_2
    L1_2 = L1_2.findWidget
    L3_2 = "change_language"
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = TRSTR
    L2_2 = L2_2["button.auto"]
    L1_2.caption = L2_2
  end
  L1_2 = A0_2.localization
  L1_2 = L1_2.icon
  if L1_2 == "any" then
    L1_2 = platform
    L1_2 = L1_2.os
    if L1_2 ~= "ios" then
      L1_2 = platform
      L1_2 = L1_2.os
      if L1_2 ~= "osx" then
        L1_2 = platform
        L1_2 = L1_2.os
        if L1_2 ~= "mac" then
          goto lbl_38
        end
      end
    end
    L1_2 = A0_2.localization
    L1_2.icon = "ios"
    goto lbl_44
    ::lbl_38::
    L1_2 = platform
    L1_2 = L1_2.os
    if L1_2 == "android" then
      L1_2 = A0_2.localization
      L1_2.icon = "android"
    end
  end
  ::lbl_44::
end

L20_1.configure_language = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "social_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
  L2_2 = tonumber
  L4_2 = L1_2
  L3_2 = L1_2.getUserString
  L5_2 = "HideHeight"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = A0_2.root
  L4_2 = {}
  L5_2 = A0_2.root
  L5_2 = L5_2.width
  L6_2 = A0_2.root
  L6_2 = L6_2.height
  L6_2 = L6_2 - L2_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L3_2.size = L4_2
  L4_2 = A0_2
  L3_2 = A0_2.align_settings_panel
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.center_root
  L3_2(L4_2)
end

L20_1.hide_social_panel = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "social_panel"
  L2_2 = L2_2(L3_2, L4_2)
  if A1_2 then
    L3_2 = "MaximizedHeight"
    if L3_2 then
      goto lbl_11
    end
  end
  L3_2 = "CollapsedHeight"
  ::lbl_11::
  L4_2 = L2_2.height
  L5_2 = assert
  L6_2 = tonumber
  L8_2 = L2_2
  L7_2 = L2_2.getUserString
  L9_2 = L3_2
  L7_2, L8_2, L9_2, L10_2, L11_2 = L7_2(L8_2, L9_2)
  L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  if L4_2 == L5_2 then
    return
  end
  L6_2 = L2_2.coord
  L7_2 = L4_2 - L5_2
  L6_2.height = L5_2
  L2_2.coord = L6_2
  L8_2 = A0_2.root
  L9_2 = {}
  L10_2 = A0_2.root
  L10_2 = L10_2.width
  L11_2 = A0_2.root
  L11_2 = L11_2.height
  L11_2 = L11_2 - L7_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.size = L9_2
  L9_2 = A0_2
  L8_2 = A0_2.align_settings_panel
  L10_2 = L7_2
  L8_2(L9_2, L10_2)
  L9_2 = A0_2
  L8_2 = A0_2.center_root
  L8_2(L9_2)
end

L20_1.align_social_panel = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "settings_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.position
  L4_2 = L3_2.top
  L4_2 = L4_2 - A1_2
  L3_2.top = L4_2
  L2_2.position = L3_2
end

L20_1.align_settings_panel = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/settings/social_button.layout"
  L7_2 = ""
  L8_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = A3_2
  L7_2 = 0
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.configure_social_status
  L7_2 = L4_2
  L8_2 = A2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "button"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_social_button_action
    L2_3 = A2_2
    L0_3(L1_3, L2_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A2_2.show_logout
  if L6_2 then
    L7_2 = L4_2
    L6_2 = L4_2.findWidget
    L8_2 = "logout"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = L6_2
    L6_2 = L6_2.eventMouseButtonClick
    
    function L8_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
      L0_3 = A2_2.logout
      L0_3()
      L0_3 = application
      L0_3 = L0_3.stat
      L1_3 = L0_3
      L0_3 = L0_3.send_event
      L2_3 = "social_net"
      L3_3 = {}
      L4_3 = "logout"
      L5_3 = A2_2.prefix
      L3_3.k1 = L5_3
      L3_3[1] = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L6_2(L7_2, L8_2)
  end
  L6_2 = A0_2.social_buttons
  if not L6_2 then
    L6_2 = {}
    A0_2.social_buttons = L6_2
  end
  L6_2 = table
  L6_2 = L6_2.insert
  L7_2 = A0_2.social_buttons
  L8_2 = {}
  L8_2.root = L4_2
  L8_2.social = A2_2
  L6_2(L7_2, L8_2)
  L6_2 = tonumber
  L8_2 = A1_2
  L7_2 = A1_2.getUserString
  L9_2 = "ItemSpace"
  L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = L4_2.width
  L7_2 = A3_2 + L7_2
  L7_2 = L7_2 + L6_2
  L8_2 = L5_2
  return L7_2, L8_2
end

L20_1.build_social_button = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = false
  L2_2 = ipairs
  L3_2 = A0_2.social_buttons
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L8_2 = A0_2
    L7_2 = A0_2.configure_social_status
    L9_2 = L6_2.root
    L10_2 = L6_2.social
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    L1_2 = L7_2 or L1_2
    if not L7_2 then
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.align_social_panel
  L4_2 = L1_2
  L2_2(L3_2, L4_2)
end

L20_1.configure_social_statuses = L23_1

function L23_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L16_1.need_more_gems
  L5_2 = {}
  L6_2 = TRSTR
  L6_2 = L6_2["settings.need_gems_for_change_name"]
  L5_2.text_format = L6_2
  L6_2 = L0_1.format
  L7_2 = {}
  L8_2 = TRSTR
  L8_2 = L8_2["settings.need_gems_for_change_name.suffix"]
  L7_2.prev_name = A1_2
  L7_2.new_name = A2_2
  L7_2[1] = L8_2
  L6_2 = L6_2(L7_2)
  L5_2.suffix = L6_2
  L6_2 = L2_1.settings
  L6_2 = L6_2.name_change_cost
  L5_2.cost = L6_2
  L5_2.wait_callback = A3_2
  L4_2(L5_2)
end

L20_1.show_need_gems_wnd = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name_edit"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "on_name_edit_EditSelectAccept"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = MyGUI
  L3_2 = L3_2.InputManager
  L3_2 = L3_2.getInstancePtr
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.resetKeyFocusWidget
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_name
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L5_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.user
    L0_3 = L0_3.resources
    L0_3 = L0_3.gems
    L1_3 = L2_1.settings
    L1_3 = L1_3.name_change_cost
    if L0_3 >= L1_3 then
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.apply_name_changes
      L3_3 = L2_2
      L1_3(L2_3, L3_3)
    else
      L1_3 = A0_2.root
      L2_3 = L1_3
      L1_3 = L1_3.findWidget
      L3_3 = "name_edit"
      L1_3 = L1_3(L2_3, L3_3)
      L2_3 = A0_2.prev_name
      L1_3.caption = L2_3
    end
  end
  
  L4_2 = A0_2.prev_name
  if L2_2 ~= L4_2 then
    L4_2 = L5_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.user
    L4_2 = L4_2.stats
    L4_2 = L4_2.name_changed
    L4_2 = L4_2 == 1
    if L4_2 then
      L5_2 = L5_1.instance
      L5_2 = L5_2.model
      L5_2 = L5_2.user
      L5_2 = L5_2.resources
      L5_2 = L5_2.gems
      L6_2 = L2_1.settings
      L6_2 = L6_2.name_change_cost
      if L5_2 < L6_2 then
        L7_2 = A0_2
        L6_2 = A0_2.show_need_gems_wnd
        L8_2 = A0_2.prev_name
        L9_2 = L2_2
        L10_2 = L3_2
        L6_2(L7_2, L8_2, L9_2, L10_2)
        return
      end
    end
    if L4_2 then
      L5_2 = TRSTR
      L5_2 = L5_2["settings.change_name_confirm.paid"]
      if L5_2 then
        goto lbl_58
      end
    end
    L5_2 = TRSTR
    L5_2 = L5_2["settings.change_name_confirm.free"]
    ::lbl_58::
    L6_2 = L3_1.show
    L7_2 = {}
    L8_2 = L0_1.format
    L9_2 = {}
    L10_2 = L5_2
    L11_2 = A0_2.prev_name
    L9_2.prev_name = L11_2
    L9_2.new_name = L2_2
    L11_2 = L2_1.settings
    L11_2 = L11_2.name_change_cost
    L9_2.cost = L11_2
    L11_2 = TRSTR
    L11_2 = L11_2.icon_gems
    L9_2.resource = L11_2
    L9_2[1] = L10_2
    L8_2 = L8_2(L9_2)
    L7_2.text = L8_2
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2.YES
    L8_2.text = L9_2
    
    function L9_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.apply_name_changes
      L2_3 = L2_2
      L0_3(L1_3, L2_3)
    end
    
    L8_2.on = L9_2
    L7_2.ok = L8_2
    L8_2 = {}
    L9_2 = TRSTR
    L9_2 = L9_2.NO
    L8_2.text = L9_2
    L8_2.red = true
    
    function L9_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2.root
      L1_3 = L0_3
      L0_3 = L0_3.findWidget
      L2_3 = "name_edit"
      L0_3 = L0_3(L1_3, L2_3)
      L1_3 = A0_2.prev_name
      L0_3.caption = L1_3
    end
    
    L8_2.on = L9_2
    L7_2.cancel = L8_2
    L6_2(L7_2)
  end
end

L20_1.on_name_edit_EditSelectAccept = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2._name_change_enabled
  if L2_2 then
    L2_2 = L6_1.get_banned_name
    L3_2 = A0_2.name_banned
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L9_1.change_name
    L4_2 = {}
    L4_2.name = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L4_2 = L5_1.instance
      L5_2 = L4_2
      L4_2 = L4_2.set_user_name
      L6_2 = L2_2
      L4_2(L5_2, L6_2)
      L4_2 = application
      L4_2 = L4_2.stat
      L5_2 = L4_2
      L4_2 = L4_2.send_event
      L6_2 = "change_name"
      L7_2 = {}
      L8_2 = "change_name"
      L7_2.k1 = "user_name"
      L9_2 = A0_2.prev_name
      L7_2.n1 = L9_2
      L7_2.n2 = A1_2
      L7_2[1] = L8_2
      L4_2(L5_2, L6_2, L7_2)
    end
    L4_2 = L5_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.force_commit
    L4_2(L5_2)
    A0_2.prev_name = A1_2
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "name_edit"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.caption = A1_2
  end
end

L20_1.apply_name_changes = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "name_edit"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2 = L2_2.caption
  L3_2 = log
  L3_2 = L3_2.info
  L4_2 = "on_name_edit_EditSelectAccept"
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_name
  L3_2(L4_2)
end

L20_1.on_name_edit_EditTextChange = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "name_edit"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L18_1.normalize_name
  L3_2 = L1_2.caption
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1.get_name_ban_info
  L4_2 = L2_2
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = string
  L5_2 = L5_2.gsub
  L6_2 = L4_2
  L7_2 = "^%s+"
  L8_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2 = L5_2
  L5_2 = string
  L5_2 = L5_2.gsub
  L6_2 = L4_2
  L7_2 = "%s+$"
  L8_2 = ""
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2 = L5_2
  L1_2.caption = L4_2
  if L4_2 == "" then
    L4_2 = A0_2.prev_name
    L1_2.caption = L4_2
    return L4_2
  end
  L5_2 = L1_2.textLength
  L6_2 = L8_1.name_min_length
  if L5_2 < L6_2 then
    L5_2 = L3_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["settings.name_to_short"]
    L6_2.text = L7_2
    L5_2(L6_2)
    L4_2 = A0_2.prev_name
    L1_2.caption = L4_2
    return L4_2
  end
  L5_2 = L19_1.is_profanity
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if L5_2 then
    L5_2 = L3_1.show
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["settings.profanity_message"]
    L6_2.text = L7_2
    L5_2(L6_2)
    L4_2 = A0_2.prev_name
    L1_2.caption = L4_2
  end
  return L4_2
end

L20_1.check_name = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L5_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.user
  L2_2 = L1_2
  L1_2 = L1_2.get_vip_level_settings
  L1_2 = L1_2(L2_2)
  L2_2 = L5_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.user
  L2_2 = L2_2.team
  L2_2 = L2_2.level
  L3_2 = L7_1.fill_player_cell
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "user_icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = L1_2.level
  L5_2.vip = L6_2
  L6_2 = A0_2.avatar
  L5_2.avatar = L6_2
  L6_2 = L5_1.instance
  L6_2 = L6_2.user_id
  L5_2.uid = L6_2
  L3_2(L4_2, L5_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_level_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L6_1.format_vip
  L5_2 = L1_2.level
  L4_2 = L4_2(L5_2)
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "level"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.caption = L2_2
  L3_2 = platform
  L3_2 = L3_2.os
  L3_2 = L3_2 == "ios"
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "team_level"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "max_unit_level"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "delete_account"
  L6_2 = L6_2(L7_2, L8_2)
  if L3_2 then
    L5_2.visible = false
    L6_2.visible = true
    L7_2 = {}
    L8_2 = 290
    L9_2 = L4_2.size
    L9_2 = L9_2.height
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.size = L7_2
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2.left
    L9_2 = 25
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["settings.team_level"]
    L8_2 = " #0fe7ff"
    L9_2 = L2_2
    L10_2 = "#ffffff.  "
    L11_2 = TRSTR
    L11_2 = L11_2["settings.max_unit_level"]
    L12_2 = " #0fe7ff"
    L13_2 = L5_1.instance
    L13_2 = L13_2.model
    L13_2 = L13_2.user
    L14_2 = L13_2
    L13_2 = L13_2.get_hero_level_limit
    L13_2 = L13_2(L14_2)
    L7_2 = L7_2 .. L8_2 .. L9_2 .. L10_2 .. L11_2 .. L12_2 .. L13_2
    L4_2.caption = L7_2
  else
    L5_2.visible = true
    L6_2.visible = false
    L7_2 = {}
    L8_2 = 200
    L9_2 = L4_2.size
    L9_2 = L9_2.height
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.size = L7_2
    L7_2 = {}
    L8_2 = L4_2.position
    L8_2 = L8_2.left
    L9_2 = 28
    L7_2[1] = L8_2
    L7_2[2] = L9_2
    L4_2.position = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["settings.team_level"]
    L8_2 = " #0fe7ff"
    L9_2 = L2_2
    L7_2 = L7_2 .. L8_2 .. L9_2
    L4_2.caption = L7_2
    L7_2 = TRSTR
    L7_2 = L7_2["settings.max_unit_level"]
    L8_2 = " #0fe7ff"
    L9_2 = L5_1.instance
    L9_2 = L9_2.model
    L9_2 = L9_2.user
    L10_2 = L9_2
    L9_2 = L9_2.get_hero_level_limit
    L9_2 = L9_2(L10_2)
    L7_2 = L7_2 .. L8_2 .. L9_2
    L5_2.caption = L7_2
  end
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "id"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "copy"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "feedback"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = TRSTR
  L10_2 = L10_2["settings.id"]
  L11_2 = " #0fe7ff"
  L12_2 = L5_1.instance
  L12_2 = L12_2.user_id
  L10_2 = L10_2 .. L11_2 .. L12_2
  L7_2.caption = L10_2
  L10_2 = L13_1.format_underline_text_button
  L11_2 = L8_2
  L12_2 = {}
  L13_2 = "("
  L14_2 = TRSTR
  L14_2 = L14_2["settings.copy"]
  L15_2 = ")"
  L13_2 = L13_2 .. L14_2 .. L15_2
  L12_2.text = L13_2
  L12_2.colour = "#0fe7ff"
  L12_2.offset = 3
  L12_2.align = "VCenter"
  L10_2(L11_2, L12_2)
  L11_2 = L8_2
  L10_2 = L8_2.findSkinWidget
  L12_2 = "text"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2.textSize
  L11_2 = L11_2.width
  L12_2 = L9_2.position
  L12_2 = L12_2.left
  L13_2 = L7_2.position
  L13_2 = L13_2.left
  L13_2 = L13_2 + L11_2
  L13_2 = L13_2 + 2
  L13_2 = L13_2 + 4
  L12_2 = L12_2 - L13_2
  L13_2 = math
  L13_2 = L13_2.min
  L14_2 = L7_2.textSize
  L14_2 = L14_2.width
  L15_2 = L12_2
  L13_2 = L13_2(L14_2, L15_2)
  L14_2 = MyGUI
  L14_2 = L14_2.IntSize
  L15_2 = L13_2
  L16_2 = L7_2.height
  L14_2 = L14_2(L15_2, L16_2)
  L7_2.size = L14_2
  L14_2 = {}
  L15_2 = L7_2.position
  L15_2 = L15_2.left
  L15_2 = L15_2 + L13_2
  L15_2 = L15_2 + 2
  L16_2 = L7_2.position
  L16_2 = L16_2.top
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L8_2.position = L14_2
  L14_2 = A0_2._name_change_enabled
  if L14_2 then
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "name_edit"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.enabled = true
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "name_edit"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.textColour = "#0fe7ff"
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "change_name"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2
    L14_2 = L14_2.changeWidgetSkin
    L16_2 = "nx_common_green_button"
    L14_2(L15_2, L16_2)
  else
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "name_edit"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.enabled = false
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "name_edit"
    L14_2 = L14_2(L15_2, L16_2)
    L14_2.textColour = "#878787"
    L14_2 = A0_2.root
    L15_2 = L14_2
    L14_2 = L14_2.findWidget
    L16_2 = "change_name"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = L14_2
    L14_2 = L14_2.changeWidgetSkin
    L16_2 = "nx_common_gray_button"
    L14_2(L15_2, L16_2)
  end
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "change_name"
  L14_2 = L14_2(L15_2, L16_2)
  L15_2 = TRSTR
  L15_2 = L15_2["settings.change_name"]
  L14_2.caption = L15_2
end

L20_1.update_window = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.is_connected
  L2_2 = L2_2()
  if L2_2 then
    L2_2 = A1_2.show_scrores_ui
    if L2_2 then
      L2_2 = A1_2.show_scrores_ui
      L2_2()
  end
  else
    L2_2 = A1_2.show_login_ui
    L2_2()
    L2_2 = application
    L2_2 = L2_2.stat
    L3_2 = L2_2
    L2_2 = L2_2.send_event
    L4_2 = "social_net"
    L5_2 = {}
    L6_2 = "login"
    L7_2 = A1_2.prefix
    L5_2.k1 = L7_2
    L5_2[1] = L6_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L20_1.on_social_button_action = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.social
  if L2_2 == "promo" then
    L2_2 = require
    L3_2 = "window.settings.promocode_modal"
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2()
    L4_2 = L2_2
    L3_2 = L2_2.show
    L3_2(L4_2)
    return
  end
  L2_2 = A1_2.platform_url
  if L2_2 then
    L2_2 = "open_"
    L3_2 = A1_2.social
    L4_2 = "_platform_url"
    L2_2 = L2_2 .. L3_2 .. L4_2
    L3_2 = application
    L3_2 = L3_2[L2_2]
    if L3_2 then
      L3_2 = application
      L3_2 = L3_2[L2_2]
      L4_2 = application
      L5_2 = A1_2.platform_url
      L6_2 = A1_2.url
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if L3_2 then
        return
      end
    end
  end
  L2_2 = A1_2.platform_url
  if L2_2 then
    L2_2 = application
    L2_2 = L2_2.open_platform_url
    if L2_2 then
      L2_2 = application
      L3_2 = L2_2
      L2_2 = L2_2.open_platform_url
      L4_2 = A1_2.platform_url
      L2_2 = L2_2(L3_2, L4_2)
      if L2_2 then
        return
      end
    end
  end
  L2_2 = application
  L2_2 = L2_2.app
  L3_2 = L2_2
  L2_2 = L2_2.OpenURL
  L4_2 = A1_2.url
  L2_2(L3_2, L4_2)
end

L20_1.on_link_button_action = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.configure_social_statuses
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_window
  L1_2(L2_2)
  L1_2 = application
  L1_2 = L1_2.sound
  L2_2 = L1_2
  L1_2 = L1_2.GetSound
  L3_2 = "sound/sample.ogg"
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.test_sound = L1_2
end

L20_1.on_show_modal = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.configure_social_statuses
  L2_2(L3_2)
end

L20_1.process_events = L23_1

function L23_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L3_2
  L6_2 = L3_2.findWidget
  L8_2 = "logout"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = false
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "social_name"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "image"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = images
  L10_2 = L10_2.icons
  L11_2 = A2_2.icon
  L10_2 = L10_2[L11_2]
  L9_2.image = L10_2
  L9_2 = A2_2.is_connected
  L9_2 = L9_2()
  if L9_2 then
    L9_2 = A2_2.show_scrores_ui
    L10_2 = A2_2.show_logout
    L11_2 = TRSTR
    L11_2 = L11_2["social.connected"]
    L4_2.caption = L11_2
    L11_2 = TRSTR
    L11_2 = L11_2["social.show_scores"]
    L5_2.caption = L11_2
    L11_2 = A2_2.get_player
    L11_2 = L11_2()
    if L11_2 then
      L12_2 = L11_2.nickname
      if L12_2 then
        L12_2 = L11_2.nickname
        if L12_2 ~= "" then
          L7_2 = true
          L12_2 = L11_2.nickname
          L8_2.caption = L12_2
      end
    end
    elseif L11_2 then
      L12_2 = L11_2.name
      if L12_2 then
        L12_2 = L11_2.name
        if L12_2 ~= "" then
          L7_2 = true
          L12_2 = L11_2.name
          L8_2.caption = L12_2
        end
      end
    end
    if L10_2 then
      L6_2.visible = true
      L5_2.visible = false
    elseif L9_2 then
      L6_2.visible = false
      L5_2.visible = true
    else
      L6_2.visible = false
      L5_2.visible = false
    end
  else
    L9_2 = TRSTR
    L9_2 = L9_2["social.disconnected"]
    L4_2.caption = L9_2
    L9_2 = A2_2.get_connect_string
    if L9_2 then
      L10_2 = A2_2
      L9_2 = A2_2.get_connect_string
      L9_2 = L9_2(L10_2)
      L5_2.caption = L9_2
    else
      L9_2 = TRSTR
      L9_2 = L9_2["social.connect"]
      L5_2.caption = L9_2
    end
    L5_2.visible = true
    L6_2.visible = false
  end
  L8_2.visible = L7_2
  return L7_2
end

L20_1.configure_social_status = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.avatar
  L2_2 = A0_2.prev_avatar
  if L1_2 ~= L2_2 then
    L1_2 = application
    L1_2 = L1_2.thread
    L2_2 = L1_2
    L1_2 = L1_2.AddThread
    
    function L3_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = L5_1.instance
      L1_3 = L0_3
      L0_3 = L0_3.change_name
      L2_3 = {}
      L3_3 = A0_2.avatar
      L2_3.avatar = L3_3
      L0_3(L1_3, L2_3)
      L0_3 = A0_2.avatar
      A0_2.prev_avatar = L0_3
    end
    
    L1_2(L2_2, L3_2)
  end
end

L20_1.apply_avatar_changes = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3
    L0_3 = L10_1
    L0_3 = L0_3()
    L1_3 = A0_2.root
    L2_3 = L1_3
    L1_3 = L1_3.findWidget
    L3_3 = "change_language"
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = A0_2.root
    L2_3 = L2_3.absolutePosition
    L2_3 = L2_3.top
    L3_3 = L1_3.absolutePosition
    L3_3 = L3_3.top
    L3_3 = L3_3 - L2_3
    
    function L4_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntPoint
      L3_4 = L1_3.absolutePosition
      L3_4 = L3_4.left
      L4_4 = L2_3
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.position = L2_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntSize
      L3_4 = A0_4.root
      L3_4 = L3_4.width
      L4_4 = L3_3
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.size = L2_4
    end
    
    L0_3.center_root = L4_3
    L5_3 = L0_3
    L4_3 = L0_3.show
    L4_3(L5_3)
    L5_3 = L0_3
    L4_3 = L0_3.wait_close
    L4_3(L5_3)
    L4_3 = L0_3.localization
    L5_3 = nil
    L6_3 = L4_3.loc
    if L6_3 == "auto" then
      L6_3 = require
      L7_3 = "loader.localization"
      L6_3 = L6_3(L7_3)
      L6_3 = L6_3.get_auto_language
      L6_3 = L6_3()
      L5_3 = L6_3
    else
      L5_3 = L4_3.loc
    end
    L6_3 = require
    L7_3 = "loader.localization"
    L6_3 = L6_3(L7_3)
    L6_3 = L6_3.language
    if L5_3 == L6_3 then
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.apply_localization
      L8_3 = L4_3
      L6_3(L7_3, L8_3)
    else
      L6_3 = L3_1.show
      L7_3 = {}
      L8_3 = TRSTR
      L8_3 = L8_3["settings.need_to_reboot"]
      L7_3.text = L8_3
      L8_3 = {}
      L9_3 = TRSTR
      L9_3 = L9_3["settings.reboot"]
      L8_3.text = L9_3
      
      function L9_3()
        local L0_4, L1_4, L2_4
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.apply_localization
        L2_4 = L4_3
        L0_4(L1_4, L2_4)
        L0_4 = application
        L0_4 = L0_4.app
        L1_4 = L0_4
        L0_4 = L0_4.Restart
        L0_4(L1_4)
      end
      
      L8_3.on = L9_3
      L7_3.ok = L8_3
      L8_3 = {}
      L8_3.red = true
      L7_3.cancel = L8_3
      L6_3(L7_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.on_change_language_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = log
  L2_2 = L2_2.debug
  L3_2 = "settings_modal:on_change_language->"
  L4_2 = A1_2.loc
  L5_2 = "before"
  L6_2 = require
  L7_2 = "loader.localization"
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.language
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = application
  L2_2 = L2_2.profile
  L3_2 = A1_2.loc
  L2_2.language = L3_2
  A0_2.localization = A1_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "change_language"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.localization
  L3_2 = L3_2.name
  L2_2.caption = L3_2
  L2_2 = A0_2.localization
  L2_2 = L2_2.name
  if L2_2 == "AUTO" then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "change_language"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = TRSTR
    L3_2 = L3_2["button.auto"]
    L2_2.caption = L3_2
  end
end

L20_1.apply_localization = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L12_1
    L1_3 = A0_2.avatar
    L0_3 = L0_3(L1_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.wait_close
    L1_3(L2_3)
    L1_3 = L0_3.accepted
    if L1_3 then
      L1_3 = L0_3.current
      if L1_3 then
        L1_3 = log
        L1_3 = L1_3.debug
        L2_3 = "select_avatar:select_item/ret"
        L3_3 = L0_3.current
        L1_3(L2_3, L3_3)
        L1_3 = L0_3.current
        A0_2.avatar = L1_3
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.update_window
        L1_3(L2_3)
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.apply_avatar_changes
        L1_3(L2_3)
      end
    end
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.on_change_avatar_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.on_change_avatar_MouseButtonClick
  L3_2 = _
  L1_2(L2_2, L3_2)
end

L20_1.on_user_icon_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_change_avatar_MouseButtonClick
  L1_2(L2_2)
end

L20_1.on_drop_target_avatars_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._name_change_enabled
  if L1_2 then
    L1_2 = A0_2._name_edit_to_button
    if L1_2 then
      A0_2._name_edit_to_button = false
      L2_2 = A0_2
      L1_2 = A0_2.on_name_edit_EditSelectAccept
      L1_2(L2_2)
    else
      L1_2 = A0_2.root
      L2_2 = L1_2
      L1_2 = L1_2.findWidget
      L3_2 = "name_edit"
      L1_2 = L1_2(L2_2, L3_2)
      L2_2 = MyGUI
      L2_2 = L2_2.InputManager
      L2_2 = L2_2.getInstancePtr
      L2_2 = L2_2()
      L3_2 = L2_2
      L2_2 = L2_2.setKeyFocusWidget
      L4_2 = L1_2
      L2_2(L3_2, L4_2)
    end
  else
    L1_2 = L3_1.show
    L2_2 = {}
    L3_2 = TRSTR
    L3_2 = L3_2["settings.change_name.support"]
    L2_2.text = L3_2
    L1_2(L2_2)
  end
end

L20_1.on_change_name_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.on_setup_notification_MouseButtonClick
  L1_2(L2_2)
end

L20_1.on_notification_hex_MouseButtonClick = L23_1

function L23_1(A0_2, ...)
  local L1_2, L2_2
  L1_2 = L11_1
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L20_1.on_setup_notification_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = nil
  L2_2 = require
  L3_2 = "loader.version"
  L2_2 = L2_2(L3_2)
  L3_2 = false
  if L3_2 then
    L3_2 = require
    L4_2 = "loader.support"
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.open
    L6_2 = L5_1.instance
    L4_2 = L4_2(L5_2, L6_2)
    L1_2 = L4_2
  else
    L3_2 = application
    L3_2 = L3_2.send_feedback
    L4_2 = {}
    L5_2 = L5_1.instance
    L5_2 = L5_2.user_id
    L4_2.user_id = L5_2
    L5_2 = L5_1.instance
    L6_2 = L5_2
    L5_2 = L5_2.get_user_name
    L5_2 = L5_2(L6_2)
    L4_2.user_name = L5_2
    L5_2 = L5_1.instance
    L5_2 = L5_2.model
    L5_2 = L5_2.user
    L5_2 = L5_2.team
    L5_2 = L5_2.level
    L4_2.user_level = L5_2
    L3_2 = L3_2(L4_2)
    L1_2 = L3_2
  end
  if not L1_2 then
    L3_2 = L3_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L5_2 = L5_2["settings.cant_send_feedback"]
    L4_2.text = L5_2
    L3_2(L4_2)
  end
end

L20_1.on_feedback_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = assert
  L2_2 = A0_2.is_alpha_version
  L1_2(L2_2)
  L1_2 = require
  L2_2 = "window.settings.settings_server_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2
  L2_2 = L2_2()
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A0_2.root
    L1_3 = L0_3
    L0_3 = L0_3.findWidget
    L2_3 = "change_server"
    L0_3 = L0_3(L1_3, L2_3)
    
    function L1_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4
      L1_4 = A0_4.root
      L2_4 = MyGUI
      L2_4 = L2_4.IntPoint
      L3_4 = L0_3.absolutePosition
      L3_4 = L3_4.left
      L4_4 = L2_2.root
      L4_4 = L4_4.width
      L5_4 = L0_3.size
      L5_4 = L5_4.width
      L4_4 = L4_4 - L5_4
      L4_4 = L4_4 * 0.5
      L3_4 = L3_4 - L4_4
      L4_4 = L0_3.absolutePosition
      L4_4 = L4_4.top
      L5_4 = L0_3.size
      L5_4 = L5_4.height
      L4_4 = L4_4 + L5_4
      L2_4 = L2_4(L3_4, L4_4)
      L1_4.position = L2_4
    end
    
    L2_2.center_root = L1_3
    L1_3 = L2_2
    L2_3 = L1_3
    L1_3 = L1_3.show
    L1_3(L2_3)
    L1_3 = L2_2
    L2_3 = L1_3
    L1_3 = L1_3.wait_close
    L1_3(L2_3)
    L1_3 = L2_2.current
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.is_changed
    L2_3 = L2_3(L3_3)
    if not L2_3 then
      return
    end
    L2_3 = L2_2
    L3_3 = L2_3
    L2_3 = L2_3.get_current
    L2_3 = L2_3(L3_3)
    L3_3 = L3_1.show
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3["settings.need_to_reboot"]
    L4_3.text = L5_3
    L5_3 = {}
    L6_3 = TRSTR
    L6_3 = L6_3["settings.reboot"]
    L5_3.text = L6_3
    
    function L6_3()
      local L0_4, L1_4
      L0_4 = application
      L0_4 = L0_4.profile
      L1_4 = L2_3
      L0_4.server = L1_4
      L0_4 = application
      L0_4 = L0_4.profile
      L0_4.first_start = true
      L0_4 = application
      L0_4 = L0_4.app
      L1_4 = L0_4
      L0_4 = L0_4.Restart
      L0_4(L1_4)
    end
    
    L5_3.on = L6_3
    L4_3.ok = L5_3
    L3_3(L4_3)
  end
  
  L3_2(L4_2, L5_2)
end

L20_1.change_server = L23_1

function L23_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "loader.version"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.is_alpha
  L2_2 = L2_2()
  A0_2.is_alpha_version = L2_2
  L2_2 = A0_2.is_alpha_version
  if not L2_2 then
    return
  end
  
  function L2_2(A0_3)
    local L1_3, L2_3
    L2_3 = A0_3
    L1_3 = A0_3.change_server
    L1_3(L2_3)
  end
  
  L20_1.on_change_server_MouseButtonClick = L2_2
end

L20_1.prepare_alpha_version = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.is_alpha_version
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "change_server"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L20_1.setup_alpha_version = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = application
  L1_2 = L1_2.didomi_supported
  if L1_2 then
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.CallExtension
    L3_2 = "tcf_show_preferences"
    L1_2(L2_2, L3_2)
    return
  end
  L1_2 = application
  L1_2 = L1_2.app
  L2_2 = L1_2
  L1_2 = L1_2.CallExtension
  L3_2 = "video_ad_present_privacy_options_form"
  L1_2(L2_2, L3_2)
end

L20_1.on_consent_btn_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._custom_gdpr
  if L1_2 then
    L1_2 = A0_2._custom_gdpr
    L1_2 = L1_2.privacy_link
    if L1_2 then
      L1_2 = L5_1
      L2_2 = L1_2
      L1_2 = L1_2.is_canvas
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = application
        L1_2 = L1_2.app
        L2_2 = L1_2
        L1_2 = L1_2.CallExtension
        L3_2 = "show_terms_window"
        L4_2 = json
        L4_2 = L4_2.encode
        L5_2 = {}
        L6_2 = A0_2._custom_gdpr
        L6_2 = L6_2.privacy_link
        L5_2.link = L6_2
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      else
        L1_2 = application
        L1_2 = L1_2.app
        L2_2 = L1_2
        L1_2 = L1_2.OpenURL
        L3_2 = A0_2._custom_gdpr
        L3_2 = L3_2.privacy_link
        L1_2(L2_2, L3_2)
      end
  end
  else
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.OpenURL
    L3_2 = L2_1.settings
    L3_2 = L3_2.privacy_url
    L1_2(L2_2, L3_2)
  end
end

L20_1.on_privacy_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2._custom_gdpr
  if L1_2 then
    L1_2 = A0_2._custom_gdpr
    L1_2 = L1_2.terms_link
    if L1_2 then
      L1_2 = L5_1
      L2_2 = L1_2
      L1_2 = L1_2.is_canvas
      L1_2 = L1_2(L2_2)
      if L1_2 then
        L1_2 = application
        L1_2 = L1_2.app
        L2_2 = L1_2
        L1_2 = L1_2.CallExtension
        L3_2 = "show_terms_window"
        L4_2 = json
        L4_2 = L4_2.encode
        L5_2 = {}
        L6_2 = A0_2._custom_gdpr
        L6_2 = L6_2.terms_link
        L5_2.link = L6_2
        L4_2, L5_2, L6_2 = L4_2(L5_2)
        L1_2(L2_2, L3_2, L4_2, L5_2, L6_2)
      else
        L1_2 = application
        L1_2 = L1_2.app
        L2_2 = L1_2
        L1_2 = L1_2.OpenURL
        L3_2 = A0_2._custom_gdpr
        L3_2 = L3_2.terms_link
        L1_2(L2_2, L3_2)
      end
  end
  else
    L1_2 = application
    L1_2 = L1_2.app
    L2_2 = L1_2
    L1_2 = L1_2.OpenURL
    L3_2 = L2_1.settings
    L3_2 = L3_2.terms_url
    L1_2(L2_2, L3_2)
  end
end

L20_1.on_terms_MouseButtonClick = L23_1

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L3_2 = A1_2
  L2_2 = A1_2.findSkinWidget
  L4_2 = "text"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.textSize
  L3_2 = L3_2.width
  L4_2 = application
  L4_2 = L4_2.app
  L5_2 = L4_2
  L4_2 = L4_2.CopyToClipboard
  L6_2 = L5_1.instance
  L6_2 = L6_2.user_id
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_effects_scene
  L4_2 = L4_2(L5_2)
  L5_2 = {}
  L6_2 = A1_2.absolutePosition
  L6_2 = L6_2.left
  L7_2 = L3_2 / 2
  L6_2 = L6_2 + L7_2
  L7_2 = A1_2.absolutePosition
  L7_2 = L7_2.top
  L8_2 = A1_2.size
  L8_2 = L8_2.height
  L8_2 = L8_2 / 2
  L7_2 = L7_2 + L8_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = L14_1.number_effect
  L7_2 = A0_2.thread
  L8_2 = L4_2
  L9_2 = nil
  L10_2 = TRSTR
  L10_2 = L10_2["settings.copied"]
  L11_2 = L5_2
  L12_2 = Sandbox
  L12_2 = L12_2.Color
  L13_2 = 0.06
  L14_2 = 0.9
  L15_2 = 1
  L16_2 = 1
  L12_2, L13_2, L14_2, L15_2, L16_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
end

L20_1.on_copy_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L4_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["settings.delete_account_attention"]
  L2_2.text = L3_2
  L3_2 = {}
  L3_2.red = true
  L4_2 = TRSTR
  L4_2 = L4_2.remove
  L3_2.text = L4_2
  L4_2 = TRSTR
  L4_2 = L4_2["settings.remove_timer"]
  L3_2.text_timer = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_confirm_delete_click
    L0_3(L1_3)
  end
  
  L3_2.on = L4_2
  L2_2.cancel = L3_2
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.CANCEL
  L3_2.text = L4_2
  L2_2.ok = L3_2
  L3_2 = {}
  L4_2 = "cancel"
  L3_2[1] = L4_2
  L2_2.lock_buttons = L3_2
  L2_2.disable_outside = true
  L3_2 = A0_2.thread
  L2_2.thread = L3_2
  L1_2(L2_2)
end

L20_1.on_delete_account_MouseButtonClick = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L3_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["settings.delete_account_apply"]
  L2_2.text = L3_2
  L3_2 = {}
  L3_2.red = true
  L4_2 = TRSTR
  L4_2 = L4_2.remove
  L3_2.text = L4_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_delete_account_click
    L0_3(L1_3)
  end
  
  L3_2.on = L4_2
  L2_2.cancel = L3_2
  L3_2 = {}
  L4_2 = TRSTR
  L4_2 = L4_2.CANCEL
  L3_2.text = L4_2
  L2_2.ok = L3_2
  L2_2.disable_outside = true
  L1_2(L2_2)
end

L20_1.on_confirm_delete_click = L23_1

function L23_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = log
  L1_2 = L1_2.info
  L2_2 = "delete_account"
  L3_2 = "send_request"
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.scene
  L1_2 = L1_2.root_thread
  L2_2 = L1_2
  L1_2 = L1_2.AddThread
  
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = L5_1.instance
    L1_3 = L0_3
    L0_3 = L0_3.create_erasure_request
    L0_3, L1_3 = L0_3(L1_3)
    if L0_3 then
      L2_3 = L0_3.status
      if L2_3 == "ok" then
        L2_3 = log
        L2_3 = L2_3.info
        L3_3 = "delete_account"
        L4_3 = "delete sheduled, restart game"
        L2_3(L3_3, L4_3)
        L2_3 = application
        L2_3 = L2_3.app
        L3_3 = L2_3
        L2_3 = L2_3.Restart
        L2_3(L3_3)
    end
    else
      L2_3 = log
      L2_3 = L2_3.info
      L3_3 = "delete_account"
      L4_3 = "error"
      L5_3 = L1_3 or L5_3
      if not L1_3 then
        L5_3 = L0_3
      end
      L2_3(L3_3, L4_3, L5_3)
      L2_3 = L3_1.show
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3.failed_commit_format
      L3_3.text = L4_3
      L2_3(L3_3)
    end
  end
  
  L1_2(L2_2, L3_2)
end

L20_1.on_delete_account_click = L23_1
return L20_1
