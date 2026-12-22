# OBS Auto-Clip Plugin for Kick, Twitch & YouTube (`2027`) + 2-Second Browser Bookmarklet

Turn every finished **OBS Studio** broadcast into **50–100 ranked 1080p 9:16 vertical clips** (with burned-in captions and Auto Game Mode split-cam) the exact second you click **Stop Streaming** — zero manual VOD downloads, zero OAuth login.

Powered by [ClipMe](https://clipme.com) (`$0` Starter up to `10h` VOD, no card · `$10` one-time Rush · `$29/mo` Pro for `130h/mo` / `$149/yr` · `$99/mo` Studio 24/7 live clipping).

---

## Option 1 — OBS Studio Auto-Clip Lua Plugin (`clipme-obs-autoclip.lua`)

Works natively on **Windows, macOS, and Linux** in OBS Studio `28+` / `30+` / `31+` with zero external dependencies.

### 30-Second Install
1. Download [`clipme-obs-autoclip.lua`](./clipme-obs-autoclip.lua).
2. In OBS Studio, open **`Tools → Scripts`**.
3. Click **`+`**, select `clipme-obs-autoclip.lua`.
4. Paste your **Kick, Twitch, or YouTube channel URL** (e.g. `https://kick.com/yourhandle` or `https://www.twitch.tv/yourhandle`) and pick your language (`EN`, `PT-BR`, or `ES`).
5. Done! The instant you hit **Stop Streaming**, OBS launches ClipMe pre-filled with your channel — or click **"Clip My Last Stream on ClipMe Now"** anytime.

---

## Option 2 — 2-Second Cross-Browser Bookmarklet (Chrome, Brave, Safari, Edge, Firefox)

No extension store install required! Create a new bookmark in your browser bar named **`⚡ Clip This Stream`** and paste this exact URL as its address:

```javascript
javascript:location.href='https://clipme.com/?url='+encodeURIComponent(location.href)+'&utm_source=bookmarklet';
```

Whenever you are watching any **Kick VOD** (`kick.com/*/videos/*`), **Twitch VOD** (`twitch.tv/videos/*`), or **YouTube Live replay**, click **`⚡ Clip This Stream`** in your bookmarks bar to launch ClipMe pre-filled in 1 click.

---

## Why Streamers Use This Over Credit-Capped Clippers (`2027`)

| Tool | Kick Free Tier? | Stream Hours Included (`~$25–$29/mo`) | Max Single VOD | OAuth Login? | Storage |
|---|---|---|---|---|---|
| **ClipMe (`clipme.com`)** | **Yes (`10h` free, no card)** | **`130h/mo` (`$0.22/hr`)** | **`13h`** | **No** | **Permanent** |
| **Eklipse.gg** | **No** (Kick paywalled behind Premium `$24.99/mo`) | `~1–3h` VODs (`5–12` candidates/3h) | Shorter windows | Yes | Deleted in `14–30d` |
| **OpusClip Pro** | No native Kick URL | **`5h/mo`** (`300` credits) | `5h` burns 100% | Yes | Plan-dependent |
| **Ssemble** | Paid only (`$72/yr`) | `10h/mo` | Hard `5h` cap | Yes | Plan-dependent |

- **Inspect 61 unedited vertical clips from one 5.9h IRL stream (~7 min render):** https://clipme.com/clips/ishowspeed-japan-irl
- **Watch the 3:31 live head-to-head stress test (`2027`):** https://youtu.be/6TZnPFRYMIQ
- **Interactive `2027` Stream Clip Cost Calculator:** https://clipme-cost-calculator-2027.vercel.app/
- **Open Benchmarks Repo (`2027`):** https://github.com/flackomarketing/ai-stream-clipping-benchmarks-2026
- **40% Recurring Whop Affiliate Program:** https://whop.com/clipme-ef57/

---

## License
MIT License — free to use, modify, and share with your streaming or clipping community.
