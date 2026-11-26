package com.applovin.impl;

import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import com.applovin.sdk.AppLovinSdkUtils;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class i8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final com.applovin.impl.sdk.p f6890a;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Runnable f6894e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ViewTreeObserver.OnPreDrawListener f6895f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private final WeakReference f6896g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final long f6897h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f6899k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private float f6900l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private float f6901m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private long f6902n;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f6891b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Rect f6892c = new Rect();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private WeakReference f6898i = new WeakReference(null);
    private WeakReference j = new WeakReference(null);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private long f6903o = Long.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private final Handler f6893d = new Handler(Looper.getMainLooper());

    public interface a {
        void onLogVisibilityImpression();
    }

    public i8(final View view, com.applovin.impl.sdk.l lVar, a aVar) {
        this.f6890a = lVar.Q();
        this.f6897h = ((Long) lVar.a(z4.C1)).longValue();
        this.f6896g = new WeakReference(view);
        this.f6894e = new x9(0, this, new WeakReference(aVar));
        this.f6895f = new ViewTreeObserver.OnPreDrawListener() { // from class: com.applovin.impl.y9
            @Override // android.view.ViewTreeObserver.OnPreDrawListener
            public final boolean onPreDraw() {
                return this.f8966a.a(view);
            }
        };
    }

    private void a() {
        this.f6893d.postDelayed(this.f6894e, this.f6897h);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(WeakReference weakReference) {
        View view = (View) this.f6896g.get();
        ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
        View view2 = (View) this.j.get();
        if (viewGroup == null || view2 == null) {
            return;
        }
        if (!a(viewGroup, view2)) {
            a();
            return;
        }
        if (com.applovin.impl.sdk.p.a()) {
            this.f6890a.a("VisibilityTracker", "View met visibility requirements. Logging visibility impression..");
        }
        b();
        if (((a) weakReference.get()) != null) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean a(View view) {
        a();
        b(view);
        return true;
    }

    private boolean a(View view, View view2) {
        if (b(view, view2)) {
            if (this.f6903o == Long.MIN_VALUE) {
                this.f6903o = SystemClock.uptimeMillis();
            }
            if (SystemClock.uptimeMillis() - this.f6903o >= this.f6902n) {
                return true;
            }
        }
        return false;
    }

    private void b(View view) {
        ViewTreeObserver viewTreeObserver = (ViewTreeObserver) this.f6898i.get();
        if (viewTreeObserver != null && viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnPreDrawListener(this.f6895f);
        } else if (view != null) {
            ViewTreeObserver viewTreeObserver2 = view.getViewTreeObserver();
            if (viewTreeObserver2.isAlive()) {
                viewTreeObserver2.removeOnPreDrawListener(this.f6895f);
            } else if (com.applovin.impl.sdk.p.a()) {
                this.f6890a.a("VisibilityTracker", "Could not remove on pre-draw listener. View tree observer is not alive.");
            }
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f6890a.a("VisibilityTracker", "Could not remove on pre-draw listener. Root view is null.");
        }
        this.f6898i.clear();
    }

    private boolean b(View view, View view2) {
        if (view2 == null || view2.getVisibility() != 0 || view.getParent() == null || view2.getWidth() <= 0 || view2.getHeight() <= 0 || !view2.getGlobalVisibleRect(this.f6892c)) {
            return false;
        }
        long jPxToDp = AppLovinSdkUtils.pxToDp(view2.getContext(), this.f6892c.height()) * AppLovinSdkUtils.pxToDp(view2.getContext(), this.f6892c.width());
        if (jPxToDp < this.f6899k) {
            return false;
        }
        if ((jPxToDp / (AppLovinSdkUtils.pxToDp(view2.getContext(), view2.getHeight()) * AppLovinSdkUtils.pxToDp(view2.getContext(), view2.getWidth()))) * 100.0f < this.f6900l) {
            return false;
        }
        return (((float) ((long) (this.f6892c.height() * this.f6892c.width()))) / ((float) ((long) (view2.getHeight() * view2.getWidth())))) * 100.0f >= this.f6901m;
    }

    private void c(View view) {
        View viewB = g8.b((View) this.f6896g.get());
        if (viewB == null) {
            viewB = g8.b(view);
        }
        if (viewB == null) {
            if (com.applovin.impl.sdk.p.a()) {
                this.f6890a.a("VisibilityTracker", "Unable to set view tree observer due to no root view.");
                return;
            }
            return;
        }
        ViewTreeObserver viewTreeObserver = viewB.getViewTreeObserver();
        if (viewTreeObserver.isAlive()) {
            this.f6898i = new WeakReference(viewTreeObserver);
            viewTreeObserver.addOnPreDrawListener(this.f6895f);
        } else if (com.applovin.impl.sdk.p.a()) {
            this.f6890a.k("VisibilityTracker", "Unable to set view tree observer since the view tree observer is not alive.");
        }
    }

    public void a(int i10, float f10, float f11, long j, View view) {
        synchronized (this.f6891b) {
            try {
                if (com.applovin.impl.sdk.p.a()) {
                    this.f6890a.a("VisibilityTracker", "Tracking visibility for " + view);
                }
                b();
                WeakReference weakReference = new WeakReference(view);
                this.j = weakReference;
                this.f6899k = i10;
                this.f6900l = f10;
                this.f6901m = f11;
                this.f6902n = j;
                c((View) weakReference.get());
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public void a(j3 j3Var) {
        View viewV0;
        if (j3Var instanceof d3) {
            viewV0 = j3Var.z();
        } else if (!(j3Var instanceof f3)) {
            return;
        } else {
            viewV0 = ((f3) j3Var).v0();
        }
        a(j3Var.n0(), j3Var.p0(), j3Var.q0(), j3Var.r0(), viewV0);
    }

    public void b() {
        synchronized (this.f6891b) {
            this.f6893d.removeMessages(0);
            b((View) this.f6896g.get());
            this.f6903o = Long.MIN_VALUE;
            this.j.clear();
        }
    }
}
