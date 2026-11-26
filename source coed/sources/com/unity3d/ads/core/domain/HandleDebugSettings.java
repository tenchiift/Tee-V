package com.unity3d.ads.core.domain;

import android.webkit.WebView;
import com.unity3d.ads.core.log.LogLevelInternal;
import com.unity3d.ads.core.log.Logger;
import gatewayprotocol.v1.NativeConfigurationOuterClass;

/* JADX INFO: loaded from: classes3.dex */
public final class HandleDebugSettings {
    private final Logger logger;

    public HandleDebugSettings(Logger logger) {
        this.logger = logger;
    }

    public final void invoke(NativeConfigurationOuterClass.DebugSettings debugSettings) {
        if (debugSettings.getEnableTracing()) {
            Logger logger = this.logger;
            LogLevelInternal logLevelInternal = LogLevelInternal.TRACE;
        }
        WebView.setWebContentsDebuggingEnabled(debugSettings.getWebviewInspectable());
    }
}
