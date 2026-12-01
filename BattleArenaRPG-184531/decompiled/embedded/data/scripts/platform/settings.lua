print("settings.width ", settings.width)
print("settings.height ", settings.height)
print("settings.fullscreen ", settings.fullscreen)
settings.width = math.max(settings.width, settings.height), math.min(settings.width, settings.height), settings
settings.height = math.min(settings.width, settings.height), settings
application.profile.verbose = not application.app:IsProdBuild()
settings.fullscreen = false
application.app.DrawDebugInfo = not application.app:IsProdBuild()
application.app.ResizeableWindow = true
