package com.huawei.openalliance.ad.activity;

import android.annotation.TargetApi;
import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.graphics.Point;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.x;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.msgnotify.NotifyCallback;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.bd;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.views.i;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import org.videolan.libvlc.MediaDiscoverer;

/* JADX INFO: loaded from: classes3.dex */
public class a extends com.huawei.openalliance.ad.activity.c implements NotifyCallback {
    protected static final int B = 16;
    public static final String Code = "huawei.permission.CLICK_STATUSBAR_BROADCAST";
    public static final String I = "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY";
    public static final String V = "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE";
    protected static final int Z = 36;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f13097m = "BaseDialogActivity";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final int f13098n = 40;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static final String f13099o = "android.permission.WRITE_SECURE_SETTINGS";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f13100p = "com.huawei.intent.action.CLICK_STATUSBAR";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static Context f13101r;
    protected int C;
    protected int D;
    protected int F;
    protected int[] L;
    protected int S;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int[] f13102a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected AdContentData f13103b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected PPSBaseDialogContentView f13104c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected PPSBaseDialogContentView f13105d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected PPSBaseDialogContentView f13106e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected ImageView f13107f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected ImageView f13108g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected ImageView f13109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected RelativeLayout f13110i;
    protected View j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected View f13111k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected c f13112l;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f13113q = false;

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.activity.a$a, reason: collision with other inner class name */
    public static class ViewTreeObserverOnGlobalLayoutListenerC0137a implements ViewTreeObserver.OnGlobalLayoutListener {
        private final WeakReference<Context> Code;
        private final int[] I;
        private final WeakReference<View> V;

        public ViewTreeObserverOnGlobalLayoutListenerC0137a(View view, Context context, int[] iArr) {
            this.Code = new WeakReference<>(context);
            this.V = new WeakReference<>(view);
            this.I = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            try {
                View view = this.V.get();
                Context context = this.Code.get();
                if (view != null && context != null && this.I != null) {
                    int[] iArr = new int[2];
                    view.getLocationOnScreen(iArr);
                    int i10 = iArr[0];
                    if (i10 == 0 && iArr[1] == 0) {
                        ex.V(a.f13097m, "anchorView onGlobalLayout newLoc[x,y] =0,0");
                        view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                        return;
                    }
                    int[] iArr2 = this.I;
                    if ((iArr2[0] != i10 || iArr2[1] != iArr[1]) && !a.V(iArr2, iArr)) {
                        view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                        ex.V(a.f13097m, "anchorView location change newLoc[x,y] = " + iArr[0] + "," + iArr[1] + "--oldLoc[x,y] = " + this.I[0] + "," + this.I[1]);
                        com.huawei.openalliance.ad.msgnotify.b.Code(context, "feedback_receive", new Intent("com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE"));
                    }
                }
            } catch (Throwable th2) {
                x.g("onGlobalLayout error:", a.f13097m, th2);
            }
        }
    }

    public static class b implements i {
        WeakReference<a> Code;

        public b(a aVar) {
            this.Code = new WeakReference<>(aVar);
        }

        @Override // com.huawei.openalliance.ad.views.i
        public void Code(int i10) {
            a aVar = this.Code.get();
            if (aVar == null || aVar.f13113q) {
                return;
            }
            ex.V(a.f13097m, "got safePadding: %s", Integer.valueOf(i10));
            aVar.Code(i10);
        }
    }

    public class c extends BroadcastReceiver {
        private c() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                ex.V(a.f13097m, "intent is empty");
                return;
            }
            String action = intent.getAction();
            ex.V(a.f13097m, "FeedbackEventReceiver action = %s", action);
            if ("android.intent.action.CLOSE_SYSTEM_DIALOGS".equals(action) || a.f13100p.equals(action)) {
                a.this.finish();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(int i10) {
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f13106e;
        if (pPSBaseDialogContentView != null) {
            pPSBaseDialogContentView.Code(i10);
        }
        if (this.f13109h != null) {
            this.C += i10;
            c();
        }
        this.f13113q = true;
    }

    private boolean Code(int[] iArr) {
        return iArr == null || iArr.length != 2;
    }

    private void D() {
        if (Build.VERSION.SDK_INT >= 29) {
            this.f13110i.setForceDarkAllowed(false);
        }
    }

    private void F() {
        int i10;
        if (Code(this.L) || Code(this.f13102a)) {
            ex.I(f13097m, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        if (this.L[1] + (this.f13102a[1] >> 1) > (this.F >> 1)) {
            this.f13105d.setVisibility(8);
            this.f13107f.setVisibility(0);
            this.f13108g.setVisibility(8);
            this.f13106e = this.f13104c;
            this.f13109h = this.f13107f;
            int iF = w.f(this);
            if (cl.Code(this).Code(this)) {
                iF = Math.max(iF, cl.Code(this).Code(this.f13110i));
            }
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f13106e.getLayoutParams();
            layoutParams.setMargins(0, iF, 0, 0);
            this.f13106e.setLayoutParams(layoutParams);
            return;
        }
        this.f13104c.setVisibility(8);
        this.f13107f.setVisibility(8);
        this.f13108g.setVisibility(0);
        this.f13106e = this.f13105d;
        this.f13109h = this.f13108g;
        boolean zB = m.B(this);
        boolean z10 = m.C(this) && (1 == (i10 = this.D) || 9 == i10);
        boolean z11 = m.S(this) && m.F(this);
        if (zB || z10 || z11) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f13106e.getLayoutParams();
            layoutParams2.setMargins(0, 0, 0, Math.max(w.V(this, 40.0f), bb.S(this)));
            this.f13106e.setLayoutParams(layoutParams2);
        }
    }

    private void L() {
        try {
            this.f13112l = new c();
            registerReceiver(this.f13112l, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), f13099o, null);
            IntentFilter intentFilter = new IntentFilter(f13100p);
            if (getBaseContext() != null) {
                registerReceiver(this.f13112l, intentFilter, "huawei.permission.CLICK_STATUSBAR_BROADCAST", null);
            }
            com.huawei.openalliance.ad.msgnotify.b.V(this, "feedback_receive", this);
        } catch (Throwable th2) {
            ex.I(f13097m, "registerReceiver error: %s", th2.getClass().getSimpleName());
        }
    }

    private void S() {
        int iHeight;
        if (Build.VERSION.SDK_INT >= 30) {
            this.S = getWindowManager().getCurrentWindowMetrics().getBounds().width();
            iHeight = getWindowManager().getCurrentWindowMetrics().getBounds().height();
        } else {
            Point point = new Point();
            getWindowManager().getDefaultDisplay().getSize(point);
            this.S = point.x;
            iHeight = point.y;
        }
        this.F = iHeight;
        ex.Code(f13097m, "initDevicesInfo screenWidth: %s, screenHeight: %s", Integer.valueOf(this.S), Integer.valueOf(this.F));
        this.D = bb.c(this);
        this.C = w.V(this, 22.0f);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static boolean V(int[] iArr, int[] iArr2) {
        int iMax = Math.max(w.f(f13101r), bb.S(f13101r));
        return Math.abs(iArr[0] - iArr2[0]) <= iMax && Math.abs(iArr[1] - iArr2[1]) <= iMax;
    }

    private void a() {
        try {
            c cVar = this.f13112l;
            if (cVar != null) {
                unregisterReceiver(cVar);
            }
            com.huawei.openalliance.ad.msgnotify.b.V(this, "feedback_receive");
        } catch (Throwable th2) {
            ex.I(f13097m, "unRegisterFeedbackReceiver: %s", th2.getClass().getSimpleName());
        }
    }

    private void b() {
        if (Code(this.L) || Code(this.f13102a)) {
            ex.I(f13097m, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        ViewGroup.LayoutParams layoutParams = this.j.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            int[] iArr = this.L;
            layoutParams2.width = iArr[0];
            layoutParams2.height = iArr[1];
            this.j.setLayoutParams(layoutParams2);
        }
        ViewGroup.LayoutParams layoutParams3 = this.f13111k.getLayoutParams();
        if (layoutParams3 instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) layoutParams3;
            int[] iArr2 = this.f13102a;
            layoutParams4.width = iArr2[0];
            layoutParams4.height = iArr2[1];
            this.f13111k.setLayoutParams(layoutParams4);
        }
    }

    private void c() {
        if (Code(this.L) || Code(this.f13102a)) {
            ex.I(f13097m, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        int iV = w.V(this, 36.0f);
        int i10 = this.C;
        int i11 = (this.S - i10) - iV;
        int i12 = (this.L[0] + (this.f13102a[0] >> 1)) - (iV >> 1);
        if (i12 >= i10) {
            i10 = i12;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (bb.I()) {
            this.f13109h.setX(-i11);
        } else {
            this.f13109h.setX(i11);
        }
    }

    @TargetApi(19)
    private void d() {
        Window window = getWindow();
        window.getDecorView().setSystemUiVisibility(MediaDiscoverer.Event.Started);
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(0);
    }

    public boolean B() {
        try {
            this.L = getIntent().getIntArrayExtra("anchor_location");
            this.f13102a = getIntent().getIntArrayExtra("anchor_size");
            if (!Code(this.L) && !Code(this.f13102a)) {
                if (bb.I()) {
                    int[] iArr = this.L;
                    int i10 = (this.S - iArr[0]) - this.f13102a[0];
                    iArr[0] = i10;
                    ex.V(f13097m, "rtl mAnchorViewLoc[x,y]= %d, %d", Integer.valueOf(i10), Integer.valueOf(this.L[1]));
                }
                if (Build.VERSION.SDK_INT >= 24 && bb.Code((Activity) this)) {
                    int iE = bb.e(this);
                    int[] iArr2 = this.L;
                    iArr2[1] = iArr2[1] - iE;
                    ex.Code(f13097m, "windowing mode is freeform");
                    ex.Code(f13097m, "initDevicesInfo dragBarHeight: %s", Integer.valueOf(iE));
                }
                return true;
            }
            ex.I(f13097m, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return false;
        } catch (Throwable th2) {
            ex.I(f13097m, "getIntentExtra error: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    public void C() {
        int iV;
        ex.V(f13097m, "getRealOrientation orientation %s", Integer.valueOf(this.D));
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f13106e.getLayoutParams();
        int iAbs = Math.abs((int) this.f13109h.getX());
        int iV2 = w.V(this, 36.0f);
        int i10 = (iV2 >> 1) + iAbs;
        double d10 = ((double) iV2) * 0.5d;
        int viewWidthPercent = (int) ((((double) ((1.0f - this.f13106e.getViewWidthPercent()) * this.S)) * 0.5d) + ((double) w.V(this, 16.0f)) + d10);
        int viewWidthPercent2 = (int) (((((((double) this.f13106e.getViewWidthPercent()) * 0.5d) + 0.5d) * ((double) this.S)) - ((double) w.V(this, 16.0f))) - d10);
        ex.Code(f13097m, "locationX: %s, locationX2: %s", Integer.valueOf(viewWidthPercent), Integer.valueOf(viewWidthPercent2));
        ex.Code(f13097m, "curImgX: %s, curImgWidth: %s, curImgCenter: %s", Integer.valueOf(iAbs), Integer.valueOf(iV2), Integer.valueOf(i10));
        int i11 = this.D;
        if (1 != i11 && 9 != i11) {
            layoutParams.removeRule(14);
            this.f13106e.setLayoutParams(layoutParams);
            int i12 = this.S;
            if (i10 >= i12 / 3) {
                iV = i10 < (i12 * 2) / 3 ? i10 - (this.f13106e.getViewWith() >> 1) : (w.V(this, 16.0f) + (iAbs + iV2)) - this.f13106e.getViewWith();
            }
            this.f13106e.setPaddingStart(iV);
            bb.Code(this, new b(this));
        }
        if (i10 < viewWidthPercent) {
            ex.Code(f13097m, "curImgCenter < locationX");
            layoutParams.removeRule(14);
            this.f13106e.setLayoutParams(layoutParams);
        } else if (i10 > viewWidthPercent2) {
            ex.Code(f13097m, "curImgCenter > locationX2");
            layoutParams.removeRule(14);
            this.f13106e.setLayoutParams(layoutParams);
            this.f13106e.setPaddingStart((w.V(this, 16.0f) + (iAbs + iV2)) - this.f13106e.getViewWith());
        } else {
            ex.Code(f13097m, "locationX =< curImgCenter =< locationX2");
            layoutParams.addRule(14);
            this.f13106e.setLayoutParams(layoutParams);
        }
        bb.Code(this, new b(this));
        iV = iAbs - w.V(this, 16.0f);
        this.f13106e.setPaddingStart(iV);
        bb.Code(this, new b(this));
    }

    public void Code() {
    }

    public void I() {
    }

    public int V() {
        return 0;
    }

    public void Z() {
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void finish() {
        super.finish();
        overridePendingTransition(0, 0);
        ex.V(f13097m, "finish");
        RelativeLayout relativeLayout = this.f13110i;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(4);
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        finish();
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
            requestWindowFeature(1);
            setContentView(V());
            f13101r = getApplicationContext();
            S();
            if (!B()) {
                ex.I(f13097m, "getIntentExtra return false");
                Z();
                finish();
                return;
            }
            d();
            getWindow().addFlags(134217728);
            Code();
            D();
            L();
            F();
            b();
            c();
            I();
        } catch (Throwable th2) {
            ex.I(f13097m, "onCreate ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        a();
    }

    @Override // com.huawei.openalliance.ad.msgnotify.NotifyCallback
    public void onMessageNotify(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            ex.V(f13097m, "msgName or msgData is empty!");
            return;
        }
        ex.Code(f13097m, "onMessageNotify msgName:%s", str);
        try {
            String action = intent.getAction();
            ex.V(f13097m, "FeedbackEventReceiver action = %s", action);
            if (!"com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE".equals(action) && !"com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY".equals(action)) {
                return;
            }
            bd.Code(new Runnable() { // from class: com.huawei.openalliance.ad.activity.a.1
                @Override // java.lang.Runnable
                public void run() {
                    ex.V(a.f13097m, "anchor point changed, do finish.");
                    a.this.finish();
                }
            });
        } catch (Throwable th2) {
            x.g("error: ", f13097m, th2);
        }
    }
}
