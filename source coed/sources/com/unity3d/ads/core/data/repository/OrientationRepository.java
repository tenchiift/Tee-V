package com.unity3d.ads.core.data.repository;

import android.app.Activity;
import cc.l;
import cc.r;
import cd.b0;
import cd.f;
import cd.g0;
import cd.r0;
import cd.s0;
import cd.t0;
import com.unity3d.ads.core.domain.AndroidGetLifecycleFlow;
import com.unity3d.ads.core.domain.LifecycleEvent;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.u;
import pc.p;
import vc.j;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class OrientationRepository {
    private final g0<Integer> _resumedActivityOrientation;
    private final y defaultDispatcher;
    private final AndroidGetLifecycleFlow getLifecycleFlow;
    private final g0<Boolean> isRunning = t0.a(Boolean.FALSE);
    private final r0<Integer> resumedActivityOrientation;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$4, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$4", f = "OrientationRepository.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass4 extends i implements p<WeakReference<Activity>, d<? super r>, Object> {
        /* synthetic */ Object L$0;
        int label;

        public AnonymousClass4(d<? super AnonymousClass4> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass4 anonymousClass4 = OrientationRepository.this.new AnonymousClass4(dVar);
            anonymousClass4.L$0 = obj;
            return anonymousClass4;
        }

        @Override // pc.p
        public final Object invoke(WeakReference<Activity> weakReference, d<? super r> dVar) {
            return ((AnonymousClass4) create(weakReference, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            WeakReference weakReference = (WeakReference) this.L$0;
            g0 g0Var = OrientationRepository.this._resumedActivityOrientation;
            Activity activity = (Activity) weakReference.get();
            g0Var.setValue(new Integer(activity != null ? activity.getRequestedOrientation() : -1));
            return r.f5602a;
        }
    }

    public OrientationRepository(AndroidGetLifecycleFlow androidGetLifecycleFlow, y yVar) {
        this.getLifecycleFlow = androidGetLifecycleFlow;
        this.defaultDispatcher = yVar;
        s0 s0VarA = t0.a(-1);
        this._resumedActivityOrientation = s0VarA;
        this.resumedActivityOrientation = s0VarA;
    }

    public final r0<Integer> getResumedActivityOrientation() {
        return this.resumedActivityOrientation;
    }

    public final void invoke() {
        Object value;
        Boolean bool;
        g0<Boolean> g0Var = this.isRunning;
        do {
            value = g0Var.getValue();
            bool = (Boolean) value;
            bool.getClass();
        } while (!g0Var.f(value, Boolean.TRUE));
        if (bool.booleanValue()) {
            return;
        }
        final cd.d<LifecycleEvent> dVarInvoke = this.getLifecycleFlow.invoke();
        final cd.d<Object> dVar = new cd.d<Object>() { // from class: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1

            /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$filterIsInstance$1$2", f = "OrientationRepository.kt", l = {224}, m = "emit")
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
                        if (obj instanceof LifecycleEvent.Resumed) {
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
                Object objCollect = dVarInvoke.collect(new AnonymousClass2(eVar), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        };
        final AnonymousClass3 anonymousClass3 = new u() { // from class: com.unity3d.ads.core.data.repository.OrientationRepository.invoke.3
            @Override // kotlin.jvm.internal.u, vc.j
            public Object get(Object obj) {
                return ((LifecycleEvent) obj).getActivity();
            }
        };
        f.o(new b0(new cd.d<WeakReference<Activity>>() { // from class: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1

            /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2, reason: invalid class name */
            public static final class AnonymousClass2<T> implements cd.e {
                final /* synthetic */ cd.e $this_unsafeFlow;
                final /* synthetic */ j receiver$inlined;

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2$1, reason: invalid class name */
                @e(c = "com.unity3d.ads.core.data.repository.OrientationRepository$invoke$$inlined$map$1$2", f = "OrientationRepository.kt", l = {223}, m = "emit")
                public static final class AnonymousClass1 extends c {
                    Object L$0;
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

                public AnonymousClass2(cd.e eVar, j jVar) {
                    this.$this_unsafeFlow = eVar;
                    this.receiver$inlined = jVar;
                }

                /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                /* JADX WARN: Multi-variable type inference failed */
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
                        Object obj3 = this.receiver$inlined.get((LifecycleEvent) obj);
                        anonymousClass1.label = 1;
                        Object objEmit = eVar.emit(obj3, anonymousClass1);
                        hc.a aVar = hc.a.f23978a;
                        if (objEmit == aVar) {
                            return aVar;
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
                Object objCollect = dVar.collect(new AnonymousClass2(eVar, anonymousClass3), dVar2);
                return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
            }
        }, new AnonymousClass4(null)), d0.a(this.defaultDispatcher));
    }
}
