package com.unity3d.ads.adplayer;

import cc.r;
import cd.j0;
import com.unity3d.ads.adplayer.model.WebViewEvent;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public interface WebViewBridge {
    j0<Invocation> getOnInvocation();

    void handleCallback(String str, String str2, String str3);

    void handleInvocation(String str);

    Object request(String str, String str2, Object[] objArr, d<? super Object[]> dVar);

    Object sendEvent(WebViewEvent webViewEvent, d<? super r> dVar);
}
