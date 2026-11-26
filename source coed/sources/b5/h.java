package b5;

import a5.p.b;
import a5.s;
import android.os.Looper;
import android.os.SystemClock;
import android.text.TextUtils;
import com.unity3d.services.core.di.ServiceProvider;
import java.io.IOException;
import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes.dex */
public final class h<T> implements a5.p.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final s.a<T> f4470a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a5.r f4471b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4472c = 3;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile String f4473d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4474e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a5.p f4475f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public s<T> f4476g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f4477h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f4478i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b f4479k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public volatile T f4480l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public volatile long f4481m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public volatile long f4482n;

    public interface a<T> {
        void a(IOException iOException);

        void b(T t10);
    }

    public static final class b extends IOException {
    }

    public interface c {
        String a();
    }

    public class d implements a5.p.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final s<T> f4483a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final a<T> f4484b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a5.p f4485c = new a5.p("manifestLoader:single");

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f4486d;

        public d(s<T> sVar, Looper looper, a<T> aVar) {
            this.f4483a = sVar;
            this.f4484b = aVar;
        }

        public final void a() {
            this.f4485c.b(null);
        }

        @Override // a5.p.a
        public final void i(a5.p.c cVar) {
            try {
                this.f4484b.a(new b(new CancellationException()));
            } finally {
                a();
            }
        }

        @Override // a5.p.a
        public final void l(a5.p.c cVar, IOException iOException) {
            try {
                this.f4484b.a(iOException);
            } finally {
                a();
            }
        }

        @Override // a5.p.a
        public final void r(a5.p.c cVar) {
            try {
                T t10 = this.f4483a.f407d;
                h hVar = h.this;
                long j = this.f4486d;
                hVar.f4480l = t10;
                hVar.f4481m = j;
                hVar.f4482n = SystemClock.elapsedRealtime();
                this.f4484b.b(t10);
            } finally {
                a();
            }
        }
    }

    public h(String str, a5.r rVar, s.a<T> aVar) {
        this.f4470a = aVar;
        this.f4473d = str;
        this.f4471b = rVar;
    }

    public final void a() {
        if (this.f4479k != null) {
            if (SystemClock.elapsedRealtime() < Math.min((((long) this.f4478i) - 1) * 1000, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT) + this.j) {
                return;
            }
        }
        if (this.f4475f == null) {
            this.f4475f = new a5.p("manifestLoader");
        }
        if (this.f4475f.f395c) {
            return;
        }
        this.f4476g = new s<>(this.f4473d, this.f4471b, this.f4470a);
        this.f4477h = SystemClock.elapsedRealtime();
        this.f4475f.c(this.f4476g, this);
    }

    public final void b(Looper looper, a<T> aVar) {
        s sVar = new s(this.f4473d, this.f4471b, this.f4470a);
        d dVar = new d(sVar, looper, aVar);
        dVar.f4486d = SystemClock.elapsedRealtime();
        a5.p pVar = dVar.f4485c;
        a1.h.f(!pVar.f395c);
        pVar.f395c = true;
        a5.p.b bVar = pVar.new b(looper, sVar, dVar);
        pVar.f394b = bVar;
        pVar.f393a.submit(bVar);
    }

    @Override // a5.p.a
    public final void i(a5.p.c cVar) {
    }

    @Override // a5.p.a
    public final void l(a5.p.c cVar, IOException iOException) {
        if (this.f4476g != cVar) {
            return;
        }
        this.f4478i++;
        this.j = SystemClock.elapsedRealtime();
        this.f4479k = new b(iOException);
    }

    @Override // a5.p.a
    public final void r(a5.p.c cVar) {
        s<T> sVar = this.f4476g;
        if (sVar != cVar) {
            return;
        }
        this.f4480l = sVar.f407d;
        this.f4481m = this.f4477h;
        this.f4482n = SystemClock.elapsedRealtime();
        this.f4478i = 0;
        this.f4479k = null;
        if (this.f4480l instanceof c) {
            String strA = ((c) this.f4480l).a();
            if (TextUtils.isEmpty(strA)) {
                return;
            }
            this.f4473d = strA;
        }
    }
}
