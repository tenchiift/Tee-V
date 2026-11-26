package i6;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends m {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f24340k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f24341l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public c f24342m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int[] f24343n;

    public a(c7.i iVar, c7.l lVar, Format format, int i10, Object obj, long j, long j10, long j11, long j12, long j13) {
        super(iVar, lVar, format, i10, obj, j, j10, j13);
        this.f24340k = j11;
        this.f24341l = j12;
    }

    public final int e(int i10) {
        int[] iArr = this.f24343n;
        d7.a.e(iArr);
        return iArr[i10];
    }
}
