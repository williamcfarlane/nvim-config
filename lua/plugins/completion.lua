return {
  'saghen/blink.cmp',
  -- Release tags ship a prebuilt fuzzy matcher, so no Rust toolchain is needed.
  version = '1.*',
  opts = {
    keymap = { preset = 'default' },
    completion = { documentation = { auto_show = true } },
    signature = { enabled = true },
  },
}
