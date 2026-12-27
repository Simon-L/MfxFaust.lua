-- main.lua - Entry point


print(jit.os)

if not os.getenv("LUA_PATH") then
    package.path = "./?.lua;prefix/share/lua/5.1/?.lua;prefix/share/lua/5.1/?/init.lua"
    if jit.os ~= "Windows" then
      package.cpath = "./?.so;prefix/lib/lua/5.1/?.so;prefix/lib/lua/5.1/loadall.so"
    else
      package.cpath = "./?.dll;prefix/lib/lua/5.1/?.dll;prefix/lib/lua/5.1/loadall.dll"
    end
  end

local ffi = require "ffi"
local inspect = require "inspect"
local app = require "pl.app"

local MFXApp = require "mfx.MFXApp"
local ui_builder = require "mfx.ui.builder"
local input_handler = require "mfx.input.handler"
local faust_manager = require "mfx.faust.manager"
local cli = require "mfx.cli"

-- local ig = require"imgui.sdl"

-- local gui = require'imgui_gui'

-- -- Parse command-line args
local flags, params = cli.parse_args(arg)

-- Initialize app
local faust_app = MFXApp("Faust_1")
faust_manager.setup_app(faust_app)

-- -- gui.go()


-- -- Set DSP path from CLI
-- local dsp_path = params[1]
-- if dsp_path == nil then
--   local dialog_dsp_path = ffi.new("char[2048]")
--   if faust_app.MfxFaustLib.openDspDialog(dialog_dsp_path) then
--     dsp_path = ffi.string(dialog_dsp_path)
--   end
-- end

faust_app.MfxFaustLib.printVersionAndTarget()

-- local argc = 2
-- local argv = ffi.new("const char*[?]", 2, {"-I", "/home/xox/Programmation/faust-for-mfx/faust-for-mfx_master-dev_894bd3c/faustpfx/share/faust"})
-- local error_msg = ffi.new("char[2048]")
-- local dsp = faust_app.MfxFaustLib.lua_newDspfaust(dsp_path, error_msg, 48000, 512, argc, argv)
-- local sleep = require("mfx.lib").sleep

-- faust_app:init_gui()

-- -- local rb = faust_app.MfxFaustLib.mfx_ringbuffer_create(2097152)
-- -- faust_app.MfxFaustLib.lua_setRingbuffer(dsp, rb)

-- faust_app.MfxFaustLib.lua_startDspfaust(dsp)
-- sleep(2)
-- faust_app.MfxFaustLib.lua_stopDspfaust(dsp)
-- -- faust_app.MfxFaustLib.mfx_ringbuffer_free(rb)
-- sleep(2)
-- dsp = faust_app.MfxFaustLib.lua_newDspfaust(dsp_path, error_msg, 48000, 512, argc, argv)
-- -- rb = faust_app.MfxFaustLib.mfx_ringbuffer_create(2097152)
-- -- faust_app.MfxFaustLib.lua_setRingbuffer(dsp, rb)
-- faust_app.MfxFaustLib.lua_startDspfaust(dsp)
-- sleep(2)
-- faust_app.MfxFaustLib.lua_stopDspfaust(dsp)
