package c5;

import android.util.Pair;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends q1 {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final /* synthetic */ int f4912d = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4913b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g6.c0 f4914c;

    public a(g6.c0 c0Var) {
        this.f4914c = c0Var;
        this.f4913b = c0Var.getLength();
    }

    @Override // c5.q1
    public final int a(boolean z10) {
        if (this.f4913b != 0) {
            int iF = z10 ? this.f4914c.f() : 0;
            do {
                i1 i1Var = (i1) this;
                q1[] q1VarArr = i1Var.f5066i;
                if (!q1VarArr[iF].p()) {
                    return q1VarArr[iF].a(z10) + i1Var.f5065h[iF];
                }
                iF = q(iF, z10);
            } while (iF != -1);
        }
        return -1;
    }

    @Override // c5.q1
    public final int b(Object obj) {
        int iB;
        if (obj instanceof Pair) {
            Pair pair = (Pair) obj;
            Object obj2 = pair.first;
            Object obj3 = pair.second;
            i1 i1Var = (i1) this;
            Integer num = i1Var.f5067k.get(obj2);
            int iIntValue = num == null ? -1 : num.intValue();
            if (iIntValue != -1 && (iB = i1Var.f5066i[iIntValue].b(obj3)) != -1) {
                return i1Var.f5064g[iIntValue] + iB;
            }
        }
        return -1;
    }

    @Override // c5.q1
    public final int c(boolean z10) {
        int i10 = this.f4913b;
        if (i10 != 0) {
            g6.c0 c0Var = this.f4914c;
            int iD = z10 ? c0Var.d() : i10 - 1;
            do {
                i1 i1Var = (i1) this;
                q1[] q1VarArr = i1Var.f5066i;
                if (!q1VarArr[iD].p()) {
                    return q1VarArr[iD].c(z10) + i1Var.f5065h[iD];
                }
                if (z10) {
                    iD = c0Var.b(iD);
                } else {
                    iD = iD > 0 ? iD - 1 : -1;
                }
            } while (iD != -1);
        }
        return -1;
    }

    @Override // c5.q1
    public final int e(int i10, int i11, boolean z10) {
        i1 i1Var = (i1) this;
        int[] iArr = i1Var.f5065h;
        int iC = d7.j0.c(i10 + 1, iArr);
        int i12 = iArr[iC];
        q1[] q1VarArr = i1Var.f5066i;
        int iE = q1VarArr[iC].e(i10 - i12, i11 == 2 ? 0 : i11, z10);
        if (iE != -1) {
            return i12 + iE;
        }
        int iQ = q(iC, z10);
        while (iQ != -1 && q1VarArr[iQ].p()) {
            iQ = q(iQ, z10);
        }
        if (iQ != -1) {
            return q1VarArr[iQ].a(z10) + iArr[iQ];
        }
        if (i11 == 2) {
            return a(z10);
        }
        return -1;
    }

    @Override // c5.q1
    public final q1.b f(int i10, q1.b bVar, boolean z10) {
        i1 i1Var = (i1) this;
        int[] iArr = i1Var.f5064g;
        int iC = d7.j0.c(i10 + 1, iArr);
        int i11 = i1Var.f5065h[iC];
        i1Var.f5066i[iC].f(i10 - iArr[iC], bVar, z10);
        bVar.f5216c += i11;
        if (z10) {
            Object obj = i1Var.j[iC];
            Object obj2 = bVar.f5215b;
            obj2.getClass();
            bVar.f5215b = Pair.create(obj, obj2);
        }
        return bVar;
    }

    @Override // c5.q1
    public final q1.b g(Object obj, q1.b bVar) {
        Pair pair = (Pair) obj;
        Object obj2 = pair.first;
        Object obj3 = pair.second;
        i1 i1Var = (i1) this;
        Integer num = i1Var.f5067k.get(obj2);
        int iIntValue = num == null ? -1 : num.intValue();
        int i10 = i1Var.f5065h[iIntValue];
        i1Var.f5066i[iIntValue].g(obj3, bVar);
        bVar.f5216c += i10;
        bVar.f5215b = obj;
        return bVar;
    }

    /* JADX WARN: Code restructure failed: missing block: B:30:0x0030, code lost:
    
        r1 = -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x0030, code lost:
    
        r1 = r1 - 1;
     */
    @Override // c5.q1
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct code enable 'Show inconsistent code' option in preferences
    */
    public final int k(int r8, int r9, boolean r10) {
        /*
            r7 = this;
            r0 = r7
            c5.i1 r0 = (c5.i1) r0
            int r1 = r8 + 1
            int[] r2 = r0.f5065h
            int r1 = d7.j0.c(r1, r2)
            r3 = r2[r1]
            c5.q1[] r0 = r0.f5066i
            r4 = r0[r1]
            int r8 = r8 - r3
            r5 = 2
            if (r9 != r5) goto L17
            r6 = 0
            goto L18
        L17:
            r6 = r9
        L18:
            int r8 = r4.k(r8, r6, r10)
            r4 = -1
            if (r8 == r4) goto L21
            int r3 = r3 + r8
            return r3
        L21:
            g6.c0 r8 = r7.f4914c
            if (r10 == 0) goto L2a
            int r1 = r8.b(r1)
            goto L30
        L2a:
            if (r1 <= 0) goto L2f
        L2c:
            int r1 = r1 + (-1)
            goto L30
        L2f:
            r1 = -1
        L30:
            if (r1 == r4) goto L44
            r3 = r0[r1]
            boolean r3 = r3.p()
            if (r3 == 0) goto L44
            if (r10 == 0) goto L41
            int r1 = r8.b(r1)
            goto L30
        L41:
            if (r1 <= 0) goto L2f
            goto L2c
        L44:
            if (r1 == r4) goto L50
            r8 = r2[r1]
            r9 = r0[r1]
            int r9 = r9.c(r10)
            int r9 = r9 + r8
            return r9
        L50:
            if (r9 != r5) goto L57
            int r8 = r7.c(r10)
            return r8
        L57:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: c5.a.k(int, int, boolean):int");
    }

    @Override // c5.q1
    public final Object l(int i10) {
        i1 i1Var = (i1) this;
        int[] iArr = i1Var.f5064g;
        int iC = d7.j0.c(i10 + 1, iArr);
        return Pair.create(i1Var.j[iC], i1Var.f5066i[iC].l(i10 - iArr[iC]));
    }

    @Override // c5.q1
    public final q1.c m(int i10, q1.c cVar, long j) {
        i1 i1Var = (i1) this;
        int[] iArr = i1Var.f5065h;
        int iC = d7.j0.c(i10 + 1, iArr);
        int i11 = iArr[iC];
        int i12 = i1Var.f5064g[iC];
        i1Var.f5066i[iC].m(i10 - i11, cVar, j);
        Object objCreate = i1Var.j[iC];
        if (!q1.c.f5221r.equals(cVar.f5223a)) {
            objCreate = Pair.create(objCreate, cVar.f5223a);
        }
        cVar.f5223a = objCreate;
        cVar.f5236o += i12;
        cVar.f5237p += i12;
        return cVar;
    }

    public final int q(int i10, boolean z10) {
        if (z10) {
            return this.f4914c.c(i10);
        }
        if (i10 < this.f4913b - 1) {
            return i10 + 1;
        }
        return -1;
    }
}
