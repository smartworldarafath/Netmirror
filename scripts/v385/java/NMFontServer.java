package com.reactnativecommunity.webview;

import android.content.Context;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebView;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

public final class NMFontServer {
    private static final String FONT_PATH = "/__nm__/ndot.ttf";

    public static WebResourceResponse intercept(WebView view, WebResourceRequest request) {
        if (view == null || request == null || request.getUrl() == null) {
            return null;
        }
        String path = request.getUrl().getPath();
        if (path == null || !path.endsWith(FONT_PATH)) {
            return null;
        }
        return serveFont(view.getContext());
    }

    public static WebResourceResponse interceptUrl(WebView view, String url) {
        if (view == null || url == null || !url.contains(FONT_PATH)) {
            return null;
        }
        return serveFont(view.getContext());
    }

    private static WebResourceResponse serveFont(Context ctx) {
        if (ctx == null) return null;
        try {
            InputStream is = ctx.getAssets().open("fonts/ndot.ttf");
            Map<String, String> headers = new HashMap<String, String>();
            headers.put("Access-Control-Allow-Origin", "*");
            headers.put("Cache-Control", "public, max-age=31536000, immutable");
            return new WebResourceResponse("font/ttf", null, 200, "OK", headers, is);
        } catch (Exception e) {
            return null;
        }
    }
}
