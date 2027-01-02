// LabelFade - every label opacity SpringBoard sets is scaled by the setting.
function targetScale() {
  const raw = pref("opacity");
  const pct = raw == null || raw === "" ? 100 : Number(raw);
  return Number.isFinite(pct) ? Math.min(100, Math.max(0, pct)) / 100 : 1;
}

hook("SBIconView", "setIconLabelAlpha:", (self, orig, alpha) => {
  orig(alpha * targetScale());
});

// The icons that are on screen already: set their opacity again (it passes through the hook above; with the
// tweak switched off the hook passes the value on unchanged, so this also puts the labels back).
function refresh() {
  for (const icon of views("SBIconView")) icon.setIconLabelAlpha_(1);
}
refresh();
onPrefs(refresh);
onSwitch(refresh);
