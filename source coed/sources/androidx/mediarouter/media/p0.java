package androidx.mediarouter.media;

import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class p0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ q0.a f3465a;

    public p0(q0.a aVar) {
        this.f3465a = aVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        SparseArray<w.c> sparseArray = this.f3465a.f3485h;
        int size = sparseArray.size();
        for (int i10 = 0; i10 < size; i10++) {
            sparseArray.valueAt(i10).a(null, null);
        }
        sparseArray.clear();
    }
}
