package com.huawei.openalliance.ad.ppskit.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.aj;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo;
import com.huawei.openalliance.ad.ppskit.inter.listeners.e;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.r;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.sv;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bc;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.y;
import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import com.huawei.openalliance.ad.ppskit.views.c;
import com.huawei.openalliance.ad.ppskit.views.d;
import com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollWebView;
import java.util.concurrent.Callable;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class LandingDetailsActivity extends PPSBaseActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13647a = "LandingDetailActivity";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f13648b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f13649c = 24;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final float f13650d = 0.72f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final float f13651e = 0.74f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final float f13652f = 1.0f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final float f13653g = 0.84f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private RelativeLayout f13654h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private AppDownloadButton f13655i;
    private PPSWebView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ImageView f13656k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private aj f13657l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ContentRecord f13658m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f13659n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private MaterialClickInfo f13660o;

    private void a(float f10, float f11, boolean z10) {
        RelativeLayout.LayoutParams layoutParams;
        RelativeLayout relativeLayout = this.f13654h;
        if (relativeLayout == null || (layoutParams = (RelativeLayout.LayoutParams) relativeLayout.getLayoutParams()) == null) {
            return;
        }
        int iC = z10 ? Cdo.c(this) : Cdo.c(this) + ay.a(this);
        layoutParams.width = (int) (Cdo.b(this) * f10);
        layoutParams.height = (int) (iC * f11);
        this.f13654h.setLayoutParams(layoutParams);
    }

    private static void a(Context context, SafeIntent safeIntent) {
        try {
            safeIntent.setFlags(65536);
            if (!(context instanceof Activity)) {
                safeIntent.addFlags(268435456);
            }
            dh.a(context, safeIntent);
        } catch (Throwable th2) {
            lw.d(f13647a, "start landing detail Activity error: %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(Context context, ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        lw.b(f13647a, "start landing detail activity start.");
        SafeIntent safeIntent = new SafeIntent(new Intent(context, (Class<?>) LandingDetailsActivity.class));
        safeIntent.putExtra("content_id", contentRecord.h());
        safeIntent.putExtra("show_id", contentRecord.f());
        safeIntent.putExtra("unique_id", contentRecord.X());
        safeIntent.putExtra("slotid", contentRecord.g());
        safeIntent.putExtra("request_id", contentRecord.ak());
        safeIntent.putExtra("apiVer", contentRecord.aV());
        safeIntent.putExtra("caller_package_name", contentRecord.ac());
        safeIntent.putExtra("templateId", contentRecord.aU());
        a(context, safeIntent);
    }

    private void g() {
        try {
            int iQ = dh.q(this);
            ViewGroup viewGroup = (ViewGroup) findViewById(R.id.app_download_container);
            viewGroup.setPadding(viewGroup.getPaddingLeft(), viewGroup.getPaddingTop(), viewGroup.getPaddingRight(), iQ);
            ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
            layoutParams.height += iQ;
            viewGroup.setLayoutParams(layoutParams);
        } catch (Throwable th2) {
            lw.c(f13647a, "setBottomPandding err: %s", th2.getClass().getSimpleName());
        }
    }

    private void h() {
        AppInfo appInfoP;
        if (this.f13658m == null) {
            lw.b(f13647a, "landing detail activity init intent.");
            SafeIntent safeIntent = new SafeIntent(getIntent());
            final String stringExtra = safeIntent.getStringExtra("content_id");
            final String stringExtra2 = safeIntent.getStringExtra("templateId");
            final String stringExtra3 = safeIntent.getStringExtra("slotid");
            final int intExtra = safeIntent.getIntExtra("apiVer", -1);
            String stringExtra4 = safeIntent.getStringExtra("show_id");
            String stringExtra5 = safeIntent.getStringExtra("caller_package_name");
            String stringExtra6 = safeIntent.getStringExtra("request_id");
            if (de.a(stringExtra5)) {
                stringExtra5 = c();
            }
            final String str = stringExtra5;
            if (safeIntent.hasExtra("unique_id")) {
                this.f13659n = safeIntent.getStringExtra("unique_id");
            }
            ContentRecord contentRecord = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.1
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public ContentRecord call() {
                    return r.a(LandingDetailsActivity.this, str, stringExtra, stringExtra2, stringExtra3, intExtra);
                }
            });
            this.f13658m = contentRecord;
            if (contentRecord == null) {
                lw.b(f13647a, "record is null");
                finish();
                return;
            }
            if (!TextUtils.isEmpty(stringExtra4)) {
                lw.a(f13647a, "updateShowId: %s", stringExtra4);
                this.f13658m.c(stringExtra4);
                long jA = de.a(stringExtra4, -111111L);
                if (this.f13658m.aR() == 0 && -111111 != jA) {
                    this.f13658m.g(jA);
                }
            }
            if (!TextUtils.isEmpty(this.f13659n) && (appInfoP = this.f13658m.P()) != null) {
                appInfoP.s(this.f13659n);
                this.f13658m.a(appInfoP);
            }
            if (TextUtils.isEmpty(stringExtra6)) {
                return;
            }
            this.f13658m.C(stringExtra6);
        }
    }

    private void i() {
        this.f13757x = (ViewGroup) findViewById(R.id.landing_activity_root);
        this.f13654h = (RelativeLayout) findViewById(R.id.landing_detail_parent);
        this.j = (PPSWebView) findViewById(R.id.landing_details_webView);
        this.f13656k = (ImageView) findViewById(R.id.landing_close_image_view);
        AppDownloadButton appDownloadButton = (AppDownloadButton) findViewById(R.id.app_download_btn);
        this.f13655i = appDownloadButton;
        if (appDownloadButton != null) {
            appDownloadButton.setSource(5);
            this.f13655i.setContentRecord(this.f13658m);
            this.f13655i.setCallerPackageName(this.f13658m.ac());
        }
        this.f13757x.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LandingDetailsActivity.this.finish();
            }
        });
        this.f13656k.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.LandingDetailsActivity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                LandingDetailsActivity.this.finish();
            }
        });
        g();
    }

    private void j() {
        this.j.setAdLandingPageData(this.f13658m);
        sv webDetailPresenter = this.j.getWebDetailPresenter();
        if (webDetailPresenter != null) {
            webDetailPresenter.a((e) null);
        }
        this.j.a(this.f13658m.P().O());
    }

    private void k() {
        AppDownloadButton appDownloadButton;
        com.huawei.openalliance.ad.ppskit.views.a cVar;
        if (this.f13655i == null) {
            lw.b(f13647a, "appDownloadButton is null.");
            return;
        }
        aj ajVarA = s.a(this);
        this.f13657l = ajVarA;
        if (ajVarA.f()) {
            appDownloadButton = this.f13655i;
            cVar = new d(this);
        } else {
            appDownloadButton = this.f13655i;
            cVar = new c(this);
        }
        appDownloadButton.setAppDownloadButtonStyle(cVar);
        this.f13655i.setFixedWidth(false);
        l();
    }

    private void l() {
        Resources resources;
        int i10;
        if (ah.l(this)) {
            a(f13650d, f13651e, false);
            resources = getResources();
            i10 = R.dimen.hiad_274_dp;
        } else if (ah.m(this) && ah.n(this)) {
            a(f13650d, f13651e, true);
            resources = getResources();
            i10 = R.dimen.hiad_228_dp;
        } else {
            a(1.0f, f13653g, false);
            resources = getResources();
            i10 = R.dimen.hiad_200_dp;
        }
        int dimensionPixelSize = resources.getDimensionPixelSize(i10);
        AppDownloadButton appDownloadButton = this.f13655i;
        if (appDownloadButton == null || dimensionPixelSize <= 0) {
            return;
        }
        appDownloadButton.setMinWidth(dimensionPixelSize);
        this.f13655i.setMaxWidth(dimensionPixelSize);
    }

    private void m() {
        ContentRecord contentRecord = this.f13658m;
        if (contentRecord == null) {
            lw.b(f13647a, "configJsInterface content record is null.");
        } else {
            this.j.a(new bc(this, contentRecord.P()), aw.dV);
        }
    }

    private void p() {
        PPSWebView pPSWebView = this.j;
        if (pPSWebView == null) {
            lw.b(f13647a, "set force dark ppsWebView is null.");
            return;
        }
        WebView webView = pPSWebView.getWebView();
        if (webView == null) {
            lw.b(f13647a, "set force dark webView is null.");
            this.j.setVisibility(8);
            findViewById(R.id.landing_load_fail_view).setVisibility(0);
            return;
        }
        webView.setLayerType(1, null);
        webView.setBackgroundColor(getResources().getColor(R.color.hiad_landing_details_btn_bg));
        webView.setVerticalScrollBarEnabled(false);
        this.j.getSettings().setDomStorageEnabled(true);
        if (webView instanceof LinkScrollWebView) {
            float fA = ay.a(this, 24.0f);
            float[] fArr = {fA, fA, fA, fA, 0.0f, 0.0f, 0.0f, 0.0f};
            LinkScrollWebView linkScrollWebView = (LinkScrollWebView) webView;
            linkScrollWebView.setRadiusArray(fArr);
            linkScrollWebView.setSupportWebViewRadius(true);
        }
        if (Build.VERSION.SDK_INT >= 29) {
            WebSettings settings = webView.getSettings();
            if (32 == (getResources().getConfiguration().uiMode & 48)) {
                settings.setForceDark(2);
            } else {
                settings.setForceDark(0);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        int i10;
        lw.b(f13647a, "initLayout start.");
        if (ah.l(this)) {
            i10 = R.layout.hiad_interstitial_landing_details;
        } else {
            i10 = (ah.m(this) && ah.n(this)) ? R.layout.hiad_interstitial_foldable_landing_details : R.layout.hiad_activity_landing_details;
        }
        setContentView(i10);
        h();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return LandingDetailsActivity.class.getName();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void b_() {
        ViewGroup viewGroup = this.f13757x;
        if (viewGroup != null) {
            ((ViewGroup) viewGroup.getParent()).removeView(this.f13757x);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void c_() {
        lw.b(f13647a, "onCreate()");
        ContentRecord contentRecord = this.f13658m;
        if (contentRecord == null || contentRecord.P() == null || TextUtils.isEmpty(this.f13658m.P().O())) {
            lw.b(f13647a, "landing detail activity contentRecord is null.");
            finish();
            return;
        }
        i();
        k();
        dh.R(this);
        p();
        m();
        j();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        ViewGroup viewGroup;
        ViewGroup viewGroup2;
        try {
            int iA = y.a(motionEvent);
            if (iA == 0 && (viewGroup2 = this.f13757x) != null) {
                MaterialClickInfo materialClickInfoA = y.a(viewGroup2, motionEvent);
                this.f13660o = materialClickInfoA;
                AppDownloadButton appDownloadButton = this.f13655i;
                if (appDownloadButton != null) {
                    appDownloadButton.setClickInfo(materialClickInfoA);
                }
            }
            if (1 == iA && (viewGroup = this.f13757x) != null) {
                y.a(viewGroup, motionEvent, null, this.f13660o);
                AppDownloadButton appDownloadButton2 = this.f13655i;
                if (appDownloadButton2 != null) {
                    appDownloadButton2.setClickInfo(this.f13660o);
                }
            }
        } catch (Throwable th2) {
            lw.c(f13647a, "dispatchTouchEvent exception : %s", th2.getClass().getSimpleName());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void f() {
        this.f13658m = null;
        this.f13655i = null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void finish() {
        lw.b(f13647a, "landing detail activity is finish.");
        ViewGroup viewGroup = this.f13757x;
        if (viewGroup != null) {
            viewGroup.setBackgroundColor(getResources().getColor(R.color.hiad_0_percent_black));
        }
        super.finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        lw.b(f13647a, "onConfigurationChanged.");
        l();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            lw.b(f13647a, "onCreate start.");
            h();
            c_();
        } catch (Throwable th2) {
            lw.c(f13647a, "onCreate ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        this.f13658m = null;
        PPSWebView pPSWebView = this.j;
        if (pPSWebView != null) {
            pPSWebView.k();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        lw.b(f13647a, "onNewIntent");
        super.onNewIntent(intent);
    }
}
