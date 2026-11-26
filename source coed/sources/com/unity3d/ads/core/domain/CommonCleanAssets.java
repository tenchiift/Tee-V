package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import com.unity3d.ads.core.data.repository.CacheRepository;
import com.unity3d.ads.core.extensions.TimeExtensionsKt;
import gc.d;
import ic.c;
import ic.e;
import java.util.Collections;
import yc.g;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonCleanAssets implements CleanAssets {
    private final CacheRepository cacheRepository;
    private final SendDiagnosticEvent sendDiagnosticEvent;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonCleanAssets$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CommonCleanAssets", f = "CommonCleanAssets.kt", l = {18, 19}, m = "invoke")
    public static final class AnonymousClass1 extends c {
        long J$0;
        long J$1;
        Object L$0;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return CommonCleanAssets.this.invoke(this);
        }
    }

    public CommonCleanAssets(CacheRepository cacheRepository, SendDiagnosticEvent sendDiagnosticEvent) {
        this.cacheRepository = cacheRepository;
        this.sendDiagnosticEvent = sendDiagnosticEvent;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.domain.CleanAssets
    public Object invoke(d<? super r> dVar) {
        AnonymousClass1 anonymousClass1;
        long jB;
        CommonCleanAssets commonCleanAssets;
        CommonCleanAssets commonCleanAssets2;
        long j;
        long j10;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object cacheSize = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        hc.a aVar = hc.a.f23978a;
        if (i11 == 0) {
            l.a(cacheSize);
            jB = yc.e.b();
            CacheRepository cacheRepository = this.cacheRepository;
            anonymousClass1.L$0 = this;
            anonymousClass1.J$0 = jB;
            anonymousClass1.label = 1;
            cacheSize = cacheRepository.getCacheSize(anonymousClass1);
            if (cacheSize != aVar) {
                commonCleanAssets = this;
            }
            return aVar;
        }
        if (i11 == 1) {
            jB = anonymousClass1.J$0;
            commonCleanAssets = (CommonCleanAssets) anonymousClass1.L$0;
            l.a(cacheSize);
        } else {
            if (i11 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            j10 = anonymousClass1.J$1;
            j = anonymousClass1.J$0;
            commonCleanAssets2 = (CommonCleanAssets) anonymousClass1.L$0;
            l.a(cacheSize);
        }
        SendDiagnosticEvent.DefaultImpls.invoke$default(commonCleanAssets2.sendDiagnosticEvent, "native_clean_assets_task_success_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), null, Collections.singletonMap("size_kb", new Integer((int) (j10 / ((long) 1024)))), null, null, 52, null);
        return r.f5602a;
        long jLongValue = ((Number) cacheSize).longValue();
        CacheRepository cacheRepository2 = commonCleanAssets.cacheRepository;
        anonymousClass1.L$0 = commonCleanAssets;
        anonymousClass1.J$0 = jB;
        anonymousClass1.J$1 = jLongValue;
        anonymousClass1.label = 2;
        if (cacheRepository2.clearCache(anonymousClass1) != aVar) {
            commonCleanAssets2 = commonCleanAssets;
            j = jB;
            j10 = jLongValue;
            SendDiagnosticEvent.DefaultImpls.invoke$default(commonCleanAssets2.sendDiagnosticEvent, "native_clean_assets_task_success_time", new Double(TimeExtensionsKt.elapsedMillis(new g.a(j))), null, Collections.singletonMap("size_kb", new Integer((int) (j10 / ((long) 1024)))), null, null, 52, null);
            return r.f5602a;
        }
        return aVar;
    }
}
