package zc;

/* JADX INFO: loaded from: classes3.dex */
public final class g2 {

    @ic.e(c = "kotlinx.coroutines.TimeoutKt", f = "Timeout.kt", l = {101}, m = "withTimeoutOrNull")
    public static final class a<T> extends ic.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public kotlin.jvm.internal.a0 f37499a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public /* synthetic */ Object f37500b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f37501c;

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.f37500b = obj;
            this.f37501c |= Integer.MIN_VALUE;
            return g2.c(0L, null, this);
        }
    }

    public static final <U, T extends U> Object a(f2<U, ? super T> f2Var, pc.p<? super c0, ? super gc.d<? super T>, ? extends Object> pVar) throws Throwable {
        Object sVar;
        Object objZ;
        a1.h.n(f2Var, false, new u0(m0.b(f2Var.f22575d.getContext()).F(f2Var.f37494e, f2Var, f2Var.f37465c)), 3);
        try {
            if (pVar instanceof ic.a) {
                kotlin.jvm.internal.d0.b(2, pVar);
                sVar = pVar.invoke(f2Var, f2Var);
            } else {
                sVar = androidx.appcompat.widget.i.v(pVar, f2Var, f2Var);
            }
        } catch (Throwable th2) {
            sVar = new s(th2, false);
        }
        hc.a aVar = hc.a.f23978a;
        if (sVar == aVar || (objZ = f2Var.Z(sVar)) == j.f37517c) {
            return aVar;
        }
        if (objZ instanceof s) {
            Throwable th3 = ((s) objZ).f37558a;
            if (!(th3 instanceof e2) || ((e2) th3).f37492a != f2Var) {
                throw th3;
            }
            if (sVar instanceof s) {
                throw ((s) sVar).f37558a;
            }
        } else {
            sVar = j.a(objZ);
        }
        return sVar;
    }

    public static final Object b(long j, pc.p pVar, ic.c cVar) {
        if (j > 0) {
            return a(new f2(j, cVar), pVar);
        }
        throw new e2("Timed out immediately", null);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Type inference failed for: r1v1, types: [T, zc.f2] */
    public static final <T> Object c(long j, pc.p<? super c0, ? super gc.d<? super T>, ? extends Object> pVar, gc.d<? super T> dVar) throws Throwable {
        a aVar;
        kotlin.jvm.internal.a0 a0Var;
        if (dVar instanceof a) {
            aVar = (a) dVar;
            int i10 = aVar.f37501c;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                aVar.f37501c = i10 - Integer.MIN_VALUE;
            } else {
                aVar = new a(dVar);
            }
        } else {
            aVar = new a(dVar);
        }
        Object obj = aVar.f37500b;
        int i11 = aVar.f37501c;
        if (i11 == 0) {
            cc.l.a(obj);
            if (j <= 0) {
                return null;
            }
            kotlin.jvm.internal.a0 a0Var2 = new kotlin.jvm.internal.a0();
            try {
                aVar.f37499a = a0Var2;
                aVar.f37501c = 1;
                ?? r10 = (T) new f2(j, aVar);
                a0Var2.f27018a = r10;
                Object objA = a(r10, pVar);
                hc.a aVar2 = hc.a.f23978a;
                return objA == aVar2 ? aVar2 : objA;
            } catch (e2 e10) {
                e = e10;
                a0Var = a0Var2;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            a0Var = aVar.f37499a;
            try {
                cc.l.a(obj);
                return obj;
            } catch (e2 e11) {
                e = e11;
            }
        }
        if (e.f37492a == a0Var.f27018a) {
            return null;
        }
        throw e;
    }
}
