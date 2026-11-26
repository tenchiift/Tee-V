package m6;

import android.net.Uri;
import c7.w;
import java.io.IOException;
import l6.j;

/* JADX INFO: loaded from: classes.dex */
public interface i {

    public interface a {
        boolean b(Uri uri, w.c cVar, boolean z10);

        void d();
    }

    public static final class b extends IOException {
    }

    public static final class c extends IOException {
    }

    void a(j jVar);

    void b(Uri uri) throws IOException;

    long c();

    d e();

    void f(Uri uri);

    e g(boolean z10, Uri uri);

    boolean h(Uri uri);

    void i(j jVar);

    boolean j();

    boolean k(Uri uri, long j);
}
