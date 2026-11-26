package com.huawei.openalliance.ad.ppskit.activity;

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
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.ppskit.views.n;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import org.videolan.libvlc.MediaDiscoverer;

/* JADX INFO: loaded from: classes3.dex */
public class BaseDialogActivity extends PPSBaseActivity implements com.huawei.openalliance.ad.ppskit.msgnotify.b {
    private static final String A = "android.permission.WRITE_SECURE_SETTINGS";
    private static final String B = "com.huawei.intent.action.CLICK_STATUSBAR";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f13588a = "huawei.permission.CLICK_STATUSBAR_BROADCAST";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f13589b = "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected static final int f13590c = 36;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected static final int f13591d = 16;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected static final int f13592e = 2;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f13593w = "BaseDialogActivity";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final int f13594z = 40;
    private boolean C = false;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected int f13595f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected int f13596g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected int f13597h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected int f13598i;
    protected int[] j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected int[] f13599k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected ContentRecord f13600l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected PPSBaseDialogContentView f13601m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected PPSBaseDialogContentView f13602n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected PPSBaseDialogContentView f13603o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected ImageView f13604p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    protected ImageView f13605q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    protected ImageView f13606r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    protected RelativeLayout f13607s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    protected View f13608t;
    protected View u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    protected a f13609v;

    public class a extends BroadcastReceiver {
        private a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent == null) {
                lw.b(BaseDialogActivity.f13593w, "intent is empty");
                return;
            }
            String action = intent.getAction();
            lw.b(BaseDialogActivity.f13593w, "FeedbackEventReceiver action = %s", action);
            if ("android.intent.action.CLOSE_SYSTEM_DIALOGS".equals(action) || BaseDialogActivity.B.equals(action) || "com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE".equals(action)) {
                BaseDialogActivity.this.finish();
            }
        }
    }

    public static class b implements ViewTreeObserver.OnGlobalLayoutListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final WeakReference<Context> f13612a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final WeakReference<View> f13613b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private final int[] f13614c;

        public b(View view, Context context, int[] iArr) {
            this.f13612a = new WeakReference<>(context);
            this.f13613b = new WeakReference<>(view);
            this.f13614c = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public void onGlobalLayout() {
            try {
                View view = this.f13613b.get();
                Context context = this.f13612a.get();
                if (view != null && context != null && this.f13614c != null) {
                    int[] iArr = new int[2];
                    view.getLocationOnScreen(iArr);
                    int i10 = iArr[0];
                    if (i10 == 0 && iArr[1] == 0) {
                        lw.b(BaseDialogActivity.f13593w, "anchorView onGlobalLayout newLoc[x,y] =0,0");
                        view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                        return;
                    }
                    int[] iArr2 = this.f13614c;
                    if (iArr2[0] == i10 && iArr2[1] == iArr[1]) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    lw.b(BaseDialogActivity.f13593w, "anchorView location change newLoc[x,y] = " + iArr[0] + "," + iArr[1] + "--oldLoc[x,y] = " + this.f13614c[0] + "," + this.f13614c[1]);
                    Intent intent = new Intent("com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE");
                    if (ay.b(context)) {
                        context.sendBroadcast(intent);
                    } else {
                        intent.putExtra("feedback_receive", true);
                        com.huawei.openalliance.ad.ppskit.msgnotify.c.a(context, context.getPackageName(), "feedback_receive", intent);
                    }
                }
            } catch (Throwable th2) {
                q.e("onGlobalLayout error:", BaseDialogActivity.f13593w, th2);
            }
        }
    }

    public static class c implements n {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        WeakReference<BaseDialogActivity> f13615a;

        public c(BaseDialogActivity baseDialogActivity) {
            this.f13615a = new WeakReference<>(baseDialogActivity);
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.n
        public void a(int i10) {
            BaseDialogActivity baseDialogActivity = this.f13615a.get();
            if (baseDialogActivity == null || baseDialogActivity.C) {
                return;
            }
            lw.b(BaseDialogActivity.f13593w, "got safePadding: %s", Integer.valueOf(i10));
            baseDialogActivity.a(i10);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10) {
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f13603o;
        if (pPSBaseDialogContentView != null) {
            pPSBaseDialogContentView.a(i10);
        }
        if (this.f13606r != null) {
            this.f13595f += i10;
            g();
        }
        this.C = true;
    }

    private boolean a(int[] iArr) {
        return iArr == null || iArr.length != 2;
    }

    private void i() {
        int iHeight;
        if (Build.VERSION.SDK_INT >= 30) {
            this.f13596g = getWindowManager().getCurrentWindowMetrics().getBounds().width();
            iHeight = getWindowManager().getCurrentWindowMetrics().getBounds().height();
        } else {
            Point point = new Point();
            getWindowManager().getDefaultDisplay().getSize(point);
            this.f13596g = point.x;
            iHeight = point.y;
        }
        this.f13597h = iHeight;
        lw.a(f13593w, "initDevicesInfo screenWidth: %s, screenHeight: %s", Integer.valueOf(this.f13596g), Integer.valueOf(this.f13597h));
        this.f13598i = dh.y(this);
        this.f13595f = ay.a(this, 22.0f);
    }

    private void j() {
        int i10;
        if (a(this.j) || a(this.f13599k)) {
            lw.c(f13593w, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        if (this.j[1] + (this.f13599k[1] >> 1) > (this.f13597h >> 1)) {
            this.f13602n.setVisibility(8);
            this.f13604p.setVisibility(0);
            this.f13605q.setVisibility(8);
            this.f13603o = this.f13601m;
            this.f13606r = this.f13604p;
            int iA = ay.a(this);
            if (s.a(this).a(this)) {
                iA = Math.max(iA, s.a(this).a(this.f13607s));
            }
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f13603o.getLayoutParams();
            layoutParams.setMargins(0, iA, 0, 0);
            this.f13603o.setLayoutParams(layoutParams);
            return;
        }
        this.f13601m.setVisibility(8);
        this.f13604p.setVisibility(8);
        this.f13605q.setVisibility(0);
        this.f13603o = this.f13602n;
        this.f13606r = this.f13605q;
        boolean zL = ah.l(this);
        boolean z10 = ah.k(this) && (1 == (i10 = this.f13598i) || 9 == i10);
        boolean z11 = ah.m(this) && ah.n(this);
        if (zL || z10 || z11) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) this.f13603o.getLayoutParams();
            layoutParams2.setMargins(0, 0, 0, Math.max(ay.a(this, 40.0f), dh.M(this)));
            this.f13603o.setLayoutParams(layoutParams2);
        }
    }

    private void k() {
        if (Build.VERSION.SDK_INT >= 29) {
            this.f13607s.setForceDarkAllowed(false);
        }
    }

    private void l() {
        try {
            this.f13609v = new a();
            registerReceiver(this.f13609v, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), A, null);
            IntentFilter intentFilter = new IntentFilter(B);
            if (getBaseContext() != null) {
                registerReceiver(this.f13609v, intentFilter, "huawei.permission.CLICK_STATUSBAR_BROADCAST", null);
            }
            com.huawei.openalliance.ad.ppskit.msgnotify.c.a(this, "feedback_receive", this);
        } catch (Throwable th2) {
            lw.c(f13593w, "registerReceiver error: %s", th2.getClass().getSimpleName());
        }
    }

    private void m() {
        try {
            a aVar = this.f13609v;
            if (aVar != null) {
                unregisterReceiver(aVar);
            }
            com.huawei.openalliance.ad.ppskit.msgnotify.c.a(this, "feedback_receive");
        } catch (Throwable th2) {
            lw.c(f13593w, "unRegisterFeedbackReceiver: %s", th2.getClass().getSimpleName());
        }
    }

    private void p() {
        if (a(this.j) || a(this.f13599k)) {
            lw.c(f13593w, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        ViewGroup.LayoutParams layoutParams = this.f13608t.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            int[] iArr = this.j;
            layoutParams2.width = iArr[0];
            layoutParams2.height = iArr[1];
            this.f13608t.setLayoutParams(layoutParams2);
        }
        ViewGroup.LayoutParams layoutParams3 = this.u.getLayoutParams();
        if (layoutParams3 instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) layoutParams3;
            int[] iArr2 = this.f13599k;
            layoutParams4.width = iArr2[0];
            layoutParams4.height = iArr2[1];
            this.u.setLayoutParams(layoutParams4);
        }
    }

    @TargetApi(19)
    private void q() {
        Window window = getWindow();
        window.getDecorView().setSystemUiVisibility(MediaDiscoverer.Event.Started);
        window.addFlags(Integer.MIN_VALUE);
        window.setStatusBarColor(0);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.msgnotify.b
    public void a(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            lw.b(f13593w, "msgName or msgData is empty!");
            return;
        }
        lw.a(f13593w, "onMessageNotify msgName:%s", str);
        try {
            String action = intent.getAction();
            lw.b(f13593w, "FeedbackEventReceiver action = %s", action);
            if ("com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE".equals(action)) {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity.1
                    @Override // java.lang.Runnable
                    public void run() {
                        BaseDialogActivity.this.finish();
                    }
                });
            }
        } catch (Throwable th2) {
            q.e("error: ", f13593w, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13593w;
    }

    public int d() {
        return 0;
    }

    public void d_() {
    }

    public void e() {
    }

    public boolean e_() {
        try {
            SafeIntent safeIntent = new SafeIntent(getIntent());
            this.j = safeIntent.getIntArrayExtra("anchor_location");
            this.f13599k = safeIntent.getIntArrayExtra("anchor_size");
            if (!a(this.j) && !a(this.f13599k)) {
                if (dh.c()) {
                    int[] iArr = this.j;
                    int i10 = (this.f13596g - iArr[0]) - this.f13599k[0];
                    iArr[0] = i10;
                    lw.b(f13593w, "rtl mAnchorViewLoc[x,y]= %d, %d", Integer.valueOf(i10), Integer.valueOf(this.j[1]));
                }
                if (dh.d((Activity) this)) {
                    int iL = dh.L(this);
                    int[] iArr2 = this.j;
                    iArr2[1] = iArr2[1] - iL;
                    lw.a(f13593w, "windowing mode is freeform");
                    lw.a(f13593w, "initDevicesInfo dragBarHeight: %s", Integer.valueOf(iL));
                }
                return true;
            }
            lw.c(f13593w, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return false;
        } catch (Throwable th2) {
            lw.c(f13593w, "getIntentExtra error: %s", th2.getClass().getSimpleName());
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void finish() {
        super.finish();
        lw.b(f13593w, "finish");
        overridePendingTransition(0, 0);
        RelativeLayout relativeLayout = this.f13607s;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(4);
        }
    }

    public void g() {
        if (a(this.j) || a(this.f13599k)) {
            lw.c(f13593w, "mAnchorViewLoc or mAnchorViewSize is unavailable");
            return;
        }
        int iA = ay.a(this, 36.0f);
        int i10 = this.f13595f;
        int i11 = (this.f13596g - i10) - iA;
        int i12 = (this.j[0] + (this.f13599k[0] >> 1)) - (iA >> 1);
        if (i12 >= i10) {
            i10 = i12;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (dh.c()) {
            this.f13606r.setX(-i11);
        } else {
            this.f13606r.setX(i11);
        }
    }

    public void h() {
        int iA;
        lw.b(f13593w, "getRealOrientation orientation %s", Integer.valueOf(this.f13598i));
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) this.f13603o.getLayoutParams();
        int iAbs = Math.abs((int) this.f13606r.getX());
        int iA2 = ay.a(this, 36.0f);
        int i10 = (iA2 >> 1) + iAbs;
        double d10 = ((double) iA2) * 0.5d;
        int viewWidthPercent = (int) ((((double) ((1.0f - this.f13603o.getViewWidthPercent()) * this.f13596g)) * 0.5d) + ((double) ay.a(this, 16.0f)) + d10);
        int viewWidthPercent2 = (int) (((((((double) this.f13603o.getViewWidthPercent()) * 0.5d) + 0.5d) * ((double) this.f13596g)) - ((double) ay.a(this, 16.0f))) - d10);
        lw.a(f13593w, "locationX: %s, locationX2: %s", Integer.valueOf(viewWidthPercent), Integer.valueOf(viewWidthPercent2));
        lw.a(f13593w, "curImgX: %s, curImgWidth: %s, curImgCenter: %s", Integer.valueOf(iAbs), Integer.valueOf(iA2), Integer.valueOf(i10));
        int i11 = this.f13598i;
        if (1 != i11 && 9 != i11) {
            layoutParams.removeRule(14);
            this.f13603o.setLayoutParams(layoutParams);
            int i12 = this.f13596g;
            if (i10 >= i12 / 3) {
                iA = i10 < (i12 * 2) / 3 ? i10 - (this.f13603o.getViewWith() >> 1) : (ay.a(this, 16.0f) + (iAbs + iA2)) - this.f13603o.getViewWith();
            }
            this.f13603o.setPaddingStart(iA);
            dh.a(this, new c(this));
        }
        if (i10 < viewWidthPercent) {
            lw.a(f13593w, "curImgCenter < locationX");
            layoutParams.removeRule(14);
            this.f13603o.setLayoutParams(layoutParams);
        } else if (i10 > viewWidthPercent2) {
            lw.a(f13593w, "curImgCenter > locationX2");
            layoutParams.removeRule(14);
            this.f13603o.setLayoutParams(layoutParams);
            this.f13603o.setPaddingStart((ay.a(this, 16.0f) + (iAbs + iA2)) - this.f13603o.getViewWith());
        } else {
            lw.a(f13593w, "locationX =< curImgCenter =< locationX2");
            layoutParams.addRule(14);
            this.f13603o.setLayoutParams(layoutParams);
        }
        dh.a(this, new c(this));
        iA = iAbs - ay.a(this, 16.0f);
        this.f13603o.setPaddingStart(iA);
        dh.a(this, new c(this));
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        lw.b(f13593w, "onConfigurationChanged");
        super.onConfigurationChanged(configuration);
        finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        try {
            super.onCreate(bundle);
            requestWindowFeature(1);
            setContentView(d());
            i();
            if (!e_()) {
                lw.c(f13593w, "getIntentExtra return false");
                finish();
                return;
            }
            q();
            getWindow().addFlags(134217728);
            d_();
            k();
            l();
            j();
            p();
            g();
            e();
        } catch (Throwable th2) {
            lw.c(f13593w, "onCreate ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        m();
    }
}
