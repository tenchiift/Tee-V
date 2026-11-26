package com.unity3d.ads.core.domain;

import cc.j;
import cc.l;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.CacheResult;
import com.unity3d.ads.core.data.repository.CacheRepository;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import dc.b0;
import gc.d;
import ic.c;
import ic.e;
import java.util.Collections;
import org.json.JSONArray;
import yc.g;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonCacheFile implements CacheFile {
    private final CacheRepository cacheRepository;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonCacheFile$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CommonCacheFile", f = "CommonCacheFile.kt", l = {26}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonCacheFile.this.invoke(null, null, null, 0, this);
        }
    }

    public CommonCacheFile(CacheRepository cacheRepository, SendDiagnosticEvent sendDiagnosticEvent) {
        this.cacheRepository = cacheRepository;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0017  */
    @Override // com.unity3d.ads.core.domain.CacheFile
    public Object invoke(String str, AdObject adObject, JSONArray jSONArray, int i10, d<? super CacheResult> dVar) {
        AnonymousClass1 anonymousClass1;
        long jB;
        AdObject adObject2;
        CommonCacheFile commonCacheFile;
        String message;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i11 = anonymousClass1.label;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i11 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object file = anonymousClass1.result;
        int i12 = anonymousClass1.label;
        if (i12 == 0) {
            l.a(file);
            jB = yc.e.b();
            CacheRepository cacheRepository = this.cacheRepository;
            anonymousClass1.L$0 = this;
            adObject2 = adObject;
            anonymousClass1.L$1 = adObject2;
            anonymousClass1.J$0 = jB;
            anonymousClass1.label = 1;
            file = cacheRepository.getFile(str, jSONArray, i10, anonymousClass1);
            hc.a aVar = hc.a.f23978a;
            if (file == aVar) {
                return aVar;
            }
            commonCacheFile = this;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            jB = anonymousClass1.J$0;
            adObject2 = (AdObject) anonymousClass1.L$1;
            commonCacheFile = (CommonCacheFile) anonymousClass1.L$0;
            l.a(file);
        }
        AdObject adObject3 = adObject2;
        CacheResult cacheResult = (CacheResult) file;
        if (cacheResult instanceof CacheResult.Success) {
            SendDiagnosticEvent sendDiagnosticEvent = commonCacheFile.sendDiagnosticEvent;
            Double d10 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(jB)));
            CacheResult.Success success = (CacheResult.Success) cacheResult;
            SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent, "native_load_cache_success_time", d10, b0.g(new j("cache_source", success.getSource().toString()), new j("protocol", success.getCachedFile().getProtocol())), Collections.singletonMap("size_kb", new Integer((int) (success.getCachedFile().getContentLength() / ((long) 1024)))), adObject3, null, 32, null);
            return cacheResult;
        }
        if (cacheResult instanceof CacheResult.Failure) {
            SendDiagnosticEvent sendDiagnosticEvent2 = commonCacheFile.sendDiagnosticEvent;
            Double d11 = new Double(TimeExtensionsKt.elapsedMillis(new g.a(jB)));
            CacheResult.Failure failure = (CacheResult.Failure) cacheResult;
            j jVar = new j("cache_source", failure.getSource().toString());
            j jVar2 = new j("reason", failure.getError().toString());
            Throwable reason = failure.getReason();
            if (reason == null || (message = reason.getMessage()) == null) {
                message = "";
            }
            SendDiagnosticEvent.DefaultImpls.invoke$default(sendDiagnosticEvent2, "native_load_cache_failure_time", d11, b0.g(jVar, jVar2, new j("reason_debug", message)), null, adObject3, null, 40, null);
        }
        return cacheResult;
    }
}
