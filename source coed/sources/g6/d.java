package g6;

import c5.m1;
import c5.p0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class d implements o, o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final o f23180a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public o.a f23181b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a[] f23182c = new a[0];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f23183d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f23184e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f23185f;

    public final class a implements a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a0 f23186a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f23187b;

        public a(a0 a0Var) {
            this.f23186a = a0Var;
        }

        @Override // g6.a0
        public final void a() throws IOException {
            this.f23186a.a();
        }

        @Override // g6.a0
        public final int b(p0 p0Var, f5.g gVar, int i10) {
            d dVar = d.this;
            if (dVar.b()) {
                return -3;
            }
            if (this.f23187b) {
                gVar.f22699a = 4;
                return -4;
            }
            int iB = this.f23186a.b(p0Var, gVar, i10);
            if (iB != -5) {
                long j = dVar.f23185f;
                if (j == Long.MIN_VALUE || ((iB != -4 || gVar.f22715e < j) && !(iB == -3 && dVar.g() == Long.MIN_VALUE && !gVar.f22714d))) {
                    return iB;
                }
                gVar.f();
                gVar.f22699a = 4;
                this.f23187b = true;
                return -4;
            }
            Format format = p0Var.f5201b;
            format.getClass();
            int i11 = format.C;
            int i12 = format.B;
            if (i12 == 0 && i11 == 0) {
                return -5;
            }
            if (dVar.f23184e != 0) {
                i12 = 0;
            }
            if (dVar.f23185f != Long.MIN_VALUE) {
                i11 = 0;
            }
            Format.b bVarA = format.a();
            bVarA.A = i12;
            bVarA.B = i11;
            p0Var.f5201b = new Format(bVarA);
            return -5;
        }

        @Override // g6.a0
        public final int e(long j) {
            if (d.this.b()) {
                return -3;
            }
            return this.f23186a.e(j);
        }

        @Override // g6.a0
        public final boolean isReady() {
            return !d.this.b() && this.f23186a.isReady();
        }
    }

    public d(o oVar, boolean z10, long j, long j10) {
        this.f23180a = oVar;
        this.f23183d = z10 ? j : -9223372036854775807L;
        this.f23184e = j;
        this.f23185f = j10;
    }

    @Override // g6.b0.a
    public final void a(b0 b0Var) {
        o.a aVar = this.f23181b;
        aVar.getClass();
        aVar.a(this);
    }

    public final boolean b() {
        return this.f23183d != -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0033  */
    @Override // g6.o
    public final long c(long j) {
        this.f23183d = -9223372036854775807L;
        boolean z10 = false;
        for (a aVar : this.f23182c) {
            if (aVar != null) {
                aVar.f23187b = false;
            }
        }
        long jC = this.f23180a.c(j);
        if (jC == j) {
            z10 = true;
        } else if (jC >= this.f23184e) {
            long j10 = this.f23185f;
            if (j10 == Long.MIN_VALUE || jC <= j10) {
                z10 = true;
            }
        }
        d7.a.d(z10);
        return jC;
    }

    @Override // g6.o.a
    public final void e(o oVar) {
        o.a aVar = this.f23181b;
        aVar.getClass();
        aVar.e(this);
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        long j10 = this.f23184e;
        if (j == j10) {
            return j10;
        }
        long jL = j0.l(m1Var.f5144a, 0L, j - j10);
        long j11 = m1Var.f5145b;
        long j12 = this.f23185f;
        long jL2 = j0.l(j11, 0L, j12 == Long.MIN_VALUE ? Long.MAX_VALUE : j12 - j);
        if (jL != m1Var.f5144a || jL2 != m1Var.f5145b) {
            m1Var = new m1(jL, jL2);
        }
        return this.f23180a.f(j, m1Var);
    }

    @Override // g6.b0
    public final long g() {
        long jG = this.f23180a.g();
        if (jG != Long.MIN_VALUE) {
            long j = this.f23185f;
            if (j == Long.MIN_VALUE || jG < j) {
                return jG;
            }
        }
        return Long.MIN_VALUE;
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        this.f23181b = aVar;
        this.f23180a.h(this, j);
    }

    @Override // g6.b0
    public final long i() {
        long jI = this.f23180a.i();
        if (jI != Long.MIN_VALUE) {
            long j = this.f23185f;
            if (j == Long.MIN_VALUE || jI < j) {
                return jI;
            }
        }
        return Long.MIN_VALUE;
    }

    @Override // g6.b0
    public final boolean isLoading() {
        return this.f23180a.isLoading();
    }

    @Override // g6.o
    public final long k() {
        if (b()) {
            long j = this.f23183d;
            this.f23183d = -9223372036854775807L;
            long jK = k();
            return jK != -9223372036854775807L ? jK : j;
        }
        long jK2 = this.f23180a.k();
        if (jK2 == -9223372036854775807L) {
            return -9223372036854775807L;
        }
        d7.a.d(jK2 >= this.f23184e);
        long j10 = this.f23185f;
        d7.a.d(j10 == Long.MIN_VALUE || jK2 <= j10);
        return jK2;
    }

    /* JADX WARN: Code duplicated, block: B:83:0x0103  */
    /* JADX WARN: Code duplicated, block: B:93:0x0121  */
    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        long j10;
        d7.s.b bVarF;
        int iC;
        this.f23182c = new a[a0VarArr.length];
        a0[] a0VarArr2 = new a0[a0VarArr.length];
        int i10 = 0;
        while (true) {
            a0 a0Var = null;
            if (i10 >= a0VarArr.length) {
                break;
            }
            a[] aVarArr = this.f23182c;
            a aVar = (a) a0VarArr[i10];
            aVarArr[i10] = aVar;
            if (aVar != null) {
                a0Var = aVar.f23186a;
            }
            a0VarArr2[i10] = a0Var;
            i10++;
        }
        long jL = this.f23180a.l(bVarArr, zArr, a0VarArr2, zArr2, j);
        boolean z10 = true;
        if (b()) {
            long j11 = this.f23184e;
            if (j != j11 || j11 == 0) {
                j10 = -9223372036854775807L;
            } else {
                int length = bVarArr.length;
                int i11 = 0;
                while (true) {
                    if (i11 >= length) {
                        j10 = -9223372036854775807L;
                    } else {
                        com.google.android.exoplayer2.trackselection.b bVar = bVarArr[i11];
                        if (bVar != null) {
                            Format formatO = bVar.o();
                            String str = formatO.f9425l;
                            String str2 = formatO.f9423i;
                            ArrayList<d7.s.a> arrayList = d7.s.f21548a;
                            if (str != null) {
                                switch (str) {
                                    case "audio/eac3-joc":
                                    case "audio/mpeg-L1":
                                    case "audio/mpeg-L2":
                                    case "audio/ac3":
                                    case "audio/raw":
                                    case "audio/eac3":
                                    case "audio/flac":
                                    case "audio/mpeg":
                                    case "audio/g711-alaw":
                                    case "audio/g711-mlaw":
                                        continue;
                                        break;
                                    case "audio/mp4a-latm":
                                        if (str2 != null && (bVarF = d7.s.f(str2)) != null && (iC = e5.a.c(bVarF.f21551b)) != 0 && iC != 16) {
                                            break;
                                        } else {
                                            break;
                                        }
                                        break;
                                }
                            }
                            j10 = jL;
                        }
                        i11++;
                    }
                }
            }
        } else {
            j10 = -9223372036854775807L;
        }
        this.f23183d = j10;
        if (jL != j) {
            if (jL >= this.f23184e) {
                long j12 = this.f23185f;
                if (j12 != Long.MIN_VALUE && jL > j12) {
                    z10 = false;
                }
            } else {
                z10 = false;
            }
        }
        d7.a.d(z10);
        for (int i12 = 0; i12 < a0VarArr.length; i12++) {
            a0 a0Var2 = a0VarArr2[i12];
            if (a0Var2 == null) {
                this.f23182c[i12] = null;
            } else {
                a[] aVarArr2 = this.f23182c;
                a aVar2 = aVarArr2[i12];
                if (aVar2 == null || aVar2.f23186a != a0Var2) {
                    aVarArr2[i12] = new a(a0Var2);
                }
            }
            a0VarArr[i12] = this.f23182c[i12];
        }
        return jL;
    }

    @Override // g6.o
    public final void n() throws IOException {
        this.f23180a.n();
    }

    @Override // g6.b0
    public final boolean o(long j) {
        return this.f23180a.o(j);
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        return this.f23180a.q();
    }

    @Override // g6.o
    public final void s(long j, boolean z10) {
        this.f23180a.s(j, z10);
    }

    @Override // g6.b0
    public final void t(long j) {
        this.f23180a.t(j);
    }
}
