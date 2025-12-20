local shell = os.getenv("SHELL")

local function error(s, ...)
	ya.notify({ title = "fuse-archive", content = string.format(s, ...), timeout = 3, level = "error" })
end

local set_state = ya.sync(function(state, archive, key, value)
	if state[archive] then
		state[archive][key] = value
	else
		state[archive] = {}
		state[archive][key] = value
	end
end)

local get_state = ya.sync(function(state, archive, key)
	if state[archive] then
		return state[archive][key]
	else
		return nil
	end
end)

-- Get currently mounted archives
local get_active_mounts = ya.sync(function(state)
	if state["mounts"] then
		return state["mounts"]
	end
end)

-- Get "mounts" entry from "state"
-- "mounts" stores all mounted archives
local get_mount = ya.sync(function(state)
	local cwd = tostring(cx.active.current.cwd)
	return state.mounts and state.mounts[cwd]
end)

local hovered_file = ya.sync(function()
	local h = cx.active.current.hovered
	if h then
		return h.name
	else
		return nil
	end
end)

local current_dir = ya.sync(function()
	return tostring(cx.active.current.cwd)
end)

local enter = ya.sync(function()
	local h = cx.active.current.hovered
	if h then
		if h.cha.is_dir then
			ya.emit("enter", {})
		else
			if get_state("global", "smart_enter") then
				ya.emit("open", { hovered = true })
			else
				ya.emit("enter", {})
			end
		end
	end
end)

local function run_command(cmd, args)
	local cwd = current_dir()
	local child, cmd_err =
		Command(cmd):arg(args):cwd(cwd):stdin(Command.INHERIT):stdout(Command.PIPED):stderr(Command.PIPED):spawn()

	if not child then
		error("Spawn `fuse-archive` failed with error code %s", cmd_err)
		return cmd_err
	end

	local output, out_err = child:wait_with_output()
	if not output then
		error("Cannot read `fuse-archive` output, error code %s", out_err)
		return out_err
	elseif not output.status.success then
		error("`fuse-archive` exited with error code %s", output.status.code)
		return output.status.code
	else
		return 0
	end
end

local valid_extension = ya.sync(function()
	local h = cx.active.current.hovered
	if h then
		if h.cha.is_dir then
			return false
		end
		local valid_extensions = {
			"zip",
			"gz",
			"bz2",
			"tar",
			"tgz",
			"tbz2",
			"txz",
			"xz",
			"tzs",
			"zst",
			"iso",
			"rar",
			"7z",
			"cpio",
			"lz",
			"lzma",
			"shar",
			"a",
			"ar",
			"apk",
			"jar",
			"xpi",
			"cab",
		}
		local filename = tostring(h.url)
		for _, ext in ipairs(valid_extensions) do
			if filename:find("%." .. ext .. "$") then
				return true
			end
		end
		return false
	else
		return false
	end
end)

local function fuse_dir(opts)
	local state_dir
	if opts and opts.mount_dir then
		state_dir = opts.mount_dir
	else
		state_dir = os.getenv("XDG_STATE_HOME")
		if not state_dir then
			local home = os.getenv("HOME")
			if not home then
				state_dir = "/tmp"
			else
				state_dir = home .. "/" .. ".local/state"
			end
		end
	end
	return state_dir .. "/yazi/fuse-archive"
end

local function get_tmp_file_name(path)
	local time_now = os.time()
	local hex_time = string.format("%x", time_now)
	return path .. ".tmp" .. hex_time
end

local function create_mount_path(file)
	local tmp_path = get_state("global", "fuse_dir") .. "/" .. file

	local ret_code = run_command("mkdir", { "-p", tmp_path })
	if ret_code ~= 0 then
		error("Cannot create tmp file %s", tmp_path)
		return nil
	end
	return tmp_path
end

-- Get log file location or create it if it doesn't exist
local function mount_log(opts)
	local log_dir
  local log_name = "/mount_log.txt"
	if opts and opts.mount_log then
		log_dir = opts.mount_log
	else
		log_dir = os.getenv("XDG_STATE_HOME")
		if not log_dir then
			local home = os.getenv("HOME")
			if not home then
				log_dir = "/tmp"
			else
				log_dir = home .. "/" .. ".local/state"
			end
		end
	end
  log_dir = log_dir .. "/yazi"

	local log_open = io.open(log_dir, "r")

	if log_open ~= nil then
		io.close(log_open)
	else
    os.execute("mkdir -p " .. log_dir)
    os.execute("touch " .. log_open .. log_name)
	end

	return log_dir .. log_name
end

-- Write "mounts" entries to file
local function write_to_log()
	local active_mounts = get_active_mounts()
	local logs = get_state("global", "mount_log")
	local log_file = io.open(logs, "w+")

	if log_file then
		for mount_name, mount_values in pairs(active_mounts) do
			if mount_name then
				log_file:write(string.format("%s:cwd=%s;tmp=%s;\n", mount_name, mount_values.cwd, mount_values.tmp))
			end
		end
		log_file:close()
	else
		error("Error opening file %s", log_file)
	end
end

local function setup(_, opts)
	local fuse = fuse_dir(opts)
	set_state("global", "fuse_dir", fuse)
	if opts and opts.smart_enter then
		set_state("global", "smart_enter", true)
	else
		set_state("global", "smart_enter", false)
	end

  -- Read log and insert restore previous fuser-archive session
	local log_file = mount_log(opts)
	set_state("global", "mount_log", log_file)

	io.input(log_file)
	for line in io.lines() do
		if line == "" then
			break
		end
		local mount = line:match("(.-):")
		local mount_cwd = line:match("cwd=(.-);")
		local mount_tmp = line:match("tmp=(.-);")
		set_state("mounts", mount, {
			cwd = mount_cwd,
			tmp = mount_tmp,
		})
	end
  io.close(io.input())
end

return {
	entry = function(_, job)
		local args = job.args or job
		local action = args[1]
		if not action then
			return
		end

		if action == "mount" then
			local file = hovered_file()
			if file == nil then
				return
			end
			if not valid_extension() then
				enter()
				return
			end
			local tmp_file_name = get_tmp_file_name(file)
			local tmp_file_path = create_mount_path(tmp_file_name)
			if not tmp_file_path then
				return
			end
			local ret_code = run_command(
				shell,
				{ "-c", "fuse-archive " .. ya.quote("./" .. file) .. " " .. ya.quote(tmp_file_path) }
			)
			if ret_code ~= 0 then
				os.remove(tmp_file_path)
				error(" Unable to mount %s", file)
				return
			end

			set_state("mounts", tmp_file_path, {
				cwd = current_dir(),
				tmp = tmp_file_path,
			})

			ya.emit("cd", { tmp_file_path })
			ya.emit("enter", {})
			write_to_log()
		end

		if action == "unmount" then
			local mount = get_mount()

			if not mount then
				ya.emit("leave", {})
				return
			end

			ya.emit("cd", { mount.cwd })

			local ret_code = run_command(shell, { "-c", "fusermount -uz " .. ya.quote(mount.tmp) })
			if ret_code ~= 0 then
				error("Unable to unmount %s", mount.tmp)
			end

			local deleted, _ = os.remove(mount.tmp)
			if not deleted then
				error("Cannot delete tmp file %s", mount.tmp)
			end
			set_state("mounts", mount.tmp, nil)
			write_to_log()
		end
	end,
	setup = setup,
}
