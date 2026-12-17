// Rebirth 7: MSN Money is gone, so this stands in for wlsrvc's "Currency" service with the same shape,
// fed by open.er-api.com (free exchange rates, no key, updated daily).
function RebirthWLServices() { this.GetService = function () { return new RebirthCurrencyService(); }; }
function RebirthCurrencyService() {
	var me = this;
	this.RefreshInterval = 60; this.OnDataReady = null;
	function get(url, done, fail) {
		var x = null, kinds = ["Msxml2.ServerXMLHTTP.6.0", "Msxml2.ServerXMLHTTP", "Msxml2.XMLHTTP.6.0", "Microsoft.XMLHTTP"];
		for (var k = 0; k < kinds.length && !x; k++) { try { x = new ActiveXObject(kinds[k]); } catch (e) { } }
		if (!x) { try { x = new XMLHttpRequest(); } catch (e) { fail(); return; } }
		try {
			x.open("GET", url + "?_=" + new Date().getTime(), true);
			x.onreadystatechange = function () {
				if (x.readyState != 4) return;
				if (x.status == 200) { var j; try { j = (typeof JSON != "undefined") ? JSON.parse(x.responseText) : eval("(" + x.responseText + ")"); } catch (e) { fail(); return; } done(j); }
				else fail();
			};
			x.send(null);
		} catch (e) { fail(); }
	}
	this.GetCurrencies = function () {
		get("https://open.er-api.com/v6/latest/USD", function (j) {
			if (!j || j.result != "success") { fail(); return; }
			var rates = j.rates, items = [];
			for (var s in rates) if (typeof L_localizedStrings_Text == "undefined" || L_localizedStrings_Text[s]) items.push({ Symbol: s, Last: rates[s], LCMapName: function (n) { return String(n).toLowerCase(); } });
			var data = {
				RetCode: 200, Timestamp: new Date().toUTCString(), Count: items.length,
				Item: function (i) { return items[i]; }, item: function (i) { return items[i]; },
				Convert: function (amount, from, to, decimals) {
					var a = parseFloat(String(amount).replace(/,/g, "")); if (isNaN(a)) a = 0;
					var v = a / rates[from] * rates[to];
					var t = v.toFixed(decimals || 2).split("."), w = t[0].replace(/\B(?=(\d{3})+(?!\d))/g, ",");
					var f = t[1] ? t[1].replace(/0+$/, "") : "";
					if (f.length < 2 && decimals >= 2) f = (f + "00").substring(0, 2);
					return f ? w + "." + f : w;
				}
			};
			if (me.OnDataReady) me.OnDataReady(data);
		}, fail);
		function fail() { if (me.OnDataReady) me.OnDataReady({ RetCode: 1506, Count: 0, Item: function () { return null; } }); }
	};
}