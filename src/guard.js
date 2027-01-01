// Domain lock: this tool only runs on MK Solutions addresses. On any other website (a copy) the visitor is sent to the
// real tool, and the team gets an alert naming the copying domain (mk.solutions: /api/security/clone-report).
(function () {
  try {
    var h = location.hostname.toLowerCase();
    if (!/^https?:$/.test(location.protocol)) return;
    if (/^((?:[a-z0-9-]+\.)*mksolutionsind\.com|localhost|127\.0\.0\.1|mkitinerarymaker(?:-[a-z0-9-]+-mtb11)?\.vercel\.app|(?:[a-z0-9]+-)*mksolutionsind-com\.translate\.goog|web\.archive\.org)$/.test(h)) return;
    document.documentElement.style.visibility = 'hidden';
    location.replace('https://www.mksolutionsind.com/api/security/clone-report?h=' + encodeURIComponent(location.host) + '&to=' + encodeURIComponent('/free-itinerary-maker/app'));
  } catch (e) {}
})();
