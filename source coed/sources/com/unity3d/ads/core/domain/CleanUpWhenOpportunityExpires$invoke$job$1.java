package com.unity3d.ads.core.domain;

import cc.l;
import cc.r;
import com.unity3d.ads.adplayer.AdPlayer;
import com.unity3d.ads.core.data.model.AdObject;
import com.unity3d.ads.core.data.model.AdObjectState;
import gc.d;
import ic.e;
import ic.i;
import pc.p;
import zc.c0;

/* JADX INFO: loaded from: classes3.dex */
@e(c = "com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1", f = "CleanUpWhenOpportunityExpires.kt", l = {33, 34, 39}, m = "invokeSuspend")
public final class CleanUpWhenOpportunityExpires$invoke$job$1 extends i implements p<c0, d<? super r>, Object> {
    final /* synthetic */ AdObject $adObject;
    int label;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1$1", f = "CleanUpWhenOpportunityExpires.kt", l = {41}, m = "invokeSuspend")
    public static final class AnonymousClass1 extends i implements p<c0, d<? super r>, Object> {
        final /* synthetic */ AdObject $adObject;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass1(AdObject adObject, d<? super AnonymousClass1> dVar) {
            super(2, dVar);
            this.$adObject = adObject;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return new AnonymousClass1(this.$adObject, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                this.$adObject.getState().setValue(AdObjectState.EXPIRED);
                AdPlayer adPlayer = this.$adObject.getAdPlayer();
                this.label = 1;
                Object objDestroy = adPlayer.destroy(this);
                hc.a aVar = hc.a.f23978a;
                if (objDestroy == aVar) {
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

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CleanUpWhenOpportunityExpires$invoke$job$1(AdObject adObject, d<? super CleanUpWhenOpportunityExpires$invoke$job$1> dVar) {
        super(2, dVar);
        this.$adObject = adObject;
    }

    @Override // ic.a
    public final d<r> create(Object obj, d<?> dVar) {
        return new CleanUpWhenOpportunityExpires$invoke$job$1(this.$adObject, dVar);
    }

    @Override // pc.p
    public final Object invoke(c0 c0Var, d<? super r> dVar) {
        return ((CleanUpWhenOpportunityExpires$invoke$job$1) create(c0Var, dVar)).invokeSuspend(r.f5602a);
    }

    /* JADX WARN: Code duplicated, block: B:22:0x005d  */
    /* JADX WARN: Code duplicated, block: B:25:0x0062  */
    /* JADX WARN: Code duplicated, block: B:27:0x0070  */
    /* JADX WARN: Code restructure failed: missing block: B:16:0x0049, code lost:
    
        if (r8 == r4) goto L29;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0080, code lost:
    
        if (zc.f.d(r8, r0, r7) == r4) goto L29;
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
            r1 = 3
            r2 = 2
            r3 = 1
            hc.a r4 = hc.a.f23978a
            if (r0 == 0) goto L24
            if (r0 == r3) goto L20
            if (r0 == r2) goto L1c
            if (r0 != r1) goto L14
            cc.l.a(r8)
            goto L83
        L14:
            java.lang.IllegalStateException r8 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r8.<init>(r0)
            throw r8
        L1c:
            cc.l.a(r8)
            goto L62
        L20:
            cc.l.a(r8)
            goto L4c
        L24:
            cc.l.a(r8)
            com.unity3d.ads.core.data.model.AdObject r8 = r7.$adObject
            cd.g0 r8 = r8.getTtl()
            java.lang.Object r8 = r8.getValue()
            yc.b r8 = (yc.b) r8
            if (r8 == 0) goto L38
            long r5 = r8.f37162a
            goto L50
        L38:
            com.unity3d.ads.core.data.model.AdObject r8 = r7.$adObject
            cd.g0 r8 = r8.getTtl()
            cd.a0 r0 = new cd.a0
            r0.<init>(r8)
            r7.label = r3
            java.lang.Object r8 = cd.f.k(r0, r7)
            if (r8 != r4) goto L4c
            goto L82
        L4c:
            yc.b r8 = (yc.b) r8
            long r5 = r8.f37162a
        L50:
            r7.label = r2
            long r2 = zc.m0.c(r5)
            java.lang.Object r8 = zc.m0.a(r2, r7)
            if (r8 != r4) goto L5d
            goto L5f
        L5d:
            cc.r r8 = cc.r.f5602a
        L5f:
            if (r8 != r4) goto L62
            goto L82
        L62:
            com.unity3d.ads.core.data.model.AdObject r8 = r7.$adObject
            cd.g0 r8 = r8.getState()
            java.lang.Object r8 = r8.getValue()
            com.unity3d.ads.core.data.model.AdObjectState r0 = com.unity3d.ads.core.data.model.AdObjectState.SHOWING
            if (r8 == r0) goto L83
            zc.t1 r8 = zc.t1.f37560a
            com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1$1 r0 = new com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1$1
            com.unity3d.ads.core.data.model.AdObject r2 = r7.$adObject
            r3 = 0
            r0.<init>(r2, r3)
            r7.label = r1
            java.lang.Object r8 = zc.f.d(r8, r0, r7)
            if (r8 != r4) goto L83
        L82:
            return r4
        L83:
            cc.r r8 = cc.r.f5602a
            return r8
        */
        throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$job$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
