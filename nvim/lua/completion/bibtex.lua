local source = {}

local function in_citation_command()
  local ft = vim.bo.filetype
  if ft ~= "tex" and ft ~= "plaintex" then
    return false
  end

  local col = vim.api.nvim_win_get_cursor(0)[2]
  local before = vim.api.nvim_get_current_line():sub(1, col)

  return before:match("\\%a*cite%*?%s*%{[^}]*$") ~= nil
    or before:match("\\%a*cite%*?%s*%[[^%]]*%]%s*%{[^}]*$") ~= nil
end

local function project_roots()
  local roots = {}
  local seen = {}

  local function add(path)
    if not path or path == "" then
      return
    end

    path = vim.fs.normalize(path)
    if not seen[path] then
      seen[path] = true
      table.insert(roots, path)
    end
  end

  local current_file = vim.api.nvim_buf_get_name(0)
  add(vim.fs.dirname(current_file))

  for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
    add(client.root_dir or (client.config and client.config.root_dir))
  end

  add(vim.fn.getcwd())
  return roots
end

local function bib_files()
  local files = {}
  local seen = {}

  for _, root in ipairs(project_roots()) do
    for _, file in ipairs(vim.fn.globpath(root, "**/*.bib", false, true)) do
      if not seen[file] then
        seen[file] = true
        table.insert(files, file)
      end
    end
  end

  return files
end

local function field(entry, name)
  local value = entry:match(name .. "%s*=%s*%b{}")
  if not value then
    return nil
  end

  return value:gsub("^.-{%s*", ""):gsub("%s*}%s*$", "")
end

local function bib_items()
  local items = {}
  local seen = {}

  for _, file in ipairs(bib_files()) do
    local lines = vim.fn.readfile(file)
    local text = table.concat(lines, "\n")

    for entry_type, key, body in text:gmatch("@([%a]+)%s*{%s*([^,%s]+)%s*,(.-)\n}") do
      if not seen[key] then
        seen[key] = true

        local author = field(body, "author") or field(body, "editor")
        local year = field(body, "year")
        local title = field(body, "title")
        local detail = "@" .. entry_type

        if author or year then
          detail = table.concat(vim.tbl_filter(function(part)
            return part ~= nil and part ~= ""
          end, { author, year }), ", ")
        end

        table.insert(items, {
          label = key,
          kind = require("blink.cmp.types").CompletionItemKind.Reference,
          insertText = key,
          insertTextFormat = vim.lsp.protocol.InsertTextFormat.PlainText,
          detail = detail,
          documentation = title and {
            kind = "markdown",
            value = ("**%s**\n\n`%s`"):format(title, file),
          } or nil,
        })
      end
    end
  end

  return items
end

function source.new()
  return setmetatable({}, { __index = source })
end

function source:enabled()
  return in_citation_command()
end

function source:get_trigger_characters()
  return { "{", "," }
end

function source:get_completions(_, callback)
  callback({
    items = bib_items(),
    is_incomplete_backward = false,
    is_incomplete_forward = false,
  })
end

return source
