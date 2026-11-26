package c4;

import com.google.android.exoplayer.MediaFormat;
import java.io.IOException;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class e0 extends h0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d0.a[] f4762b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f4763c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int[] f4764d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public d0.a f4765e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4766f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f4767g;

    public e0(d0... d0VarArr) {
        this.f4762b = new d0.a[d0VarArr.length];
        for (int i10 = 0; i10 < d0VarArr.length; i10++) {
            this.f4762b[i10] = d0VarArr[i10].o();
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x006a A[PHI: r10
      0x006a: PHI (r10v3 int) = (r10v2 int), (r10v5 int) binds: [B:18:0x0045, B:20:0x0051] A[DONT_GENERATE, DONT_INLINE]] */
    @Override // c4.h0
    public final boolean a(long j) throws h {
        d0.a[] aVarArr;
        int[] iArr;
        int i10 = 0;
        boolean zJ = true;
        while (true) {
            aVarArr = this.f4762b;
            if (i10 >= aVarArr.length) {
                break;
            }
            zJ &= aVarArr[i10].j(j);
            i10++;
        }
        if (!zJ) {
            return false;
        }
        int trackCount = 0;
        for (d0.a aVar : aVarArr) {
            trackCount += aVar.getTrackCount();
        }
        int[] iArr2 = new int[trackCount];
        int[] iArr3 = new int[trackCount];
        int length = aVarArr.length;
        long jMax = 0;
        int i11 = 0;
        for (int i12 = 0; i12 < length; i12++) {
            d0.a aVar2 = aVarArr[i12];
            int trackCount2 = aVar2.getTrackCount();
            int i13 = 0;
            while (i13 < trackCount2) {
                MediaFormat mediaFormatB = aVar2.b(i13);
                try {
                    if (r(mediaFormatB)) {
                        iArr2[i11] = i12;
                        iArr3[i11] = i13;
                        i11++;
                        if (jMax == -1) {
                            iArr = iArr2;
                        } else {
                            iArr = iArr2;
                            long j10 = mediaFormatB.f9389e;
                            if (j10 == -1) {
                                jMax = -1;
                            } else if (j10 != -2) {
                                jMax = Math.max(jMax, j10);
                            }
                        }
                    } else {
                        iArr = iArr2;
                    }
                    i13++;
                    iArr2 = iArr;
                } catch (x.b e10) {
                    throw new h(e10);
                }
            }
        }
        this.f4767g = jMax;
        this.f4763c = Arrays.copyOf(iArr2, i11);
        this.f4764d = Arrays.copyOf(iArr3, i11);
        return true;
    }

    @Override // c4.h0
    public final void b(long j, long j10) throws h {
        long j11;
        boolean zQ = this.f4765e.q(this.f4766f, j);
        long jH = this.f4765e.h(this.f4766f);
        if (jH != Long.MIN_VALUE) {
            s(jH);
            j11 = jH;
        } else {
            j11 = j;
        }
        q(j11, j10, zQ);
    }

    @Override // c4.h0
    public long c() {
        return this.f4765e.g();
    }

    @Override // c4.h0
    public final long d() {
        return this.f4767g;
    }

    @Override // c4.h0
    public final MediaFormat e(int i10) {
        return this.f4762b[this.f4763c[i10]].b(this.f4764d[i10]);
    }

    @Override // c4.h0
    public final int g() {
        return this.f4764d.length;
    }

    @Override // c4.h0
    public final void j() throws h {
        d0.a aVar = this.f4765e;
        if (aVar != null) {
            try {
                aVar.a();
                return;
            } catch (IOException e10) {
                throw new h(e10);
            }
        }
        for (d0.a aVar2 : this.f4762b) {
            try {
                aVar2.a();
            } catch (IOException e11) {
                throw new h(e11);
            }
        }
    }

    @Override // c4.h0
    public void k() throws h {
        this.f4765e.m(this.f4766f);
        this.f4765e = null;
    }

    @Override // c4.h0
    public void l(int i10, long j, boolean z10) throws h {
        d0.a aVar = this.f4762b[this.f4763c[i10]];
        this.f4765e = aVar;
        int i11 = this.f4764d[i10];
        this.f4766f = i11;
        aVar.n(i11, j);
        s(j);
    }

    @Override // c4.h0
    public final void m() throws h {
        for (d0.a aVar : this.f4762b) {
            aVar.release();
        }
    }

    @Override // c4.h0
    public final void p(long j) throws h {
        this.f4765e.c(j);
        long jH = this.f4765e.h(this.f4766f);
        if (jH != Long.MIN_VALUE) {
            s(jH);
        }
    }

    public abstract void q(long j, long j10, boolean z10) throws h;

    public abstract boolean r(MediaFormat mediaFormat) throws x.b;

    public abstract void s(long j) throws h;
}
