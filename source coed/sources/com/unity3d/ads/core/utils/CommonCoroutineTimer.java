package com.unity3d.ads.core.utils;

import cc.l;
import cc.r;
import gc.d;
import ic.e;
import ic.i;
import pc.a;
import pc.p;
import zc.a2;
import zc.c0;
import zc.d0;
import zc.f;
import zc.j1;
import zc.m0;
import zc.q;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonCoroutineTimer implements CoroutineTimer {
    private final y dispatcher;
    private final q job;
    private final c0 scope;

    /* JADX INFO: renamed from: com.unity3d.ads.core.utils.CommonCoroutineTimer$start$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.utils.CommonCoroutineTimer$start$1", f = "CommonCoroutineTimer.kt", l = {21, 24}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ a<r> $action;
        final /* synthetic */ long $delayStartMillis;
        final /* synthetic */ long $repeatMillis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(long j, a<r> aVar, long j10, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$delayStartMillis = j;
            this.$action = aVar;
            this.$repeatMillis = j10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$delayStartMillis, this.$action, this.$repeatMillis, dVar);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            c0 c0Var;
            int i10 = this.label;
            hc.a aVar = hc.a.f23978a;
            if (i10 == 0) {
                l.a(obj);
                c0Var = (c0) this.L$0;
                long j = this.$delayStartMillis;
                this.L$0 = c0Var;
                this.label = 1;
                if (m0.a(j, this) != aVar) {
                }
                return aVar;
            }
            if (i10 != 1 && i10 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            c0Var = (c0) this.L$0;
            l.a(obj);
            while (d0.e(c0Var)) {
                this.$action.invoke();
                long j10 = this.$repeatMillis;
                this.L$0 = c0Var;
                this.label = 2;
                if (m0.a(j10, this) == aVar) {
                    return aVar;
                }
            }
            return r.f5602a;
        }
    }

    public CommonCoroutineTimer(y yVar) {
        this.dispatcher = yVar;
        a2 a2Var = new a2();
        this.job = a2Var;
        this.scope = d0.a(yVar.plus(a2Var));
    }

    @Override // com.unity3d.ads.core.utils.CoroutineTimer
    public j1 start(long j, long j10, a<r> aVar) {
        return f.b(this.scope, this.dispatcher, new AnonymousClass1(j, aVar, j10, null), 2);
    }
}
