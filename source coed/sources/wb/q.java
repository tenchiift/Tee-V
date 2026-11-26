package wb;

import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes3.dex */
public final class q implements Comparable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f36228a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f36229b;

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f36228a - ((q) obj).f36228a;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Segment{start=");
        sb2.append(this.f36228a);
        sb2.append(", end=");
        return y.f(sb2, this.f36229b, '}');
    }
}
