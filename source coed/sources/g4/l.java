package g4;

import a5.p;
import a5.s;
import android.os.SystemClock;
import b5.r;
import c4.b0;
import j$.util.DesugarTimeZone;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Locale;
import java.util.concurrent.CancellationException;

/* JADX INFO: loaded from: classes.dex */
public final class l implements p.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final rg.c.a f23163a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public p f23164b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public s<Long> f23165c;

    public static class a implements s.a<Long> {
        @Override // a5.s.a
        public final Object a(String str, a5.f fVar) throws IOException {
            String line = new BufferedReader(new InputStreamReader(fVar)).readLine();
            try {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", Locale.US);
                simpleDateFormat.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                return Long.valueOf(simpleDateFormat.parse(line).getTime());
            } catch (ParseException e10) {
                throw new b0(e10);
            }
        }
    }

    public static class b implements s.a<Long> {
        @Override // a5.s.a
        public final Object a(String str, a5.f fVar) throws IOException {
            try {
                return Long.valueOf(r.l(new BufferedReader(new InputStreamReader(fVar)).readLine()));
            } catch (ParseException e10) {
                throw new b0(e10);
            }
        }
    }

    public l(a5.l lVar, k kVar, long j, rg.c.a aVar) {
        kVar.getClass();
        this.f23163a = aVar;
    }

    @Override // a5.p.a
    public final void i(p.c cVar) {
        l(cVar, new IOException("Load cancelled", new CancellationException()));
    }

    @Override // a5.p.a
    public final void l(p.c cVar, IOException iOException) {
        this.f23164b.b(null);
        this.f23163a.d();
    }

    @Override // a5.p.a
    public final void r(p.c cVar) {
        this.f23164b.b(null);
        this.f23163a.e(this.f23165c.f407d.longValue() - SystemClock.elapsedRealtime());
    }
}
