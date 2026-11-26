package com.unity3d.ads.adplayer;

import android.view.InputEvent;
import cc.r;
import cd.r0;
import gc.d;
import org.json.JSONArray;

/* JADX INFO: loaded from: classes3.dex */
public interface WebViewContainer {
    Object addJavascriptInterface(WebViewBridge webViewBridge, String str, d<? super r> dVar);

    Object destroy(d<? super r> dVar);

    Object evaluateJavascript(HandlerType handlerType, JSONArray jSONArray, d<? super r> dVar);

    r0<InputEvent> getLastInputEvent();

    Object loadUrl(String str, d<? super r> dVar);
}
