package com.unity3d.ads.core.data.datasource;

import cc.l;
import cc.r;
import gc.d;
import ic.e;
import ic.i;
import java.util.concurrent.atomic.AtomicBoolean;
import kotlin.jvm.internal.m;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class CachedFIdDataSource implements FIdDataSource {
    private final FIdDataSource dataSource;
    private AtomicBoolean loaded = new AtomicBoolean(false);
    private c0 scope;
    private volatile String value;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.CachedFIdDataSource$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.CachedFIdDataSource$1", f = "CachedFIdDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        int label;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return CachedFIdDataSource.this.new AnonymousClass1(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            CachedFIdDataSource cachedFIdDataSource = CachedFIdDataSource.this;
            cachedFIdDataSource.value = cachedFIdDataSource.dataSource.invoke();
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.CachedFIdDataSource$2, reason: invalid class name */
    public static final class AnonymousClass2 extends m implements pc.l<Throwable, r> {
        public AnonymousClass2() {
            super(1);
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Throwable) obj);
            return r.f5602a;
        }

        public final void invoke(Throwable th2) {
            d0.c(CachedFIdDataSource.this.scope);
            CachedFIdDataSource.this.loaded.set(true);
        }
    }

    public CachedFIdDataSource(y yVar, FIdDataSource fIdDataSource) {
        this.dataSource = fIdDataSource;
        ed.e eVarF = d0.f(d0.a(yVar), new CachedFIdDataSource$special$$inlined$CoroutineExceptionHandler$1(z.a.f37582a));
        this.scope = eVarF;
        f.b(eVarF, null, new AnonymousClass1(null), 3).w(new AnonymousClass2());
    }

    @Override // com.unity3d.ads.core.data.datasource.FIdDataSource
    public String invoke() {
        if (this.loaded.get()) {
            return this.value;
        }
        return null;
    }
}
