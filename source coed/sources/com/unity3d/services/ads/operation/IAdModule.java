package com.unity3d.services.ads.operation;

import com.unity3d.services.core.request.metrics.SDKMetricsSender;
import com.unity3d.services.core.webview.bridge.IWebViewBridgeInvoker;
import com.unity3d.services.core.webview.bridge.IWebViewBridgeSharedObjectStore;

/* JADX INFO: loaded from: classes3.dex */
public interface IAdModule extends IWebViewBridgeSharedObjectStore {
    void executeAdOperation(IWebViewBridgeInvoker iWebViewBridgeInvoker, T2 t10);

    SDKMetricsSender getMetricSender();
}
