const { app, BrowserWindow, ipcMain, shell, session } = require('electron');
const path = require('path');
const fs = require('fs');
const os = require('os');
const https = require('https');

let PKG_VERSION = '3.8.6';
try { PKG_VERSION = require('./package.json').version || '3.8.6'; } catch (e) {}
const APP_VERSION = PKG_VERSION;
const APP_BUILD = APP_VERSION.startsWith('3.8.7') ? 387 : 386;
const REPO_URL = 'https://github.com/smartworldarafath/Netmirror';
const RELEASES_API = 'https://api.github.com/repos/smartworldarafath/Netmirror/releases/latest';
const TARGET_URL = 'https://net89.cc/mobile/home?app=1';
const MOBILE_UA = 'Mozilla/5.0 (Linux; Android 14; Pixel 8 Pro) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36';

const DATA_DIR = path.join(app.getPath('userData'), 'NetMirrorData');
const DL_DIR = path.join(app.getPath('videos'), 'NetMirror Downloads');
const DL_META_PATH = path.join(DATA_DIR, 'downloads.json');
const PREFS_PATH = path.join(DATA_DIR, 'settings.json');

fs.mkdirSync(DATA_DIR, { recursive: true });
fs.mkdirSync(DL_DIR, { recursive: true });

let mainWin = null;

function readJson(p, fallback) {
  try {
    if (fs.existsSync(p)) return JSON.parse(fs.readFileSync(p, 'utf8'));
  } catch (e) {}
  return fallback;
}

function writeJson(p, obj) {
  try {
    fs.writeFileSync(p, JSON.stringify(obj, null, 2), 'utf8');
  } catch (e) {}
}

function loadAssetText(name) {
  try {
    return fs.readFileSync(path.join(__dirname, 'assets', name), 'utf8');
  } catch (e) {
    return '';
  }
}

let cachedNdotCss = null;
function getNdotFontCss() {
  if (cachedNdotCss !== null) return cachedNdotCss;
  try {
    const fontPath = path.join(__dirname, 'assets', 'fonts', 'ndot.ttf');
    if (fs.existsSync(fontPath)) {
      const b64 = fs.readFileSync(fontPath).toString('base64');
      cachedNdotCss = `@font-face { font-family: "NdotNM"; src: url("data:font/ttf;base64,${b64}") format("truetype"); font-display: swap; }`;
      return cachedNdotCss;
    }
  } catch (e) {}
  cachedNdotCss = '';
  return cachedNdotCss;
}

function loadBootstrapText() {
  try {
    return fs.readFileSync(path.join(__dirname, 'renderer_bootstrap.js'), 'utf8');
  } catch (e) {
    return '';
  }
}

// Single-instance lock (zero duplicate background processes)
const gotLock = app.requestSingleInstanceLock();
if (!gotLock) {
  app.quit();
} else {
  app.on('second-instance', () => {
    if (mainWin) {
      if (mainWin.isMinimized()) mainWin.restore();
      mainWin.focus();
    }
  });
}

function setupHeaders() {
  try {
    session.defaultSession.webRequest.onBeforeSendHeaders(
      { urls: ['https://*/*', 'http://*/*'] },
      (details, callback) => {
        try {
          const u = details.url || '';
          if (/net89\.cc|net20\.cc|net51\.cc|imgcdn\.kim|freecdn|h5/i.test(u)) {
            const headers = Object.assign({}, details.requestHeaders);
            headers['User-Agent'] = MOBILE_UA;
            if (!headers['Referer'] && !u.includes('net89.cc')) {
              headers['Referer'] = 'https://net89.cc/';
            }
            callback({ requestHeaders: headers });
            return;
          }
        } catch (err) {}
        callback({ requestHeaders: details.requestHeaders });
      }
    );
  } catch (err) {
    console.error('setupHeaders skipped:', err && err.message);
  }
}

function createWindow() {
  setupHeaders();

  mainWin = new BrowserWindow({
    width: 1360,
    height: 820,
    minWidth: 960,
    minHeight: 600,
    backgroundColor: '#0a0a0d',
    title: `NetMirror v${APP_VERSION} (Desktop)`,
    icon: path.join(__dirname, 'assets', 'icon.png'),
    autoHideMenuBar: true,
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      backgroundThrottling: true,
      spellcheck: false,
      webSecurity: true
    }
  });

  mainWin.webContents.setUserAgent(MOBILE_UA);

  mainWin.webContents.on('did-finish-load', async () => {
    const url = mainWin.webContents.getURL();
    if (url.startsWith('http')) {
      const enhancer = loadAssetText('enhancer.js');
      const tvUi = loadAssetText('tv_ui_v385.js');
      const bootstrap = loadBootstrapText();
      try {
        const fontCss = getNdotFontCss();
        if (fontCss) await mainWin.webContents.insertCSS(fontCss);
        await mainWin.webContents.executeJavaScript('window.__NM_IS_WINDOWS__=true;window.__NM_IS_TV__=true;', true);
        if (enhancer) await mainWin.webContents.executeJavaScript(enhancer, true);
        if (tvUi) await mainWin.webContents.executeJavaScript(tvUi, true);
        if (bootstrap) await mainWin.webContents.executeJavaScript(bootstrap, true);
      } catch (err) {
        console.error('Inject error:', err && err.message);
      }
    }
  });

  mainWin.webContents.setWindowOpenHandler(({ url }) => {
    if (url.startsWith('https://github.com/')) {
      shell.openExternal(url);
    }
    return { action: 'deny' };
  });

  // Pause media and save CPU/GPU when minimized
  mainWin.on('minimize', () => {
    if (mainWin && !mainWin.isDestroyed()) {
      mainWin.webContents.executeJavaScript(
        "try{document.querySelectorAll('video,audio').forEach(m=>m.pause());}catch(e){}"
      ).catch(() => {});
    }
  });

  mainWin.loadURL(TARGET_URL);
}

// Synchronous IPC handlers (fixes Issue #8 Promise mismatch in enhancer.js)
ipcMain.on('nm-get-downloads-sync', (event) => {
  const data = readJson(DL_META_PATH, { items: [], totalBytes: 0, storagePath: DL_DIR });
  event.returnValue = JSON.stringify(data);
});

ipcMain.on('nm-save-prefs-sync', (event, jsonStr) => {
  try {
    writeJson(PREFS_PATH, JSON.parse(jsonStr));
    event.returnValue = true;
  } catch (e) {
    event.returnValue = false;
  }
});

ipcMain.on('nm-get-prefs-sync', (event) => {
  event.returnValue = JSON.stringify(readJson(PREFS_PATH, {}));
});

ipcMain.on('nm-toast', (_e, msg) => {
  console.log('[NetMirror Toast]', msg);
});

ipcMain.on('nm-open-external', (_e, url) => {
  if (typeof url === 'string' && (url.startsWith('https://') || url.startsWith('http://'))) {
    shell.openExternal(url);
  }
});

ipcMain.handle('nm-get-version', () => ({
  version: APP_VERSION,
  build: APP_BUILD,
  arch: process.arch,
  platform: process.platform,
  osRelease: os.release()
}));

ipcMain.handle('nm-get-downloads', () => {
  return JSON.stringify(readJson(DL_META_PATH, { items: [], totalBytes: 0, storagePath: DL_DIR }));
});

ipcMain.handle('nm-open-downloads-folder', () => {
  shell.openPath(DL_DIR);
  return true;
});

ipcMain.handle('nm-check-update', () => {
  return new Promise((resolve) => {
    const req = https.get(RELEASES_API, { headers: { 'User-Agent': 'NetMirror-Desktop/3.8.5-beta.1' } }, (res) => {
      let body = '';
      res.on('data', (chunk) => { body += chunk; });
      res.on('end', () => {
        try {
          const json = JSON.parse(body);
          resolve({ tag: json.tag_name || '', name: json.name || '', url: json.html_url || REPO_URL + '/releases' });
        } catch (e) {
          resolve({ error: 'parse_error' });
        }
      });
    });
    req.on('error', (err) => resolve({ error: err.message }));
    req.setTimeout(8000, () => { req.destroy(); resolve({ error: 'timeout' }); });
  });
});

ipcMain.handle('nm-start-download', async (_e, payloadJson) => {
  try {
    const p = typeof payloadJson === 'string' ? JSON.parse(payloadJson) : payloadJson;
    const id = String(p.id || 'dl_' + Date.now());
    const data = readJson(DL_META_PATH, { items: [], totalBytes: 0, storagePath: DL_DIR });
    if (!data.items.find((x) => x.id === id)) {
      data.items.unshift({
        id,
        title: p.title || 'Untitled',
        poster: p.poster || '',
        vPoster: p.vPoster || p.poster || '',
        ott: p.ott || 'nf',
        type: p.type || 'movie',
        qualityLabel: p.qualityLabel || '1080p',
        status: 'queued',
        progress: 0,
        bytesDownloaded: 0,
        totalBytes: p.estimatedBytes || 0,
        speedBps: 0,
        createdAt: Date.now()
      });
      writeJson(DL_META_PATH, data);
    }
    return JSON.stringify({ ok: true, id });
  } catch (e) {
    return JSON.stringify({ ok: false, error: e.message });
  }
});

ipcMain.handle('nm-delete-download', (_e, id) => {
  const data = readJson(DL_META_PATH, { items: [], totalBytes: 0, storagePath: DL_DIR });
  data.items = (data.items || []).filter((x) => x.id !== id);
  writeJson(DL_META_PATH, data);
  return true;
});

ipcMain.on('nm-submit-feedback', (_e, payload) => {
  const cat = payload.category || 'Bug Report';
  const title = payload.title || 'Feedback';
  const desc = payload.description || '';
  const label = cat === 'Bug Report' ? 'bug' : (cat === 'Feature Request' ? 'enhancement' : 'feedback');
  const fullTitle = `[${cat}] ${title}`;
  const fullBody = `**Type:** ${cat}\n**Platform:** Windows (${process.arch})\n**App Version:** v${APP_VERSION} (build ${APP_BUILD})\n**Diagnostic Log:** Inactive (Beta)\n\n### Description\n${desc}`;
  const url = `${REPO_URL}/issues/new?title=${encodeURIComponent(fullTitle)}&body=${encodeURIComponent(fullBody)}&labels=${encodeURIComponent(label)}`;
  shell.openExternal(url);
});

ipcMain.on('nm-exit-app', () => {
  app.quit();
});

// GPU/CPU efficiency flags
app.commandLine.appendSwitch('enable-gpu-rasterization');
app.commandLine.appendSwitch('ignore-gpu-blocklist');
app.commandLine.appendSwitch('enable-accelerated-video-decode');

// Prevent unhandled rejections from crashing Electron before window opens
process.on('unhandledRejection', (err) => {
  console.error('UnhandledRejection:', err && err.message ? err.message : err);
});

app.whenReady().then(createWindow);

// Zero background daemon policy
app.on('window-all-closed', () => {
  app.quit();
});
