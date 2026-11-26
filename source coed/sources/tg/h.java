package tg;

import ag.g0;
import android.content.Context;
import android.os.Handler;
import android.view.SurfaceView;
import android.view.View;
import android.widget.VideoView;
import cc.n;
import cc.o;
import cc.r;
import java.lang.ref.WeakReference;
import sh.j2;

/* JADX INFO: loaded from: classes4.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f34461a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public pc.a<r> f34462b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SurfaceView f34463c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public VideoView f34464d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f34465e = true;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public pc.a<? extends o<String, ng.e, ? extends fg.c>> f34466f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public j2 f34467g;

    public static final class a {
        public static tg.b a(Context context) {
            return new tg.b(context, false);
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f34468a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ h f34469b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ o f34470c;

        public b(WeakReference weakReference, h hVar, o oVar) {
            this.f34468a = weakReference;
            this.f34469b = hVar;
            this.f34470c = oVar;
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // java.lang.Runnable
        public final void run() {
            View view;
            try {
                WeakReference weakReference = this.f34468a;
                if (weakReference == null || ((view = (View) weakReference.get()) != null && view.isAttachedToWindow())) {
                    h hVar = this.f34469b;
                    o oVar = this.f34470c;
                    String str = (String) oVar.f5598a;
                    ng.e eVar = (ng.e) oVar.f5599b;
                    hVar.i(str, eVar);
                }
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public h(Context context) {
        this.f34461a = context;
    }

    public abstract void a();

    public abstract void b();

    public abstract Integer c();

    public abstract void d();

    public abstract void e();

    public abstract void f();

    public abstract o<Integer, Integer, Double> g();

    public final void h(final boolean z10) {
        g0.d(new pc.a() { // from class: tg.g
            @Override // pc.a
            public final Object invoke() {
                o oVar;
                h hVar = this.f34459a;
                pc.a<? extends o<String, ng.e, ? extends fg.c>> aVar = hVar.f34466f;
                if (aVar == null || (oVar = (o) aVar.invoke()) == null) {
                    return r.f5602a;
                }
                n nVar = g0.f588c;
                long jLongValue = Integer.valueOf(z10 ? 500 : -1).longValue();
                Object obj = hVar.f34463c;
                if (obj == null) {
                    obj = hVar.f34464d;
                }
                h.b bVar = new h.b(obj != null ? new WeakReference(obj) : null, hVar, oVar);
                if (jLongValue <= 0) {
                    ((Handler) g0.f588c.getValue()).post(bVar);
                } else {
                    ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                }
                return r.f5602a;
            }
        });
    }

    public abstract void i(String str, ng.e eVar);

    public abstract void j();

    public boolean k() {
        return this instanceof tg.a;
    }

    public abstract void l();

    public abstract void m(float f10);
}
