// Rebirth 7: feeds you can manage right in the gadget (add by address, pick from a list, remove),
// stored in the Windows feed list like Internet Explorer's. The first time, a few feeds that still work are added.
var REBIRTH_FEEDS = [
	["BBC Mundo", "https://feeds.bbci.co.uk/mundo/rss.xml"],
	["Hondudiario", "https://hondudiario.com/feed/"],
	["El País", "https://feeds.elpais.com/mrss-s/pages/ep/site/elpais.com/portada"],
	["Xataka", "https://feeds.weblogssl.com/xataka2"],
	["Xataka México", "https://www.xataka.com.mx/feedburner.xml"],
	["Genbeta", "https://feeds.weblogssl.com/genbeta"],
	["ESPN", "https://www.espn.com.mx/espn/rss/news"],
	["NASA", "https://www.nasa.gov/feed/"],
	["The Verge", "https://www.theverge.com/rss/index.xml"],
	["Ars Technica", "https://feeds.arstechnica.com/arstechnica/index"],
	["Rebirth 7 updates", "https://github.com/kikerayo/rebirth7-updates/commits/main.atom"]
];
function rebirthFeedManager() { try { return new ActiveXObject("Microsoft.FeedsManager"); } catch (e) { return null; } }
function rebirthCountFeeds(f) { var n = f.Feeds.Count; for (var i = 0; i < f.Subfolders.Count; i++) n += rebirthCountFeeds(f.Subfolders.Item(i)); return n; }
function rebirthAddFeed(name, url) {
	var m = rebirthFeedManager(); if (!m) return null;
	if (m.IsSubscribed(url)) return m.GetFeedByUrl(url);
	var base = name, n = 2;
	while (m.ExistsFeed(name)) name = base + " (" + (n++) + ")";
	var f = m.RootFolder.CreateFeed(name, url);
	try { f.AsyncDownload(); } catch (e) { }
	return f;
}
(function firstRun() {
	var m = rebirthFeedManager();
	// the gadget refuses to work while Windows feed sync is off: turn it on (same as IE > Feed settings > update automatically)
	try { if (m && m.BackgroundSyncStatus == 0) m.BackgroundSync(1); } catch (e) { }
	try { if (m && System.Gadget.Settings.read("rebirthSeeded") != "1" && rebirthCountFeeds(m.RootFolder) == 0) { for (var i = 0; i < 3; i++) rebirthAddFeed(REBIRTH_FEEDS[i][0], REBIRTH_FEEDS[i][1]); } System.Gadget.Settings.write("rebirthSeeded", "1"); } catch (e) { }
})();