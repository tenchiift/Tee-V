package g6;

import android.os.Handler;
import c5.q1;
import c5.t0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface q {

    public static final class a extends p {
        public a(Object obj) {
            super(obj, -1, -1, -1L, -1);
        }

        public a(Object obj, long j, int i10) {
            super(obj, -1, -1, j, i10);
        }

        public final a b(Object obj) {
            p pVar;
            if (this.f23253a.equals(obj)) {
                pVar = this;
            } else {
                pVar = new p(obj, this.f23254b, this.f23255c, this.f23256d, this.f23257e);
            }
            return new a(pVar);
        }
    }

    public interface b {
        void a(g6.a aVar, q1 q1Var);
    }

    void a(Handler handler, u uVar);

    void b(u uVar);

    t0 c();

    void e(b bVar, c7.c0 c0Var);

    void f(b bVar);

    void g(b bVar);

    void h(b bVar);

    void i(Handler handler, com.google.android.exoplayer2.drm.d dVar);

    void j(com.google.android.exoplayer2.drm.d dVar);

    void k() throws IOException;

    void l(o oVar);

    o n(a aVar, c7.m mVar, long j);
}
