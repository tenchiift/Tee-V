package com.huawei.openalliance.ad.ppskit.activity;

import android.annotation.TargetApi;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.widget.RelativeLayout;
import com.huawei.hag.abilitykit.api.KitSdkManager;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import com.huawei.openalliance.ad.ppskit.constant.eq;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.ic;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.inter.data.RewardEvent;
import com.huawei.openalliance.ad.ppskit.inter.listeners.f;
import com.huawei.openalliance.ad.ppskit.inter.listeners.g;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.mu;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.at;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bf;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.PPSExpandButtonDetailView;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardView;
import com.huawei.openalliance.ad.ppskit.yv;
import java.util.Arrays;
import java.util.Map;
import java.util.concurrent.Callable;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSRewardActivity extends PPSBaseActivity {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f13784a = "PPSRewardActivity";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f13785b = 11;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f13786c = 12;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13787d = 100;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f13788e = 1000;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private PPSRewardView f13789f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private Integer f13790g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private ContentRecord f13791h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.inter.data.c f13792i;
    private String j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private String f13794l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private GlobalShareData f13797o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private String f13798p;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private bf f13801s;
    private String u;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f13793k = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f13795m = false;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f13796n = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private int f13799q = 1;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f13800r = true;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f13802t = true;

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final Context f13817a;

        public a(Context context) {
            this.f13817a = context;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (at.a()) {
                lw.b(PPSRewardActivity.f13784a, "init abilitySDK retCode is %s", Integer.valueOf(KitSdkManager.getInstance().initSync(this.f13817a)));
            }
        }
    }

    public static class b implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private Context f13818a;

        public b(Context context) {
            this.f13818a = context.getApplicationContext();
        }

        @Override // java.lang.Runnable
        public void run() {
            mu.a(this.f13818a);
        }
    }

    public class c implements com.huawei.openalliance.ad.ppskit.inter.listeners.d {
        private c() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.d
        public boolean a(long j) {
            return PPSRewardActivity.this.f13795m;
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.d
        public boolean a(AppInfo appInfo, long j) {
            return PPSRewardActivity.this.f13796n;
        }
    }

    public class d implements f {
        private d() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void a() {
            PPSRewardActivity.this.a(1, -1, -1);
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void a(int i10, int i11) {
            PPSRewardActivity.this.f13793k = true;
            PPSRewardActivity.this.a(6, i10, i11);
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void b() {
            PPSRewardActivity.this.a(2, -1, -1);
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void c() {
            PPSRewardActivity.this.f13793k = true;
            PPSRewardActivity.this.a(3, -1, -1);
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void d() {
            PPSRewardActivity.this.a(4, -1, -1);
            PPSRewardActivity.this.finishAndRemoveTask();
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.f
        public void e() {
            new ao(PPSRewardActivity.this.getApplicationContext()).e(PPSRewardActivity.this.f13791h);
            PPSRewardActivity.this.a(5, -1, -1);
        }
    }

    public class e implements g {
        private e() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.g
        public void a() {
            PPSRewardActivity.this.a(9, -1, -1);
        }

        @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.g
        public void b() {
            PPSRewardActivity.this.a(8, -1, -1);
        }
    }

    private int a(String str) {
        Integer numF;
        if (str == null || str.trim().length() == 0 || (numF = de.f(str)) == null || numF.intValue() < 0 || numF.intValue() > 100) {
            return 90;
        }
        return numF.intValue();
    }

    @TargetApi(29)
    private void a(int i10) {
        PPSRewardView pPSRewardView;
        WebSettings webViewSettings;
        if (Build.VERSION.SDK_INT < 29 || (pPSRewardView = this.f13789f) == null || (webViewSettings = pPSRewardView.getWebViewSettings()) == null) {
            return;
        }
        webViewSettings.setForceDark(i10);
    }

    private void a(final int i10, int i11) {
        new AlertDialog.Builder(this).setTitle(R.string.hiad_calender_permission_dialog).setMessage(i11).setPositiveButton(R.string.hiad_calender_set, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.8
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i12) {
                Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
                intent.setData(Uri.fromParts(WiseOpenHianalyticsData.UNION_PACKAGE, PPSRewardActivity.this.getPackageName(), null));
                PPSRewardActivity.this.startActivity(intent);
                dialogInterface.dismiss();
                if (PPSRewardActivity.this.f13801s != null) {
                    if (i10 == 11) {
                        PPSRewardActivity.this.f13801s.a(false, false);
                    } else {
                        PPSRewardActivity.this.f13801s.b(false, false);
                    }
                }
            }
        }).setNegativeButton(R.string.hiad_dialog_cancel, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i12) {
                dialogInterface.dismiss();
                if (PPSRewardActivity.this.f13801s != null) {
                    if (i10 == 11) {
                        PPSRewardActivity.this.f13801s.a(false, true);
                    } else {
                        PPSRewardActivity.this.f13801s.b(false, true);
                    }
                }
            }
        }).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(int i10, int i11, int i12) {
        Intent intent = new Intent(eq.f14854c);
        intent.setPackage(this.f13794l);
        intent.putExtra(eq.f14855d, i10);
        ContentRecord contentRecord = this.f13791h;
        if (contentRecord != null) {
            intent.putExtra("show_id", contentRecord.f());
        }
        if (6 == i10) {
            intent.putExtra(eq.f14857f, i11);
            intent.putExtra(eq.f14858g, i12);
        }
        if (ay.b(this)) {
            sendBroadcast(intent);
        } else {
            com.huawei.openalliance.ad.ppskit.msgnotify.c.a(this, this.f13794l, "reward_status_receive", intent);
        }
    }

    private void a(Context context) {
        r.b(new a(context.getApplicationContext()));
    }

    private void a(Configuration configuration) {
        lw.a(f13784a, "onConfigurationChanged newConfig.screenWidthDp=" + configuration.screenWidthDp + ", this.screenWidthDp=" + this.f13790g);
        Integer num = this.f13790g;
        if (num == null || configuration.screenWidthDp != num.intValue()) {
            lw.a(f13784a, "onConfigurationChanged resetButtonWidth()");
            this.f13790g = Integer.valueOf(configuration.screenWidthDp);
            g();
        }
    }

    private void a(ContentRecord contentRecord) {
        this.f13792i = new com.huawei.openalliance.ad.ppskit.inter.data.c(AdContentData.a(this, contentRecord), this.j);
    }

    private int b(ContentRecord contentRecord) {
        int iA;
        try {
            int iM = (int) this.f13792i.M();
            Map<String, String> mapAO = contentRecord.aO();
            if (mapAO != null) {
                String str = mapAO.get(com.huawei.openalliance.ad.ppskit.constant.b.f14358b);
                iA = a(str);
                lw.b(f13784a, "Reward close button input string is " + str);
            } else {
                iA = 90;
            }
            return Math.min(((iM * iA) / 100) / 1000, 27);
        } catch (Throwable th2) {
            lw.d(f13784a, "get reward close show time exception: %s", th2.getClass().getSimpleName());
            return 0;
        }
    }

    private int h() {
        try {
            int iM = (int) this.f13792i.M();
            int iBf = ((af.a(this).bf(this.j) * iM) / 100) / 1000;
            if (iBf <= 0) {
                iBf = ((iM * 90) / 100) / 1000;
            }
            return Math.min(iBf, 27);
        } catch (Throwable th2) {
            lw.d(f13784a, "get reward gain time exception: %s", th2.getClass().getSimpleName());
            return 0;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        setContentView(R.layout.hiad_activity_reward);
        this.f13757x = (ViewGroup) findViewById(R.id.hiad_reward_view);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13784a;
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
        try {
            final String strC = c();
            Intent intent = getIntent();
            final String stringExtra = intent.getStringExtra("content_id");
            final String stringExtra2 = intent.getStringExtra("slotid");
            String stringExtra3 = intent.getStringExtra("request_id");
            String stringExtra4 = intent.getStringExtra("show_id");
            String stringExtra5 = intent.getStringExtra("custom_data_key");
            String stringExtra6 = intent.getStringExtra("user_id_key");
            this.f13798p = intent.getStringExtra("sdk_version");
            this.f13799q = intent.getIntExtra("audio_focus_type", 1);
            this.f13800r = getIntent().getBooleanExtra("is_mute", true);
            this.f13802t = getIntent().getBooleanExtra("mobile_data_alert_switch", true);
            if (intent.hasExtra("unique_id")) {
                this.u = getIntent().getStringExtra("unique_id");
            }
            ContentRecord contentRecord = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.1
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public ContentRecord call() {
                    return com.huawei.openalliance.ad.ppskit.r.a(PPSRewardActivity.this, strC, stringExtra, stringExtra2);
                }
            });
            this.f13791h = contentRecord;
            if (contentRecord != null) {
                contentRecord.x(strC);
                this.f13791h.B(this.f13798p);
                this.f13791h.C(stringExtra3);
                this.f13791h.c(stringExtra4);
                this.f13791h.e(a(intent));
                this.f13791h.f(this.f13802t);
                this.f13791h.J(stringExtra5);
                this.f13791h.K(stringExtra6);
                AppInfo appInfoP = this.f13791h.P();
                if (appInfoP != null) {
                    appInfoP.s(this.u);
                    this.f13791h.a(appInfoP);
                }
                this.j = this.f13791h.ac();
                a(this.f13791h);
                yv.a().a(h());
                yv.a().b(b(this.f13791h));
            }
            this.f13794l = strC;
            this.f13797o = new GlobalShareData(stringExtra, this.f13798p, strC);
            this.f13795m = getIntent().getBooleanExtra(eq.f14852a, false);
            this.f13796n = getIntent().getBooleanExtra(eq.f14853b, false);
        } catch (Throwable th2) {
            lw.c(b(), "fail to get contentRecord");
            lw.a(5, th2);
            finish();
        }
        try {
            if (this.f13791h == null) {
                lw.c(b(), "reward ad is null, finish, this should not happen");
                finish();
                return;
            }
            lw.b(b(), "begin to init reward");
            int i10 = !"2".equals(this.f13791h.d() == null ? "1" : this.f13791h.d().y()) ? 1 : 0;
            setRequestedOrientation(i10);
            dh.a((Activity) this, i10);
            PPSRewardView pPSRewardView = (PPSRewardView) findViewById(R.id.hiad_reward_view);
            this.f13789f = pPSRewardView;
            pPSRewardView.setOrientation(i10);
            this.f13789f.a(new e());
            this.f13789f.a(new d());
            this.f13789f.a(new c());
            this.f13789f.a(this.f13791h, this.f13794l, this.f13798p, true, this.f13799q, this.f13800r);
            this.f13801s = this.f13789f.getAppointJs();
            Resources resources = getResources();
            if (resources != null) {
                if (resources.getConfiguration() != null) {
                    this.f13790g = Integer.valueOf(resources.getConfiguration().screenWidthDp);
                }
                onConfigurationChanged(resources.getConfiguration());
            }
        } catch (Throwable th3) {
            lw.c(b(), "onCreate ex: ".concat(th3.getClass().getSimpleName()));
            lw.a(5, th3);
            finish();
        }
    }

    public void g() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.9
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton appDownloadButton;
                try {
                    if (PPSRewardActivity.this.f13789f == null || PPSRewardActivity.this.f13789f.getAppDetailView() == null || !(PPSRewardActivity.this.f13789f.getAppDetailView() instanceof PPSExpandButtonDetailView) || (appDownloadButton = PPSRewardActivity.this.f13789f.getAppDetailView().getAppDownloadButton()) == null) {
                        return;
                    }
                    lw.a(PPSRewardActivity.f13784a, "reSetButtonWidth");
                    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) appDownloadButton.getLayoutParams();
                    layoutParams.width = -1;
                    appDownloadButton.setLayoutParamsSkipSizeReset(layoutParams);
                } catch (Throwable th2) {
                    lw.d(PPSRewardActivity.f13784a, "resetButtonWidth exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onBackPressed() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.6
            @Override // java.lang.Runnable
            public void run() {
                if (PPSRewardActivity.this.f13793k) {
                    PPSRewardActivity.this.a(4, -1, -1);
                    PPSRewardActivity.super.onBackPressed();
                } else if (PPSRewardActivity.this.f13789f != null) {
                    PPSRewardActivity.this.f13789f.a(RewardEvent.CLOSE);
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        dh.c((Activity) this);
        if (configuration == null) {
            return;
        }
        super.onConfigurationChanged(configuration);
        int i10 = configuration.uiMode & 48;
        lw.b(b(), "currentNightMode=" + i10);
        a(32 == i10 ? 2 : 0);
        a(configuration);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        if (!s.b(this)) {
            getWindow().getDecorView().setSystemUiVisibility(5380);
        }
        dh.n(this);
        super.onCreate(bundle);
        lw.b(b(), "onCreate");
        c_();
        o();
        r.a(new b(this));
        a((Context) this);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.5
            @Override // java.lang.Runnable
            public void run() {
                if (PPSRewardActivity.this.f13789f != null) {
                    PPSRewardActivity.this.f13789f.g();
                    PPSRewardActivity.this.f13789f.l();
                }
                PPSRewardActivity.this.f13791h = null;
                ic.a((GlobalShareData) null);
                PPSRewardActivity.this.a(7, 0, 0);
            }
        });
        yv.a().f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onPause() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.3
            @Override // java.lang.Runnable
            public void run() {
                if (PPSRewardActivity.this.f13789f != null) {
                    PPSRewardActivity.this.f13789f.p();
                }
            }
        });
        super.onPause();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i10, String[] strArr, int[] iArr) {
        lw.a(f13784a, "requestPermissions, result= %s", Arrays.toString(iArr));
        if (i10 == 11 || i10 == 12) {
            if (iArr.length > 1 && iArr[0] == 0 && iArr[1] == 0) {
                bf bfVar = this.f13801s;
                if (bfVar != null) {
                    if (i10 == 11) {
                        bfVar.a(true, true);
                        return;
                    } else {
                        bfVar.b(true, true);
                        return;
                    }
                }
                return;
            }
            if (Build.VERSION.SDK_INT >= 23) {
                if (!shouldShowRequestPermissionRationale("android.permission.WRITE_CALENDAR") || !shouldShowRequestPermissionRationale("android.permission.READ_CALENDAR")) {
                    a(i10, i10 == 11 ? R.string.hiad_calender_permission_appoint_message : R.string.hiad_calender_permission_cancel_message);
                    return;
                }
                bf bfVar2 = this.f13801s;
                if (bfVar2 != null) {
                    if (i10 == 11) {
                        bfVar2.a(false, true);
                    } else {
                        bfVar2.b(false, true);
                    }
                }
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onResume() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.2
            @Override // java.lang.Runnable
            public void run() {
                PPSRewardActivity.this.g();
                if (PPSRewardActivity.this.f13789f != null) {
                    PPSRewardActivity.this.f13789f.q();
                }
                ic.a(PPSRewardActivity.this.f13797o);
            }
        });
        super.onResume();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onStop() {
        super.onStop();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.4
            @Override // java.lang.Runnable
            public void run() {
                if (PPSRewardActivity.this.f13789f != null) {
                    PPSRewardActivity.this.f13789f.j();
                }
            }
        });
    }
}
