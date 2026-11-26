package b5;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f4468a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long[] f4469b = new long[32];

    public final long a(int i10) {
        if (i10 >= 0 && i10 < this.f4468a) {
            return this.f4469b[i10];
        }
        StringBuilder sbB = androidx.appcompat.widget.p.b(i10, "Invalid size ", ", size is ");
        sbB.append(this.f4468a);
        throw new IndexOutOfBoundsException(sbB.toString());
    }
}
