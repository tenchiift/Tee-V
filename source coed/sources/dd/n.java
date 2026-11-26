package dd;

import cc.r;

/* JADX INFO: loaded from: classes3.dex */
public final class n extends ic.c implements cd.e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final cd.e<T> f21799a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gc.f f21800b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21801c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public gc.f f21802d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public gc.d<? super r> f21803e;

    public static final class a extends kotlin.jvm.internal.m implements pc.p<Integer, gc.f.b, Integer> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f21804a = new a(2);

        @Override // pc.p
        public final Object invoke(Object obj, Object obj2) {
            return Integer.valueOf(((Number) obj).intValue() + 1);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public n(cd.e<? super T> eVar, gc.f fVar) {
        super(k.f21795a, gc.g.f23466a);
        this.f21799a = eVar;
        this.f21800b = fVar;
        this.f21801c = ((Number) fVar.fold(0, a.f21804a)).intValue();
    }

    public final Object b(gc.d<? super r> dVar, T t10) {
        gc.f context = dVar.getContext();
        a1.h.i(context);
        gc.f fVar = this.f21802d;
        if (fVar != context) {
            if (fVar instanceof i) {
                throw new IllegalStateException(xc.h.i("\n            Flow exception transparency is violated:\n                Previous 'emit' call has thrown exception " + ((i) fVar).f21793a + ", but then emission attempt of value '" + t10 + "' has been detected.\n                Emissions from 'catch' blocks are prohibited in order to avoid unspecified behaviour, 'Flow.catch' operator can be used instead.\n                For a more detailed explanation, please refer to Flow documentation.\n            ").toString());
            }
            if (((Number) context.fold(0, new p(this))).intValue() != this.f21801c) {
                throw new IllegalStateException(("Flow invariant is violated:\n\t\tFlow was collected in " + this.f21800b + ",\n\t\tbut emission happened in " + context + ".\n\t\tPlease refer to 'flow' documentation or use 'flowOn' instead").toString());
            }
            this.f21802d = context;
        }
        this.f21803e = dVar;
        Object objInvoke = o.f21805a.invoke(this.f21799a, t10, this);
        if (!kotlin.jvm.internal.l.a(objInvoke, hc.a.f23978a)) {
            this.f21803e = null;
        }
        return objInvoke;
    }

    @Override // cd.e
    public final Object emit(T t10, gc.d<? super r> dVar) {
        try {
            Object objB = b(dVar, t10);
            return objB == hc.a.f23978a ? objB : r.f5602a;
        } catch (Throwable th2) {
            this.f21802d = new i(dVar.getContext(), th2);
            throw th2;
        }
    }

    @Override // ic.a, ic.d
    public final ic.d getCallerFrame() {
        gc.d<? super r> dVar = this.f21803e;
        if (dVar instanceof ic.d) {
            return (ic.d) dVar;
        }
        return null;
    }

    @Override // ic.c, gc.d
    public final gc.f getContext() {
        gc.f fVar = this.f21802d;
        return fVar == null ? gc.g.f23466a : fVar;
    }

    @Override // ic.a
    public final StackTraceElement getStackTraceElement() {
        return null;
    }

    @Override // ic.a
    public final Object invokeSuspend(Object obj) {
        Throwable thA = cc.k.a(obj);
        if (thA != null) {
            this.f21802d = new i(getContext(), thA);
        }
        gc.d<? super r> dVar = this.f21803e;
        if (dVar != null) {
            dVar.resumeWith(obj);
        }
        return hc.a.f23978a;
    }
}
