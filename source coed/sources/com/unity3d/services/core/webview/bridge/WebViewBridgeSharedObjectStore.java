package com.unity3d.services.core.webview.bridge;

import j$.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes3.dex */
public abstract class WebViewBridgeSharedObjectStore implements IWebViewBridgeSharedObjectStore {
    private ConcurrentHashMap<String, T> _sharedObjects = new ConcurrentHashMap();

    /* JADX WARN: Incorrect return type in method signature: (Ljava/lang/String;)TT; */
    @Override // com.unity3d.services.core.webview.bridge.IWebViewBridgeSharedObjectStore
    public IWebViewSharedObject get(String str) {
        if (str == null) {
            return null;
        }
        return (IWebViewSharedObject) this._sharedObjects.get(str);
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    public void remove(IWebViewSharedObject iWebViewSharedObject) {
        if (iWebViewSharedObject == null) {
            return;
        }
        remove(iWebViewSharedObject.getId());
    }

    @Override // com.unity3d.services.core.webview.bridge.IWebViewBridgeSharedObjectStore
    public void remove(String str) {
        this._sharedObjects.remove(str);
    }

    /* JADX WARN: Incorrect types in method signature: (TT;)V */
    @Override // com.unity3d.services.core.webview.bridge.IWebViewBridgeSharedObjectStore
    public void set(IWebViewSharedObject iWebViewSharedObject) {
        if (iWebViewSharedObject == null) {
            return;
        }
        this._sharedObjects.put(iWebViewSharedObject.getId(), iWebViewSharedObject);
    }
}
