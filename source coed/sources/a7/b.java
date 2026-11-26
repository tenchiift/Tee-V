package a7;

import com.google.android.gms.internal.cast.m;
import java.util.Collections;
import java.util.List;
import y3.l;

/* JADX INFO: loaded from: classes.dex */
public final class b implements r6.d, u3.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f412a;

    @Override // r6.d
    public int a(long j) {
        return j < 0 ? 0 : -1;
    }

    @Override // r6.d
    public List b(long j) {
        return j >= 0 ? (List) this.f412a : Collections.EMPTY_LIST;
    }

    @Override // r6.d
    public long d(int i10) {
        d7.a.b(i10 == 0);
        return 0L;
    }

    @Override // r6.d
    public int e() {
        return 1;
    }

    @Override // bc.a
    public Object get() {
        a4.c cVar = new a4.c();
        a4.b bVar = new a4.b();
        y3.a aVar = y3.a.f37050f;
        if (aVar != null) {
            return new y3.g(cVar, bVar, aVar, (l) ((m) this.f412a).get());
        }
        throw new NullPointerException("Cannot return null from a non-@Nullable @Provides method");
    }
}
