package gd;

import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class c extends f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f23496b;

    static {
        int i10 = i.f23504c;
        int i11 = i.f23505d;
        long j = i.f23506e;
        String str = i.f23502a;
        c cVar = new c();
        cVar.f23498a = new a(i10, i11, j, str);
        f23496b = cVar;
    }

    @Override // zc.y
    public final y S(int i10) {
        androidx.appcompat.widget.i.f(1);
        return 1 >= i.f23504c ? this : super.S(1);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        throw new UnsupportedOperationException("Dispatchers.Default cannot be closed");
    }

    @Override // zc.y
    public final String toString() {
        return "Dispatchers.Default";
    }
}
