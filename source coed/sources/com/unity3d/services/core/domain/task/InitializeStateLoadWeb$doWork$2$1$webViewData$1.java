package com.unity3d.services.core.domain.task;

import cc.r;
import com.unity3d.services.core.network.model.HttpRequest;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateLoadWeb$doWork$2$1$webViewData$1", f = "InitializeStateLoadWeb.kt", l = {71, 71}, m = "invokeSuspend")
public final class InitializeStateLoadWeb$doWork$2$1$webViewData$1 extends i implements p<c0, d<? super String>, Object> {
    final /* synthetic */ HttpRequest $request;
    int label;
    final /* synthetic */ InitializeStateLoadWeb this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateLoadWeb$doWork$2$1$webViewData$1(InitializeStateLoadWeb initializeStateLoadWeb, HttpRequest httpRequest, d<? super InitializeStateLoadWeb$doWork$2$1$webViewData$1> dVar) {
        super(2, dVar);
        this.this$0 = initializeStateLoadWeb;
        this.$request = httpRequest;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateLoadWeb$doWork$2$1$webViewData$1(this.this$0, this.$request, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super String> dVar) {
        return ((InitializeStateLoadWeb$doWork$2$1$webViewData$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code restructure failed: missing block: B:14:0x003d, code lost:
    
        if (r11 == r3) goto L15;
     */
    @Override // ic.a
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            int r0 = r10.label
            r1 = 2
            r2 = 1
            hc.a r3 = hc.a.f23978a
            if (r0 == 0) goto L1c
            if (r0 == r2) goto L18
            if (r0 != r1) goto L10
            cc.l.a(r11)
            goto L40
        L10:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r0)
            throw r11
        L18:
            cc.l.a(r11)
            goto L2e
        L1c:
            cc.l.a(r11)
            com.unity3d.services.core.domain.task.InitializeStateLoadWeb r11 = r10.this$0
            com.unity3d.ads.core.domain.HttpClientProvider r11 = com.unity3d.services.core.domain.task.InitializeStateLoadWeb.access$getHttpClientProvider$p(r11)
            r10.label = r2
            java.lang.Object r11 = r11.invoke(r10)
            if (r11 != r3) goto L2e
            goto L3f
        L2e:
            r4 = r11
            com.unity3d.services.core.network.core.HttpClient r4 = (com.unity3d.services.core.network.core.HttpClient) r4
            com.unity3d.services.core.network.model.HttpRequest r5 = r10.$request
            r10.label = r1
            r6 = 0
            r8 = 2
            r9 = 0
            r7 = r10
            java.lang.Object r11 = com.unity3d.services.core.network.core.HttpClient.DefaultImpls.execute$default(r4, r5, r6, r7, r8, r9)
            if (r11 != r3) goto L40
        L3f:
            return r3
        L40:
            com.unity3d.services.core.network.model.HttpResponse r11 = (com.unity3d.services.core.network.model.HttpResponse) r11
            java.lang.Object r11 = r11.getBody()
            java.lang.String r11 = r11.toString()
            return r11
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.services.core.domain.task.InitializeStateLoadWeb$doWork$2$1$webViewData$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
