package com.unity3d.services.core.extensions;

import cc.k;
import cc.r;
import ic.c;
import ic.e;
import ic.i;
import id.a;
import id.d;
import java.util.LinkedHashMap;
import java.util.concurrent.CancellationException;
import pc.l;
import pc.p;
import zc.c0;
import zc.d0;
import zc.f;
import zc.j0;

/* JADX INFO: loaded from: classes3.dex */
public final class CoroutineExtensionsKt {
    private static final LinkedHashMap<Object, j0<?>> deferreds = new CoroutineExtensionsKt$deferreds$1();
    private static final a mutex = new d();

    /* JADX INFO: Add missing generic type declarations: [T] */
    /* JADX INFO: renamed from: com.unity3d.services.core.extensions.CoroutineExtensionsKt$memoize$2, reason: invalid class name */
    @e(c = "com.unity3d.services.core.extensions.CoroutineExtensionsKt$memoize$2", f = "CoroutineExtensions.kt", l = {53, 45}, m = "invokeSuspend")
    public static final class AnonymousClass2<T> extends i implements p<c0, gc.d<? super T>, Object> {
        final /* synthetic */ l<gc.d<? super T>, Object> $action;
        final /* synthetic */ Object $key;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        public AnonymousClass2(Object obj, l<? super gc.d<? super T>, ? extends Object> lVar, gc.d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$key = obj;
            this.$action = lVar;
        }

        @Override // ic.a
        public final gc.d<r> create(Object obj, gc.d<?> dVar) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$key, this.$action, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, gc.d<? super T> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            c0 c0Var;
            a mutex;
            l<gc.d<? super T>, Object> lVar;
            Object obj2;
            int i10 = this.label;
            hc.a aVar = hc.a.f23978a;
            try {
                if (i10 == 0) {
                    cc.l.a(obj);
                    c0Var = (c0) this.L$0;
                    mutex = CoroutineExtensionsKt.getMutex();
                    Object obj3 = this.$key;
                    lVar = this.$action;
                    this.L$0 = c0Var;
                    this.L$1 = mutex;
                    this.L$2 = obj3;
                    this.L$3 = lVar;
                    this.label = 1;
                    if (mutex.c(this) != aVar) {
                        obj2 = obj3;
                    }
                }
                if (i10 != 1) {
                    if (i10 != 2) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    cc.l.a(obj);
                    return obj;
                }
                lVar = (l) this.L$3;
                obj2 = this.L$2;
                mutex = (a) this.L$1;
                c0Var = (c0) this.L$0;
                cc.l.a(obj);
                LinkedHashMap<Object, j0<?>> deferreds = CoroutineExtensionsKt.getDeferreds();
                j0<?> j0VarA = deferreds.get(obj2);
                if (j0VarA == null) {
                    j0VarA = f.a(c0Var, null, new CoroutineExtensionsKt$memoize$2$deferred$1$1$1(lVar, null), 3);
                    deferreds.put(obj2, j0VarA);
                }
                j0<?> j0Var = j0VarA;
                mutex.b(null);
                this.L$0 = null;
                this.L$1 = null;
                this.L$2 = null;
                this.L$3 = null;
                this.label = 2;
                Object objR = j0Var.r(this);
                return objR == aVar ? aVar : objR;
            } catch (Throwable th2) {
                mutex.b(null);
                throw th2;
            }
        }

        public final Object invokeSuspend$$forInline(Object obj) {
            c0 c0Var = (c0) this.L$0;
            a mutex = CoroutineExtensionsKt.getMutex();
            Object obj2 = this.$key;
            l<gc.d<? super T>, Object> lVar = this.$action;
            mutex.c(this);
            try {
                LinkedHashMap<Object, j0<?>> deferreds = CoroutineExtensionsKt.getDeferreds();
                j0<?> j0VarA = deferreds.get(obj2);
                if (j0VarA == null) {
                    j0VarA = f.a(c0Var, null, new CoroutineExtensionsKt$memoize$2$deferred$1$1$1(lVar, null), 3);
                    deferreds.put(obj2, j0VarA);
                }
                return j0VarA.r(this);
            } finally {
                mutex.b(null);
            }
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.extensions.CoroutineExtensionsKt$runReturnSuspendCatching$1, reason: invalid class name */
    @e(c = "com.unity3d.services.core.extensions.CoroutineExtensionsKt", f = "CoroutineExtensions.kt", l = {49}, m = "runReturnSuspendCatching")
    public static final class AnonymousClass1<R> extends c {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(gc.d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            Object objRunReturnSuspendCatching = CoroutineExtensionsKt.runReturnSuspendCatching(null, this);
            return objRunReturnSuspendCatching == hc.a.f23978a ? objRunReturnSuspendCatching : new k(objRunReturnSuspendCatching);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.services.core.extensions.CoroutineExtensionsKt$runSuspendCatching$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.services.core.extensions.CoroutineExtensionsKt", f = "CoroutineExtensions.kt", l = {15}, m = "runSuspendCatching")
    public static final class C05391<R> extends c {
        int label;
        /* synthetic */ Object result;

        public C05391(gc.d<? super C05391> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            Object objRunSuspendCatching = CoroutineExtensionsKt.runSuspendCatching(null, this);
            return objRunSuspendCatching == hc.a.f23978a ? objRunSuspendCatching : new k(objRunSuspendCatching);
        }
    }

    public static final LinkedHashMap<Object, j0<?>> getDeferreds() {
        return deferreds;
    }

    public static final a getMutex() {
        return mutex;
    }

    public static final <T> Object memoize(Object obj, l<? super gc.d<? super T>, ? extends Object> lVar, gc.d<? super T> dVar) {
        return d0.d(new AnonymousClass2(obj, lVar, null), dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <R> Object runReturnSuspendCatching(l<? super gc.d<? super R>, ? extends Object> lVar, gc.d<? super k<? extends R>> dVar) {
        AnonymousClass1 anonymousClass1;
        Throwable thA;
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
        Object aVar = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        try {
            if (i11 == 0) {
                cc.l.a(aVar);
                anonymousClass1.label = 1;
                aVar = lVar.invoke(anonymousClass1);
                hc.a aVar2 = hc.a.f23978a;
                if (aVar == aVar2) {
                    return aVar2;
                }
            } else {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(aVar);
            }
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        return ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) ? new k.a(thA) : aVar;
    }

    private static final <R> Object runReturnSuspendCatching$$forInline(l<? super gc.d<? super R>, ? extends Object> lVar, gc.d<? super k<? extends R>> dVar) {
        Object aVar;
        Throwable thA;
        try {
            aVar = lVar.invoke(dVar);
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            aVar = new k.a(th2);
        }
        return ((aVar instanceof k.a) && (thA = k.a(aVar)) != null) ? new k.a(thA) : aVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public static final <R> Object runSuspendCatching(l<? super gc.d<? super R>, ? extends Object> lVar, gc.d<? super k<? extends R>> dVar) {
        C05391 c05391;
        if (dVar instanceof C05391) {
            c05391 = (C05391) dVar;
            int i10 = c05391.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                c05391.label = i10 - Integer.MIN_VALUE;
            } else {
                c05391 = new C05391(dVar);
            }
        } else {
            c05391 = new C05391(dVar);
        }
        Object obj = c05391.result;
        int i11 = c05391.label;
        try {
            if (i11 != 0) {
                if (i11 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                cc.l.a(obj);
                return obj;
            }
            cc.l.a(obj);
            c05391.label = 1;
            Object objInvoke = lVar.invoke(c05391);
            hc.a aVar = hc.a.f23978a;
            return objInvoke == aVar ? aVar : objInvoke;
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            return new k.a(th2);
        }
    }

    private static final <R> Object runSuspendCatching$$forInline(l<? super gc.d<? super R>, ? extends Object> lVar, gc.d<? super k<? extends R>> dVar) {
        try {
            return lVar.invoke(dVar);
        } catch (CancellationException e10) {
            throw e10;
        } catch (Throwable th2) {
            return new k.a(th2);
        }
    }
}
