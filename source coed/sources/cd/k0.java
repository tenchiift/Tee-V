package cd;

import java.util.Arrays;
import zc.j1;

/* JADX INFO: loaded from: classes3.dex */
public class k0<T> extends dd.b<n0> implements f0<T>, d {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f5668d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5669e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final bd.a f5670f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Object[] f5671g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f5672h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f5673i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5674k;

    public static final class a implements zc.s0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final k0<?> f5675a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f5676b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f5677c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final zc.i f5678d;

        public a(k0 k0Var, long j, Object obj, zc.i iVar) {
            this.f5675a = k0Var;
            this.f5676b = j;
            this.f5677c = obj;
            this.f5678d = iVar;
        }

        @Override // zc.s0
        public final void d() {
            k0<?> k0Var = this.f5675a;
            synchronized (k0Var) {
                if (this.f5676b < k0Var.m()) {
                    return;
                }
                Object[] objArr = k0Var.f5671g;
                if (m0.c(objArr, this.f5676b) != this) {
                    return;
                }
                m0.d(objArr, this.f5676b, m0.f5696a);
                k0Var.h();
                cc.r rVar = cc.r.f5602a;
            }
        }
    }

    public k0(int i10, int i11, bd.a aVar) {
        this.f5668d = i10;
        this.f5669e = i11;
        this.f5670f = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    /* JADX WARN: Multi-variable type inference failed */
    public static void i(k0 k0Var, e eVar, gc.d dVar) throws Throwable {
        l0 l0Var;
        k0 k0Var2;
        Throwable th2;
        n0 n0Var;
        e eVar2;
        j1 j1Var;
        e eVar3;
        if (dVar instanceof l0) {
            l0Var = (l0) dVar;
            int i10 = l0Var.f5692g;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                l0Var.f5692g = i10 - Integer.MIN_VALUE;
            } else {
                l0Var = new l0(k0Var, dVar);
            }
        } else {
            l0Var = new l0(k0Var, dVar);
        }
        Object obj = l0Var.f5690e;
        int i11 = l0Var.f5692g;
        hc.a aVar = hc.a.f23978a;
        if (i11 != 0) {
            if (i11 == 1) {
                n0Var = l0Var.f5688c;
                e eVar4 = l0Var.f5687b;
                k0 k0Var3 = l0Var.f5686a;
                try {
                    cc.l.a(obj);
                    eVar2 = eVar4;
                    k0Var = k0Var3;
                    try {
                        j1Var = (j1) l0Var.getContext().get(j1.a.f37523a);
                        eVar3 = eVar2;
                    } catch (Throwable th3) {
                        k0Var2 = k0Var;
                        th2 = th3;
                    }
                } catch (Throwable th4) {
                    th2 = th4;
                    k0Var2 = k0Var3;
                }
            } else {
                if (i11 != 2 && i11 != 3) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j1 j1Var2 = l0Var.f5689d;
                n0Var = l0Var.f5688c;
                e eVar5 = l0Var.f5687b;
                k0Var2 = l0Var.f5686a;
                try {
                    cc.l.a(obj);
                    eVar3 = eVar5;
                    j1Var = j1Var2;
                    k0Var = k0Var2;
                } catch (Throwable th5) {
                    th2 = th5;
                }
            }
            k0Var2.e(n0Var);
            throw th2;
        }
        cc.l.a(obj);
        n0 n0Var2 = (n0) k0Var.a();
        try {
            if (eVar instanceof w0) {
                l0Var.f5686a = k0Var;
                l0Var.f5687b = eVar;
                l0Var.f5688c = n0Var2;
                l0Var.f5692g = 1;
                if (((w0) eVar).a(l0Var) == aVar) {
                    return;
                }
            }
            eVar2 = eVar;
            n0Var = n0Var2;
            j1Var = (j1) l0Var.getContext().get(j1.a.f37523a);
            eVar3 = eVar2;
        } catch (Throwable th6) {
            k0Var2 = k0Var;
            th2 = th6;
            n0Var = n0Var2;
        }
        while (true) {
            Object objQ = k0Var.q(n0Var);
            if (objQ == m0.f5696a) {
                l0Var.f5686a = k0Var;
                l0Var.f5687b = eVar3;
                l0Var.f5688c = n0Var;
                l0Var.f5689d = j1Var;
                l0Var.f5692g = 2;
                if (k0Var.g(n0Var, l0Var) == aVar) {
                    return;
                }
            } else {
                if (j1Var != null && !j1Var.isActive()) {
                    throw j1Var.q();
                }
                l0Var.f5686a = k0Var;
                l0Var.f5687b = eVar3;
                l0Var.f5688c = n0Var;
                l0Var.f5689d = j1Var;
                l0Var.f5692g = 3;
                if (eVar3.emit(objQ, l0Var) == aVar) {
                    return;
                }
            }
        }
    }

    @Override // dd.b
    public final dd.d b() {
        return new n0();
    }

    @Override // cd.f0
    public final boolean c(T t10) {
        int i10;
        boolean z10;
        gc.d<cc.r>[] dVarArrL = dd.c.f21766a;
        synchronized (this) {
            if (o(t10)) {
                dVarArrL = l(dVarArrL);
                z10 = true;
            } else {
                z10 = false;
            }
        }
        for (gc.d<cc.r> dVar : dVarArrL) {
            if (dVar != null) {
                dVar.resumeWith(cc.r.f5602a);
            }
        }
        return z10;
    }

    @Override // cd.d
    public final Object collect(e<? super T> eVar, gc.d<?> dVar) {
        i(this, eVar, dVar);
        return hc.a.f23978a;
    }

    @Override // dd.b
    public final dd.d[] d() {
        return new n0[2];
    }

    @Override // cd.f0, cd.e
    public final Object emit(T t10, gc.d<? super cc.r> dVar) throws Throwable {
        Throwable th2;
        gc.d<cc.r>[] dVarArrL;
        a aVar;
        if (c(t10)) {
            return cc.r.f5602a;
        }
        zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(dVar));
        iVar.s();
        gc.d<cc.r>[] dVarArrL2 = dd.c.f21766a;
        synchronized (this) {
            try {
                if (o(t10)) {
                    try {
                        iVar.resumeWith(cc.r.f5602a);
                        dVarArrL = l(dVarArrL2);
                        aVar = null;
                    } catch (Throwable th3) {
                        th2 = th3;
                        throw th2;
                    }
                } else {
                    try {
                        a aVar2 = new a(this, m() + ((long) (this.j + this.f5674k)), t10, iVar);
                        k(aVar2);
                        this.f5674k++;
                        if (this.f5669e == 0) {
                            dVarArrL2 = l(dVarArrL2);
                        }
                        dVarArrL = dVarArrL2;
                        aVar = aVar2;
                    } catch (Throwable th4) {
                        th = th4;
                        th2 = th;
                        throw th2;
                    }
                }
                if (aVar != null) {
                    iVar.v(new zc.t0(aVar));
                }
                for (gc.d<cc.r> dVar2 : dVarArrL) {
                    if (dVar2 != null) {
                        dVar2.resumeWith(cc.r.f5602a);
                    }
                }
                Object objR = iVar.r();
                hc.a aVar3 = hc.a.f23978a;
                if (objR != aVar3) {
                    objR = cc.r.f5602a;
                }
                return objR == aVar3 ? objR : cc.r.f5602a;
            } catch (Throwable th5) {
                th = th5;
            }
        }
    }

    public final Object g(n0 n0Var, l0 l0Var) {
        zc.i iVar = new zc.i(1, androidx.appcompat.widget.i.n(l0Var));
        iVar.s();
        synchronized (this) {
            try {
                if (p(n0Var) < 0) {
                    n0Var.f5704b = iVar;
                } else {
                    iVar.resumeWith(cc.r.f5602a);
                }
                cc.r rVar = cc.r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        Object objR = iVar.r();
        return objR == hc.a.f23978a ? objR : cc.r.f5602a;
    }

    public final void h() {
        if (this.f5669e != 0 || this.f5674k > 1) {
            Object[] objArr = this.f5671g;
            while (this.f5674k > 0 && m0.c(objArr, (m() + ((long) (this.j + this.f5674k))) - 1) == m0.f5696a) {
                this.f5674k--;
                m0.d(objArr, m() + ((long) (this.j + this.f5674k)), null);
            }
        }
    }

    public final void j() {
        dd.d[] dVarArr;
        m0.d(this.f5671g, m(), null);
        this.j--;
        long jM = m() + 1;
        if (this.f5672h < jM) {
            this.f5672h = jM;
        }
        if (this.f5673i < jM) {
            if (this.f21764b != 0 && (dVarArr = this.f21763a) != null) {
                for (dd.d dVar : dVarArr) {
                    if (dVar != null) {
                        n0 n0Var = (n0) dVar;
                        long j = n0Var.f5703a;
                        if (j >= 0 && j < jM) {
                            n0Var.f5703a = jM;
                        }
                    }
                }
            }
            this.f5673i = jM;
        }
    }

    public final void k(Object obj) {
        int i10 = this.j + this.f5674k;
        Object[] objArrN = this.f5671g;
        if (objArrN == null) {
            objArrN = n(null, 0, 2);
        } else if (i10 >= objArrN.length) {
            objArrN = n(objArrN, i10, objArrN.length * 2);
        }
        m0.d(objArrN, m() + ((long) i10), obj);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v0, types: [gc.d<cc.r>[]] */
    /* JADX WARN: Type inference failed for: r12v1 */
    /* JADX WARN: Type inference failed for: r12v10 */
    /* JADX WARN: Type inference failed for: r12v3, types: [java.lang.Object[]] */
    /* JADX WARN: Type inference failed for: r12v4 */
    /* JADX WARN: Type inference failed for: r12v5 */
    /* JADX WARN: Type inference failed for: r12v7 */
    /* JADX WARN: Type inference failed for: r12v8 */
    /* JADX WARN: Type inference failed for: r12v9 */
    /* JADX WARN: Type inference failed for: r6v2 */
    public final gc.d<cc.r>[] l(gc.d<cc.r>[] dVarArr) {
        dd.d[] dVarArr2;
        n0 n0Var;
        zc.i iVar;
        int length = dVarArr.length;
        if (this.f21764b != 0 && (dVarArr2 = this.f21763a) != null) {
            int length2 = dVarArr2.length;
            int i10 = 0;
            while (i10 < length2) {
                dd.d dVar = dVarArr2[i10];
                if (dVar == null || (iVar = (n0Var = (n0) dVar).f5704b) == null || p(n0Var) < 0) {
                    dVarArr = dVarArr;
                } else {
                    if (length >= dVarArr.length) {
                        dVarArr = dVarArr;
                        dVarArr = dVarArr;
                        dVarArr = Arrays.copyOf((Object[]) dVarArr, Math.max(2, dVarArr.length * 2));
                    }
                    dVarArr = dVarArr;
                    dVarArr = dVarArr;
                    ((gc.d[]) dVarArr)[length] = iVar;
                    n0Var.f5704b = null;
                    length++;
                }
                i10++;
                dVarArr = dVarArr;
            }
            dVarArr = dVarArr;
        }
        return (gc.d[]) dVarArr;
    }

    public final long m() {
        return Math.min(this.f5673i, this.f5672h);
    }

    public final Object[] n(Object[] objArr, int i10, int i11) {
        if (i11 <= 0) {
            throw new IllegalStateException("Buffer size overflow");
        }
        Object[] objArr2 = new Object[i11];
        this.f5671g = objArr2;
        if (objArr != null) {
            long jM = m();
            for (int i12 = 0; i12 < i10; i12++) {
                long j = ((long) i12) + jM;
                m0.d(objArr2, j, objArr[((int) j) & (objArr.length - 1)]);
            }
        }
        return objArr2;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x003e  */
    /* JADX WARN: Code duplicated, block: B:24:0x0048  */
    /* JADX WARN: Code duplicated, block: B:27:0x0059  */
    public final boolean o(T t10) {
        int i10;
        long jM;
        long j;
        int i11 = this.f21764b;
        int i12 = this.f5668d;
        if (i11 != 0) {
            int i13 = this.j;
            int i14 = this.f5669e;
            if (i13 < i14 || this.f5673i > this.f5672h) {
                k(t10);
                i10 = this.j + 1;
                this.j = i10;
                if (i10 > i14) {
                    j();
                }
                jM = m() + ((long) this.j);
                j = this.f5672h;
                if (((int) (jM - j)) > i12) {
                    r(1 + j, this.f5673i, m() + ((long) this.j), m() + ((long) this.j) + ((long) this.f5674k));
                }
            } else {
                int iOrdinal = this.f5670f.ordinal();
                if (iOrdinal == 0) {
                    return false;
                }
                if (iOrdinal != 2) {
                    k(t10);
                    i10 = this.j + 1;
                    this.j = i10;
                    if (i10 > i14) {
                        j();
                    }
                    jM = m() + ((long) this.j);
                    j = this.f5672h;
                    if (((int) (jM - j)) > i12) {
                        r(1 + j, this.f5673i, m() + ((long) this.j), m() + ((long) this.j) + ((long) this.f5674k));
                    }
                }
            }
        } else if (i12 != 0) {
            k(t10);
            int i15 = this.j + 1;
            this.j = i15;
            if (i15 > i12) {
                j();
            }
            this.f5673i = m() + ((long) this.j);
            return true;
        }
        return true;
    }

    public final long p(n0 n0Var) {
        long j = n0Var.f5703a;
        if (j < m() + ((long) this.j)) {
            return j;
        }
        if (this.f5669e <= 0 && j <= m() && this.f5674k != 0) {
            return j;
        }
        return -1L;
    }

    public final Object q(n0 n0Var) {
        Object obj;
        gc.d<cc.r>[] dVarArrS = dd.c.f21766a;
        synchronized (this) {
            try {
                long jP = p(n0Var);
                if (jP < 0) {
                    obj = m0.f5696a;
                } else {
                    long j = n0Var.f5703a;
                    Object objC = m0.c(this.f5671g, jP);
                    if (objC instanceof a) {
                        objC = ((a) objC).f5677c;
                    }
                    n0Var.f5703a = jP + 1;
                    Object obj2 = objC;
                    dVarArrS = s(j);
                    obj = obj2;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        for (gc.d<cc.r> dVar : dVarArrS) {
            if (dVar != null) {
                dVar.resumeWith(cc.r.f5602a);
            }
        }
        return obj;
    }

    public final void r(long j, long j10, long j11, long j12) {
        long jMin = Math.min(j10, j);
        for (long jM = m(); jM < jMin; jM++) {
            m0.d(this.f5671g, jM, null);
        }
        this.f5672h = j;
        this.f5673i = j10;
        this.j = (int) (j11 - jMin);
        this.f5674k = (int) (j12 - j11);
    }

    public final gc.d<cc.r>[] s(long j) {
        long j10;
        long j11;
        gc.d<cc.r>[] dVarArr;
        gc.d<cc.r>[] dVarArr2;
        dd.d[] dVarArr3;
        long j12 = this.f5673i;
        gc.d<cc.r>[] dVarArr4 = dd.c.f21766a;
        if (j <= j12) {
            long jM = m();
            long j13 = ((long) this.j) + jM;
            int i10 = this.f5669e;
            if (i10 == 0 && this.f5674k > 0) {
                j13++;
            }
            int i11 = 0;
            if (this.f21764b != 0 && (dVarArr3 = this.f21763a) != null) {
                for (dd.d dVar : dVarArr3) {
                    if (dVar != null) {
                        long j14 = ((n0) dVar).f5703a;
                        if (j14 >= 0 && j14 < j13) {
                            j13 = j14;
                        }
                    }
                }
            }
            if (j13 > this.f5673i) {
                long jM2 = m() + ((long) this.j);
                int iMin = this.f21764b > 0 ? Math.min(this.f5674k, i10 - ((int) (jM2 - j13))) : this.f5674k;
                long j15 = ((long) this.f5674k) + jM2;
                ed.z zVar = m0.f5696a;
                if (iMin > 0) {
                    gc.d<cc.r>[] dVarArr5 = new gc.d[iMin];
                    j11 = 1;
                    Object[] objArr = this.f5671g;
                    long j16 = jM2;
                    while (true) {
                        if (jM2 >= j15) {
                            dVarArr2 = dVarArr5;
                            j10 = j13;
                            break;
                        }
                        Object objC = m0.c(objArr, jM2);
                        if (objC != zVar) {
                            a aVar = (a) objC;
                            dVarArr2 = dVarArr5;
                            int i12 = i11 + 1;
                            j10 = j13;
                            dVarArr2[i11] = aVar.f5678d;
                            m0.d(objArr, jM2, zVar);
                            m0.d(objArr, j16, aVar.f5677c);
                            j16++;
                            if (i12 >= iMin) {
                                break;
                            }
                            i11 = i12;
                        } else {
                            dVarArr2 = dVarArr5;
                            j10 = j13;
                        }
                        jM2++;
                        dVarArr5 = dVarArr2;
                        j13 = j10;
                    }
                    jM2 = j16;
                    dVarArr = dVarArr2;
                } else {
                    j10 = j13;
                    j11 = 1;
                    dVarArr = dVarArr4;
                }
                int i13 = (int) (jM2 - jM);
                long j17 = this.f21764b == 0 ? jM2 : j10;
                long jMax = Math.max(this.f5672h, jM2 - ((long) Math.min(this.f5668d, i13)));
                if (i10 == 0 && jMax < j15 && kotlin.jvm.internal.l.a(m0.c(this.f5671g, jMax), zVar)) {
                    jM2 += j11;
                    jMax += j11;
                }
                r(jMax, j17, jM2, j15);
                h();
                return dVarArr.length == 0 ? dVarArr : l(dVarArr);
            }
        }
        return dVarArr4;
    }
}
