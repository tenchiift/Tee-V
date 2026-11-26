package c5;

import android.util.Pair;
import com.google.android.exoplayer2.source.TrackGroupArray;

/* JADX INFO: loaded from: classes.dex */
public final class v0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f5309a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f5310b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g6.a0[] f5311c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f5312d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5313e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public w0 f5314f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f5315g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean[] f5316h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k1[] f5317i;
    public final b7.h j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b1 f5318k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public v0 f5319l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TrackGroupArray f5320m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public b7.i f5321n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f5322o;

    public v0(k1[] k1VarArr, long j, b7.h hVar, c7.m mVar, b1 b1Var, w0 w0Var, b7.i iVar) {
        this.f5317i = k1VarArr;
        this.f5322o = j;
        this.j = hVar;
        this.f5318k = b1Var;
        g6.q.a aVar = w0Var.f5324a;
        this.f5310b = aVar.f23253a;
        this.f5314f = w0Var;
        this.f5320m = TrackGroupArray.f9691d;
        this.f5321n = iVar;
        this.f5311c = new g6.a0[k1VarArr.length];
        this.f5316h = new boolean[k1VarArr.length];
        long j10 = w0Var.f5325b;
        long j11 = w0Var.f5327d;
        b1Var.getClass();
        Object obj = aVar.f23253a;
        int i10 = a.f4912d;
        Pair pair = (Pair) obj;
        Object obj2 = pair.first;
        g6.q.a aVarB = aVar.b(pair.second);
        b1.c cVar = (b1.c) b1Var.f4926c.get(obj2);
        cVar.getClass();
        b1Var.f4931h.add(cVar);
        b1.b bVar = b1Var.f4930g.get(cVar);
        if (bVar != null) {
            bVar.f4938a.h(bVar.f4939b);
        }
        cVar.f4943c.add(aVarB);
        g6.o oVarY = cVar.f4941a.n(aVarB, mVar, j10);
        b1Var.f4925b.put(oVarY, cVar);
        b1Var.c();
        this.f5309a = j11 != -9223372036854775807L ? new g6.d(oVarY, true, 0L, j11) : oVarY;
    }

    /* JADX WARN: Type inference failed for: r9v0, types: [g6.o, java.lang.Object] */
    public final long a(b7.i iVar, long j, boolean z10, boolean[] zArr) {
        k1[] k1VarArr;
        g6.a0[] a0VarArr;
        int i10 = 0;
        while (true) {
            boolean z11 = true;
            if (i10 >= iVar.f4561a) {
                break;
            }
            if (z10 || !iVar.a(this.f5321n, i10)) {
                z11 = false;
            }
            this.f5316h[i10] = z11;
            i10++;
        }
        int i11 = 0;
        while (true) {
            k1VarArr = this.f5317i;
            int length = k1VarArr.length;
            a0VarArr = this.f5311c;
            if (i11 >= length) {
                break;
            }
            if (k1VarArr[i11].getTrackType() == 7) {
                a0VarArr[i11] = null;
            }
            i11++;
        }
        b();
        this.f5321n = iVar;
        c();
        long jL = this.f5309a.l(iVar.f4563c, this.f5316h, this.f5311c, zArr, j);
        for (int i12 = 0; i12 < k1VarArr.length; i12++) {
            if (k1VarArr[i12].getTrackType() == 7 && this.f5321n.b(i12)) {
                a0VarArr[i12] = new g6.h();
            }
        }
        this.f5313e = false;
        for (int i13 = 0; i13 < a0VarArr.length; i13++) {
            if (a0VarArr[i13] != null) {
                d7.a.d(iVar.b(i13));
                if (k1VarArr[i13].getTrackType() != 7) {
                    this.f5313e = true;
                }
            } else {
                d7.a.d(iVar.f4563c[i13] == null);
            }
        }
        return jL;
    }

    public final void b() {
        if (this.f5319l != null) {
            return;
        }
        int i10 = 0;
        while (true) {
            b7.i iVar = this.f5321n;
            if (i10 >= iVar.f4561a) {
                return;
            }
            boolean zB = iVar.b(i10);
            com.google.android.exoplayer2.trackselection.b bVar = this.f5321n.f4563c[i10];
            if (zB && bVar != null) {
                bVar.disable();
            }
            i10++;
        }
    }

    public final void c() {
        if (this.f5319l != null) {
            return;
        }
        int i10 = 0;
        while (true) {
            b7.i iVar = this.f5321n;
            if (i10 >= iVar.f4561a) {
                return;
            }
            boolean zB = iVar.b(i10);
            com.google.android.exoplayer2.trackselection.b bVar = this.f5321n.f4563c[i10];
            if (zB && bVar != null) {
                bVar.k();
            }
            i10++;
        }
    }

    /* JADX WARN: Type inference failed for: r0v5, types: [g6.b0, java.lang.Object] */
    public final long d() {
        if (!this.f5312d) {
            return this.f5314f.f5325b;
        }
        long jG = this.f5313e ? this.f5309a.g() : Long.MIN_VALUE;
        return jG == Long.MIN_VALUE ? this.f5314f.f5328e : jG;
    }

    public final long e() {
        return this.f5314f.f5325b + this.f5322o;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0, types: [g6.o, java.lang.Object] */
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
    public final void f() {
        b();
        ?? r10 = this.f5309a;
        try {
            boolean z10 = r10 instanceof g6.d;
            b1 b1Var = this.f5318k;
            if (z10) {
                b1Var.f(((g6.d) r10).f23180a);
            } else {
                b1Var.f(r10);
            }
        } catch (RuntimeException e10) {
            d7.p.c("MediaPeriodHolder", "Period release failed.", e10);
        }
    }

    public final b7.i g(float f10, q1 q1Var) throws m {
        b7.i iVarB = this.j.b(this.f5317i, this.f5320m, this.f5314f.f5324a, q1Var);
        for (com.google.android.exoplayer2.trackselection.b bVar : iVarB.f4563c) {
            if (bVar != null) {
                bVar.f(f10);
            }
        }
        return iVarB;
    }

    public final void h() {
        Object obj = this.f5309a;
        if (obj instanceof g6.d) {
            long j = this.f5314f.f5327d;
            if (j == -9223372036854775807L) {
                j = Long.MIN_VALUE;
            }
            g6.d dVar = (g6.d) obj;
            dVar.f23184e = 0L;
            dVar.f23185f = j;
        }
    }
}
