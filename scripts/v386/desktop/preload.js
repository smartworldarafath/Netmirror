const { contextBridge, ipcRenderer } = require('electron');

// Synchronous IPC getters fix Issue #8 (enhancer.js expects JSON strings, not Promises!)
contextBridge.exposeInMainWorld('NetMirrorNative', {
  showToast: (msg) => ipcRenderer.send('nm-toast', String(msg || '')),
  openExternalUrl: (url) => ipcRenderer.send('nm-open-external', String(url || '')),
  getAppVersion: () => {
    try { return require('./package.json').version || '3.8.6'; }
    catch (e) { return '3.8.6'; }
  },
  isSystemDarkMode: () => true,
  getVersionInfo: () => ipcRenderer.invoke('nm-get-version'),
  getDownloadsJson: () => {
    try { return ipcRenderer.sendSync('nm-get-downloads-sync') || '{"items":[],"totalBytes":0}'; }
    catch (e) { return '{"items":[],"totalBytes":0}'; }
  },
  startMediaDownload: (json) => ipcRenderer.invoke('nm-start-download', json),
  deleteDownload: (id) => ipcRenderer.invoke('nm-delete-download', id),
  pauseMediaDownload: () => true,
  resumeMediaDownload: () => true,
  saveUiPrefs: (json) => {
    try { return ipcRenderer.sendSync('nm-save-prefs-sync', String(json || '{}')); }
    catch (e) { return false; }
  },
  getUiPrefs: () => {
    try { return ipcRenderer.sendSync('nm-get-prefs-sync') || '{}'; }
    catch (e) { return '{}'; }
  },
  openDownloadsFolder: () => ipcRenderer.invoke('nm-open-downloads-folder'),
  checkForUpdates: () => ipcRenderer.invoke('nm-check-update'),
  submitFeedback: (payload) => ipcRenderer.send('nm-submit-feedback', payload),
  enterVideoPlayer: () => {},
  exitVideoPlayer: () => {},
  toggleVideoOrientation: () => {},
  exitApp: () => ipcRenderer.send('nm-exit-app')
});
