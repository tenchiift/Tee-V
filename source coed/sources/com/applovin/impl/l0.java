package com.applovin.impl;

import android.content.Context;
import android.view.MotionEvent;
import android.webkit.WebView;
import com.applovin.impl.adview.AppLovinWebViewBase;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class l0 extends AppLovinWebViewBase {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static Boolean f7073b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final AtomicReference f7074a;

    public l0(Context context) {
        super(context);
        this.f7074a = new AtomicReference();
        if (f7073b == null) {
            try {
                WebView.class.getDeclaredMethod("onTouchEvent", MotionEvent.class);
                f7073b = Boolean.TRUE;
            } catch (NoSuchMethodException unused) {
                com.applovin.impl.sdk.p.h("AppLovinSdk", "WebView.onTouchEvent() not implemented");
                f7073b = Boolean.FALSE;
            }
        }
    }

    public boolean a() {
        return this.f7074a.get() != null;
    }

    public MotionEvent getAndClearLastClickEvent() {
        return (MotionEvent) this.f7074a.getAndSet(null);
    }

    public MotionEvent getLastClickEvent() {
        return (MotionEvent) this.f7074a.get();
    }

    @Override // android.webkit.WebView, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        this.f7074a.set(MotionEvent.obtain(motionEvent));
        if (f7073b.booleanValue()) {
            return super.onTouchEvent(motionEvent);
        }
        return false;
    }
}
