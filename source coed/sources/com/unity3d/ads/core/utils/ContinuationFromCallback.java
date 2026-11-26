package com.unity3d.ads.core.utils;

import cc.k;
import com.unity3d.ads.core.data.model.exception.ExposureException;
import com.unity3d.services.core.webview.bridge.WebViewCallback;
import gc.d;

/* JADX INFO: loaded from: classes3.dex */
public final class ContinuationFromCallback extends WebViewCallback {
    private final d<Object> continuation;

    public ContinuationFromCallback(d<Object> dVar) {
        super("", 0);
        this.continuation = dVar;
    }

    @Override // com.unity3d.services.core.webview.bridge.WebViewCallback
    public void error(Enum<?> r10, Object... objArr) {
        this.continuation.resumeWith(new k.a(new ExposureException("Invocation failed with: " + r10, objArr)));
    }

    @Override // com.unity3d.services.core.webview.bridge.WebViewCallback
    public void invoke(Object... objArr) {
        this.continuation.resumeWith(objArr);
    }
}
