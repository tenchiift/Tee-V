package com.applovin.impl;

import android.app.Activity;
import android.app.ActivityManager;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Rect;
import android.os.Handler;
import android.os.HandlerThread;
import android.view.PixelCopy;
import android.view.View;
import com.applovin.sdk.AppLovinSdkUtils;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.l f6918a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6919b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final long f6920c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final long f6921d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final int f6922e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final int f6923f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final int f6924g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final int f6925h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private final int f6926i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f6927k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f6928l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Integer f6929m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private volatile boolean f6930n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private volatile boolean f6931o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Handler f6932p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private HandlerThread f6933q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private c f6935s;
    private WeakReference j = new WeakReference(null);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private final Runnable f6934r = new com.applovin.impl.adview.p(this, 1);

    public class a implements d {
        public a() {
        }

        @Override // com.applovin.impl.j0.d
        public void a(Bitmap bitmap) {
            try {
                j0.a(j0.this);
                int width = bitmap.getWidth();
                int height = bitmap.getHeight();
                int i10 = width / j0.this.f6924g;
                int i11 = height / j0.this.f6924g;
                int i12 = i10 / 2;
                for (int i13 = i11 / 2; i13 < height; i13 += i11) {
                    for (int i14 = i12; i14 < width; i14 += i10) {
                        int pixel = bitmap.getPixel(i14, i13);
                        if (j0.this.a(pixel)) {
                            bitmap.recycle();
                            j0.this.j();
                            j0.this.g();
                            return;
                        }
                        if (j0.this.f6929m == null) {
                            j0.this.f6929m = Integer.valueOf(pixel);
                        }
                    }
                }
                j0.f(j0.this);
                bitmap.recycle();
                j0.this.g();
            } catch (Exception e10) {
                j0.this.f6918a.E().a("BlackViewDetector", "onScreenshotCaptured", e10);
                j0.this.k();
            }
        }

        @Override // com.applovin.impl.j0.d
        public void a(boolean z10) {
            if (z10) {
                j0.this.k();
            } else {
                j0.this.g();
            }
        }
    }

    public class b implements PixelCopy.OnPixelCopyFinishedListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        final /* synthetic */ d f6937a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        final /* synthetic */ Bitmap f6938b;

        public b(d dVar, Bitmap bitmap) {
            this.f6937a = dVar;
            this.f6938b = bitmap;
        }

        @Override // android.view.PixelCopy.OnPixelCopyFinishedListener
        public void onPixelCopyFinished(int i10) {
            if (i10 == 0) {
                this.f6937a.a(this.f6938b);
                return;
            }
            com.applovin.impl.sdk.p unused = j0.this.f6919b;
            if (com.applovin.impl.sdk.p.a()) {
                j0.this.f6919b.b("BlackViewDetector", "Failed to capture screenshot with error code: " + i10);
            }
            this.f6937a.a(true);
        }
    }

    public interface c {
        void a(int i10, int i11);

        void a(int i10, int i11, int i12);
    }

    public interface d {
        void a(Bitmap bitmap);

        void a(boolean z10);
    }

    public j0(com.applovin.impl.sdk.l lVar) {
        this.f6918a = lVar;
        this.f6919b = lVar.Q();
        this.f6920c = ((Long) lVar.a(z4.p6)).longValue();
        this.f6921d = ((Long) lVar.a(z4.f9115o6)).longValue();
        this.f6924g = ((Integer) lVar.a(z4.f9132q6)).intValue();
        this.f6925h = ((Integer) lVar.a(z4.f9141r6)).intValue();
        this.f6926i = ((Integer) lVar.a(z4.f9150s6)).intValue();
        this.f6922e = ((Integer) lVar.a(z4.f9200y6)).intValue();
        this.f6923f = ((Integer) lVar.a(z4.f9208z6)).intValue();
    }

    public static /* synthetic */ int a(j0 j0Var) {
        int i10 = j0Var.f6928l;
        j0Var.f6928l = i10 + 1;
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a() {
        ActivityManager.MemoryInfo memoryInfoA;
        View view = (View) this.j.get();
        if (view == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.k("BlackViewDetector", "Monitored view no longer exists.");
            }
            k();
            return;
        }
        Long l10 = (Long) this.f6918a.a(z4.f9184w6);
        if (l10.longValue() > 0 && (memoryInfoA = q7.a((ActivityManager) com.applovin.impl.sdk.l.p().getSystemService("activity"))) != null && memoryInfoA.availMem < l10.longValue()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.k("BlackViewDetector", "Cancelling black view detection due to low memory");
                return;
            }
            return;
        }
        if (this.f6918a.o0().isApplicationPaused()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.a("BlackViewDetector", "App is backgrounded - skipping black view detection");
            }
            j();
            g();
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6919b.a("BlackViewDetector", "Checking for black view: " + view);
        }
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        if (measuredWidth != 0 && measuredHeight != 0) {
            a(view, new a());
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6919b.k("BlackViewDetector", androidx.mediarouter.media.x.c("Monitored view is not visible due to dimensions (width = ", measuredWidth, ", height = ", measuredHeight, ")"));
        }
        j();
        g();
    }

    private void a(View view, d dVar) {
        if (!p0.e()) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.k("BlackViewDetector", "Unable to capture screenshots on views below API 26");
            }
            dVar.a(true);
            return;
        }
        Activity activityA = this.f6918a.e().a();
        if (activityA == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.b("BlackViewDetector", "Failed to capture screenshot due to no active activity");
            }
            dVar.a(false);
            return;
        }
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int[] iArr = new int[2];
        view.getLocationInWindow(iArr);
        int i10 = iArr[0];
        int i11 = iArr[1];
        Rect rect = new Rect(i10, i11, i10 + measuredWidth, i11 + measuredHeight);
        try {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(measuredWidth, measuredHeight, Bitmap.Config.ARGB_8888);
            PixelCopy.request(activityA.getWindow(), rect, bitmapCreateBitmap, new b(dVar, bitmapCreateBitmap), new Handler());
        } catch (Throwable th2) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.b("BlackViewDetector", "Failed to capture screenshot due to exception: " + th2);
            }
            dVar.a(true);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:11:0x004d  */
    public boolean a(int i10) {
        boolean z10;
        int iRed = Color.red(i10);
        int iGreen = Color.green(i10);
        int iBlue = Color.blue(i10);
        Integer num = this.f6929m;
        if (num != null) {
            int iRed2 = Color.red(num.intValue());
            int iGreen2 = Color.green(this.f6929m.intValue());
            int iBlue2 = Color.blue(this.f6929m.intValue());
            if (Math.abs(iRed - iRed2) > this.f6926i || Math.abs(iGreen - iGreen2) > this.f6926i || Math.abs(iBlue - iBlue2) > this.f6926i) {
                z10 = true;
            } else {
                z10 = false;
            }
        } else {
            z10 = false;
        }
        int i11 = this.f6925h;
        return iRed > i11 || iGreen > i11 || iBlue > i11 || z10;
    }

    private void c() {
        if (this.f6927k >= this.f6923f && !this.f6931o) {
            this.f6931o = true;
            h();
        }
        if (this.f6927k < this.f6922e || this.f6930n) {
            return;
        }
        this.f6930n = true;
        i();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void d() {
        c cVar = this.f6935s;
        if (cVar != null) {
            cVar.a(this.f6922e, this.f6927k, this.f6928l);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void e() {
        c cVar = this.f6935s;
        if (cVar != null) {
            cVar.a(this.f6927k, this.f6928l);
        }
    }

    public static /* synthetic */ int f(j0 j0Var) {
        int i10 = j0Var.f6927k;
        j0Var.f6927k = i10 + 1;
        return i10;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void f() {
        this.f6935s = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void g() {
        if (this.f6920c <= 0) {
            if (this.f6927k == 1) {
                if (!this.f6931o) {
                    this.f6931o = true;
                    h();
                }
                if (!this.f6930n) {
                    this.f6930n = true;
                    i();
                }
            }
            k();
            return;
        }
        c();
        if (this.f6932p == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.k("BlackViewDetector", "Monitoring handler was unexpectedly null");
            }
            k();
        } else if (this.f6930n && this.f6931o) {
            k();
        } else {
            this.f6932p.postDelayed(this.f6934r, this.f6920c);
        }
    }

    private void h() {
        View view = (View) this.j.get();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6919b.k("BlackViewDetector", "Notifying black view confirmed: " + view);
        }
        AppLovinSdkUtils.runOnUiThread(new bb(this, 1));
    }

    private void i() {
        View view = (View) this.j.get();
        if (com.applovin.impl.sdk.p.a()) {
            this.f6919b.k("BlackViewDetector", "Notifying black view detected: " + view);
        }
        AppLovinSdkUtils.runOnUiThread(new com.applovin.impl.adview.n(this, 1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void j() {
        this.f6927k = 0;
        this.f6929m = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void k() {
        if (this.j.get() != null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.a("BlackViewDetector", "Stopped monitoring view: " + this.j.get());
            }
            this.j.clear();
        }
        Handler handler = this.f6932p;
        if (handler != null) {
            handler.removeCallbacks(this.f6934r);
            this.f6932p = null;
        }
        if (this.f6935s != null) {
            AppLovinSdkUtils.runOnUiThread(new androidx.mediarouter.media.f(this, 1));
        }
    }

    public void a(View view, c cVar) {
        if (((Boolean) this.f6918a.a(z4.f9107n6)).booleanValue()) {
            View view2 = (View) this.j.get();
            if (view2 != null) {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6919b.k("BlackViewDetector", "Monitoring is already in progress for a view: " + view2);
                    return;
                }
                return;
            }
            if (com.applovin.impl.sdk.p.a()) {
                this.f6919b.a("BlackViewDetector", "Started monitoring view: " + view);
            }
            try {
                if (this.f6933q == null) {
                    HandlerThread handlerThread = new HandlerThread("AppLovinSdk:black_view_detector");
                    this.f6933q = handlerThread;
                    handlerThread.start();
                } else {
                    this.f6918a.E().a(f2.U0, "BlackViewDetector:maybeStartMonitoring() unexpectedly called multiple times");
                    k();
                }
                this.f6935s = cVar;
                this.j = new WeakReference(view);
                j();
                this.f6930n = false;
                this.f6931o = false;
                Handler handler = new Handler(this.f6933q.getLooper());
                this.f6932p = handler;
                handler.postDelayed(this.f6934r, this.f6921d);
            } catch (Throwable th2) {
                k();
                this.f6918a.E().a("BlackViewDetector", "maybeStartMonitoring", th2);
            }
        }
    }

    public void b() {
        k();
        HandlerThread handlerThread = this.f6933q;
        if (handlerThread != null) {
            handlerThread.quit();
            this.f6933q = null;
        }
    }
}
