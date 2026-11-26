package com.unity3d.ads.core.data.manager;

import android.content.Context;
import android.webkit.WebView;
import oa.c;
import oa.d;
import oa.f;
import oa.g;
import oa.i;
import oa.j;

/* JADX INFO: loaded from: classes3.dex */
public interface OmidManager {
    void activate(Context context);

    oa.a createAdEvents(oa.b bVar);

    oa.b createAdSession(c cVar, d dVar);

    c createAdSessionConfiguration(f fVar, g gVar, i iVar, i iVar2, boolean z10);

    d createHtmlAdSessionContext(j jVar, WebView webView, String str, String str2);

    d createJavaScriptAdSessionContext(j jVar, WebView webView, String str, String str2);

    String getVersion();

    boolean isActive();
}
