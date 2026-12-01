field({
  name = "type",
  type = "integer",
  iskey = true
})
field({
  name = "donate_id",
  type = "key",
  link = "donate",
  table = "donate",
  key = "id",
  optional = true
})
field({
  name = "pass_level",
  type = "string",
  drop_empty = true
})
field({
  name = "variants",
  type = "list",
  spec = "hero_event_shop_variant_def"
})
