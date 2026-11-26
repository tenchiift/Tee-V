package sh;

import android.R;
import android.app.Activity;
import android.os.Handler;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ProgressBar;
import java.lang.ref.WeakReference;
import java.util.concurrent.atomic.AtomicBoolean;

/* JADX INFO: loaded from: classes4.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public androidx.appcompat.app.w f33345a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicBoolean f33346b;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                x.this.c();
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ WeakReference f33348a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ x f33349b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ Activity f33350c;

        public b(WeakReference weakReference, x xVar, Activity activity) {
            this.f33348a = weakReference;
            this.f33349b = xVar;
            this.f33350c = activity;
        }

        @Override // java.lang.Runnable
        public final void run() {
            Activity activity;
            Activity activity2;
            x xVar = this.f33349b;
            try {
                WeakReference weakReference = this.f33348a;
                if (weakReference != null && ((activity2 = (Activity) weakReference.get()) == null || activity2.isFinishing())) {
                    return;
                }
                if (xVar.f33346b.get() || (activity = this.f33350c) == null) {
                    return;
                }
                x.a(xVar, activity);
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public x(Activity activity) {
        Integer num = 333;
        this(activity, num.longValue());
    }

    public x(Activity activity, long j) {
        this.f33346b = new AtomicBoolean(false);
        cc.n nVar = ag.g0.f588c;
        System.currentTimeMillis();
        b bVar = new b(activity != null ? new WeakReference(activity) : null, this, activity);
        if (j <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(bVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(bVar, j);
        }
    }

    public static final void a(x xVar, Activity activity) {
        Window window;
        androidx.appcompat.app.w wVar = new androidx.appcompat.app.w(activity, 0);
        if (kg.g3.f26665d4.l(true) && (window = wVar.getWindow()) != null) {
            window.clearFlags(2);
        }
        Window window2 = wVar.getWindow();
        if (window2 != null) {
            window2.setBackgroundDrawableResource(R.color.transparent);
        }
        Window window3 = wVar.getWindow();
        if (window3 != null) {
            window3.setGravity(17);
        }
        wVar.requestWindowFeature(1);
        wVar.setCancelable(true);
        FrameLayout frameLayout = new FrameLayout(activity);
        frameLayout.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(new ProgressBar(activity), new FrameLayout.LayoutParams(-2, -2, 17));
        wVar.setContentView(frameLayout);
        if (xVar.f33346b.get()) {
            return;
        }
        wVar.show();
        xVar.f33345a = wVar;
        xVar.c();
    }

    public final void b() {
        this.f33346b.set(true);
        androidx.appcompat.app.w wVar = this.f33345a;
        if (wVar != null) {
            wVar.dismiss();
        }
    }

    public final void c() {
        if (this.f33346b.get()) {
            try {
                androidx.appcompat.app.w wVar = this.f33345a;
                if (wVar != null) {
                    wVar.dismiss();
                    cc.r rVar = cc.r.f5602a;
                    return;
                }
                return;
            } catch (IllegalArgumentException unused) {
                cc.r rVar2 = cc.r.f5602a;
                return;
            }
        }
        cc.n nVar = ag.g0.f588c;
        Integer num = 50;
        long jLongValue = num.longValue();
        a aVar = new a();
        if (jLongValue <= 0) {
            ((Handler) ag.g0.f588c.getValue()).post(aVar);
        } else {
            ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar, jLongValue);
        }
    }
}
