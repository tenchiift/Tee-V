package j$.util.stream;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25060a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f25061b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f25062c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long[] f25063d;

    public c() {
        this.f25060a = 4;
    }

    public c(int i10) {
        if (i10 >= 0) {
            this.f25060a = Math.max(4, 32 - Integer.numberOfLeadingZeros(i10 - 1));
        } else {
            throw new IllegalArgumentException("Illegal Capacity: " + i10);
        }
    }

    public abstract void clear();

    public final long count() {
        int i10 = this.f25062c;
        return i10 == 0 ? this.f25061b : this.f25063d[i10] + ((long) this.f25061b);
    }
}
