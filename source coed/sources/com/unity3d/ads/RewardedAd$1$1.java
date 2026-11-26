package com.unity3d.ads;

import cc.l;
import cc.r;
import cd.g0;
import cd.q;
import com.unity3d.ads.core.data.model.AdObjectState;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import kotlin.jvm.internal.m;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.RewardedAd$1$1", f = "RewardedAd.kt", l = {45}, m = "invokeSuspend")
public final class RewardedAd$1$1 extends i implements p<c0, d<? super r>, Object> {
    int label;
    final /* synthetic */ RewardedAd this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RewardedAd$1$1(RewardedAd rewardedAd, d<? super RewardedAd$1$1> dVar) {
        super(2, dVar);
        this.this$0 = rewardedAd;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new RewardedAd$1$1(this.this$0, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super r> dVar) {
        return ((RewardedAd$1$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        int i10 = this.label;
        if (i10 == 0) {
            l.a(obj);
            final g0<AdObjectState> state = this.this$0.adObject.getState();
            final AdObjectState adObjectState = AdObjectState.EXPIRED;
            q qVar = new q(new cd.d<AdObjectState>() { // from class: com.unity3d.ads.RewardedAd$1$1$invokeSuspend$$inlined$filter$1

                /* JADX INFO: renamed from: com.unity3d.ads.RewardedAd$1$1$invokeSuspend$$inlined$filter$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements cd.e {
                    final /* synthetic */ cd.e $this_unsafeFlow;
                    final /* synthetic */ AdObjectState receiver$inlined;

                    /* JADX INFO: renamed from: com.unity3d.ads.RewardedAd$1$1$invokeSuspend$$inlined$filter$1$2$1, reason: invalid class name */
                    @e(c = "com.unity3d.ads.RewardedAd$1$1$invokeSuspend$$inlined$filter$1$2", f = "RewardedAd.kt", l = {223}, m = "emit")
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

                    public AnonymousClass2(cd.e eVar, AdObjectState adObjectState) {
                        this.$this_unsafeFlow = eVar;
                        this.receiver$inlined = adObjectState;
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
                            if (this.receiver$inlined.equals(obj)) {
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
                public Object collect(cd.e eVar, d dVar) {
                    Object objCollect = state.collect(new AnonymousClass2(eVar, adObjectState), dVar);
                    return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
                }
            });
            final RewardedAd rewardedAd = this.this$0;
            cd.e<Object> eVar = new cd.e() { // from class: com.unity3d.ads.RewardedAd$1$1.2

                /* JADX INFO: renamed from: com.unity3d.ads.RewardedAd$1$1$2$1, reason: invalid class name */
                public static final class AnonymousClass1 extends m implements pc.a<r> {
                    final /* synthetic */ RewardedAd this$0;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    public AnonymousClass1(RewardedAd rewardedAd) {
                        super(0);
                        this.this$0 = rewardedAd;
                    }

                    @Override // pc.a
                    public /* bridge */ /* synthetic */ Object invoke() {
                        m189invoke();
                        return r.f5602a;
                    }

                    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
                    public final void m189invoke() {
                        AdExpiredListener<RewardedAd> onAdExpired = this.this$0.getOnAdExpired();
                        if (onAdExpired != null) {
                            onAdExpired.onAdExpired(this.this$0);
                        }
                    }
                }

                public final Object emit(AdObjectState adObjectState2, d<? super r> dVar) {
                    rewardedAd.safeCallbackInvoke.invoke(new AnonymousClass1(rewardedAd));
                    return r.f5602a;
                }

                @Override // cd.e
                public /* bridge */ /* synthetic */ Object emit(Object obj2, d dVar) {
                    return emit((AdObjectState) obj2, (d<? super r>) dVar);
                }
            };
            this.label = 1;
            Object objCollect = qVar.collect(eVar, this);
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
        return r.f5602a;
    }
}
