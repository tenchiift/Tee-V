package com.unity3d.ads.core.domain;

import android.app.Activity;
import android.app.Application;
import android.content.Context;
import android.os.Bundle;
import bd.s;
import bd.u;
import cc.l;
import cc.r;
import cd.c;
import gc.d;
import gc.g;
import ic.e;
import ic.i;
import kotlin.jvm.internal.m;
import pc.p;
import zc.f;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidGetLifecycleFlow {
    private final Context applicationContext;

    /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidGetLifecycleFlow$invoke$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.domain.AndroidGetLifecycleFlow$invoke$2", f = "AndroidGetLifecycleFlow.kt", l = {64}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<u<? super LifecycleEvent>, d<? super r>, Object> {
        private /* synthetic */ Object L$0;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.domain.AndroidGetLifecycleFlow$invoke$2$1, reason: invalid class name */
        public static final class AnonymousClass1 extends m implements pc.a<r> {
            final /* synthetic */ AndroidGetLifecycleFlow$invoke$2$listener$1 $listener;
            final /* synthetic */ AndroidGetLifecycleFlow this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidGetLifecycleFlow androidGetLifecycleFlow, AndroidGetLifecycleFlow$invoke$2$listener$1 androidGetLifecycleFlow$invoke$2$listener$1) {
                super(0);
                this.this$0 = androidGetLifecycleFlow;
                this.$listener = androidGetLifecycleFlow$invoke$2$listener$1;
            }

            @Override // pc.a
            public /* bridge */ /* synthetic */ Object invoke() {
                m213invoke();
                return r.f5602a;
            }

            /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
            public final void m213invoke() {
                ((Application) this.this$0.applicationContext).unregisterActivityLifecycleCallbacks(this.$listener);
            }
        }

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = AndroidGetLifecycleFlow.this.new AnonymousClass2(dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(u<? super LifecycleEvent> uVar, d<? super r> dVar) {
            return ((AnonymousClass2) create(uVar, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [android.app.Application$ActivityLifecycleCallbacks, com.unity3d.ads.core.domain.AndroidGetLifecycleFlow$invoke$2$listener$1] */
        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                final u uVar = (u) this.L$0;
                ?? r10 = new Application.ActivityLifecycleCallbacks() { // from class: com.unity3d.ads.core.domain.AndroidGetLifecycleFlow$invoke$2$listener$1
                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityCreated(Activity activity, Bundle bundle) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityCreated$1(uVar2, activity, bundle, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityDestroyed(Activity activity) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityDestroyed$1(uVar2, activity, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityPaused(Activity activity) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityPaused$1(uVar2, activity, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityResumed(Activity activity) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityResumed$1(uVar2, activity, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivitySaveInstanceState(Activity activity, Bundle bundle) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivitySaveInstanceState$1(uVar2, activity, bundle, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityStarted(Activity activity) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityStarted$1(uVar2, activity, null), 3);
                    }

                    @Override // android.app.Application.ActivityLifecycleCallbacks
                    public void onActivityStopped(Activity activity) {
                        u<LifecycleEvent> uVar2 = uVar;
                        f.b(uVar2, null, new AndroidGetLifecycleFlow$invoke$2$listener$1$onActivityStopped$1(uVar2, activity, null), 3);
                    }
                };
                ((Application) AndroidGetLifecycleFlow.this.applicationContext).registerActivityLifecycleCallbacks(r10);
                AnonymousClass1 anonymousClass1 = new AnonymousClass1(AndroidGetLifecycleFlow.this, r10);
                this.label = 1;
                Object objA = s.a(uVar, anonymousClass1, this);
                hc.a aVar = hc.a.f23978a;
                if (objA == aVar) {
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

    public AndroidGetLifecycleFlow(Context context) {
        this.applicationContext = context;
    }

    public final cd.d<LifecycleEvent> invoke() {
        if (!(this.applicationContext instanceof Application)) {
            throw new IllegalArgumentException("Application context is required");
        }
        return new c(new AnonymousClass2(null), g.f23466a, -2, bd.a.f4601a);
    }
}
