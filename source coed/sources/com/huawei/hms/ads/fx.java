package com.huawei.hms.ads;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Rect;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewTreeObserver;
import com.huawei.openalliance.ad.inter.HiAd;
import j$.util.concurrent.ConcurrentHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public abstract class fx implements ViewTreeObserver.OnGlobalLayoutListener, ViewTreeObserver.OnScrollChangedListener {
    private static final String Code = "ViewMonitor";
    private static final Map<View, fx> V = new ConcurrentHashMap();
    private boolean B;
    private long C;
    private int S;
    private View Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private BroadcastReceiver f12824a;
    private String I = Code;
    private Rect F = new Rect();
    private boolean D = true;
    private BroadcastReceiver L = new BroadcastReceiver() { // from class: com.huawei.hms.ads.fx.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                return;
            }
            String action = intent.getAction();
            ex.V(fx.this.I, "receive screen state: %s", action);
            if (TextUtils.equals("android.intent.action.SCREEN_ON", action) || TextUtils.equals("android.intent.action.SCREEN_OFF", action) || TextUtils.equals("android.intent.action.USER_PRESENT", action)) {
                fx.this.Z();
                fx.this.C();
            }
        }
    };

    public fx(View view) {
        this.Z = view;
        V();
    }

    private void B() {
        ex.V(this.I, "unregisterObservers");
        View view = this.Z;
        if (view == null) {
            return;
        }
        ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnGlobalLayoutListener(this);
            viewTreeObserver.removeOnScrollChangedListener(this);
        }
        this.Z.setOnSystemUiVisibilityChangeListener(null);
        if (this.f12824a != null) {
            HiAd.Code(this.Z.getContext()).Code(this.f12824a);
            this.f12824a = null;
        }
        V.remove(this.Z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code duplicated, block: B:19:0x0049  */
    public void C() {
        boolean z10;
        boolean z11 = this.D && this.Z.isShown() && this.Z.getLocalVisibleRect(this.F);
        int height = this.Z.getHeight() * this.Z.getWidth();
        if (z11 && height > 0) {
            int iHeight = ((this.F.height() * this.F.width()) * 100) / height;
            if (iHeight > this.S) {
                this.S = iHeight;
            }
            Code(iHeight);
            z10 = iHeight > 0 ? z11 : false;
        }
        if (z10) {
            b();
        } else {
            c();
        }
    }

    private void I() {
        ex.V(this.I, "registerObservers");
        View view = this.Z;
        if (view == null) {
            return;
        }
        ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
        Map<View, fx> map = V;
        fx fxVar = map.get(this.Z);
        if (fxVar != null && viewTreeObserver.isAlive()) {
            viewTreeObserver.removeOnScrollChangedListener(fxVar);
            viewTreeObserver.removeOnGlobalLayoutListener(fxVar);
        }
        map.put(this.Z, this);
        if (viewTreeObserver.isAlive()) {
            viewTreeObserver.addOnGlobalLayoutListener(this);
            viewTreeObserver.addOnScrollChangedListener(this);
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.SCREEN_ON");
        intentFilter.addAction("android.intent.action.SCREEN_OFF");
        intentFilter.addAction("android.intent.action.USER_PRESENT");
        this.f12824a = this.L;
        HiAd.Code(this.Z.getContext()).Code(this.f12824a, intentFilter);
        this.D = true;
    }

    private void V() {
        View view = this.Z;
        if (view != null) {
            this.I = view.getClass().getSimpleName().concat(Code);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Z() {
        Context context = this.Z.getContext();
        this.D = com.huawei.openalliance.ad.utils.bb.Code(context) && !com.huawei.openalliance.ad.utils.bb.V(context);
        if (ex.Code()) {
            ex.Code(this.I, "checkScreenState screen available: %s ", Boolean.valueOf(this.D));
        }
    }

    public void Code() {
    }

    public void Code(int i10) {
    }

    public void Code(long j, int i10) {
    }

    public void D() {
        ex.V(this.I, "onViewAttachedToWindow");
        I();
        C();
    }

    public void L() {
        if (ex.Code()) {
            ex.Code(this.I, "onViewDetachedFromWindow");
        }
        B();
        c();
    }

    public void a() {
        ex.V(this.I, "onViewVisibilityChanged");
        C();
    }

    public void b() {
        if (this.B) {
            return;
        }
        ex.V(this.I, "onViewShown");
        this.B = true;
        this.C = System.currentTimeMillis();
        Code();
    }

    public void c() {
        if (this.B) {
            ex.V(this.I, "onViewHidden");
            this.B = false;
            long jCurrentTimeMillis = System.currentTimeMillis() - this.C;
            if (ex.Code()) {
                ex.Code(this.I, "max physical visible area percentage: %d duration: %d", Integer.valueOf(this.S), Long.valueOf(jCurrentTimeMillis));
            }
            Code(jCurrentTimeMillis, this.S);
            this.S = 0;
        }
    }

    public boolean d() {
        return this.B && this.Z.isShown();
    }

    public int e() {
        boolean z10 = this.D && this.Z.isShown() && this.Z.getLocalVisibleRect(this.F);
        int height = this.Z.getHeight() * this.Z.getWidth();
        if (!z10 || height <= 0) {
            return 0;
        }
        return ((this.F.height() * this.F.width()) * 100) / height;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        if (ex.Code()) {
            ex.Code(this.I, "onGlobalLayout");
        }
        C();
    }

    @Override // android.view.ViewTreeObserver.OnScrollChangedListener
    public void onScrollChanged() {
        if (ex.Code()) {
            ex.Code(this.I, "onScrollChanged");
        }
        C();
    }
}
