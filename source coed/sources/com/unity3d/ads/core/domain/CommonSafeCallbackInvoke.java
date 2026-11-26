package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import com.unity3d.services.core.misc.Utilities;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonSafeCallbackInvoke implements SafeCallbackInvoke {
    private final y mainDispatcher;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonSafeCallbackInvoke$invoke$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CommonSafeCallbackInvoke$invoke$1", f = "CommonSafeCallbackInvoke.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ pc.a<r> $block;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(pc.a<r> aVar, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$block = aVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$block, dVar);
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
            final pc.a<r> aVar = this.$block;
            Utilities.wrapCustomerListener(new Runnable() { // from class: com.unity3d.ads.core.domain.a
                @Override // java.lang.Runnable
                public final void run() {
                    aVar.invoke();
                }
            });
            return r.f5602a;
        }
    }

    public CommonSafeCallbackInvoke(y yVar) {
        this.mainDispatcher = yVar;
    }

    @Override // com.unity3d.ads.core.domain.SafeCallbackInvoke
    public void invoke(pc.a<r> aVar) {
        f.b(d0.a(this.mainDispatcher), null, new AnonymousClass1(aVar, null), 3);
    }
}
