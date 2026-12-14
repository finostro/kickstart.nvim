vim.pack.add { { src = 'https://github.com/chomosuke/typst-preview.nvim', version = vim.version.range '1.*' } }
require('typst-preview').setup {
  -- Send the opener's output to /dev/null: the plugin captures stderr, and when
  -- xdg-open exits nvim closes that pipe, so firefox-bin dies (SIGPIPE) on its
  -- first warning before it can pass the URL to the running Firefox.
  open_cmd = 'xdg-open %s >/dev/null 2>&1',
}
