package com.huawei.openalliance.ad.ppskit.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.openalliance.ad.ppskit.constant.cn;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.listeners.c;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.at;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView;
import java.util.concurrent.Callable;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class InterstitialAdActivity extends PPSBaseActivity implements c, PPSInterstitialView.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13634a = "InterstitialActivity";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f13635b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f13636c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ContentRecord f13637d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private String f13638e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private String f13639f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSInterstitialView f13640g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private int f13641h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private String f13642i;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f13646a;

        public a(Context context) {
            this.f13646a = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (at.a()) {
                lw.b("InterstitialAdActivity", "init abilitySDK retCode is %s", Integer.valueOf(KitSdkManager.getInstance().initSync(this.f13646a)));
            }
        }
    }

    private void a(int i10, int i11, int i12) {
        Intent intent = new Intent(cn.f14543a);
        intent.setPackage(this.f13639f);
        intent.putExtra(cn.f14544b, i10);
        if (i10 == 6) {
            intent.putExtra(cn.f14545c, i11);
            intent.putExtra(cn.f14546d, i12);
        }
        if (ay.b(this)) {
            sendBroadcast(intent);
        } else {
            com.huawei.openalliance.ad.ppskit.msgnotify.c.a(this, this.f13639f, "interstitial_status_receive", intent);
        }
    }

    private void a(Context context) {
        r.b(new a(context.getApplicationContext()));
    }

    private void p() {
        this.f13640g = (PPSInterstitialView) findViewById(this.f13641h == 1 ? R.id.pps_interstitial_view_half : R.id.pps_interstitial_view);
        this.f13640g.a(this.f13637d, this.f13639f, getResources().getConfiguration().orientation, this.f13638e);
        this.f13640g.setOnCloseListener(this);
        this.f13640g.a((c) this);
        h();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        int i10;
        this.f13639f = c();
        int iBi = af.a(this).bi(this.f13639f);
        this.f13641h = iBi;
        if (iBi != 1 && iBi != 0) {
            this.f13641h = s.a(this).c() ? 1 : 0;
        }
        lw.a(b(), "iteAdFs %s", Integer.valueOf(this.f13641h));
        if (this.f13641h == 1) {
            setContentView(R.layout.hiad_activity_interstitial_half);
            i10 = R.id.hiad_interstitial_half_layout;
        } else {
            setContentView(R.layout.hiad_activity_interstitial);
            i10 = R.id.hiad_interstitial_layout;
        }
        this.f13757x = (ViewGroup) findViewById(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void a(int i10, int i11) {
        a(1, i10, i11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return "InterstitialAdActivity";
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
        this.f13639f = c();
        int iBi = af.a(this).bi(this.f13639f);
        this.f13641h = iBi;
        if (iBi != 1 && iBi != 0) {
            this.f13641h = s.a(this).c() ? 1 : 0;
        }
        Window window = getWindow();
        try {
            if (this.f13641h == 0) {
                window.getDecorView().setBackground(getResources().getDrawable(R.color.hiad_black));
                window.getDecorView().setSystemUiVisibility(getWindow().getDecorView().getSystemUiVisibility() & (-17));
            } else {
                window.getDecorView().setBackground(getResources().getDrawable(R.color.hiad_80_percent_white));
            }
            if (Build.VERSION.SDK_INT >= 28) {
                WindowManager.LayoutParams attributes = getWindow().getAttributes();
                attributes.layoutInDisplayCutoutMode = 1;
                window.setAttributes(attributes);
            }
        } catch (Throwable th2) {
            lw.b(b(), "interstitial adapterONotch error ".concat(th2.getClass().getSimpleName()));
        }
        try {
            final Intent intent = getIntent();
            if (intent == null) {
                lw.b(b(), "intent is null");
            } else {
                final String stringExtra = intent.getStringExtra("content_id");
                String stringExtra2 = intent.getStringExtra("request_id");
                String stringExtra3 = intent.getStringExtra("show_id");
                String stringExtra4 = intent.getStringExtra("custom_data_key");
                String stringExtra5 = intent.getStringExtra("user_id_key");
                this.f13638e = intent.getStringExtra("sdk_version");
                if (intent.hasExtra("unique_id")) {
                    this.f13642i = getIntent().getStringExtra("unique_id");
                }
                ContentRecord contentRecord = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.InterstitialAdActivity.1
                    @Override // java.util.concurrent.Callable
                    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                    public ContentRecord call() {
                        InterstitialAdActivity interstitialAdActivity = InterstitialAdActivity.this;
                        return com.huawei.openalliance.ad.ppskit.r.a(interstitialAdActivity, interstitialAdActivity.f13639f, stringExtra, intent);
                    }
                });
                this.f13637d = contentRecord;
                if (contentRecord != null) {
                    contentRecord.x(this.f13639f);
                    this.f13637d.B(this.f13638e);
                    this.f13637d.C(stringExtra2);
                    this.f13637d.c(stringExtra3);
                    this.f13637d.e(a(intent));
                    this.f13637d.J(stringExtra4);
                    this.f13637d.K(stringExtra5);
                    AppInfo appInfoP = this.f13637d.P();
                    if (appInfoP != null) {
                        appInfoP.s(this.f13642i);
                        this.f13637d.a(appInfoP);
                    }
                    dh.a((Activity) this, dh.y(this));
                    p();
                    a((Context) this);
                    return;
                }
                lw.c(b(), "Insterstitial ad is null, finish, this should not happen");
            }
            finish();
        } catch (Throwable th3) {
            lw.b(b(), "init interstitial ad fail ".concat(th3.getClass().getSimpleName()));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSInterstitialView.b
    public void f_() {
        finishAndRemoveTask();
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void g() {
        a(8, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void h() {
        a(1, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void i() {
        a(2, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void j() {
        a(3, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void k() {
        a(5, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void l() {
        a(4, -1, -1);
        finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.c
    public void m() {
        a(9, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        a(4, -1, -1);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        c_();
        o();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        PPSInterstitialView pPSInterstitialView = this.f13640g;
        if (pPSInterstitialView != null) {
            pPSInterstitialView.e();
            this.f13640g.h();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onPause() {
        lw.b(f13634a, "onPause");
        PPSInterstitialView pPSInterstitialView = this.f13640g;
        if (pPSInterstitialView != null) {
            pPSInterstitialView.g();
        }
        super.onPause();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onResume() {
        lw.b(f13634a, "onResume");
        PPSInterstitialView pPSInterstitialView = this.f13640g;
        if (pPSInterstitialView != null) {
            pPSInterstitialView.f();
        }
        super.onResume();
    }
}
