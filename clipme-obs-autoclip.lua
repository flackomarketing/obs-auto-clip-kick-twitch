-- ClipMe OBS Studio Auto-Clip Plugin (v1.0.0)
-- Opens ClipMe pre-filled with your Kick, Twitch, or YouTube channel/VOD URL
-- the moment you click "Stop Streaming" or "Stop Recording" in OBS Studio —
-- or on demand via the one-click button in OBS Tools -> Scripts.
--
-- License: MIT | Repo: https://github.com/flackomarketing/obs-auto-clip-kick-twitch
-- Website: https://clipme.com

obs = obslua

local channel_url = ""
local auto_open_on_stream_stop = true
local auto_open_on_record_stop = false
local lang_code = "en"

local function trim(s)
    if not s then return "" end
    return (s:gsub("^%s*(.-)%s*$", "%1"))
end

local function url_encode(str)
    str = string.gsub(str, "\n", "\r\n")
    str = string.gsub(str, "([^%w%-_%.~])", function(c)
        return string.format("%%%02X", string.byte(c))
    end)
    return str
end

local function build_clipme_url()
    local target = trim(channel_url)
    if target == "" then
        return "https://clipme.com/?utm_source=obs_plugin&utm_campaign=obs_autoclip"
    end
    local base = "https://clipme.com/"
    if lang_code == "pt" then
        base = "https://clipme.com/pt"
    elseif lang_code == "es" then
        base = "https://clipme.com/es"
    end
    return base .. "?url=" .. url_encode(target) .. "&utm_source=obs_plugin&utm_campaign=obs_autoclip"
end

local function open_browser(url)
    local sep = package.config:sub(1, 1)
    if sep == "\\" then
        os.execute('start "" "' .. url .. '"')
    else
        local uname = io.popen("uname -s"):read("*l") or ""
        if uname == "Darwin" then
            os.execute('open "' .. url .. '"')
        else
            os.execute('xdg-open "' .. url .. '" >/dev/null 2>&1 &')
        end
    end
end

local function trigger_clipme(reason)
    local launch = build_clipme_url()
    obs.script_log(obs.LOG_INFO, "[ClipMe OBS] Trigger (" .. reason .. ") -> " .. launch)
    open_browser(launch)
end

local function on_manual_click(props, prop)
    trigger_clipme("manual_button")
    return false
end

local function on_frontend_event(event)
    if event == obs.OBS_FRONTEND_EVENT_STREAMING_STOPPED and auto_open_on_stream_stop then
        trigger_clipme("streaming_stopped")
    elseif event == obs.OBS_FRONTEND_EVENT_RECORDING_STOPPED and auto_open_on_record_stop then
        trigger_clipme("recording_stopped")
    end
end

function script_description()
    return "<h2>ClipMe OBS Auto-Clipper (Kick · Twitch · YouTube)</h2>"
        .. "<p>Automatically launches <b>ClipMe</b> pre-filled with your channel URL the second you hit <b>Stop Streaming</b> in OBS — zero manual VOD downloads, zero OAuth login.</p>"
        .. "<p>Paste your Kick, Twitch, or YouTube channel URL below (e.g. <code>https://kick.com/yourname</code> or <code>https://www.twitch.tv/yourname</code>).</p>"
end

function script_properties()
    local props = obs.obs_properties_create()
    obs.obs_properties_add_text(props, "channel_url", "Kick / Twitch / YouTube Channel URL", obs.OBS_TEXT_DEFAULT)

    local lang = obs.obs_properties_add_list(props, "lang_code", "ClipMe Page Language", obs.OBS_COMBO_TYPE_LIST, obs.OBS_COMBO_FORMAT_STRING)
    obs.obs_property_list_add_string(lang, "English (clipme.com)", "en")
    obs.obs_property_list_add_string(lang, "Português (clipme.com/pt)", "pt")
    obs.obs_property_list_add_string(lang, "Español (clipme.com/es)", "es")

    obs.obs_properties_add_bool(props, "auto_open_on_stream_stop", "Auto-open ClipMe when Stop Streaming is clicked")
    obs.obs_properties_add_bool(props, "auto_open_on_record_stop", "Auto-open ClipMe when Stop Recording is clicked")
    obs.obs_properties_add_button(props, "clip_now_btn", "Clip My Last Stream on ClipMe Now", on_manual_click)
    return props
end

function script_defaults(settings)
    obs.obs_data_set_default_string(settings, "channel_url", "")
    obs.obs_data_set_default_string(settings, "lang_code", "en")
    obs.obs_data_set_default_bool(settings, "auto_open_on_stream_stop", true)
    obs.obs_data_set_default_bool(settings, "auto_open_on_record_stop", false)
end

function script_update(settings)
    channel_url = obs.obs_data_get_string(settings, "channel_url")
    lang_code = obs.obs_data_get_string(settings, "lang_code")
    auto_open_on_stream_stop = obs.obs_data_get_bool(settings, "auto_open_on_stream_stop")
    auto_open_on_record_stop = obs.obs_data_get_bool(settings, "auto_open_on_record_stop")
end

function script_load(settings)
    obs.obs_frontend_add_event_callback(on_frontend_event)
end
