return {
  {
    "zbirenbaum/copilot.lua",
    enabled = false,
    event = "InsertEnter",
    config = function()
      require("copilot").setup {
        suggestion = {
          enabled = true,
          auto_trigger = true,
          debounce = 75,
          keymap = {
            accept = "<c-a>",
            accept_word = false,
            accept_line = false,
            next = "<M-]>",
            prev = "<M-[>",
            dismiss = "<C-]>",
          },
        },
        panel = { enabled = false },
      }
    end,
  },

  {
    "olimorris/codecompanion.nvim",
    enabled = true,
    event = "VeryLazy",
    dependencies = {
      "nvim-lua/plenary.nvim",
      -- "nvim-treesitter/nvim-treesitter",
      "nvim-telescope/telescope.nvim",
    },
    keys = {
      { "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "[a]i [c]hat" },
      { "<leader>aa", "<cmd>CodeCompanionActions<cr>", mode = { "n", "v" }, desc = "[a]i [a]actions" },
      { "ga", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "add chat" },
    },
    config = function()
      require("codecompanion").setup {
        display = {
          diff = {
            enabled = true,
          },
        },
        adapters = {
          http = {
            ollama = function()
              return require("codecompanion.adapters").extend("ollama", {
                env = {
                  url = "http://127.0.0.1:11434", -- change if remote
                },
                schema = {
                  model = { default = "qwen4-agent" },
                  num_ctx = { default = 32768 },
                },
              })
            end,
            ollama_summary = function()
              return require("codecompanion.adapters").extend("ollama", {
                schema = {
                  model = { default = "qwen4-agent" },
                  num_ctx = { default = 32768 },
                  think = { default = false },
                },
              })
            end,
          },
        },
        interactions = {
          chat = {
            adapter = "ollama",
            -- adapter = "copilot",
            tools = {
              opts = {
                default_tools = { "agent", "web_search", "fetch_webpage" },
              },
            },
            opts = {
              -- trim history before it overflows num_ctx
              context_management = {
                editing = { trigger = 18000 },
                compaction = { trigger = 22000, adapter = "ollama_summary" },
              },
            },
            keymaps = {
              send = {
                modes = { n = "<C-s>", i = "<C-s>" },
                opts = {},
              },
              close = {
                modes = { n = "<C-c>", i = "<C-c>" },
                opts = {},
              },
            },
          },
          cmd = { adapter = "ollama" },
          background = { adapter = { name = "ollama", model = "qwen4-agent" } },
          inline = {
            adapter = "ollama",
            -- adapter = "copilot",
            keymaps = {
              accept_change = {
                modes = { n = "ga" },
                description = "Accept the suggested change",
              },
              reject_change = {
                modes = { n = "gr" },
                opts = { nowait = true },
                description = "Reject the suggested change",
              },
            },
          },
        },
      }
    end,
  },
}
