// Rebirth 7: the old MSN weather service is gone, so this stands in for wlsrvc.WLServices with the same shape,
// fed by Open-Meteo (free, no key). Codes look like "OM~lat~lon~name" (the settings page cuts codes at "|").
function RebirthWLServices() { this.GetService = function () { return new RebirthWeatherService(); }; }
function RebirthWeatherService() {
	var me = this;
	this.Celsius = false; this.RefreshInterval = 30; this.OnDataReady = null;
	function log(m) { try { var fso = new ActiveXObject("Scripting.FileSystemObject"); var f = fso.OpenTextFile(fso.GetSpecialFolder(2) + "\\rebirth-weather.log", 8, true); f.WriteLine(new Date() + "  " + m); f.Close(); } catch (e) { } }
	// ServerXMLHTTP goes through WinHTTP (system TLS, no cross-site limits); the browser object is only the fallback
	function get(url, done, fail) {
		var x = null, kinds = ["Msxml2.ServerXMLHTTP.6.0", "Msxml2.ServerXMLHTTP", "Msxml2.XMLHTTP.6.0", "Microsoft.XMLHTTP"];
		for (var k = 0; k < kinds.length && !x; k++) { try { x = new ActiveXObject(kinds[k]); } catch (e) { } }
		if (!x) { try { x = new XMLHttpRequest(); } catch (e) { log("no http object"); fail(); return; } }
		url += (url.indexOf("?") > 0 ? "&" : "?") + "_=" + new Date().getTime();
		try {
			x.open("GET", url, true);
			x.onreadystatechange = function () {
				if (x.readyState != 4) return;
				if (x.status == 200) { var j; try { j = (typeof JSON != "undefined") ? JSON.parse(x.responseText) : eval("(" + x.responseText + ")"); } catch (e) { log("bad json " + e.message); fail(); return; } done(j); }
				else { log("http " + x.status + " " + url); fail(); }
			};
			x.send(null);
		} catch (e) { log("send failed: " + (e.message || e.description) + " " + url); fail(); }
	}
	function result(items, code) {
		return { RequestPending: false, RetCode: code || 200, Timestamp: new Date().toUTCString(), Count: items.length, count: items.length, item: function (i) { return items[i]; } };
	}
	function fire(d) { var cb = me.OnDataReady; if (cb) setTimeout(function () { cb(d); }, 0); }
	function sky(c, night) {
		if (c == 0) return night ? [31, "Clear"] : [32, "Sunny"];
		if (c == 1) return night ? [33, "Mostly Clear"] : [34, "Mostly Sunny"];
		if (c == 2) return night ? [29, "Partly Cloudy"] : [30, "Partly Cloudy"];
		if (c == 3) return night ? [27, "Cloudy"] : [26, "Cloudy"];
		if (c == 45 || c == 48) return [20, "Fog"];
		if (c >= 51 && c <= 57) return [9, "Drizzle"];
		if (c == 61 || c == 80) return [11, "Light Rain"];
		if (c == 63 || c == 65 || c == 81 || c == 82) return [12, "Rain"];
		if (c == 66 || c == 67) return [10, "Freezing Rain"];
		if (c == 71 || c == 85) return [14, "Light Snow"];
		if (c == 73 || c == 75 || c == 77 || c == 86) return [16, "Snow"];
		if (c >= 95) return [4, "T-Storms"];
		return [26, "Cloudy"];
	}
	var days = ["Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"];
	function loc(name, lat, lon) {
		return { Location: name, Fullname: name, SearchLocation: name, LocationCode: "OM~" + lat + "~" + lon + "~" + name, ZipCode: "", SearchScore: "1", SearchDistance: "0", Latitude: parseFloat(lat), Longitude: parseFloat(lon) };   // numbers: the sunrise math adds them
	}
	// text search (settings) or "lat, lon" (location sensor)
	this.SearchByLocation = function (q) {
		q = decodeURIComponent(q);
		var m = /^\s*(-?\d+(\.\d+)?)\s*,\s*(-?\d+(\.\d+)?)\s*$/.exec(q);
		if (m) { fire(result([loc("My location", m[1], m[3])])); return; }
		// "Saba, Colon" or "Saba Honduras": search the first part, put places whose region/country match the rest first
		var parts = q.split(","), name = parts[0], extra = parts.length > 1 ? parts.slice(1).join(" ") : q;
		function plain(s) { s = String(s || "").toLowerCase(); var a = "áàäâéèëêíìïîóòöôúùüûñ", b = "aaaaeeeeiiiioooouuuun"; for (var i = 0; i < a.length; i++) s = s.split(a.charAt(i)).join(b.charAt(i)); return s; }
		get("https://geocoding-api.open-meteo.com/v1/search?count=50&language=es&name=" + encodeURIComponent(name), function (j) {
			var r = j.results || [], words = plain(extra).split(/\s+/), scored = [];
			if (r.length == 0 && name.indexOf(" ") > 0) { me.SearchByLocation(encodeURIComponent(name.replace(/ /, ","))); return; }
			for (var i = 0; i < r.length; i++) {
				var hay = plain(r[i].admin1 + " " + r[i].admin2 + " " + r[i].country), s = 0;
				for (var w = 0; w < words.length; w++) if (words[w] && hay.indexOf(words[w]) >= 0) s++;
				scored.push({ s: s, r: r[i], i: i });
			}
			scored.sort(function (x, y) { return (y.s - x.s) || (x.i - y.i); });
			if (extra && scored.length && scored[0].s > 0) { var keep = []; for (var i = 0; i < scored.length; i++) if (scored[i].s == scored[0].s) keep.push(scored[i]); scored = keep; }
			var a = [];
			for (var i = 0; i < scored.length && a.length < 12; i++) {
				var x = scored[i].r, n = x.name + (x.admin1 && x.admin1 != x.name ? ", " + x.admin1 : "") + (x.country ? ", " + x.country : "");
				var it = loc(n, x.latitude, x.longitude); it.SearchScore = "0.5"; a.push(it);
			}
			if (a.length == 1) a[0].SearchScore = "1";
			fire(result(a, a.length ? 200 : 1506));
		}, function () { fire(result([], 1506)); });
	};
	this.SearchByCode = function (code) {
		var p = decodeURIComponent(String(code)).split("|")[0].split("~");
		if (p[0] != "OM" || p.length < 4) p = ["OM", "14.0818", "-87.2068", "Tegucigalpa, Honduras"];   // old MSN code (first run): a default city until you pick yours
		var lat = p[1], lon = p[2], name = p.slice(3).join("~");
		get("https://api.open-meteo.com/v1/forecast?latitude=" + lat + "&longitude=" + lon + "&current=temperature_2m,weather_code,is_day&daily=weather_code,temperature_2m_max,temperature_2m_min&temperature_unit=fahrenheit&timezone=auto&forecast_days=6", function (j) {
			var c = j.current, s = sky(c.weather_code, c.is_day == 0), f = [];
			for (var i = 0; i < j.daily.time.length; i++) {
				var t = j.daily.time[i], ds = sky(j.daily.weather_code[i], false), dd = t.split("-");
				f.push({ Date: t, Day: days[new Date(parseInt(dd[0], 10), parseInt(dd[1], 10) - 1, parseInt(dd[2], 10)).getDay()], High: String(Math.round(j.daily.temperature_2m_max[i])), Low: String(Math.round(j.daily.temperature_2m_min[i])), SkyCode: String(ds[0]), SkyText: ds[1] });
			}
			var w = loc(name, lat, lon);
			w.Temperature = String(Math.round(c.temperature_2m)); w.SkyCode = String(s[0]); w.SkyText = s[1];
			w.Url = "http://open-meteo.com/"; w.Attribution2 = "Open-Meteo";
			w.Forecast = w.ForeCast = function (i) { return f[i]; };
			fire(result([w]));
		}, function () { fire(result([], 1506)); });
	};
}