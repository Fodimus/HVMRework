field({
  name = "id",
  type = "integer",
  iskey = true
})
field({
  name = "stage_id",
  type = "key",
  link = "stage_def",
  table = "stages",
  key = "id",
  ismultikey = true
})
field({name = "icon", type = "string"})
field({name = "wave_id", type = "number"})
field({
  name = "dialog",
  type = "list",
  spec = "campaign_dialog_def"
})
