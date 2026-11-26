package com.huawei.openalliance.ad.ppskit;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewTreeObserver;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class nw implements ViewTreeObserver.OnGlobalLayoutListener, ViewTreeObserver.OnScrollChangedListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17181a = "ViewMonitor";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected static final Map<View, nw> f17182b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private View f17184d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f17185e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private long f17186f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f17187g;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private BroadcastReceiver f17190k;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f17183c = f17181a;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private Rect f17188h = new Rect();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f17189i = true;
    private BroadcastReceiver j = new BroadcastReceiver() { // from class: com.huawei.openalliance.ad.ppskit.nw.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            String action = intent.getAction();
            lw.b(nw.this.f17183c, "receive screen state: %s", action);
            if (TextUtils.equals("android.intent.action.SCREEN_ON", action) || TextUtils.equals("android.intent.action.SCREEN_OFF", action) || TextUtils.equals("android.intent.action.USER_PRESENT", action)) {
                nw.this.d();
                nw.this.i();
            }
        }
    };

    public nw(View view) {
        this.f17184d = view;
        b();
    }

    private void b() {
        View view = this.f17184d;
        if (view != null) {
            this.f17183c = view.getClass().getSimpleName().concat(f17181a);
        }
    }

    private void c() {
        lw.b(this.f17183c, "registerObservers");
        View view = this.f17184d;
        if (view == null) {
            return;
        }
        ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
        Map<View, nw> map = f17182b;
        nw nwVar = map.get(this.f17184d);
        if (nwVar != null && viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnScrollChangedListener(nwVar);
            viewTreeObserver.removeOnGlobalLayoutListener(nwVar);
        }
        map.put(this.f17184d, this);
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.addOnGlobalLayoutListener(this);
            viewTreeObserver.addOnScrollChangedListener(this);
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        intentFilter.addAction("android.intent.action.USER_PRESENT");
        this.f17190k = this.j;
        i.a(this.f17184d.getContext()).a(this.f17190k, intentFilter);
        this.f17189i = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void d() {
        Context context = this.f17184d.getContext();
        this.f17189i = dh.h(context) && !dh.i(context);
        if (lw.a()) {
            lw.a(this.f17183c, "checkScreenState screen available: %s ", Boolean.valueOf(this.f17189i));
        }
    }

    private void h() {
        lw.b(this.f17183c, "unregisterObservers");
        View view = this.f17184d;
        if (view == null) {
            return;
        }
        ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnGlobalLayoutListener(this);
            viewTreeObserver.removeOnScrollChangedListener(this);
        }
        this.f17184d.setOnSystemUiVisibilityChangeListener(null);
        if (this.f17190k != null) {
            i.a(this.f17184d.getContext()).a(this.f17190k);
            this.f17190k = null;
        }
        f17182b.remove(this.f17184d);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:19:0x0049  */
    public void i() {
        boolean z10;
        boolean z11 = this.f17189i && this.f17184d.isShown() && this.f17184d.getLocalVisibleRect(this.f17188h);
        int height = this.f17184d.getHeight() * this.f17184d.getWidth();
        if (z11 && height > 0) {
            int iHeight = ((this.f17188h.height() * this.f17188h.width()) * 100) / height;
            if (iHeight > this.f17187g) {
                this.f17187g = iHeight;
            }
            a(iHeight);
            z10 = iHeight > 0 ? z11 : false;
        }
        if (z10) {
            j();
        } else {
            k();
        }
    }

    private void j() {
        if (this.f17185e) {
            return;
        }
        lw.b(this.f17183c, "onViewShown");
        this.f17185e = true;
        this.f17186f = System.currentTimeMillis();
        a();
    }

    private void k() {
        if (this.f17185e) {
            lw.b(this.f17183c, "onViewHidden");
            this.f17185e = false;
            long jCurrentTimeMillis = System.currentTimeMillis() - this.f17186f;
            if (lw.a()) {
                lw.a(this.f17183c, "max physical visible area percentage: %d duration: %d", Integer.valueOf(this.f17187g), Long.valueOf(jCurrentTimeMillis));
            }
            a(jCurrentTimeMillis, this.f17187g);
            this.f17187g = 0;
        }
    }

    public void a() {
    }

    public void a(int i10) {
    }

    public void a(long j, int i10) {
    }

    public void e() {
        lw.b(this.f17183c, "onViewAttachedToWindow");
        c();
        i();
    }

    public void f() {
        if (lw.a()) {
            lw.a(this.f17183c, "onViewDetachedFromWindow");
        }
        h();
        k();
    }

    public void g() {
        lw.b(this.f17183c, "onViewVisibilityChanged");
        i();
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        if (lw.a()) {
            lw.a(this.f17183c, "onGlobalLayout");
        }
        i();
    }

    @Override // android.view.ViewTreeObserver.OnScrollChangedListener
    public void onScrollChanged() {
        if (lw.a()) {
            lw.a(this.f17183c, "onScrollChanged");
        }
        i();
    }
}
