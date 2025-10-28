return {
  {
    "https://gitlab.com/itaranto/preview.nvim",
    version = "*",
    ft = { "plantuml", "puml", "markdown" },
    opts = {
      previewers_by_ft = {
        markdown = {
          name = "pandoc_pdf",
          renderer = { type = "command", opts = { cmd = { "xdg-open" } } },
        },
        plantuml = {
          name = "plantuml_svg",
          renderer = { type = "command", opts = { cmd = { "feh" } } },
        },
      },
      previewers = {
        plantuml_svg = {
          args = { "-pipe", "-tpng" },
        },
        pandoc_pdf = {
          args = { "pandoc", "-f", "markdown", "-t", "pdf", "--pdf-engine=pdflatex" },
        },
      },
      render_on_write = true,
    },
  },
}
-- return {
--   {
--     "https://gitlab.com/itaranto/preview.nvim",
--     version = "*",
--     ft = { "plantuml", "puml", "markdown" },
--     config = function()
--       require("preview").setup({
--         previewers_by_ft = {
--           markdown = {
--             name = "pandoc_html", -- <-- Make sure this is set
--             renderer = { type = "command", opts = { cmd = { "chromium" } } },
--           },
--           plantuml = {
--             name = "plantuml_png",
--             renderer = { type = "command", opts = { cmd = { "feh" } } },
--           },
--         },
--         previewers = {
--           pandoc_html = { -- <-- This should match the name above
--             args = { "pandoc", "-f", "markdown", "-t", "html", "-s" },
--           },
--           plantuml_png = {
--             args = { "plantuml", "-tpng" },
--           },
--         },
--         render_on_write = true,
--       })
--     end,
--   },
-- }
