package com.unity3d.services.core.webview.bridge;

/* JADX INFO: loaded from: classes3.dex */
public interface IWebViewBridgeSharedObjectStore {
    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    IWebViewSharedObject get(String str);

    void remove(String str);

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    void set(IWebViewSharedObject iWebViewSharedObject);
}
