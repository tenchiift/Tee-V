package com.google.android.exoplayer2.trackselection;

import android.os.SystemClock;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import d7.d0;
import d7.j0;
import d7.p;
import i6.m;
import i6.n;
import java.util.ArrayList;
import java.util.List;
import q9.r;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class a extends b7.b {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final c7.d f10078g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f10079h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f10080i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final float f10081k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final float f10082l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final r<C0089a> f10083m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final d0 f10084n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f10085o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f10086p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f10087q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f10088r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public m f10089s;

    /* JADX INFO: renamed from: com.google.android.exoplayer2.trackselection.a$a, reason: collision with other inner class name */
    public static final class C0089a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f10090a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f10091b;

        public C0089a(long j, long j10) {
            this.f10090a = j;
            this.f10091b = j10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof C0089a)) {
                return false;
            }
            C0089a c0089a = (C0089a) obj;
            return this.f10090a == c0089a.f10090a && this.f10091b == c0089a.f10091b;
        }

        public final int hashCode() {
            return (((int) this.f10090a) * 31) + ((int) this.f10091b);
        }
    }

    public static class b {
    }

    public a(TrackGroup trackGroup, int[] iArr, c7.d dVar, long j, long j10, long j11, r rVar) {
        super(trackGroup, iArr);
        if (j11 < j) {
            p.f("AdaptiveTrackSelection", "Adjusting minDurationToRetainAfterDiscardMs to be at least minDurationForQualityIncreaseMs");
            j11 = j;
        }
        this.f10078g = dVar;
        this.f10079h = j * 1000;
        this.f10080i = j10 * 1000;
        this.j = j11 * 1000;
        this.f10081k = 0.7f;
        this.f10082l = 0.75f;
        this.f10083m = r.H(rVar);
        this.f10084n = d7.b.f21465a;
        this.f10085o = 1.0f;
        this.f10087q = 0;
        this.f10088r = -9223372036854775807L;
    }

    public static void q(ArrayList arrayList, long[] jArr) {
        long j = 0;
        for (long j10 : jArr) {
            j += j10;
        }
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            r.a aVar = (r.a) arrayList.get(i10);
            if (aVar != null) {
                aVar.b(new C0089a(j, jArr[i10]));
            }
        }
    }

    public static long s(List list) {
        if (!list.isEmpty()) {
            m mVar = (m) w.b(list);
            long j = mVar.f24370g;
            if (j != -9223372036854775807L) {
                long j10 = mVar.f24371h;
                if (j10 != -9223372036854775807L) {
                    return j10 - j;
                }
            }
        }
        return -9223372036854775807L;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final int a() {
        return this.f10086p;
    }

    @Override // b7.b, com.google.android.exoplayer2.trackselection.b
    public final void disable() {
        this.f10089s = null;
    }

    @Override // b7.b, com.google.android.exoplayer2.trackselection.b
    public final void f(float f10) {
        this.f10085o = f10;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final Object g() {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0044  */
    /* JADX WARN: Code duplicated, block: B:19:0x004e  */
    /* JADX WARN: Code duplicated, block: B:21:0x0057  */
    /* JADX WARN: Code duplicated, block: B:22:0x0059  */
    /* JADX WARN: Code duplicated, block: B:24:0x0067  */
    /* JADX WARN: Code duplicated, block: B:27:0x007a  */
    /* JADX WARN: Code duplicated, block: B:29:0x0086  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:38:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:40:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:43:0x00ac  */
    @Override // com.google.android.exoplayer2.trackselection.b
    public final void j(long j, long j10, List list, n[] nVarArr) {
        long jS;
        long jB;
        long jA;
        int i10;
        int i11;
        int iM;
        int iR;
        int i12;
        int i13;
        long j11;
        this.f10084n.getClass();
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        int i14 = this.f10086p;
        if (i14 >= nVarArr.length || !nVarArr[i14].next()) {
            int length = nVarArr.length;
            int i15 = 0;
            while (true) {
                if (i15 >= length) {
                    jS = s(list);
                    break;
                }
                n nVar = nVarArr[i15];
                if (nVar.next()) {
                    jB = nVar.b();
                    jA = nVar.a();
                } else {
                    i15++;
                }
            }
            i10 = this.f10087q;
            if (i10 == 0) {
                this.f10087q = 1;
                this.f10086p = r(jElapsedRealtime, jS);
                return;
            }
            i11 = this.f10086p;
            if (list.isEmpty()) {
                iM = -1;
            } else {
                iM = m(((m) w.b(list)).f24367d);
            }
            if (iM != -1) {
                i10 = ((m) w.b(list)).f24368e;
                i11 = iM;
            }
            iR = r(jElapsedRealtime, jS);
            if (!d(i11, jElapsedRealtime)) {
                Format[] formatArr = this.f4553d;
                Format format = formatArr[i11];
                i12 = formatArr[iR].f9422h;
                i13 = format.f9422h;
                if (i12 > i13) {
                    j11 = this.f10079h;
                    if (j10 != -9223372036854775807L && j10 <= j11) {
                        j11 = (long) (j10 * this.f10082l);
                    }
                    if (j < j11) {
                        iR = i11;
                    } else if (i12 < i13 && j >= this.f10080i) {
                        iR = i11;
                    }
                } else if (i12 < i13) {
                    iR = i11;
                }
            }
            if (iR != i11) {
                i10 = 3;
            }
            this.f10087q = i10;
            this.f10086p = iR;
        }
        n nVar2 = nVarArr[this.f10086p];
        jB = nVar2.b();
        jA = nVar2.a();
        jS = jB - jA;
        i10 = this.f10087q;
        if (i10 == 0) {
            this.f10087q = 1;
            this.f10086p = r(jElapsedRealtime, jS);
            return;
        }
        i11 = this.f10086p;
        if (list.isEmpty()) {
            iM = -1;
        } else {
            iM = m(((m) w.b(list)).f24367d);
        }
        if (iM != -1) {
            i10 = ((m) w.b(list)).f24368e;
            i11 = iM;
        }
        iR = r(jElapsedRealtime, jS);
        if (!d(i11, jElapsedRealtime)) {
            Format[] formatArr2 = this.f4553d;
            Format format2 = formatArr2[i11];
            i12 = formatArr2[iR].f9422h;
            i13 = format2.f9422h;
            if (i12 > i13) {
                j11 = this.f10079h;
                if (j10 != -9223372036854775807L) {
                    j11 = (long) (j10 * this.f10082l);
                }
                if (j < j11) {
                    iR = i11;
                } else if (i12 < i13) {
                    iR = i11;
                }
            } else if (i12 < i13) {
                iR = i11;
            }
        }
        if (iR != i11) {
            i10 = 3;
        }
        this.f10087q = i10;
        this.f10086p = iR;
    }

    @Override // b7.b, com.google.android.exoplayer2.trackselection.b
    public final void k() {
        this.f10088r = -9223372036854775807L;
        this.f10089s = null;
    }

    @Override // b7.b, com.google.android.exoplayer2.trackselection.b
    public final int l(long j, List<? extends m> list) {
        int i10;
        int i11;
        this.f10084n.getClass();
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long j10 = this.f10088r;
        if (j10 != -9223372036854775807L && jElapsedRealtime - j10 < 1000 && (list.isEmpty() || ((m) w.b(list)).equals(this.f10089s))) {
            return list.size();
        }
        this.f10088r = jElapsedRealtime;
        this.f10089s = list.isEmpty() ? null : (m) w.b(list);
        if (list.isEmpty()) {
            return 0;
        }
        int size = list.size();
        long jY = j0.y(list.get(size - 1).f24370g - j, this.f10085o);
        long j11 = this.j;
        if (jY >= j11) {
            Format format = this.f4553d[r(jElapsedRealtime, s(list))];
            for (int i12 = 0; i12 < size; i12++) {
                m mVar = list.get(i12);
                Format format2 = mVar.f24367d;
                if (j0.y(mVar.f24370g - j, this.f10085o) >= j11 && format2.f9422h < format.f9422h && (i10 = format2.f9431r) != -1 && i10 < 720 && (i11 = format2.f9430q) != -1 && i11 < 1280 && i10 < format.f9431r) {
                    return i12;
                }
            }
        }
        return size;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final int p() {
        return this.f10087q;
    }

    public final int r(long j, long j10) {
        long jC = (long) (((long) (this.f10078g.c() * this.f10081k)) / this.f10085o);
        r<C0089a> rVar = this.f10083m;
        if (!rVar.isEmpty()) {
            int i10 = 1;
            while (i10 < rVar.size() - 1 && rVar.get(i10).f10090a < jC) {
                i10++;
            }
            C0089a c0089a = rVar.get(i10 - 1);
            C0089a c0089a2 = rVar.get(i10);
            long j11 = c0089a.f10090a;
            float f10 = (jC - j11) / (c0089a2.f10090a - j11);
            long j12 = c0089a.f10091b;
            jC = ((long) (f10 * (c0089a2.f10091b - j12))) + j12;
        }
        int i11 = 0;
        for (int i12 = 0; i12 < this.f4551b; i12++) {
            if (j == Long.MIN_VALUE || !d(i12, j)) {
                if (this.f4553d[i12].f9422h <= jC) {
                    return i12;
                }
                i11 = i12;
            }
        }
        return i11;
    }
}
