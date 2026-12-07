// HaxHealth Native Health Connect & Hardware Step Bridge (for Capacitor Android APK)
window.HaxHealthNative = {
  isNative() {
    return !!(window.Capacitor && window.Capacitor.isNativePlatform && window.Capacitor.isNativePlatform());
  },
  async requestHealthPermissions() {
    if (!this.isNative()) return { ok: false, reason: 'Running in browser PWA mode' };
    try {
      const Health = window.Capacitor.Plugins.Health;
      if (!Health) return { ok: false, reason: 'Capacitor Health plugin not installed' };
      const res = await Health.requestAuthorization({
        read: ['steps', 'calories', 'distance'],
        write: ['steps', 'calories']
      });
      return { ok: true, res };
    } catch (err) {
      return { ok: false, reason: err.message || 'Permission denied' };
    }
  },
  async readTodaySteps() {
    if (!this.isNative() || !window.Capacitor.Plugins.Health) return null;
    try {
      const now = new Date();
      const start = new Date(now.getFullYear(), now.getMonth(), now.getDate()).toISOString();
      const data = await window.Capacitor.Plugins.Health.readSamples({
        dataType: 'steps',
        startDate: start,
        endDate: now.toISOString()
      });
      return (data.samples || []).reduce((sum, s) => sum + (Number(s.value) || 0), 0);
    } catch (e) {
      return null;
    }
  }
};
