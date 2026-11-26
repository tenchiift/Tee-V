package c7;

import android.os.Handler;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public interface d {

    public interface a {

        /* JADX INFO: renamed from: c7.d$a$a, reason: collision with other inner class name */
        public static final class C0053a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final CopyOnWriteArrayList<C0054a> f5382a = new CopyOnWriteArrayList<>();

            /* JADX INFO: renamed from: c7.d$a$a$a, reason: collision with other inner class name */
            public static final class C0054a {

                /* JADX INFO: renamed from: a, reason: collision with root package name */
                public final Handler f5383a;

                /* JADX INFO: renamed from: b, reason: collision with root package name */
                public final a f5384b;

                /* JADX INFO: renamed from: c, reason: collision with root package name */
                public boolean f5385c;

                public C0054a(Handler handler, a aVar) {
                    this.f5383a = handler;
                    this.f5384b = aVar;
                }
            }
        }
    }

    o a();

    long c();

    void f(a aVar);
}
