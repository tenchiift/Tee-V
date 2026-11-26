package com.google.android.exoplayer2.source.smoothstreaming;

import c5.m1;
import c7.c0;
import c7.i;
import c7.l;
import c7.s;
import c7.w;
import c7.y;
import com.google.android.exoplayer2.Format;
import d7.h0;
import d7.j0;
import i6.d;
import i6.e;
import i6.f;
import i6.g;
import i6.m;
import i6.n;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import s5.j;
import s5.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements com.google.android.exoplayer2.source.smoothstreaming.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y f9967a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9968b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f[] f9969c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i f9970d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public com.google.android.exoplayer2.trackselection.b f9971e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public q6.a f9972f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f9973g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g6.b f9974h;

    /* JADX INFO: renamed from: com.google.android.exoplayer2.source.smoothstreaming.a$a, reason: collision with other inner class name */
    public static final class C0088a implements com.google.android.exoplayer2.source.smoothstreaming.b.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i.a f9975a;

        public C0088a(i.a aVar) {
            this.f9975a = aVar;
        }

        @Override // com.google.android.exoplayer2.source.smoothstreaming.b.a
        public final a a(y yVar, q6.a aVar, int i10, com.google.android.exoplayer2.trackselection.b bVar, c0 c0Var) {
            i iVarA = this.f9975a.a();
            if (c0Var != null) {
                iVarA.h(c0Var);
            }
            return new a(yVar, aVar, i10, bVar, iVarA);
        }
    }

    public static final class b extends i6.b {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final q6.a.b f9976e;

        public b(q6.a.b bVar, int i10) {
            super(i10, bVar.f31397k - 1);
            this.f9976e = bVar;
        }

        @Override // i6.n
        public final long a() {
            c();
            return this.f9976e.f31401o[(int) this.f24346d];
        }

        @Override // i6.n
        public final long b() {
            return this.f9976e.b((int) this.f24346d) + a();
        }
    }

    public a(y yVar, q6.a aVar, int i10, com.google.android.exoplayer2.trackselection.b bVar, i iVar) {
        k[] kVarArr;
        this.f9967a = yVar;
        this.f9972f = aVar;
        this.f9968b = i10;
        this.f9971e = bVar;
        this.f9970d = iVar;
        q6.a.b bVar2 = aVar.f31382f[i10];
        this.f9969c = new f[bVar.length()];
        for (int i11 = 0; i11 < this.f9969c.length; i11++) {
            int iE = bVar.e(i11);
            Format format = bVar2.j[iE];
            if (format.f9428o != null) {
                q6.a.C0310a c0310a = aVar.f31381e;
                c0310a.getClass();
                kVarArr = c0310a.f31387c;
            } else {
                kVarArr = null;
            }
            k[] kVarArr2 = kVarArr;
            int i12 = bVar2.f31388a;
            this.f9969c[i11] = new d(new s5.d(3, null, new j(iE, i12, bVar2.f31390c, -9223372036854775807L, aVar.f31383g, format, 0, kVarArr2, i12 == 2 ? 4 : 0, null, null), Collections.EMPTY_LIST, null), bVar2.f31388a, format);
        }
    }

    @Override // i6.i
    public final void a() throws IOException {
        g6.b bVar = this.f9974h;
        if (bVar != null) {
            throw bVar;
        }
        this.f9967a.a();
    }

    @Override // com.google.android.exoplayer2.source.smoothstreaming.b
    public final void b(com.google.android.exoplayer2.trackselection.b bVar) {
        this.f9971e = bVar;
    }

    @Override // i6.i
    public final boolean c(long j, e eVar, List<? extends m> list) {
        if (this.f9974h != null) {
            return false;
        }
        this.f9971e.getClass();
        return false;
    }

    @Override // com.google.android.exoplayer2.source.smoothstreaming.b
    public final void e(q6.a aVar) {
        q6.a.b[] bVarArr = this.f9972f.f31382f;
        int i10 = this.f9968b;
        q6.a.b bVar = bVarArr[i10];
        int i11 = bVar.f31397k;
        long[] jArr = bVar.f31401o;
        q6.a.b bVar2 = aVar.f31382f[i10];
        if (i11 == 0 || bVar2.f31397k == 0) {
            this.f9973g += i11;
        } else {
            int i12 = i11 - 1;
            long jB = bVar.b(i12) + jArr[i12];
            long j = bVar2.f31401o[0];
            if (jB <= j) {
                this.f9973g += i11;
            } else {
                this.f9973g = j0.f(jArr, j, true) + this.f9973g;
            }
        }
        this.f9972f = aVar;
    }

    @Override // i6.i
    public final long f(long j, m1 m1Var) {
        q6.a.b bVar = this.f9972f.f31382f[this.f9968b];
        int iF = j0.f(bVar.f31401o, j, true);
        long[] jArr = bVar.f31401o;
        long j10 = jArr[iF];
        return m1Var.a(j, j10, (j10 >= j || iF >= bVar.f31397k - 1) ? j10 : jArr[iF + 1]);
    }

    @Override // i6.i
    public final boolean g(e eVar, boolean z10, w.c cVar, w wVar) {
        w.b bVarA = ((s) wVar).a(com.google.android.exoplayer2.trackselection.d.a(this.f9971e), cVar);
        if (!z10 || bVarA == null || bVarA.f5506a != 2) {
            return false;
        }
        com.google.android.exoplayer2.trackselection.b bVar = this.f9971e;
        return bVar.c(bVar.m(eVar.f24367d), bVarA.f5507b);
    }

    @Override // i6.i
    public final void h(e eVar) {
    }

    @Override // i6.i
    public final void i(long j, long j10, List<? extends m> list, g gVar) {
        List<? extends m> list2;
        int iC;
        long jB;
        if (this.f9974h != null) {
            return;
        }
        q6.a aVar = this.f9972f;
        q6.a.b[] bVarArr = aVar.f31382f;
        int i10 = this.f9968b;
        q6.a.b bVar = bVarArr[i10];
        int i11 = bVar.f31397k;
        long[] jArr = bVar.f31401o;
        if (i11 == 0) {
            gVar.f24374b = !aVar.f31380d;
            return;
        }
        if (list.isEmpty()) {
            iC = j0.f(jArr, j10, true);
            list2 = list;
        } else {
            list2 = list;
            iC = (int) (list2.get(list.size() - 1).c() - ((long) this.f9973g));
            if (iC < 0) {
                this.f9974h = new g6.b();
                return;
            }
        }
        if (iC >= bVar.f31397k) {
            gVar.f24374b = !this.f9972f.f31380d;
            return;
        }
        long j11 = j10 - j;
        q6.a aVar2 = this.f9972f;
        if (aVar2.f31380d) {
            q6.a.b bVar2 = aVar2.f31382f[i10];
            int i12 = bVar2.f31397k - 1;
            jB = (bVar2.b(i12) + bVar2.f31401o[i12]) - j;
        } else {
            jB = -9223372036854775807L;
        }
        int length = this.f9971e.length();
        n[] nVarArr = new n[length];
        for (int i13 = 0; i13 < length; i13++) {
            this.f9971e.e(i13);
            nVarArr[i13] = new b(bVar, iC);
        }
        this.f9971e.j(j11, jB, list2, nVarArr);
        long j12 = jArr[iC];
        long jB2 = bVar.b(iC) + j12;
        long j13 = list.isEmpty() ? j10 : -9223372036854775807L;
        int i14 = this.f9973g + iC;
        int iA = this.f9971e.a();
        f fVar = this.f9969c[iA];
        int iE = this.f9971e.e(iA);
        List<Long> list3 = bVar.f31400n;
        Format[] formatArr = bVar.j;
        d7.a.d(formatArr != null);
        d7.a.d(list3 != null);
        d7.a.d(iC < list3.size());
        String string = Integer.toString(formatArr[iE].f9422h);
        String string2 = list3.get(iC).toString();
        gVar.f24373a = new i6.j(this.f9970d, new l(h0.d(bVar.f31398l, bVar.f31399m.replace("{bitrate}", string).replace("{Bitrate}", string).replace("{start time}", string2).replace("{start_time}", string2))), this.f9971e.o(), this.f9971e.p(), this.f9971e.g(), j12, jB2, j13, -9223372036854775807L, i14, 1, j12, fVar);
    }

    @Override // i6.i
    public final int j(long j, List<? extends m> list) {
        return (this.f9974h != null || this.f9971e.length() < 2) ? list.size() : this.f9971e.l(j, list);
    }

    @Override // i6.i
    public final void release() {
        for (f fVar : this.f9969c) {
            ((d) fVar).f24349a.release();
        }
    }
}
