package c7;

import android.net.Uri;
import d7.j0;
import java.io.IOException;
import java.util.Collections;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class z<T> implements x.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f5528a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final l f5529b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f5530c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b0 f5531d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a<? extends T> f5532e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public volatile T f5533f;

    public interface a<T> {
        Object a(Uri uri, k kVar) throws IOException;
    }

    public z() {
        throw null;
    }

    public z(i iVar, Uri uri, int i10, a<? extends T> aVar) {
        Map map = Collections.EMPTY_MAP;
        d7.a.f(uri, "The uri must be set.");
        l lVar = new l(uri, 1, null, map, 0L, -1L, null, 1);
        this.f5531d = new b0(iVar);
        this.f5529b = lVar;
        this.f5530c = i10;
        this.f5532e = aVar;
        this.f5528a = g6.k.f23225a.getAndIncrement();
    }

    @Override // c7.x.d
    public final void a() throws IOException {
        this.f5531d.f5375b = 0L;
        k kVar = new k(this.f5531d, this.f5529b);
        try {
            kVar.a();
            Uri uri = this.f5531d.f5374a.getUri();
            uri.getClass();
            this.f5533f = (T) this.f5532e.a(uri, kVar);
        } finally {
            j0.i(kVar);
        }
    }

    @Override // c7.x.d
    public final void b() {
    }
}
