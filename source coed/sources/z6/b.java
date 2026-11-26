package z6;

import java.util.Collections;
import java.util.List;
import r6.d;

/* JADX INFO: loaded from: classes.dex */
public final class b implements d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f37379b = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<r6.a> f37380a;

    public b() {
        this.f37380a = Collections.EMPTY_LIST;
    }

    public b(r6.a aVar) {
        this.f37380a = Collections.singletonList(aVar);
    }

    @Override // r6.d
    public final int a(long j) {
        return j < 0 ? 0 : -1;
    }

    @Override // r6.d
    public final List<r6.a> b(long j) {
        return j >= 0 ? this.f37380a : Collections.EMPTY_LIST;
    }

    @Override // r6.d
    public final long d(int i10) {
        d7.a.b(i10 == 0);
        return 0L;
    }

    @Override // r6.d
    public final int e() {
        return 1;
    }
}
