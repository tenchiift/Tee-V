package l4;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f27287a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f27288b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f27289c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27290d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long[] f27291e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int[] f27292f;

    public j(long[] jArr, int[] iArr, int i10, long[] jArr2, int[] iArr2) {
        a1.h.d(iArr.length == jArr2.length);
        a1.h.d(jArr.length == jArr2.length);
        a1.h.d(iArr2.length == jArr2.length);
        this.f27288b = jArr;
        this.f27289c = iArr;
        this.f27290d = i10;
        this.f27291e = jArr2;
        this.f27292f = iArr2;
        this.f27287a = jArr.length;
    }
}
