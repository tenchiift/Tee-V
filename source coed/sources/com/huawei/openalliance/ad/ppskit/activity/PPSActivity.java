package com.huawei.openalliance.ad.ppskit.activity;

import android.annotation.SuppressLint;
import android.annotation.TargetApi;
import android.app.ActionBar;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.webkit.WebViewClient;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupMenu;
import android.widget.RelativeLayout;
import android.widget.Toast;
import androidx.appcompat.widget.q;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.am;
import com.huawei.openalliance.ad.ppskit.aw;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.constant.dw;
import com.huawei.openalliance.ad.ppskit.constant.ga;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.download.app.k;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView;
import com.huawei.openalliance.ad.ppskit.lk;
import com.huawei.openalliance.ad.ppskit.ll;
import com.huawei.openalliance.ad.ppskit.lr;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.n;
import com.huawei.openalliance.ad.ppskit.sb;
import com.huawei.openalliance.ad.ppskit.te;
import com.huawei.openalliance.ad.ppskit.tf;
import com.huawei.openalliance.ad.ppskit.ti;
import com.huawei.openalliance.ad.ppskit.u;
import com.huawei.openalliance.ad.ppskit.ul;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bd;
import com.huawei.openalliance.ad.ppskit.utils.bf;
import com.huawei.openalliance.ad.ppskit.utils.bg;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.d;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.f;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.utils.s;
import com.huawei.openalliance.ad.ppskit.uv;
import com.huawei.openalliance.ad.ppskit.views.AppDownloadButton;
import com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar;
import com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView;
import com.huawei.openalliance.ad.ppskit.views.PPSExpandButtonDetailView;
import com.huawei.openalliance.ad.ppskit.views.PPSRewardPopUpView;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import com.huawei.openalliance.ad.ppskit.views.m;
import com.huawei.openalliance.ad.ppskit.wh;
import com.huawei.openalliance.ad.ppskit.ws;
import com.huawei.openalliance.ad.ppskit.xz;
import com.huawei.openalliance.ad.ppskit.ya;
import com.huawei.openalliance.ad.ppskit.yu;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.concurrent.Callable;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSActivity extends PPSBaseActivity implements n, CustomEmuiActionBar.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f13669a = 3;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f13670b = "PPSActivity";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f13671c = 11;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13672d = 12;
    private String C;
    private String D;
    private String E;
    private String F;
    private boolean G;
    private PPSRewardPopUpView N;
    private AppDownloadButton P;
    private String Q;
    private bg R;
    private long S;
    private s T;
    private wh U;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private Context f13674f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSWebView f13675g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private lk f13676h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ActionBar f13677i;
    private ContentRecord j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private ClipboardManager f13678k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private kl f13679l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Boolean f13680m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private PopupMenu f13681n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private PPSAppDetailView f13682o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Integer f13683p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private PPSExpandButtonDetailView f13684q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private LinearLayout f13685r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private ImageView f13686s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private aw f13687t;
    private AppInfo u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private b f13688v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Handler f13689w;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private bf f13690z;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final sb f13673e = new sb();
    private int A = 0;
    private int B = 0;
    private int H = 0;
    private lr I = new lr();
    private boolean J = false;
    private boolean K = false;
    private String L = null;
    private String M = null;
    private boolean O = false;
    private dw V = new dw() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.1
        @Override // com.huawei.openalliance.ad.ppskit.constant.dw
        public void a() {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.1.1
                @Override // java.lang.Runnable
                public void run() {
                    PPSActivity.this.a(true);
                }
            });
        }

        @Override // com.huawei.openalliance.ad.ppskit.constant.dw
        public void a(final int i10) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.1.2
                @Override // java.lang.Runnable
                public void run() {
                    if (i10 == 100) {
                        PPSActivity.this.a(false);
                    }
                }
            });
        }
    };
    private ya W = new ya() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.12
        @Override // com.huawei.openalliance.ad.ppskit.ya
        public void a(xz xzVar) {
            if (xzVar == null || xzVar.e() == null) {
                lw.c(PPSActivity.f13670b, "click action invalid");
                return;
            }
            Integer numE = xzVar.e();
            int iIntValue = numE.intValue();
            lw.b(PPSActivity.f13670b, "click action: %d", numE);
            if (iIntValue != 1) {
                return;
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.12.1
                @Override // java.lang.Runnable
                public void run() {
                    PPSActivity.this.a(true);
                }
            });
        }
    };

    public static class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<PPSActivity> f13719a;

        public a(PPSActivity pPSActivity) {
            this.f13719a = new WeakReference<>(pPSActivity);
        }

        @Override // java.lang.Runnable
        public void run() {
            PPSActivity pPSActivity = this.f13719a.get();
            if (pPSActivity == null) {
                return;
            }
            pPSActivity.a(false);
        }
    }

    public class b extends BroadcastReceiver {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f13720b = "reason";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f13721c = "homekey";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f13722d = "recentapps";

        public b() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                String action = intent.getAction();
                if (TextUtils.isEmpty(action) || !action.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS")) {
                    return;
                }
                String stringExtra = intent.getStringExtra("reason");
                lw.a(PPSActivity.this.b(), "systemReason:%s", stringExtra);
                if (TextUtils.isEmpty(stringExtra)) {
                    return;
                }
                if (stringExtra.equalsIgnoreCase(f13721c)) {
                    lw.b(PPSActivity.this.b(), "closedialog SYSTEM_HOME_KEY");
                } else if (!stringExtra.equalsIgnoreCase(f13722d)) {
                    return;
                } else {
                    lw.b(PPSActivity.this.b(), "closedialog SYSTEM_RECENT_APPS");
                }
                PPSActivity.this.I();
            } catch (Throwable th2) {
                q.e("onReceive ex: ", PPSActivity.this.b(), th2);
            }
        }
    }

    public interface c {
        void a(boolean z10);
    }

    private boolean A() {
        AppDownloadButton appDownloadButton;
        if (this.j == null || (appDownloadButton = this.P) == null) {
            return false;
        }
        AppStatus status = appDownloadButton.getStatus();
        if (status == AppStatus.DOWNLOAD || status == AppStatus.INSTALLED) {
            return true;
        }
        lw.a(f13670b, "current app status not support scan animation.");
        return false;
    }

    private void B() {
        a(this.f13673e.a(this.f13674f, this.j) ? this.f13684q : this.f13682o);
        a(this.P);
        b(C());
    }

    private boolean C() {
        return this.G;
    }

    private boolean D() {
        ContentRecord contentRecord;
        if (isFinishing() || (contentRecord = this.j) == null) {
            return false;
        }
        return tf.p(contentRecord.T());
    }

    private boolean E() {
        return !i();
    }

    private boolean F() {
        if (this.f13680m == null) {
            this.f13680m = (Boolean) dg.a(new Callable<Boolean>() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.5
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public Boolean call() {
                    return Boolean.valueOf(PPSActivity.this.f13679l.A(PPSActivity.this.C));
                }
            }, Boolean.FALSE);
        }
        return this.f13680m.booleanValue();
    }

    private void G() {
        PPSWebView pPSWebView = this.f13675g;
        if (pPSWebView != null) {
            pPSWebView.k();
        }
        PPSAppDetailView pPSAppDetailView = this.f13682o;
        if (pPSAppDetailView != null) {
            pPSAppDetailView.e();
        }
        PPSExpandButtonDetailView pPSExpandButtonDetailView = this.f13684q;
        if (pPSExpandButtonDetailView != null) {
            pPSExpandButtonDetailView.e();
        }
    }

    private void H() {
        lk lkVar = this.f13676h;
        if (lkVar != null) {
            lkVar.b();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void I() {
        Handler handler = this.f13689w;
        if (handler != null) {
            handler.postDelayed(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.6
                @Override // java.lang.Runnable
                public void run() {
                    lw.b(PPSActivity.f13670b, "finishSelfDelayed");
                    PPSActivity.this.finish();
                }
            }, 300L);
        }
    }

    private boolean J() {
        ContentRecord contentRecord = this.j;
        return contentRecord != null && contentRecord.d() != null && "1".equals(this.j.aa()) && "4".equals(this.j.d().A());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void K() {
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setData(Uri.fromParts(WiseOpenHianalyticsData.UNION_PACKAGE, getPackageName(), null));
        startActivity(intent);
    }

    private void L() {
        r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.9
            @Override // java.lang.Runnable
            public void run() {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("caller_package_name", PPSActivity.this.C);
                    jSONObject.put("slotid", PPSActivity.this.j.g());
                    le.b(PPSActivity.this).a(ez.f15649b, jSONObject.toString(), null, null);
                } catch (Throwable th2) {
                    lw.c(PPSActivity.f13670b, "updateConfig error: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    private void M() {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.10
            @Override // java.lang.Runnable
            public void run() {
                new te(PPSActivity.this).b(af.a(PPSActivity.this).k(PPSActivity.this.C));
            }
        });
    }

    private boolean N() {
        sb sbVar;
        ContentRecord contentRecord = this.j;
        if (contentRecord == null) {
            return false;
        }
        if (contentRecord.be() && (sbVar = this.f13673e) != null) {
            sbVar.b(this.f13674f, this.j);
            return true;
        }
        Context context = this.f13674f;
        ti tiVar = new ti(context, ws.a(context, this.j.a()));
        tiVar.a(this.j);
        AppInfo appInfoP = this.j.P();
        if (appInfoP == null) {
            lw.b(f13670b, "appInfo is null");
            return false;
        }
        if (!com.huawei.openalliance.ad.ppskit.utils.n.a(this.f13674f, appInfoP.getPackageName()) && com.huawei.openalliance.ad.ppskit.utils.n.a()) {
            lw.b(f13670b, "app not installed, need download");
            return false;
        }
        boolean zB = com.huawei.openalliance.ad.ppskit.utils.n.b(this.f13674f, appInfoP.getPackageName(), appInfoP.getIntentUri());
        if (zB) {
            ul.a aVar = new ul.a();
            aVar.a("app").a((Integer) 2).f(this.j.bg()).b(d.a(this.f13674f));
            tiVar.a(aVar.a());
            tiVar.a("intentSuccess", (Integer) 1, (Integer) null);
        }
        return zB;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean O() {
        if (System.currentTimeMillis() - this.S < 500) {
            return true;
        }
        this.S = System.currentTimeMillis();
        return false;
    }

    @TargetApi(29)
    private void a(int i10) {
        PPSWebView pPSWebView;
        WebSettings settings;
        if (Build.VERSION.SDK_INT < 29 || (pPSWebView = this.f13675g) == null || (settings = pPSWebView.getSettings()) == null) {
            return;
        }
        settings.setForceDark(i10);
    }

    private void a(final int i10, int i11) {
        new AlertDialog.Builder(this).setTitle(R.string.hiad_calender_permission_dialog).setMessage(i11).setPositiveButton(R.string.hiad_calender_set, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.8
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i12) {
                PPSActivity.this.K();
                dialogInterface.dismiss();
                if (PPSActivity.this.f13690z != null) {
                    if (i10 == 11) {
                        PPSActivity.this.f13690z.a(false, false);
                    } else {
                        PPSActivity.this.f13690z.b(false, false);
                    }
                }
            }
        }).setNegativeButton(R.string.hiad_dialog_cancel, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.7
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i12) {
                dialogInterface.dismiss();
                if (PPSActivity.this.f13690z != null) {
                    if (i10 == 11) {
                        PPSActivity.this.f13690z.a(false, true);
                    } else {
                        PPSActivity.this.f13690z.b(false, true);
                    }
                }
            }
        }).show();
    }

    private void a(int i10, int[] iArr) {
        s sVar;
        int i11;
        s sVar2;
        if (i10 == 21) {
            if (iArr.length > 0 && iArr[0] == 0 && iArr[1] == 0 && (sVar2 = this.T) != null) {
                sVar2.a(0);
                return;
            }
            if (Build.VERSION.SDK_INT < 23 || this.T == null) {
                return;
            }
            if (shouldShowRequestPermissionRationale("android.permission.ACCESS_FINE_LOCATION") && shouldShowRequestPermissionRationale("android.permission.ACCESS_COARSE_LOCATION")) {
                sVar = this.T;
                i11 = 2;
            } else {
                sVar = this.T;
                i11 = 3;
            }
            sVar.a(i11);
        }
    }

    private void a(Context context) {
        if ("com.huawei.intelligent".equalsIgnoreCase(context.getPackageName())) {
            this.f13689w = new Handler(Looper.myLooper());
            this.f13688v = new b();
            context.registerReceiver(this.f13688v, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), "android.permission.WRITE_SECURE_SETTINGS", null);
        }
    }

    private void a(Intent intent, String str) {
        String stringExtra = intent.getStringExtra("accessToken");
        if (!TextUtils.isEmpty(stringExtra)) {
            this.U.a(stringExtra);
        }
        this.U.b(str);
    }

    private void a(Configuration configuration) {
        lw.a(f13670b, "onConfigurationChanged newConfig.screenWidthDp=" + configuration.screenWidthDp + ", this.screenWidthDp=" + this.f13683p);
        Integer num = this.f13683p;
        if (num == null || configuration.screenWidthDp != num.intValue()) {
            lw.a(f13670b, "onConfigurationChanged resetButtonWidth()");
            this.f13683p = Integer.valueOf(configuration.screenWidthDp);
            h();
        }
    }

    private void a(Uri uri) {
        lw.b(f13670b, "intent data not null, parseApiData");
        try {
            String queryParameter = uri.getQueryParameter("cnt");
            String queryParameter2 = uri.getQueryParameter("sig");
            if (!TextUtils.isEmpty(queryParameter) && !TextUtils.isEmpty(queryParameter2)) {
                a(queryParameter, queryParameter2);
            }
            lw.b(f13670b, "parseApiData finish, isValid: %s", Boolean.valueOf(this.J));
        } catch (Throwable th2) {
            lw.c(f13670b, "get intent data error: %s", th2.getClass().getSimpleName());
        }
    }

    @SuppressLint({"NewApi"})
    private void a(View view) {
        MenuItem menuItemFindItem;
        MenuInflater menuInflater;
        Menu menu;
        int i10;
        if (this.f13681n == null) {
            this.f13681n = new PopupMenu(dh.g(this), view, 8388613);
            AppInfo appInfo = this.u;
            if (appInfo == null || !appInfo.u()) {
                menuInflater = this.f13681n.getMenuInflater();
                menu = this.f13681n.getMenu();
                i10 = R.menu.hiad_land_page_menu;
            } else {
                menuInflater = this.f13681n.getMenuInflater();
                menu = this.f13681n.getMenu();
                i10 = R.menu.hiad_land_page_expand_menu;
            }
            menuInflater.inflate(i10, menu);
            this.f13681n.setOnMenuItemClickListener(new PopupMenu.OnMenuItemClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.15
                @Override // android.widget.PopupMenu.OnMenuItemClickListener
                public boolean onMenuItemClick(MenuItem menuItem) {
                    return PPSActivity.this.a(menuItem);
                }
            });
        }
        if (q() && (menuItemFindItem = this.f13681n.getMenu().findItem(R.id.hiad_menu_item_privacy_policy)) != null) {
            menuItemFindItem.setVisible(true);
        }
        this.f13681n.show();
    }

    private void a(AppDownloadButton appDownloadButton) {
        if (appDownloadButton != null) {
            appDownloadButton.setSdkVersion(this.D);
            appDownloadButton.setCallerPackageName(this.C);
        }
        PPSWebView pPSWebView = this.f13675g;
        if (pPSWebView != null) {
            bg bgVar = new bg(this, this.j, appDownloadButton, pPSWebView, this.V);
            this.R = bgVar;
            this.f13675g.a(bgVar, com.huawei.openalliance.ad.ppskit.constant.aw.cR);
            this.f13675g.a(new bd(this, this.j), com.huawei.openalliance.ad.ppskit.constant.aw.cS);
            bf bfVar = new bf(this, this.C, this.j, this.f13675g);
            this.f13690z = bfVar;
            this.f13675g.a(bfVar, com.huawei.openalliance.ad.ppskit.constant.aw.cT);
            if ("2".equals(this.j.aa()) || tf.D(this.j.T())) {
                s sVar = new s(this, this.f13675g, this.j.ac());
                this.T = sVar;
                this.f13675g.a(sVar, com.huawei.openalliance.ad.ppskit.constant.aw.f14323kd);
            }
        }
    }

    private void a(PPSAppDetailView pPSAppDetailView) {
        pPSAppDetailView.setVisibility(0);
        pPSAppDetailView.setNeedShowDspInfo(true);
        pPSAppDetailView.setNeedPerBeforDownload(true);
        pPSAppDetailView.setAdLandingData(this.j);
        pPSAppDetailView.setAppDetailClickListener(this.W);
        pPSAppDetailView.setDetailViewType(1);
        AppDownloadButton appDownloadButton = pPSAppDetailView.getAppDownloadButton();
        this.P = appDownloadButton;
        if (appDownloadButton != null && z()) {
            this.P.setAppDownloadButtonStyle(new m(this));
        }
        AppDownloadButton appDownloadButton2 = this.P;
        if (appDownloadButton2 != null) {
            appDownloadButton2.setSource(2);
        }
    }

    private void a(PPSWebView pPSWebView) {
        if (pPSWebView != null && Build.VERSION.SDK_INT >= 23) {
            pPSWebView.setScrollListener(new View.OnScrollChangeListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.2
                @Override // android.view.View.OnScrollChangeListener
                public void onScrollChange(View view, int i10, int i11, int i12, int i13) {
                    if (PPSActivity.this.O() || !PPSActivity.this.y()) {
                        return;
                    }
                    if (PPSActivity.this.f13684q != null && PPSActivity.this.f13673e.a(PPSActivity.this.f13674f, PPSActivity.this.j)) {
                        PPSActivity.this.f13684q.d();
                    }
                    if (PPSActivity.this.f13682o == null || PPSActivity.this.f13673e.a(PPSActivity.this.f13674f, PPSActivity.this.j)) {
                        return;
                    }
                    PPSActivity.this.f13682o.d();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(String str) {
        if (!b(str) || this.f13687t == null) {
            lw.c(f13670b, "invalid parameter");
            return;
        }
        lw.b(f13670b, "report Type is " + str);
        this.f13687t.b(this.j, str);
    }

    private void a(String str, String str2) {
        if (TextUtils.isEmpty(str) || TextUtils.isEmpty(str2)) {
            return;
        }
        if (!this.f13673e.a(str, str2)) {
            lw.b(f13670b, "api verify failed");
        } else {
            this.J = true;
            this.j = this.f13673e.a(this, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        bg bgVar;
        if (z10 && !tf.u(this.j.T())) {
            lw.b(f13670b, "not allow confirm");
            return;
        }
        AppDownloadButton appDownloadButton = this.P;
        if (appDownloadButton == null || appDownloadButton.h() || this.O || this.P.getStatus() != AppStatus.DOWNLOAD) {
            return;
        }
        this.O = true;
        if (!z10 && (bgVar = this.R) != null) {
            if (bgVar.a()) {
                return;
            } else {
                this.R.a(true);
            }
        }
        w();
        this.N.setAdPopupData(this.j);
        this.N.a();
        a(am.bk);
    }

    private void a(boolean z10, Intent intent, lr lrVar) {
        String stringExtra;
        lw.a(f13670b, "parseLinkedAdConfig, isFromApi: %s", Boolean.valueOf(z10));
        if (lrVar == null) {
            return;
        }
        if (z10 || intent == null || !intent.hasExtra("linked_custom_linked_video_mode")) {
            ContentRecord contentRecord = this.j;
            if (contentRecord == null || !this.f13673e.a(contentRecord.O())) {
                return;
            }
            lw.b(f13670b, "api parse linkedVideo");
            lrVar.b(10);
            if (f.a(this.j) || J()) {
                lrVar.b(0);
            }
            lrVar.b(this.E);
            lrVar.a(0);
            lrVar.a(true);
            stringExtra = "y";
        } else {
            lrVar.b(intent.getIntExtra("linked_custom_linked_video_mode", 0));
            ContentRecord contentRecord2 = this.j;
            if (contentRecord2 != null && ("4".equals(contentRecord2.aa()) || J())) {
                lrVar.b(0);
            }
            lrVar.b(intent.getStringExtra("linked_custom_show_id"));
            lrVar.a(intent.getIntExtra("linked_custom_video_progress", 0));
            lrVar.a(intent.getBooleanExtra("linked_custom_return_ad_direct", false));
            stringExtra = intent.getStringExtra("linked_custom_mute_state");
        }
        lrVar.a(stringExtra);
        lrVar.c(c());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.hiad_menu_item_refresh) {
            u();
            return true;
        }
        if (itemId == R.id.hiad_menu_item_copy_link) {
            s();
            return true;
        }
        if (itemId == R.id.hiad_menu_item_open_in_browser) {
            r();
            return true;
        }
        if (itemId == R.id.hiad_menu_item_permission) {
            k.a(this, this.u);
            return true;
        }
        if (itemId != R.id.hiad_menu_item_privacy_policy) {
            return false;
        }
        t();
        return true;
    }

    private void b(int i10, int[] iArr) {
        if (i10 == 11 || i10 == 12) {
            if (iArr.length > 1 && iArr[0] == 0 && iArr[1] == 0) {
                bf bfVar = this.f13690z;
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
                bf bfVar2 = this.f13690z;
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

    private void b(Context context) {
        b bVar = this.f13688v;
        if (bVar != null) {
            context.unregisterReceiver(bVar);
            this.f13688v = null;
        }
    }

    private void b(final Intent intent, final String str) {
        final String stringExtra = intent.getStringExtra("content_id");
        this.D = intent.getStringExtra("sdk_version");
        this.E = intent.getStringExtra("show_id");
        this.F = intent.getStringExtra("request_id");
        this.G = intent.getBooleanExtra("need_app_download", false);
        if (intent.hasExtra(di.Q)) {
            this.H = intent.getIntExtra(di.Q, 0);
        }
        this.L = intent.getStringExtra("custom_data_key");
        this.M = intent.getStringExtra("user_id_key");
        if (ga.a(str, com.huawei.openalliance.ad.ppskit.utils.n.d(this, str))) {
            String stringExtra2 = intent.getStringExtra("contentRecord");
            if (lw.a()) {
                lw.a(f13670b, "adcontent from intent:%s", stringExtra2);
            }
            ContentRecord contentRecord = (ContentRecord) bq.b(stringExtra2, ContentRecord.class, new Class[0]);
            if (contentRecord != null && !br.a(contentRecord.ax())) {
                this.j = contentRecord;
                contentRecord.x(str);
                this.K = true;
            }
        }
        if (intent.hasExtra("unique_id")) {
            this.Q = getIntent().getStringExtra("unique_id");
        }
        if (this.j == null) {
            this.j = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.13
                @Override // java.util.concurrent.Callable
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public ContentRecord call() {
                    return com.huawei.openalliance.ad.ppskit.r.a(PPSActivity.this, str, stringExtra, intent);
                }
            });
        }
        a(this.J, intent, this.I);
    }

    private void b(boolean z10) {
        if (z10) {
            return;
        }
        lw.a(f13670b, "not need app download, hide download area.");
        this.f13682o.setVisibility(8);
        this.f13684q.setVisibility(8);
    }

    private boolean b(String str) {
        if (str == null) {
            return false;
        }
        switch (str) {
            case "127":
            case "128":
            case "129":
            case "130":
                return true;
            default:
                return false;
        }
    }

    private boolean i() {
        return ay.c() >= 3 || com.huawei.openalliance.ad.ppskit.s.e(this);
    }

    private void j() {
        wh whVar = new wh(getApplicationContext());
        this.U = whVar;
        whVar.a();
    }

    private void k() {
        ContentRecord contentRecord = this.j;
        this.U.a(this, contentRecord != null ? contentRecord.w() : null);
    }

    private void l() {
        if (!m()) {
            lw.b(b(), "do not auto download app");
            return;
        }
        lw.b(b(), "auto download app");
        AppDownloadButton appDownloadButton = this.P;
        if (appDownloadButton == null) {
            lw.c(b(), "there is no download button");
            return;
        }
        appDownloadButton.setSdkVersion(this.D);
        this.P.setCallerPackageName(this.C);
        if (AppStatus.DOWNLOAD == this.P.getStatus()) {
            this.P.setSource(15);
            this.P.performClick();
        }
    }

    private boolean m() {
        ContentRecord contentRecord = this.j;
        return contentRecord != null && this.u != null && contentRecord.Z() && tf.e(this.j.T());
    }

    private void p() {
        ActionBar actionBar = this.f13677i;
        if (actionBar == null) {
            return;
        }
        actionBar.setTitle(this.j.L() == 1 ? getString(R.string.hiad_detail) : " ");
        u.a(this).a(this.f13677i, true, null, new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSActivity.this.g();
            }
        });
    }

    private boolean q() {
        ContentRecord contentRecord = this.j;
        return (contentRecord == null || this.u == null || TextUtils.isEmpty(contentRecord.ab())) ? false : true;
    }

    private void r() {
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.j.w() + "#" + System.currentTimeMillis()));
            intent.setFlags(268468224);
            startActivity(intent);
        } catch (Throwable th2) {
            q.e("openLinkInBrowser ", f13670b, th2);
        }
    }

    private void s() {
        ClipData clipDataNewPlainText = ClipData.newPlainText("text", this.j.w());
        ClipboardManager clipboardManager = this.f13678k;
        if (clipboardManager != null) {
            clipboardManager.setPrimaryClip(clipDataNewPlainText);
            Toast.makeText(getApplicationContext(), R.string.hiad_link_already_copied, 1).show();
        }
    }

    private void t() {
        try {
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW");
            intent.setData(Uri.parse(this.j.ab() + "#" + System.currentTimeMillis()));
            intent.setFlags(268468224);
            startActivity(intent);
        } catch (Throwable th2) {
            q.e("openPrivacyPolicyInBrowser ", f13670b, th2);
        }
    }

    private void u() {
        PPSWebView pPSWebView = this.f13675g;
        if (pPSWebView != null) {
            pPSWebView.h();
        }
    }

    private void v() {
        PPSActivity pPSActivity;
        try {
            LinkedLandView linkedLandView = new LinkedLandView(this);
            ll llVar = new ll(this, this.j, this.I);
            pPSActivity = this;
            try {
                pPSActivity.f13675g = new PPSWebView(pPSActivity, this.f13677i, this.j, this, F(), llVar.T());
                k();
                pPSActivity.f13675g.h();
                a(pPSActivity.f13675g);
                lk lkVar = new lk(llVar, linkedLandView, pPSActivity.f13675g);
                pPSActivity.f13676h = lkVar;
                ((ViewGroup) findViewById(R.id.hiad_landing_webview_layout)).addView(lkVar.a());
                if (pPSActivity.K) {
                    pPSActivity.f13675g.setPPSWebEventCallback(new uv(this, pPSActivity.j));
                }
            } catch (Throwable th2) {
                th = th2;
                q.e("init webview failed ", f13670b, th);
            }
        } catch (Throwable th3) {
            th = th3;
            pPSActivity = this;
        }
        pPSActivity.f13682o = (PPSAppDetailView) findViewById(R.id.hiad_landing_app_detail);
        pPSActivity.f13684q = (PPSExpandButtonDetailView) findViewById(R.id.hiad_landing_expand_button_detail);
        pPSActivity.f13685r = (LinearLayout) findViewById(R.id.ad_close_container);
        ImageView imageView = (ImageView) findViewById(R.id.ad_close);
        pPSActivity.f13686s = imageView;
        imageView.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.16
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                lw.b(PPSActivity.f13670b, "onClose");
                PPSActivity.this.finishAndRemoveTask();
            }
        });
        lw.b(b(), "ctrlSwitchs:" + pPSActivity.j.T());
        B();
        Resources resources = getResources();
        if (resources != null) {
            if (resources.getConfiguration() != null) {
                pPSActivity.f13683p = Integer.valueOf(resources.getConfiguration().screenWidthDp);
            }
            onConfigurationChanged(resources.getConfiguration());
        }
        pPSActivity.f13675g.setAdLandingPageData(pPSActivity.j);
        pPSActivity.f13675g.setOnShowCloseCallBck(new PPSWebView.b() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.17
            @Override // com.huawei.openalliance.ad.ppskit.views.PPSWebView.b
            public void a(boolean z10) {
                LinearLayout linearLayout;
                int i10;
                if (z10) {
                    linearLayout = PPSActivity.this.f13685r;
                    i10 = 0;
                } else {
                    linearLayout = PPSActivity.this.f13685r;
                    i10 = 8;
                }
                linearLayout.setVisibility(i10);
            }
        });
        if (pPSActivity.f13675g.getAppDownloadButton() != null) {
            pPSActivity.f13675g.getAppDownloadButton().setCallerPackageName(pPSActivity.C);
            pPSActivity.f13675g.getAppDownloadButton().setSdkVersion(pPSActivity.D);
        }
        if (f.a(pPSActivity.j)) {
            pPSActivity.f13682o.setVisibility(8);
            pPSActivity.f13684q.setVisibility(8);
        }
    }

    private void w() {
        if (this.N == null) {
            PPSRewardPopUpView pPSRewardPopUpView = new PPSRewardPopUpView(this, 0);
            this.N = pPSRewardPopUpView;
            pPSRewardPopUpView.setPopUpClickListener(new yu() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.18
                @Override // com.huawei.openalliance.ad.ppskit.yu
                public void a() {
                    PPSActivity.this.a(am.bl);
                    PPSActivity.this.P.setSource(5);
                    PPSActivity.this.P.setClickInfo(PPSActivity.this.N.getClickInfo());
                    PPSActivity.this.P.performClick();
                    PPSActivity.this.N.b();
                    PPSActivity.this.N = null;
                    PPSActivity.this.O = false;
                }

                @Override // com.huawei.openalliance.ad.ppskit.yu
                public void b() {
                    PPSActivity.this.a(am.bm);
                    PPSActivity.this.N.b();
                    PPSActivity.this.N = null;
                    PPSActivity.this.O = false;
                }

                @Override // com.huawei.openalliance.ad.ppskit.yu
                public void c() {
                }
            });
            this.N.getDialog().setOnCancelListener(new DialogInterface.OnCancelListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.19
                @Override // android.content.DialogInterface.OnCancelListener
                public void onCancel(DialogInterface dialogInterface) {
                    PPSActivity.this.O = false;
                    PPSActivity.this.N = null;
                    PPSActivity.this.a(am.bn);
                }
            });
        }
    }

    private void x() {
        if (tf.z(this.j.T()) != 2) {
            lw.a(f13670b, "no need popup strategy %s.", Integer.valueOf(tf.z(this.j.T())));
            return;
        }
        if (this.u == null || this.j.aa() == null) {
            lw.a(f13670b, "app or pageType para error.");
            return;
        }
        if (m()) {
            lw.a(f13670b, "no need popup auto download.");
            return;
        }
        if (!"1".equals(this.j.aa()) && !"2".equals(this.j.aa())) {
            lw.a(f13670b, "landing type no need pop.");
            return;
        }
        long jF = this.u.F();
        if (jF < 0) {
            lw.c(f13670b, "delay time error:%s", Long.valueOf(jF));
        } else {
            lw.b(f13670b, "show app download dialog start delayTime %s", Long.valueOf(jF));
            dn.a(new a(this), jF);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean y() {
        return A() && !tf.v(this.j.T());
    }

    private boolean z() {
        return A() && tf.w(this.j.T());
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        if (!ay.b(this)) {
            setRequestedOrientation(1);
            dh.a((Activity) this, 14);
        }
        setContentView(R.layout.pps_activity_landing_page);
        this.f13757x = (ViewGroup) findViewById(R.id.hiad_landing_layout);
    }

    @Override // com.huawei.openalliance.ad.ppskit.n
    public void a(WebViewClient webViewClient) {
        PPSWebView pPSWebView = this.f13675g;
        if (pPSWebView != null) {
            pPSWebView.setVmallWebViewClient(webViewClient);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13670b;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void b_() {
        ViewGroup viewGroup = this.f13757x;
        if (viewGroup != null) {
            ((ViewGroup) viewGroup.getParent()).removeView(this.f13757x);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String c() {
        ContentRecord contentRecord;
        return (!this.J || (contentRecord = this.j) == null) ? super.c() : contentRecord.ac();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void c_() {
        ContentRecord contentRecord;
        boolean zE;
        this.f13674f = getApplicationContext();
        try {
            this.f13677i = getActionBar();
            Intent intent = getIntent();
            Uri data = intent.getData();
            if (data != null) {
                a(data);
            }
            String strC = c();
            this.C = strC;
            a(intent, strC);
            if (this.J) {
                L();
                M();
                if (N()) {
                    lw.b(f13670b, "open true");
                    finish();
                    return;
                } else {
                    zE = tf.e(this.j.T());
                    this.E = String.valueOf(System.currentTimeMillis());
                    this.F = this.j.ak();
                    this.G = this.j.P() != null;
                    a(this.J, null, this.I);
                }
            } else {
                zE = intent.getBooleanExtra("is_auto_download", false);
                b(intent, strC);
            }
            ContentRecord contentRecord2 = this.j;
            if (contentRecord2 != null) {
                contentRecord2.a(zE);
                this.j.B(this.D);
                this.j.c(this.E);
                this.j.C(this.F);
                this.j.x(this.C);
                this.j.J(this.L);
                this.j.K(this.M);
                this.j.e(a(intent));
                AppInfo appInfoP = this.j.P();
                if (appInfoP != null) {
                    appInfoP.s(this.Q);
                    this.j.a(appInfoP);
                }
            }
        } catch (Throwable unused) {
            lw.c(b(), "fail to get contentRecord");
        }
        try {
            ContentRecord contentRecord3 = this.j;
            if (contentRecord3 == null) {
                lw.b(b(), "content record null, don't show ad detail web page");
                finish();
                return;
            }
            this.u = contentRecord3.P();
            this.f13679l = af.a(this);
            aw awVar = new aw(this);
            this.f13687t = awVar;
            awVar.b(this.D);
            if (this.f13677i == null || !i()) {
                ActionBar actionBar = this.f13677i;
                if (actionBar != null) {
                    actionBar.hide();
                    this.f13677i = null;
                }
            } else {
                p();
            }
            this.f13678k = (ClipboardManager) getSystemService("clipboard");
            v();
            l();
            a((Context) this);
            this.f13687t.a(this.j, this.J);
            if (this.f13675g != null && this.j.a() == 7) {
                this.f13675g.setRealOpenTime(System.currentTimeMillis());
            }
            x();
            if (dh.a() && (contentRecord = this.j) != null && "3".equalsIgnoreCase(contentRecord.aa())) {
                Toast.makeText(getApplicationContext(), R.string.hiad_third_party_page_hint, 0).show();
            }
        } catch (Throwable th2) {
            lw.c(b(), "oncreate ex: ".concat(th2.getClass().getSimpleName()));
            finish();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void f() {
        this.j = null;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar.a
    public void g() {
        lw.b(f13670b, "onClose");
        finishAndRemoveTask();
    }

    public void h() {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.11
            @Override // java.lang.Runnable
            public void run() {
                AppDownloadButton appDownloadButton;
                try {
                    if (PPSActivity.this.f13684q == null || PPSActivity.this.f13684q.getVisibility() != 0 || (appDownloadButton = PPSActivity.this.f13684q.getAppDownloadButton()) == null) {
                        return;
                    }
                    lw.a(PPSActivity.f13670b, "reSetButtonWidth");
                    RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) appDownloadButton.getLayoutParams();
                    layoutParams.width = -1;
                    appDownloadButton.setLayoutParamsSkipSizeReset(layoutParams);
                } catch (Throwable th2) {
                    lw.d(PPSActivity.f13670b, "resetButtonWidth exception: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        if (configuration == null) {
            return;
        }
        boolean zU = dh.u(getApplicationContext());
        super.onConfigurationChanged(configuration);
        int i10 = configuration.uiMode & 48;
        lw.b(f13670b, "currentNightMode=" + i10);
        a((32 == i10 || zU) ? 2 : 0);
        a(configuration);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        if (E()) {
            setTheme(R.style.HiAdThemeNoActionBar);
        }
        dh.n(this);
        if (lw.a()) {
            lw.a(f13670b, "onCreate");
        }
        j();
        super.onCreate(bundle);
        c_();
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        MenuItem menuItemFindItem;
        try {
            if (this.j == null) {
                return false;
            }
            AppInfo appInfo = this.u;
            if (appInfo == null || !appInfo.u()) {
                getMenuInflater().inflate(R.menu.hiad_land_page_menu, menu);
            } else {
                getMenuInflater().inflate(R.menu.hiad_land_page_expand_menu, menu);
            }
            if (q() && (menuItemFindItem = menu.findItem(R.id.hiad_menu_item_privacy_policy)) != null) {
                menuItemFindItem.setVisible(true);
            }
            return F() && !E();
        } catch (Throwable th2) {
            q.e("onCreateOptionsMenu ex: ", b(), th2);
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        if (lw.a()) {
            lw.a(f13670b, "onDestroy");
        }
        super.onDestroy();
        try {
            H();
            G();
            b((Context) this);
        } catch (Throwable th2) {
            q.e("onDestroy ex: ", b(), th2);
        }
        this.U.d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.CustomEmuiActionBar.a
    public void onMenuBtnClick(View view) {
        a(view);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        try {
            return a(menuItem);
        } catch (Throwable th2) {
            q.e("onOptionsItemSelected ex: ", b(), th2);
            return false;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onPause() {
        if (lw.a()) {
            lw.a(f13670b, "onPause");
        }
        super.onPause();
        ContentRecord contentRecord = this.j;
        if (contentRecord != null && contentRecord.z() == 12) {
            Intent intent = new Intent("com.huawei.hms.pps.action.AD_DETAIL_CLOSED");
            if (ay.b(getApplicationContext())) {
                intent.setPackage(this.C);
                getApplicationContext().sendBroadcast(intent);
            } else {
                com.huawei.openalliance.ad.ppskit.msgnotify.c.a(getApplicationContext(), this.C, "linked_landing_status_receive", intent);
            }
        }
        lk lkVar = this.f13676h;
        if (lkVar != null) {
            lkVar.c();
        }
        this.U.c();
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i10, String[] strArr, int[] iArr) {
        lw.a(f13670b, "requestPermissions, result= %s", Arrays.toString(iArr));
        a(i10, iArr);
        b(i10, iArr);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onResume() {
        if (lw.a()) {
            lw.a(f13670b, "onResume");
        }
        super.onResume();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.3
            @Override // java.lang.Runnable
            public void run() {
                if (PPSActivity.this.f13675g != null) {
                    PPSActivity.this.f13675g.f();
                }
            }
        });
        lk lkVar = this.f13676h;
        if (lkVar != null) {
            lkVar.d();
        }
        h();
        this.U.b();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onStop() {
        if (lw.a()) {
            lw.a(f13670b, "onStop");
        }
        super.onStop();
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSActivity.4
            @Override // java.lang.Runnable
            public void run() {
                if (PPSActivity.this.f13675g != null) {
                    PPSActivity.this.f13675g.g();
                }
            }
        });
        if (1 == this.H) {
            com.huawei.openalliance.ad.ppskit.utils.am.a(this.C, com.huawei.openalliance.ad.ppskit.constant.aw.eW, this);
        }
        if (D()) {
            lw.b(f13670b, "checkFinish true");
            finish();
        }
    }
}
