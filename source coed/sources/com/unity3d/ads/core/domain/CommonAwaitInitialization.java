package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import cd.f;
import com.unity3d.ads.core.data.model.InitializationState;
import com.unity3d.ads.core.data.repository.SessionRepository;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;
import zc.g2;

/* JADX INFO: loaded from: classes3.dex */
public final class CommonAwaitInitialization implements AwaitInitialization {
    private final SessionRepository sessionRepository;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2", f = "CommonAwaitInitialization.kt", l = {15}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super InitializationState>, Object> {
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return CommonAwaitInitialization.this.new AnonymousClass2(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super InitializationState> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 != 0) {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                l.a(obj);
                return obj;
            }
            l.a(obj);
            final cd.d<InitializationState> observeInitializationState = CommonAwaitInitialization.this.sessionRepository.getObserveInitializationState();
            cd.d<InitializationState> dVar = new cd.d<InitializationState>() { // from class: com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2$invokeSuspend$$inlined$filter$1

                /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements cd.e {
                    final /* synthetic */ cd.e $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                    @e(c = "com.unity3d.ads.core.domain.CommonAwaitInitialization$invoke$2$invokeSuspend$$inlined$filter$1$2", f = "CommonAwaitInitialization.kt", l = {223}, m = "emit")
                    public static final class AnonymousClass1 extends c {
                        Object L$0;
                        Object L$1;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(d dVar) {
                            super(dVar);
                        }

                        @Override // ic.a
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(cd.e eVar) {
                        this.$this_unsafeFlow = eVar;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    @Override // cd.e
                    public final Object emit(Object obj, d dVar) {
                        AnonymousClass1 anonymousClass1;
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
                        Object obj2 = anonymousClass1.result;
                        int i11 = anonymousClass1.label;
                        if (i11 == 0) {
                            l.a(obj2);
                            cd.e eVar = this.$this_unsafeFlow;
                            InitializationState initializationState = (InitializationState) obj;
                            if (initializationState == InitializationState.INITIALIZED || initializationState == InitializationState.FAILED) {
                                anonymousClass1.label = 1;
                                Object objEmit = eVar.emit(obj, anonymousClass1);
                                hc.a aVar = hc.a.f23978a;
                                if (objEmit == aVar) {
                                    return aVar;
                                }
                            }
                        } else {
                            if (i11 != 1) {
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }
                            l.a(obj2);
                        }
                        return r.f5602a;
                    }
                }

                @Override // cd.d
                public Object collect(cd.e eVar, d dVar2) {
                    Object objCollect = observeInitializationState.collect(new AnonymousClass2(eVar), dVar2);
                    return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
                }
            };
            this.label = 1;
            Object objK = f.k(dVar, this);
            hc.a aVar = hc.a.f23978a;
            return objK == aVar ? aVar : objK;
        }
    }

    public CommonAwaitInitialization(SessionRepository sessionRepository) {
        this.sessionRepository = sessionRepository;
    }

    @Override // com.unity3d.ads.core.domain.AwaitInitialization
    public Object invoke(long j, d<? super InitializationState> dVar) {
        return g2.c(j, new AnonymousClass2(null), dVar);
    }
}
