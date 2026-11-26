package y4;

import a1.h;
import java.util.Collections;
import java.util.List;
import u4.e;

/* JADX INFO: loaded from: classes.dex */
public final class b implements e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final b f37077b = new b();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<u4.b> f37078a;

    public b() {
        this.f37078a = Collections.EMPTY_LIST;
    }

    public b(u4.b bVar) {
        this.f37078a = Collections.singletonList(bVar);
    }

    @Override // u4.e
    public final int a(long j) {
        return j < 0 ? 0 : -1;
    }

    @Override // u4.e
    public final List<u4.b> b(long j) {
        return j >= 0 ? this.f37078a : Collections.EMPTY_LIST;
    }

    @Override // u4.e
    public final long d(int i10) {
        h.d(i10 == 0);
        return 0L;
    }

    @Override // u4.e
    public final int e() {
        return 1;
    }
}
