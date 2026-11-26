package g6;

import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class e0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a9.a f23206c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SparseArray<V> f23205b = new SparseArray<>();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f23204a = -1;

    public e0(a9.a aVar) {
        this.f23206c = aVar;
    }

    /* JADX WARN: Type inference failed for: r4v2, types: [V, java.lang.Object] */
    public final V a(int i10) {
        SparseArray<V> sparseArray;
        if (this.f23204a == -1) {
            this.f23204a = 0;
        }
        while (true) {
            int i11 = this.f23204a;
            sparseArray = this.f23205b;
            if (i11 <= 0 || i10 >= sparseArray.keyAt(i11)) {
                break;
            }
            this.f23204a--;
        }
        while (this.f23204a < sparseArray.size() - 1 && i10 >= sparseArray.keyAt(this.f23204a + 1)) {
            this.f23204a++;
        }
        return sparseArray.valueAt(this.f23204a);
    }
}
