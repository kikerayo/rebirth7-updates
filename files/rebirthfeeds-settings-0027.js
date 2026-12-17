
// Rebirth 7: manage feeds from here
function rebirthRefreshList(selectUrl) {
	while (rssFeedSelection.options.length) rssFeedSelection.remove(0);
	createFeedDropDown();
	for (var i = 0; i < rssFeedSelection.options.length; i++) if (rssFeedSelection.options(i).value == selectUrl) rssFeedSelection.selectedIndex = i;
}
function rebirthDone(f, url) { if (f) { rebirthRefreshList(f.Path || url); rebirthMsg.innerText = "Added: " + f.Name; } else rebirthMsg.innerText = "Couldn't add that feed."; }
function rebirthAddPicked() { if (rebirthPick.value === "") return; var x = REBIRTH_FEEDS[parseInt(rebirthPick.value, 10)]; rebirthDone(rebirthAddFeed(x[0], x[1]), x[1]); }
function rebirthAddUrl() {
	var u = rebirthUrl.value.replace(/^\s+|\s+$/g, "");
	if (!/^https?:\/\/[^\s]+\.[^\s]+/.test(u)) { rebirthMsg.innerText = "Type the feed address (https://...)"; return; }
	var host = u.replace(/^https?:\/\//, "").split("/")[0].replace(/^www\./, "");
	var f = null; try { f = rebirthAddFeed(host, u); } catch (e) { }
	rebirthDone(f, u); if (f) rebirthUrl.value = "https://";
}
function rebirthRemove() {
	if (rssFeedSelection.selectedIndex < 0) return;
	var o = rssFeedSelection.options(rssFeedSelection.selectedIndex), m = rebirthFeedManager();
	try { var f = m.GetFeed(o.text); var n = f.Name; f.Delete(); rebirthRefreshList(""); rebirthMsg.innerText = "Removed: " + n; } catch (e) { rebirthMsg.innerText = "Couldn't remove it."; }
}