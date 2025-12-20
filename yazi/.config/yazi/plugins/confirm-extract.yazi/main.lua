local function confirm(message, command)
	local yes = ya.confirm({
		pos = { "center", w = 60, h = 10 },
		title = "Extract?",
		content = ui.Text(message):wrap(ui.Wrap.YES),
	})

	if yes then
    -- ya.emit("shell", {"ya", "pub", "extract", list = true, "$@"})
    os.execute("ya pub extract --list " .. command)
	end
end

local get_hovered = ya.sync(function()
	local hovered = cx.active.current.hovered
	if hovered then
		return hovered.url
	end
	return nil
end)

local function is_file_archive(filename)
	local archive_exts = {
		".zip",
		".tar",
		".gz",
		".tgz",
		".bz2",
		".7z",
		".rar",
		".xz",
	}
	for _, ext in ipairs(archive_exts) do
		if filename:lower():sub(-#ext) == ext then
			return true
		end
	end
	return false
end

local get_selected_files = ya.sync(function()
	local selected = {}
	local is_archive = false

  selected.message = ""
  selected.command = ""

	for _, url in pairs(cx.active.selected) do
		local url_str = tostring(url)
		is_archive = is_file_archive(url_str)

		if url and is_archive then
			selected.message = selected.message .. "\n" .. url_str:match("([^/\\]+)$")
      selected.command = selected.command .. " " .. url_str
		else
			return {}
		end
	end
	return selected
end)

local function entry()
	local hovered_url = tostring(get_hovered())
	local is_archive = is_file_archive(hovered_url)

	local selected = get_selected_files()

	if selected.message ~= "" then
			confirm("The following files will be extracted:\n" .. selected.message, selected.command)
	elseif hovered_url and is_archive then
			confirm("The following file will be extracted:\n\n" .. hovered_url:match("([^/\\]+)$"), hovered_url)
	end
end

return { entry = entry }
