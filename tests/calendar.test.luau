-- Run with: luau tests/calendar.test.luau
local calendar = require("../awqat/lib/calendar")

local failures = 0
local function check(name, got, want)
	if got ~= want then
		failures += 1
		print(string.format("FAIL %s: got %s, want %s", name, tostring(got), tostring(want)))
	end
end

check("epoch", calendar.daysFromCivil(1970, 1, 1), 0)
check("leap day", calendar.daysFromCivil(2024, 2, 29), 19782)
check("year end", calendar.daysFromCivil(2026, 12, 31), 20818)

local unix, clock, date = calendar.parseIso("2026-12-23T05:10:00+03:00")
check("riyadh fajr unix", unix, 1797991800)
check("riyadh fajr clock", clock, "05:10")
check("riyadh fajr date", date, "2026-12-23")

local west = calendar.parseIso("2026-06-01T20:15:00-04:00")
check("negative offset", west, 1780359300)
check("utc z", calendar.parseIso("2026-01-01T00:00:00Z"), 1767225600)
check("garbage", calendar.parseIso("05:10 (+03)"), nil)

local day = calendar.compactDay({
	timings = {
		Fajr = "2026-12-25T05:11:00+03:00",
		Sunrise = "2026-12-25T06:35:00+03:00",
		Dhuhr = "2026-12-25T11:53:00+03:00",
		Asr = "2026-12-25T14:52:00+03:00",
		Maghrib = "2026-12-25T17:11:00+03:00",
		Isha = "2026-12-25T18:41:00+03:00",
	},
	date = {
		gregorian = { weekday = { en = "Friday" } },
		hijri = { day = "16", month = { number = 7 }, year = "1448" },
	},
})
check("compact date", day and day.date, "2026-12-25")
check("compact friday", day and day.friday, true)
check("compact hijri month", day and day.hijri.month, 7)
check("compact isha clock", day and day.clocks.isha, "18:41")
check("missing timing", calendar.compactDay({ timings = { Fajr = "2026-12-25T05:11:00+03:00" } }), nil)

if failures > 0 then
	error(string.format("%d check(s) failed", failures))
end
print("calendar: all checks passed")
