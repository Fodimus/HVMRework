if not application.app:AttachPack("loader.nxp") then
  log.error("[load]", "failed attach loader")
  application.app:RemoveCached("loader.nxp")
  application.app:RemoveCached("content.json")
  application.profile.content_hash = nil
  application.app:Restart()
elseif not pcall(function()
  application.stat = require("loader.statistics")
end) then
  application.app:RemoveCached("loader.nxp")
  application.app:RemoveCached("content.json")
  application.profile.content_hash = nil
  application.app:Restart()
end
