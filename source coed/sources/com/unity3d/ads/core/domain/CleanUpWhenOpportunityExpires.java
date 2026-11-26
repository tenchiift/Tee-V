package com.unity3d.ads.core.domain;

import a1.h;
import cc.r;
import com.unity3d.ads.core.data.model.AdObject;
import gc.f;
import kotlin.jvm.internal.m;
import pc.l;
import zc.a2;
import zc.c0;
import zc.d0;
import zc.j1;
import zc.y;
import zc.z;

/* JADX INFO: loaded from: classes3.dex */
public final class CleanUpWhenOpportunityExpires {
    private final z coroutineExceptionHandler;
    private final c0 coroutineScope;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.CleanUpWhenOpportunityExpires$invoke$2, reason: invalid class name */
    public static final class AnonymousClass2 extends m implements l<Throwable, r> {
        final /* synthetic */ j1 $job;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(j1 j1Var) {
            super(1);
            this.$job = j1Var;
        }

        @Override // pc.l
        public /* bridge */ /* synthetic */ Object invoke(Object obj) {
            invoke((Throwable) obj);
            return r.f5602a;
        }

        public final void invoke(Throwable th2) {
            this.$job.a(null);
        }
    }

    public CleanUpWhenOpportunityExpires(y yVar) {
        CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1 cleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1 = new CleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1(z.a.f37582a);
        this.coroutineExceptionHandler = cleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1;
        this.coroutineScope = d0.a(f.a.a(new a2(), yVar).plus(cleanUpWhenOpportunityExpires$special$$inlined$CoroutineExceptionHandler$1));
    }

    public final void invoke(AdObject adObject) {
        if (adObject.getAdPlayer() == null) {
            throw new IllegalArgumentException("AdObject does not have an adPlayer.");
        }
        h.j(adObject.getAdPlayer().getScope().getCoroutineContext()).w(new AnonymousClass2(zc.f.b(this.coroutineScope, null, new CleanUpWhenOpportunityExpires$invoke$job$1(adObject, null), 3)));
    }
}
