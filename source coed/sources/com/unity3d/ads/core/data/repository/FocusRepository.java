package com.unity3d.ads.core.data.repository;

import cc.l;
import cc.r;
import cd.d;
import cd.e;
import cd.f;
import cd.j0;
import cd.m0;
import com.unity3d.ads.core.domain.AndroidGetLifecycleFlow;
import com.unity3d.ads.core.domain.LifecycleEvent;
import com.unity3d.services.core.log.DeviceLog;
import ic.c;
import zc.d0;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class FocusRepository {
    private final j0<FocusState> focusState;

    public FocusRepository(AndroidGetLifecycleFlow androidGetLifecycleFlow, y yVar) {
        j0<FocusState> j0VarA;
        try {
            final d<LifecycleEvent> dVarInvoke = androidGetLifecycleFlow.invoke();
            final d<LifecycleEvent> dVar = new d<LifecycleEvent>() { // from class: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$filter$1

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$filter$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements e {
                    final /* synthetic */ e $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$filter$1$2$1, reason: invalid class name */
                    @ic.e(c = "com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$filter$1$2", f = "FocusRepository.kt", l = {223}, m = "emit")
                    public static final class AnonymousClass1 extends c {
                        Object L$0;
                        Object L$1;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(gc.d dVar) {
                            super(dVar);
                        }

                        @Override // ic.a
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(e eVar) {
                        this.$this_unsafeFlow = eVar;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    @Override // cd.e
                    public final Object emit(Object obj, gc.d dVar) {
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
                            e eVar = this.$this_unsafeFlow;
                            LifecycleEvent lifecycleEvent = (LifecycleEvent) obj;
                            if ((lifecycleEvent instanceof LifecycleEvent.Paused) || (lifecycleEvent instanceof LifecycleEvent.Resumed)) {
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
                public Object collect(e eVar, gc.d dVar2) {
                    Object objCollect = dVarInvoke.collect(new AnonymousClass2(eVar), dVar2);
                    return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
                }
            };
            j0VarA = f.r(new d<FocusState>() { // from class: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$map$1

                /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$map$1$2, reason: invalid class name */
                public static final class AnonymousClass2<T> implements e {
                    final /* synthetic */ e $this_unsafeFlow;

                    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$map$1$2$1, reason: invalid class name */
                    @ic.e(c = "com.unity3d.ads.core.data.repository.FocusRepository$special$$inlined$map$1$2", f = "FocusRepository.kt", l = {223}, m = "emit")
                    public static final class AnonymousClass1 extends c {
                        Object L$0;
                        int label;
                        /* synthetic */ Object result;

                        public AnonymousClass1(gc.d dVar) {
                            super(dVar);
                        }

                        @Override // ic.a
                        public final Object invokeSuspend(Object obj) {
                            this.result = obj;
                            this.label |= Integer.MIN_VALUE;
                            return AnonymousClass2.this.emit(null, this);
                        }
                    }

                    public AnonymousClass2(e eVar) {
                        this.$this_unsafeFlow = eVar;
                    }

                    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
                    /* JADX WARN: Type inference fix 'apply assigned field type' failed
                    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
                    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
                    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
                    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
                    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
                     */
                    @Override // cd.e
                    public final Object emit(Object obj, gc.d dVar) {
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
                            e eVar = this.$this_unsafeFlow;
                            LifecycleEvent lifecycleEvent = (LifecycleEvent) obj;
                            FocusState focused = lifecycleEvent instanceof LifecycleEvent.Resumed ? new FocusState.Focused(lifecycleEvent.getActivity()) : new FocusState.Unfocused(lifecycleEvent.getActivity());
                            anonymousClass1.label = 1;
                            Object objEmit = eVar.emit(focused, anonymousClass1);
                            Object obj3 = hc.a.f23978a;
                            if (objEmit == obj3) {
                                return obj3;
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
                public Object collect(e eVar, gc.d dVar2) {
                    Object objCollect = dVar.collect(new AnonymousClass2(eVar), dVar2);
                    return objCollect == hc.a.f23978a ? objCollect : r.f5602a;
                }
            }, d0.a(yVar), 1);
        } catch (Exception e10) {
            DeviceLog.error("Could not subscribe to lifecycle flow", e10);
            j0VarA = m0.a((7 & 1) != 0 ? 0 : 100, (7 & 2) == 0 ? 64 : 0, bd.a.f4601a);
        }
        this.focusState = j0VarA;
    }

    public final j0<FocusState> getFocusState() {
        return this.focusState;
    }
}
