package com.unity3d.services.core.domain.task;

import cc.k;
import cc.l;
import cc.r;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.misc.Utilities;
import gc.d;
import ic.e;
import ic.i;
import java.nio.charset.Charset;
import java.util.concurrent.CancellationException;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.domain.task.InitializeStateLoadCache$doWork$2", f = "InitializeStateLoadCache.kt", l = {}, m = "invokeSuspend")
public final class InitializeStateLoadCache$doWork$2 extends i implements p<c0, d<? super k<? extends InitializeStateLoadCache.LoadCacheResult>>, Object> {
    final /* synthetic */ InitializeStateLoadCache.Params $params;
    int label;
    final /* synthetic */ InitializeStateLoadCache this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public InitializeStateLoadCache$doWork$2(InitializeStateLoadCache initializeStateLoadCache, InitializeStateLoadCache.Params params, d<? super InitializeStateLoadCache$doWork$2> dVar) {
        super(2, dVar);
        this.this$0 = initializeStateLoadCache;
        this.$params = params;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new InitializeStateLoadCache$doWork$2(this.this$0, this.$params, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super k<InitializeStateLoadCache.LoadCacheResult>> dVar) {
        return ((InitializeStateLoadCache$doWork$2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Object aVar;
        Throwable thA;
        if (this.label != 0) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        l.a(obj);
        InitializeStateLoadCache initializeStateLoadCache = this.this$0;
        InitializeStateLoadCache.Params params = this.$params;
        try {
            DeviceLog.debug("Unity Ads init: check if webapp can be loaded from local cache");
            byte[] webViewData = initializeStateLoadCache.getWebViewData();
            boolean z10 = true;
            if (webViewData == null) {
                aVar = new InitializeStateLoadCache.LoadCacheResult(true, null, 2, null);
            } else {
                String strSha256 = Utilities.Sha256(webViewData);
                String str = new String(webViewData, Charset.forName("UTF-8"));
                if (strSha256 != null && strSha256.equals(params.getConfig().getWebViewHash())) {
                    z10 = false;
                }
                if (!z10) {
                    DeviceLog.info("Unity Ads init: webapp loaded from local cache");
                }
                aVar = new InitializeStateLoadCache.LoadCacheResult(z10, str);
            }
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        if ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) {
            aVar = new k.a(thA);
        }
        return new k(aVar);
    }
}
