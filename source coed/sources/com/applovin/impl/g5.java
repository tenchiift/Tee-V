package com.applovin.impl;

import android.os.Handler;
import android.view.View;
import android.view.ViewTreeObserver;
import java.lang.ref.WeakReference;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class g5 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final WeakHashMap f6749a = new WeakHashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Object f6750b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Handler f6751c = new Handler();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private boolean f6752d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final WeakReference f6753e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final ViewTreeObserver.OnPreDrawListener f6754f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private a f6755g;

    public interface a {
        void a(int i10, int i11);
    }

    public g5(View view) {
        this.f6753e = new WeakReference(view);
        ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
        if (!viewTreeObserver.isAlive()) {
            this.f6754f = null;
            return;
        }
        ViewTreeObserver.OnPreDrawListener onPreDrawListener = new ViewTreeObserver.OnPreDrawListener() { // from class: com.applovin.impl.m9
            @Override // android.view.ViewTreeObserver.OnPreDrawListener
            public final boolean onPreDraw() {
                return this.f7154a.b();
            }
        };
        this.f6754f = onPreDrawListener;
        viewTreeObserver.addOnPreDrawListener(onPreDrawListener);
    }

    private boolean a(View view) {
        return (view == null || view.getVisibility() != 0 || view.getParent() == null) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean b() {
        d();
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void c() {
        synchronized (this.f6750b) {
            try {
                this.f6752d = false;
                int iMin = -1;
                int iMax = -1;
                for (Map.Entry entry : this.f6749a.entrySet()) {
                    if (a((View) entry.getKey())) {
                        Integer num = (Integer) entry.getValue();
                        if (iMin == -1 && iMax == -1) {
                            iMin = num.intValue();
                            iMax = num.intValue();
                        } else {
                            iMin = Math.min(iMin, ((Integer) entry.getValue()).intValue());
                            iMax = Math.max(iMax, ((Integer) entry.getValue()).intValue());
                        }
                    }
                }
                a aVar = this.f6755g;
                if (aVar != null) {
                    aVar.a(iMin, iMax);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    private void d() {
        if (this.f6752d) {
            return;
        }
        this.f6752d = true;
        this.f6751c.postDelayed(new ah.o(this, 3), 100L);
    }

    public void a() {
        ViewTreeObserver.OnPreDrawListener onPreDrawListener;
        this.f6755g = null;
        View view = (View) this.f6753e.get();
        if (view != null) {
            ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
            if (viewTreeObserver.isAlive() && (onPreDrawListener = this.f6754f) != null) {
                viewTreeObserver.removeOnPreDrawListener(onPreDrawListener);
            }
            this.f6753e.clear();
        }
    }

    public void a(View view, int i10) {
        synchronized (this.f6750b) {
            this.f6749a.put(view, Integer.valueOf(i10));
            d();
        }
    }

    public void a(a aVar) {
        this.f6755g = aVar;
    }

    public void b(View view) {
        synchronized (this.f6750b) {
            this.f6749a.remove(view);
        }
    }
}
