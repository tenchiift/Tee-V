package com.unity3d.ads.core.extensions;

import bd.u;
import cc.l;
import cc.r;
import cd.c;
import gc.d;
import gc.g;
import ic.e;
import ic.i;
import pc.a;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
public final class FlowExtensionsKt {

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1", f = "FlowExtensions.kt", l = {15, 17}, m = "invokeSuspend")
    public static final class AnonymousClass1<T> extends i implements p<u<? super T>, d<? super r>, Object> {
        final /* synthetic */ boolean $active;
        final /* synthetic */ p<a<r>, d<? super r>, Object> $block;
        final /* synthetic */ cd.d<T> $this_timeoutAfter;
        final /* synthetic */ long $timeoutMillis;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$1, reason: invalid class name and collision with other inner class name */
        @e(c = "com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$1", f = "FlowExtensions.kt", l = {10}, m = "invokeSuspend")
        public static final class C01991 extends i implements p<c0, d<? super r>, Object> {
            final /* synthetic */ u<T> $$this$channelFlow;
            final /* synthetic */ cd.d<T> $this_timeoutAfter;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            public C01991(cd.d<? extends T> dVar, u<? super T> uVar, d<? super C01991> dVar2) {
                super(2, dVar2);
                this.$this_timeoutAfter = dVar;
                this.$$this$channelFlow = uVar;
            }

            @Override // ic.a
            public final d<r> create(Object obj, d<?> dVar) {
                return new C01991(this.$this_timeoutAfter, this.$$this$channelFlow, dVar);
            }

            @Override // pc.p
            public final Object invoke(c0 c0Var, d<? super r> dVar) {
                return ((C01991) create(c0Var, dVar)).invokeSuspend(r.f5602a);
            }

            @Override // ic.a
            public final Object invokeSuspend(Object obj) {
                int i10 = this.label;
                if (i10 == 0) {
                    l.a(obj);
                    cd.d<T> dVar = this.$this_timeoutAfter;
                    final u<T> uVar = this.$$this$channelFlow;
                    cd.e<? super T> eVar = new cd.e() { // from class: com.unity3d.ads.core.extensions.FlowExtensionsKt.timeoutAfter.1.1.1
                        @Override // cd.e
                        public final Object emit(T t10, d<? super r> dVar2) {
                            Object objB = uVar.b(dVar2, t10);
                            return objB == hc.a.f23978a ? objB : r.f5602a;
                        }
                    };
                    this.label = 1;
                    Object objCollect = dVar.collect(eVar, this);
                    hc.a aVar = hc.a.f23978a;
                    if (objCollect == aVar) {
                        return aVar;
                    }
                } else {
                    if (i10 != 1) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                }
                this.$$this$channelFlow.g(null);
                return r.f5602a;
            }
        }

        /* JADX INFO: renamed from: com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$2, reason: invalid class name */
        public /* synthetic */ class AnonymousClass2 extends kotlin.jvm.internal.a implements a<r> {
            public AnonymousClass2(Object obj) {
                super(0, obj, u.class, "close", "close(Ljava/lang/Throwable;)Z", 8);
            }

            @Override // pc.a
            public /* bridge */ /* synthetic */ Object invoke() {
                m226invoke();
                return r.f5602a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m226invoke() {
                ((u) this.receiver).g(null);
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass1(long j, boolean z10, p<? super a<r>, ? super d<? super r>, ? extends Object> pVar, cd.d<? extends T> dVar, d<? super AnonymousClass1> dVar2) {
            super(2, dVar2);
            this.$timeoutMillis = j;
            this.$active = z10;
            this.$block = pVar;
            this.$this_timeoutAfter = dVar;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(this.$timeoutMillis, this.$active, this.$block, this.$this_timeoutAfter, dVar);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        @Override // pc.p
        public final Object invoke(u<? super T> uVar, d<? super r> dVar) {
            return ((AnonymousClass1) create(uVar, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code restructure failed: missing block: B:16:0x0054, code lost:
        
            if (r8.invoke(r3, r7) == r4) goto L17;
         */
        @Override // ic.a
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct code enable 'Show inconsistent code' option in preferences
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r8) {
            /*
                r7 = this;
                int r0 = r7.label
                r1 = 0
                r2 = 2
                r3 = 1
                hc.a r4 = hc.a.f23978a
                if (r0 == 0) goto L21
                if (r0 == r3) goto L19
                if (r0 != r2) goto L11
                cc.l.a(r8)
                goto L57
            L11:
                java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r8.<init>(r0)
                throw r8
            L19:
                java.lang.Object r0 = r7.L$0
                bd.u r0 = (bd.u) r0
                cc.l.a(r8)
                goto L41
            L21:
                cc.l.a(r8)
                java.lang.Object r8 = r7.L$0
                r0 = r8
                bd.u r0 = (bd.u) r0
                com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$1 r8 = new com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$1
                cd.d<T> r5 = r7.$this_timeoutAfter
                r8.<init>(r5, r0, r1)
                r5 = 3
                zc.f.b(r0, r1, r8, r5)
                long r5 = r7.$timeoutMillis
                r7.L$0 = r0
                r7.label = r3
                java.lang.Object r8 = zc.m0.a(r5, r7)
                if (r8 != r4) goto L41
                goto L56
            L41:
                boolean r8 = r7.$active
                if (r8 == 0) goto L57
                pc.p<pc.a<cc.r>, gc.d<? super cc.r>, java.lang.Object> r8 = r7.$block
                com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$2 r3 = new com.unity3d.ads.core.extensions.FlowExtensionsKt$timeoutAfter$1$2
                r3.<init>(r0)
                r7.L$0 = r1
                r7.label = r2
                java.lang.Object r8 = r8.invoke(r3, r7)
                if (r8 != r4) goto L57
            L56:
                return r4
            L57:
                cc.r r8 = cc.r.f5602a
                return r8
            */
            throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.extensions.FlowExtensionsKt.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    public static final <T> cd.d<T> timeoutAfter(cd.d<? extends T> dVar, long j, boolean z10, p<? super a<r>, ? super d<? super r>, ? extends Object> pVar) {
        return new c(new AnonymousClass1(j, z10, pVar, dVar, null), g.f23466a, -2, bd.a.f4601a);
    }

    public static /* synthetic */ cd.d timeoutAfter$default(cd.d dVar, long j, boolean z10, p pVar, int i10, Object obj) {
        if ((i10 & 2) != 0) {
            z10 = true;
        }
        return timeoutAfter(dVar, j, z10, pVar);
    }
}
