package com.unity3d.ads.adplayer;

import cc.r;
import com.google.android.gms.common.api.internal.n;
import gc.d;
import ic.e;
import ic.i;
import pc.l;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.j0;
import zc.o;

/* JADX INFO: loaded from: classes3.dex */
public final class Invocation {
    private final o<r> _isHandled = n.a();
    private final o<Object> completableDeferred = n.a();
    private final String location;
    private final Object[] parameters;

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.Invocation$handle$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.Invocation$handle$2", f = "Invocation.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements l<d<? super r>, Object> {
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(1, dVar);
        }

        @Override // ic.a
        public final d<r> create(d<?> dVar) {
            return new AnonymousClass2(dVar);
        }

        @Override // pc.l
        public final Object invoke(d<? super r> dVar) {
            return ((AnonymousClass2) create(dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.adplayer.Invocation$handle$3, reason: invalid class name */
    @e(c = "com.unity3d.ads.adplayer.Invocation$handle$3", f = "Invocation.kt", l = {23}, m = "invokeSuspend")
    public static final class AnonymousClass3 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ l<d<Object>, Object> $handler;
        int label;
        final /* synthetic */ Invocation this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass3(l<? super d<Object>, ? extends Object> lVar, Invocation invocation, d<? super AnonymousClass3> dVar) {
            super(2, dVar);
            this.$handler = lVar;
            this.this$0 = invocation;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass3(this.$handler, this.this$0, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass3) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            try {
                if (i10 == 0) {
                    cc.l.a(obj);
                    l<d<Object>, Object> lVar = this.$handler;
                    this.label = 1;
                    obj = lVar.invoke(this);
                    hc.a aVar = hc.a.f23978a;
                    if (obj == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    cc.l.a(obj);
                }
                this.this$0.completableDeferred.i(obj);
            } catch (Throwable th2) {
                this.this$0.completableDeferred.h(th2);
            }
            return r.f5602a;
        }
    }

    public Invocation(String str, Object[] objArr) {
        this.location = str;
        this.parameters = objArr;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Object handle$default(Invocation invocation, l lVar, d dVar, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            lVar = new AnonymousClass2(null);
        }
        return invocation.handle(lVar, dVar);
    }

    public final String getLocation() {
        return this.location;
    }

    public final Object[] getParameters() {
        return this.parameters;
    }

    public final Object getResult(d<Object> dVar) {
        return this.completableDeferred.r(dVar);
    }

    public final Object handle(l<? super d<Object>, ? extends Object> lVar, d<? super r> dVar) {
        o<r> oVar = this._isHandled;
        r rVar = r.f5602a;
        oVar.i(rVar);
        f.b(d0.a(dVar.getContext()), null, new AnonymousClass3(lVar, this, null), 3);
        return rVar;
    }

    public final j0<r> isHandled() {
        return this._isHandled;
    }
}
