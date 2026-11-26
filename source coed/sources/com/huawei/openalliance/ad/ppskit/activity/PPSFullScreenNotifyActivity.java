package com.huawei.openalliance.ad.ppskit.activity;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.an;
import com.huawei.openalliance.ad.ppskit.ao;
import com.huawei.openalliance.ad.ppskit.ax;
import com.huawei.openalliance.ad.ppskit.ay;
import com.huawei.openalliance.ad.ppskit.beans.metadata.GlobalShareData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.download.v;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.ic;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bt;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.f;
import com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyOptimizeView;
import com.huawei.openalliance.ad.ppskit.views.PPSFullScreenNotifyView;
import com.huawei.openalliance.ad.ppskit.views.viewpager.WrapContentHeightGalleryView;
import com.huawei.openalliance.ad.ppskit.views.viewpager.d;
import com.huawei.openalliance.ad.ppskit.ys;
import java.util.ArrayList;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSFullScreenNotifyActivity extends SafeActivity implements ys {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f13759d = 1;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected ViewGroup f13760a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private int f13761b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f13762c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private View f13763e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private View f13764f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private PPSFullScreenNotifyView f13765g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private PPSFullScreenNotifyOptimizeView f13766h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private ContentRecord f13767i;
    private String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private WrapContentHeightGalleryView f13768k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ay f13770m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f13771n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private a f13772o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private Handler f13773p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f13775r;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private List<View> f13769l = new ArrayList();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f13774q = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private d f13776s = new d() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.2
        @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.d
        public void a(int i10) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.d
        public void a(int i10, float f10, int i11) {
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.d
        public void b(int i10) {
            if (i10 != 0 || PPSFullScreenNotifyActivity.this.f13768k.getCurrentItem() == 1) {
                return;
            }
            lw.b(PPSFullScreenNotifyActivity.this.a(), "onPageScrollStateChanged, state = " + i10);
            ax axVar = new ax();
            axVar.d(de.a((Object) 1));
            PPSFullScreenNotifyActivity.this.b("3", axVar);
            PPSFullScreenNotifyActivity.this.c();
        }
    };

    public class a extends BroadcastReceiver {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f13780b = "reason";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f13781c = "homekey";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f13782d = "recentapps";

        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            try {
                String action = intent.getAction();
                if (TextUtils.isEmpty(action) || !action.equals("android.intent.action.CLOSE_SYSTEM_DIALOGS")) {
                    return;
                }
                String stringExtra = intent.getStringExtra("reason");
                lw.a(PPSFullScreenNotifyActivity.this.a(), "systemReason:%s", stringExtra);
                if (TextUtils.isEmpty(stringExtra)) {
                    return;
                }
                if (stringExtra.equalsIgnoreCase(f13781c)) {
                    lw.a(PPSFullScreenNotifyActivity.this.a(), "closedialog SYSTEM_HOME_KEY");
                } else if (!stringExtra.equalsIgnoreCase(f13782d)) {
                    return;
                } else {
                    lw.b(PPSFullScreenNotifyActivity.this.a(), "closedialog SYSTEM_RECENT_APPS");
                }
                PPSFullScreenNotifyActivity.this.i();
            } catch (Throwable th2) {
                q.e("onReceive ex: ", PPSFullScreenNotifyActivity.this.a(), th2);
            }
        }
    }

    private void a(Context context) {
        b(context);
        this.f13773p = new Handler(Looper.myLooper());
        this.f13772o = new a();
        context.registerReceiver(this.f13772o, new IntentFilter("android.intent.action.CLOSE_SYSTEM_DIALOGS"), "android.permission.WRITE_SECURE_SETTINGS", null);
    }

    private void a(Intent intent) {
        String strA;
        String str;
        if (intent == null) {
            strA = a();
            str = "intent is null";
        } else {
            af.a(this).d();
            com.huawei.openalliance.ad.ppskit.download.local.d.a(this);
            int iY = dh.y(this);
            dh.a((Activity) this, iY);
            a(iY);
            this.f13770m = new ao(this);
            this.f13767i = (ContentRecord) bq.b(intent.getStringExtra("contentRecord"), ContentRecord.class, new Class[0]);
            if (intent.hasExtra("unique_id")) {
                String stringExtra = intent.getStringExtra("unique_id");
                this.j = stringExtra;
                this.f13767i.t(stringExtra);
            }
            ContentRecord contentRecord = this.f13767i;
            if (contentRecord != null && contentRecord.P() != null) {
                AppInfo appInfoP = this.f13767i.P();
                int iBv = af.a(this).bv(this.f13767i.ac());
                int iQ = appInfoP.q();
                if (b(iBv)) {
                    this.f13775r = iBv;
                } else if (b(iQ)) {
                    this.f13775r = iQ;
                } else {
                    this.f13775r = 1;
                }
                int i10 = this.f13775r;
                if (i10 == 1) {
                    e();
                } else if (i10 == 2) {
                    f();
                }
                ax axVar = new ax();
                axVar.d(de.a(Integer.valueOf(this.f13775r)));
                b("5", axVar);
                if (this.f13774q) {
                    b("4", axVar);
                    this.f13774q = false;
                }
                a((Context) this);
                return;
            }
            strA = a();
            str = "contentRecord or appInfo is null";
        }
        lw.b(strA, str);
        finish();
    }

    private void b(Context context) {
        a aVar = this.f13772o;
        if (aVar != null) {
            context.unregisterReceiver(aVar);
            this.f13772o = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(String str, ax axVar) {
        if (!com.huawei.openalliance.ad.ppskit.utils.ay.b(this)) {
            this.f13770m.a(this.f13771n, this.f13767i, str, axVar);
        } else {
            lw.b(a(), "report event in HMS");
            an.a(this, this.f13767i, str, axVar);
        }
    }

    private boolean b(int i10) {
        return i10 == 1 || i10 == 2;
    }

    private void e() {
        lw.b(a(), "initView");
        g();
        b();
        h();
        View view = new View(this);
        this.f13763e = view;
        view.setBackgroundColor(0);
        PPSFullScreenNotifyView pPSFullScreenNotifyView = new PPSFullScreenNotifyView(this);
        this.f13765g = pPSFullScreenNotifyView;
        pPSFullScreenNotifyView.a(this.f13767i, this.j);
        this.f13765g.setOnCloseListener(this);
        this.f13765g.a(this.f13761b, this.f13762c);
        View view2 = new View(this);
        this.f13764f = view2;
        view2.setBackgroundColor(0);
        this.f13769l.add(this.f13763e);
        this.f13769l.add(this.f13765g);
        this.f13769l.add(this.f13764f);
        WrapContentHeightGalleryView wrapContentHeightGalleryView = (WrapContentHeightGalleryView) findViewById(R.id.hiad_view_pager);
        this.f13768k = wrapContentHeightGalleryView;
        wrapContentHeightGalleryView.setAdapter(new v(this.f13769l));
        this.f13768k.setCurrentItem(1);
        this.f13768k.a(this.f13776s);
        this.f13765g.a();
    }

    private void f() {
        lw.b(a(), "initOptimizeView");
        g();
        b();
        h();
        PPSFullScreenNotifyOptimizeView pPSFullScreenNotifyOptimizeView = new PPSFullScreenNotifyOptimizeView(this);
        this.f13766h = pPSFullScreenNotifyOptimizeView;
        pPSFullScreenNotifyOptimizeView.a(this.f13767i, this.j);
        this.f13766h.setOnCloseListener(this);
        this.f13769l.add(this.f13766h);
        WrapContentHeightGalleryView wrapContentHeightGalleryView = (WrapContentHeightGalleryView) findViewById(R.id.hiad_view_pager);
        this.f13768k = wrapContentHeightGalleryView;
        wrapContentHeightGalleryView.setAdapter(new v(this.f13769l));
        this.f13768k.setCurrentItem(1);
        this.f13766h.a();
    }

    private void g() {
        ArrayList arrayList = new ArrayList();
        this.f13769l = arrayList;
        WrapContentHeightGalleryView wrapContentHeightGalleryView = this.f13768k;
        if (wrapContentHeightGalleryView != null) {
            wrapContentHeightGalleryView.setAdapter(new v(arrayList));
        }
    }

    private void h() {
        dh.a(this.f13760a, this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void i() {
        Handler handler = this.f13773p;
        if (handler != null) {
            handler.postDelayed(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.3
                @Override // java.lang.Runnable
                public void run() {
                    PPSFullScreenNotifyActivity.this.finish();
                }
            }, 300L);
        }
    }

    public String a() {
        return "PPSFullScreenNotifyActivity";
    }

    public void a(int i10) {
        int iN = f.n(this);
        int iM = f.m(this);
        if (i10 == 0 || i10 == 8) {
            this.f13761b = (ah.l(this) || (ah.m(this) && ah.n(this))) ? (iN * 2) / 3 : iN / 2;
            this.f13762c = iN;
            return;
        }
        if (ah.l(this) || (ah.m(this) && ah.n(this))) {
            this.f13761b = (iM * 2) / 3;
        } else {
            this.f13761b = iM;
        }
        this.f13762c = iM;
    }

    @Override // com.huawei.openalliance.ad.ppskit.ys
    public void a(String str, ax axVar) {
        b(str, axVar);
    }

    public void b() {
        setContentView(R.layout.hiad_activity_full_screen_notify);
        ViewGroup viewGroup = (ViewGroup) findViewById(R.id.hiad_installed_notify_layout);
        this.f13760a = viewGroup;
        viewGroup.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (1 == PPSFullScreenNotifyActivity.this.f13775r) {
                    ax axVar = new ax();
                    axVar.d(de.a((Object) 1));
                    PPSFullScreenNotifyActivity.this.b("2", axVar);
                    PPSFullScreenNotifyActivity.this.c();
                }
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.ys
    public void c() {
        PPSFullScreenNotifyView pPSFullScreenNotifyView = this.f13765g;
        if (pPSFullScreenNotifyView != null) {
            pPSFullScreenNotifyView.setVisibility(8);
        }
        PPSFullScreenNotifyOptimizeView pPSFullScreenNotifyOptimizeView = this.f13766h;
        if (pPSFullScreenNotifyOptimizeView != null) {
            pPSFullScreenNotifyOptimizeView.setVisibility(8);
        }
        finish();
    }

    public String d() {
        GlobalShareData globalShareDataB;
        String callingPackage = getCallingPackage();
        if (TextUtils.isEmpty(callingPackage)) {
            callingPackage = dh.b((Activity) this);
        }
        if (TextUtils.isEmpty(callingPackage) && (globalShareDataB = ic.b()) != null) {
            callingPackage = globalShareDataB.c();
        }
        if (TextUtils.isEmpty(callingPackage)) {
            try {
                return getIntent().getStringExtra("caller_package_name");
            } catch (Throwable th2) {
                q.e("get caller error:", a(), th2);
            }
        }
        return callingPackage;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onBackPressed() {
        String strAc = this.f13767i.ac();
        boolean zBA = af.a(this).bA(strAc);
        lw.b(a(), "onBackPressed dialogDismiss: %S; pkgName: %s", Boolean.valueOf(zBA), strAc);
        if (zBA) {
            super.onBackPressed();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        bt.a(this, 3);
        super.onCreate(bundle);
        this.f13771n = d();
        lw.b(a(), "onCreate");
        try {
            a(getIntent());
        } catch (Throwable th2) {
            q.e("init error when create:", a(), th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        if (lw.a()) {
            lw.a(a(), "onDestroy");
        }
        super.onDestroy();
        b((Context) this);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        lw.b(a(), "onNewIntent");
        super.onNewIntent(intent);
        this.f13774q = true;
        try {
            a(intent);
        } catch (Throwable th2) {
            q.e("init error when create:", a(), th2);
        }
    }
}
