package i6;

import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public abstract class b implements n {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f24344b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f24345c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f24346d;

    public b(long j, long j10) {
        this.f24344b = j;
        this.f24345c = j10;
        this.f24346d = j - 1;
    }

    public final void c() {
        long j = this.f24346d;
        if (j < this.f24344b || j > this.f24345c) {
            throw new NoSuchElementException();
        }
    }

    @Override // i6.n
    public final boolean next() {
        long j = this.f24346d + 1;
        this.f24346d = j;
        return !(j > this.f24345c);
    }
}
