package a5;

import android.net.Uri;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class s<T> implements p.c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f404a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r f405b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a<T> f406c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile T f407d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile boolean f408e;

    public interface a<T> {
        Object a(String str, f fVar) throws IOException;
    }

    public s(String str, r rVar, a<T> aVar) {
        this.f405b = rVar;
        this.f406c = aVar;
        this.f404a = new g(Uri.parse(str), 0L, 0L, -1L, null, 1);
    }

    @Override // a5.p.c
    public final void a() throws InterruptedException, IOException {
        f fVar = new f(this.f405b, this.f404a);
        try {
            fVar.f342a.a(fVar.f343b);
            fVar.f345d = true;
            this.f407d = (T) this.f406c.a(this.f405b.getUri(), fVar);
        } finally {
            int i10 = b5.r.f4539a;
            try {
                fVar.close();
            } catch (IOException unused) {
            }
        }
    }

    @Override // a5.p.c
    public final void b() {
        this.f408e = true;
    }

    @Override // a5.p.c
    public final boolean c() {
        return this.f408e;
    }
}
