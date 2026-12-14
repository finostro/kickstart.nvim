return {
  'chomosuke/typst-preview.nvim',
  lazy = false, -- or ft = 'typst'
  version = '1.*',
  opts = {
    -- Send the opener's output to /dev/null: the plugin captures stderr, and when
    -- xdg-open exits nvim closes that pipe, so firefox-bin dies (SIGPIPE) on its
    -- first warning before it can pass the URL to the running Firefox.
    open_cmd = 'xdg-open %s >/dev/null 2>&1',
  },
}
