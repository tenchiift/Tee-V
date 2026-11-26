package b7;

import android.os.SystemClock;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.source.TrackGroup;
import d7.j0;
import i6.m;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements com.google.android.exoplayer2.trackselection.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final TrackGroup f4550a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4551b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f4552c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Format[] f4553d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f4554e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f4555f;

    public b(TrackGroup trackGroup, int[] iArr) {
        int i10 = 0;
        d7.a.d(iArr.length > 0);
        trackGroup.getClass();
        this.f4550a = trackGroup;
        int length = iArr.length;
        this.f4551b = length;
        this.f4553d = new Format[length];
        for (int i11 = 0; i11 < iArr.length; i11++) {
            this.f4553d[i11] = trackGroup.f9689b[iArr[i11]];
        }
        Arrays.sort(this.f4553d, new a(0));
        this.f4552c = new int[this.f4551b];
        while (true) {
            int i12 = this.f4551b;
            if (i10 >= i12) {
                this.f4554e = new long[i12];
                return;
            } else {
                this.f4552c[i10] = trackGroup.a(this.f4553d[i10]);
                i10++;
            }
        }
    }

    @Override // b7.f
    public final Format b(int i10) {
        return this.f4553d[i10];
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final boolean c(int i10, long j) {
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        boolean zD = d(i10, jElapsedRealtime);
        int i11 = 0;
        while (i11 < this.f4551b && !zD) {
            zD = (i11 == i10 || d(i11, jElapsedRealtime)) ? false : true;
            i11++;
        }
        if (!zD) {
            return false;
        }
        long[] jArr = this.f4554e;
        long j10 = jArr[i10];
        int i12 = j0.f21513a;
        long j11 = jElapsedRealtime + j;
        if (((j ^ j11) & (jElapsedRealtime ^ j11)) < 0) {
            j11 = Long.MAX_VALUE;
        }
        jArr[i10] = Math.max(j10, j11);
        return true;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final boolean d(int i10, long j) {
        return this.f4554e[i10] > j;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public void disable() {
    }

    @Override // b7.f
    public final int e(int i10) {
        return this.f4552c[i10];
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && getClass() == obj.getClass()) {
            b bVar = (b) obj;
            if (this.f4550a == bVar.f4550a && Arrays.equals(this.f4552c, bVar.f4552c)) {
                return true;
            }
        }
        return false;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public void f(float f10) {
    }

    @Override // b7.f
    public final int h(int i10) {
        for (int i11 = 0; i11 < this.f4551b; i11++) {
            if (this.f4552c[i11] == i10) {
                return i11;
            }
        }
        return -1;
    }

    public final int hashCode() {
        if (this.f4555f == 0) {
            this.f4555f = Arrays.hashCode(this.f4552c) + (System.identityHashCode(this.f4550a) * 31);
        }
        return this.f4555f;
    }

    @Override // b7.f
    public final TrackGroup i() {
        return this.f4550a;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public void k() {
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public int l(long j, List<? extends m> list) {
        return list.size();
    }

    @Override // b7.f
    public final int length() {
        return this.f4552c.length;
    }

    @Override // b7.f
    public final int m(Format format) {
        for (int i10 = 0; i10 < this.f4551b; i10++) {
            if (this.f4553d[i10] == format) {
                return i10;
            }
        }
        return -1;
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final int n() {
        return this.f4552c[a()];
    }

    @Override // com.google.android.exoplayer2.trackselection.b
    public final Format o() {
        return this.f4553d[a()];
    }
}
