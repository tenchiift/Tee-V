package androidx.emoji2.text;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Handler;
import androidx.appcompat.widget.q;
import com.applovin.impl.adview.p;
import j$.util.DesugarCollections;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import q0.i;
import q0.j;

/* JADX INFO: loaded from: classes.dex */
public final class g extends d.c {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a f2681d = new a();

    public static class a {
    }

    public static class b implements d.h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f2682a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final q0.c f2683b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f2684c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Object f2685d = new Object();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Handler f2686e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public ThreadPoolExecutor f2687f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public ThreadPoolExecutor f2688g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public d.i f2689h;

        public b(Context context, q0.c cVar) {
            cd.f.h(context, "Context cannot be null");
            this.f2682a = context.getApplicationContext();
            this.f2683b = cVar;
            this.f2684c = g.f2681d;
        }

        @Override // androidx.emoji2.text.d.h
        public final void a(d.i iVar) {
            synchronized (this.f2685d) {
                this.f2689h = iVar;
            }
            c();
        }

        public final void b() {
            synchronized (this.f2685d) {
                try {
                    this.f2689h = null;
                    Handler handler = this.f2686e;
                    if (handler != null) {
                        handler.removeCallbacks(null);
                    }
                    this.f2686e = null;
                    ThreadPoolExecutor threadPoolExecutor = this.f2688g;
                    if (threadPoolExecutor != null) {
                        threadPoolExecutor.shutdown();
                    }
                    this.f2687f = null;
                    this.f2688g = null;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public final void c() {
            synchronized (this.f2685d) {
                try {
                    if (this.f2689h == null) {
                        return;
                    }
                    if (this.f2687f == null) {
                        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, 15L, TimeUnit.SECONDS, new LinkedBlockingDeque(), new e1.a("emojiCompat"));
                        threadPoolExecutor.allowCoreThreadTimeOut(true);
                        this.f2688g = threadPoolExecutor;
                        this.f2687f = threadPoolExecutor;
                    }
                    this.f2687f.execute(new p(this, 3));
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public final j d() {
            try {
                a aVar = this.f2684c;
                Context context = this.f2682a;
                q0.c cVar = this.f2683b;
                aVar.getClass();
                Object[] objArr = {cVar};
                ArrayList arrayList = new ArrayList(1);
                Object obj = objArr[0];
                Objects.requireNonNull(obj);
                arrayList.add(obj);
                i iVarA = q0.b.a(context, DesugarCollections.unmodifiableList(arrayList));
                int i10 = iVarA.f31115a;
                if (i10 != 0) {
                    throw new RuntimeException(q.d(i10, "fetchFonts failed (", ")"));
                }
                j[] jVarArr = iVarA.f31116b.get(0);
                if (jVarArr == null || jVarArr.length == 0) {
                    throw new RuntimeException("fetchFonts failed (empty result)");
                }
                return jVarArr[0];
            } catch (PackageManager.NameNotFoundException e10) {
                throw new RuntimeException("provider not found", e10);
            }
        }
    }
}
