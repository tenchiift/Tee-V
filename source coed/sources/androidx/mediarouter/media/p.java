package androidx.mediarouter.media;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public abstract class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f3440a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f3441b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f3442c = new c();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f3443d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o f3444e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f3445f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public r f3446g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f3447h;

    public static abstract class a {
        public abstract void a(p pVar, r rVar);
    }

    public static abstract class b extends e {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Object f3448a = new Object();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public Executor f3449b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public c f3450c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public n f3451d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public ArrayList f3452e;

        public class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ c f3453a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ n f3454b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ Collection f3455c;

            public a(c cVar, n nVar, ArrayList arrayList) {
                this.f3453a = cVar;
                this.f3454b = nVar;
                this.f3455c = arrayList;
            }

            @Override // java.lang.Runnable
            public final void run() {
                this.f3453a.a(b.this, this.f3454b, this.f3455c);
            }
        }

        /* JADX INFO: renamed from: androidx.mediarouter.media.p$b$b, reason: collision with other inner class name */
        public static final class C0031b {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final n f3457a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final int f3458b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final boolean f3459c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final boolean f3460d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final boolean f3461e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public Bundle f3462f;

            public C0031b(n nVar, int i10, boolean z10, boolean z11, boolean z12) {
                this.f3457a = nVar;
                this.f3458b = i10;
                this.f3459c = z10;
                this.f3460d = z11;
                this.f3461e = z12;
            }
        }

        public interface c {
            void a(b bVar, n nVar, Collection<C0031b> collection);
        }

        public String k() {
            return null;
        }

        public String l() {
            return null;
        }

        public final void m(n nVar, ArrayList arrayList) {
            if (nVar == null) {
                throw new NullPointerException("groupRoute must not be null");
            }
            synchronized (this.f3448a) {
                try {
                    Executor executor = this.f3449b;
                    if (executor != null) {
                        executor.execute(new q(this, this.f3450c, nVar, arrayList));
                    } else {
                        this.f3451d = nVar;
                        this.f3452e = new ArrayList(arrayList);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public abstract void n(String str);

        public abstract void o(String str);

        public abstract void p(List<String> list);

        public final void q(Executor executor, c cVar) {
            synchronized (this.f3448a) {
                try {
                    if (executor == null) {
                        throw new NullPointerException("Executor shouldn't be null");
                    }
                    if (cVar == null) {
                        throw new NullPointerException("Listener shouldn't be null");
                    }
                    this.f3449b = executor;
                    this.f3450c = cVar;
                    ArrayList arrayList = this.f3452e;
                    if (arrayList != null && !arrayList.isEmpty()) {
                        n nVar = this.f3451d;
                        ArrayList arrayList2 = this.f3452e;
                        this.f3451d = null;
                        this.f3452e = null;
                        this.f3449b.execute(new a(cVar, nVar, arrayList2));
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }

    public final class c extends Handler {
        public c() {
        }

        @Override // android.os.Handler
        public final void handleMessage(Message message) {
            int i10 = message.what;
            p pVar = p.this;
            if (i10 != 1) {
                if (i10 != 2) {
                    return;
                }
                pVar.f3445f = false;
                pVar.g(pVar.f3444e);
                return;
            }
            pVar.f3447h = false;
            a aVar = pVar.f3443d;
            if (aVar != null) {
                aVar.a(pVar, pVar.f3446g);
            }
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ComponentName f3464a;

        public d(ComponentName componentName) {
            this.f3464a = componentName;
        }

        public final String toString() {
            return "ProviderMetadata{ componentName=" + this.f3464a.flattenToShortString() + " }";
        }
    }

    public static abstract class e {
        public boolean d(Intent intent, w.c cVar) {
            return false;
        }

        public void e() {
        }

        public void f() {
        }

        public void g(int i10) {
        }

        @Deprecated
        public void h() {
        }

        public void i(int i10) {
            h();
        }

        public void j(int i10) {
        }
    }

    public p(Context context, d dVar) {
        if (context == null) {
            throw new IllegalArgumentException("context must not be null");
        }
        this.f3440a = context;
        if (dVar == null) {
            this.f3441b = new d(new ComponentName(context, getClass()));
        } else {
            this.f3441b = dVar;
        }
    }

    public b d(String str) {
        if (str != null) {
            return null;
        }
        throw new IllegalArgumentException("initialMemberRouteId cannot be null.");
    }

    public e e(String str) {
        if (str != null) {
            return null;
        }
        throw new IllegalArgumentException("routeId cannot be null");
    }

    public e f(String str, String str2) {
        if (str == null) {
            throw new IllegalArgumentException("routeId cannot be null");
        }
        if (str2 != null) {
            return e(str);
        }
        throw new IllegalArgumentException("routeGroupId cannot be null");
    }

    public void g(o oVar) {
    }

    public final void h(r rVar) {
        w.b();
        if (this.f3446g != rVar) {
            this.f3446g = rVar;
            if (this.f3447h) {
                return;
            }
            this.f3447h = true;
            this.f3442c.sendEmptyMessage(1);
        }
    }

    public final void i(o oVar) {
        w.b();
        if (Objects.equals(this.f3444e, oVar)) {
            return;
        }
        this.f3444e = oVar;
        if (this.f3445f) {
            return;
        }
        this.f3445f = true;
        this.f3442c.sendEmptyMessage(2);
    }
}
