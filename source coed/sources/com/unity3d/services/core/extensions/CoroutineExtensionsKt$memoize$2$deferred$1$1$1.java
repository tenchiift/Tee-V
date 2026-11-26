package com.unity3d.services.core.extensions;

import cc.r;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import pc.l;
import pc.p;
import zc.c0;

/* JADX INFO: Add missing generic type declarations: [T] */
/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.services.core.extensions.CoroutineExtensionsKt$memoize$2$deferred$1$1$1", f = "CoroutineExtensions.kt", l = {41}, m = "invokeSuspend")
public final class CoroutineExtensionsKt$memoize$2$deferred$1$1$1<T> extends i implements p<c0, d<? super T>, Object> {
    final /* synthetic */ l<d<? super T>, Object> $action;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public CoroutineExtensionsKt$memoize$2$deferred$1$1$1(l<? super d<? super T>, ? extends Object> lVar, d<? super CoroutineExtensionsKt$memoize$2$deferred$1$1$1> dVar) {
        super(2, dVar);
        this.$action = lVar;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new CoroutineExtensionsKt$memoize$2$deferred$1$1$1(this.$action, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super T> dVar) {
        return ((CoroutineExtensionsKt$memoize$2$deferred$1$1$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.label;
        if (i10 != 0) {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            cc.l.a(obj);
            return obj;
        }
        cc.l.a(obj);
        l<d<? super T>, Object> lVar = this.$action;
        this.label = 1;
        Object objInvoke = lVar.invoke(this);
        a aVar = a.f23978a;
        return objInvoke == aVar ? aVar : objInvoke;
    }

    public final Object invokeSuspend$$forInline(Object obj) {
        return this.$action.invoke(this);
    }
}
