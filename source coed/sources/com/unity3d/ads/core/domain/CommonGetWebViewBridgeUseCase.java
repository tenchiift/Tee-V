package com.unity3d.ads.core.domain;

import com.unity3d.ads.adplayer.AndroidWebViewContainer;
import com.unity3d.ads.adplayer.CommonWebViewBridge;
import com.unity3d.ads.adplayer.WebViewBridge;
import com.unity3d.ads.core.log.Logger;
import kotlin.jvm.internal.g;
import zc.c0;
import zc.r0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonGetWebViewBridgeUseCase implements GetWebViewBridgeUseCase {
    private final y dispatcher;
    private final Logger logger;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    public CommonGetWebViewBridgeUseCase(y yVar, SendDiagnosticEvent sendDiagnosticEvent, Logger logger) {
        this.dispatcher = yVar;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
        this.logger = logger;
    }

    public CommonGetWebViewBridgeUseCase(y yVar, SendDiagnosticEvent sendDiagnosticEvent, Logger logger, int i10, g gVar) {
        this((i10 & 1) != 0 ? r0.f37554a : yVar, sendDiagnosticEvent, logger);
    }

    @Override // com.unity3d.ads.core.domain.GetWebViewBridgeUseCase
    public WebViewBridge invoke(AndroidWebViewContainer androidWebViewContainer, c0 c0Var) {
        return new CommonWebViewBridge(this.dispatcher, androidWebViewContainer, c0Var, this.sendDiagnosticEvent, this.logger);
    }
}
