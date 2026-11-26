package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import com.unity3d.ads.core.data.model.exception.InitializationException;
import com.unity3d.services.core.properties.SdkProperties;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class TriggerInitializeListener {
    private final y coroutineDispatcher;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.TriggerInitializeListener$error$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.TriggerInitializeListener$error$1", f = "TriggerInitializeListener.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ InitializationException $e;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(InitializationException initializationException, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$e = initializationException;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$e, dVar);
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
            SdkProperties.notifyInitializationFailed(this.$e);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.TriggerInitializeListener$success$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.domain.TriggerInitializeListener$success$1", f = "TriggerInitializeListener.kt", l = {}, m = "invokeSuspend")
    public static final class C04831 extends i implements p<c0, d<? super r>, Object> {
        int label;

        public C04831(d<? super C04831> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new C04831(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((C04831) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            SdkProperties.notifyInitializationComplete();
            return r.f5602a;
        }
    }

    public TriggerInitializeListener(y yVar) {
        this.coroutineDispatcher = yVar;
    }

    public final void error(InitializationException initializationException) {
        f.b(d0.a(this.coroutineDispatcher), null, new AnonymousClass1(initializationException, null), 3);
    }

    public final void success() {
        f.b(d0.a(this.coroutineDispatcher), null, new C04831(null), 3);
    }
}
