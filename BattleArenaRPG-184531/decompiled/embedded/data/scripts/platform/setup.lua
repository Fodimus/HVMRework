application.use_ogg_music = false
application.stream_music = true
application.canvas_network = application.app:GetCanvasNetwork()
local L0_72084 = application.app.GetCanvasEnv, application.app, "mobile"
L0_72084 = L0_72084(application.app, "mobile")
L0_72084 = L0_72084 == "true"
application.desktop_ui = not L0_72084
application.idle_download_all_files = false
application.delayed_download_max_threads = 4
application.need_snd_button = true
log.info("setup yandex platform")
application.use_ogg_music = true
application.stream_music = false
application.has_fullscreen_button = true
application.video_ad_supported = true
application.borders_disabled = true
application.get_world_params = require("platform.social").get_world_params
local L1_72085 = application.sound.SetEnableStreaming, application.sound, application
L1_72085(application.sound, application.stream_music)
L1_72085 = application

function L1_72085.init()
  if L0_72084 then
    local L0_72089, L1_72090 = Sandbox.mygui.GUI.getInstancePtr().setAlwaysUseSystemInput, Sandbox.mygui.GUI.getInstancePtr(), true
    L0_72089(L1_72090, true)
    local L2_72091 = true
  end
end

L1_72085 = application
L1_72085 = L1_72085.desktop_ui
if not L1_72085 then
  L1_72085 = application
  local L2_72086, L3_72087 = application.app.CallExtension, application.app, "is_fullscreen_switch_supported"
  local L2_72086, L4_72088 = L2_72086(L3_72087, "is_fullscreen_switch_supported"), "is_fullscreen_switch_supported"
  L2_72086 = L2_72086 == "true"
  L1_72085.fullscreen_switch_supported = L2_72086
end
