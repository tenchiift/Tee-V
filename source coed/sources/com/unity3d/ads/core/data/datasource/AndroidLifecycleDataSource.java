package com.unity3d.ads.core.data.datasource;

import androidx.lifecycle.a0;
import androidx.lifecycle.k;
import androidx.lifecycle.p;
import cc.l;
import cc.r;
import cd.g0;
import cd.h0;
import cd.r0;
import cd.s0;
import cd.t0;
import gc.d;
import ic.e;
import ic.i;
import zc.c0;
import zc.d0;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidLifecycleDataSource implements LifecycleDataSource, p {
    private final g0<Boolean> _appActive;
    private final r0<Boolean> appActive;

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[k.a.values().length];
            try {
                iArr[k.a.ON_STOP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[k.a.ON_START.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidLifecycleDataSource$registerAppLifecycle$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidLifecycleDataSource$registerAppLifecycle$1", f = "AndroidLifecycleDataSource.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements pc.p<c0, d<? super r>, Object> {
        int label;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidLifecycleDataSource.this.new AnonymousClass1(dVar);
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
            a0 a0Var = a0.f2908i;
            a0.f2908i.f2914f.a(AndroidLifecycleDataSource.this);
            return r.f5602a;
        }
    }

    public AndroidLifecycleDataSource() {
        s0 s0VarA = t0.a(Boolean.TRUE);
        this._appActive = s0VarA;
        this.appActive = new h0(s0VarA);
        registerAppLifecycle();
    }

    private final void registerAppLifecycle() {
        f.b(d0.b(), null, new AnonymousClass1(null), 3);
    }

    @Override // com.unity3d.ads.core.data.datasource.LifecycleDataSource
    public boolean appIsForeground() {
        return ((Boolean) getAppActive().getValue()).booleanValue();
    }

    @Override // com.unity3d.ads.core.data.datasource.LifecycleDataSource
    public r0<Boolean> getAppActive() {
        return this.appActive;
    }

    @Override // androidx.lifecycle.p
    public void onStateChanged(androidx.lifecycle.r rVar, k.a aVar) {
        g0<Boolean> g0Var = this._appActive;
        int i10 = WhenMappings.$EnumSwitchMapping$0[aVar.ordinal()];
        boolean zBooleanValue = true;
        if (i10 == 1) {
            zBooleanValue = false;
        } else if (i10 != 2) {
            zBooleanValue = ((Boolean) getAppActive().getValue()).booleanValue();
        }
        g0Var.setValue(Boolean.valueOf(zBooleanValue));
    }
}
