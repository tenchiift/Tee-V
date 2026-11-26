package t5;

import com.google.android.exoplayer2.Format;
import d7.x;
import java.io.IOException;
import l5.j;
import l5.u;
import l5.w;
import org.checkerframework.checker.nullness.qual.EnsuresNonNullIf;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public w f34222b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public j f34223c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public f f34224d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f34225e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f34226f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f34227g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f34228h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f34229i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f34230k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f34231l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f34232m;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f34221a = new d();
    public a j = new a();

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Format f34233a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public t5.b.a f34234b;
    }

    public static final class b implements f {
        @Override // t5.f
        public final long a(l5.i iVar) {
            return -1L;
        }

        @Override // t5.f
        public final u b() {
            return new u.b(-9223372036854775807L);
        }

        @Override // t5.f
        public final void c(long j) {
        }
    }

    public void a(long j) {
        this.f34227g = j;
    }

    public abstract long b(x xVar);

    @EnsuresNonNullIf(expression = {"#3.format"}, result = false)
    public abstract boolean c(x xVar, long j, a aVar) throws IOException;

    public void d(boolean z10) {
        if (z10) {
            this.j = new a();
            this.f34226f = 0L;
            this.f34228h = 0;
        } else {
            this.f34228h = 1;
        }
        this.f34225e = -1L;
        this.f34227g = 0L;
    }
}
