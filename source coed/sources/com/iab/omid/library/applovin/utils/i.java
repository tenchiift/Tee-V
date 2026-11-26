package com.iab.omid.library.applovin.utils;

import android.webkit.WebView;
import j2.r;
import j2.s;
import java.util.Set;

/* JADX INFO: loaded from: classes3.dex */
public class i {
    public void a(WebView webView, String str) {
        int i10 = i2.g.f24186a;
        if (!r.f25509e.c()) {
            throw r.a();
        }
        s.b.f25512a.createWebView(webView).removeWebMessageListener(str);
    }

    public void a(WebView webView, String str, Set<String> set, i2.g.b bVar) {
        i2.g.a(webView, str, set, bVar);
    }
}
