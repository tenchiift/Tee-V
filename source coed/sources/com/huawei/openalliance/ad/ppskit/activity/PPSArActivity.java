package com.huawei.openalliance.ad.ppskit.activity;

import android.app.ActionBar;
import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.MenuItem;
import android.view.ViewGroup;
import androidx.appcompat.widget.q;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.IArSceneView;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.IXrKitFeature;
import com.huawei.featurelayer.sharedfeature.xrkit.sdk.remoteloader.XrKitFeatureFactory;
import com.huawei.hms.framework.common.hianalytics.WiseOpenHianalyticsData;
import com.huawei.openalliance.ad.ppskit.ay;
import com.huawei.openalliance.ad.ppskit.beans.metadata.ImageInfo;
import com.huawei.openalliance.ad.ppskit.beans.metadata.XRInfo;
import com.huawei.openalliance.ad.ppskit.constant.ac;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.di;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.constant.ga;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.ez;
import com.huawei.openalliance.ad.ppskit.handlers.af;
import com.huawei.openalliance.ad.ppskit.handlers.m;
import com.huawei.openalliance.ad.ppskit.inter.listeners.i;
import com.huawei.openalliance.ad.ppskit.inter.listeners.j;
import com.huawei.openalliance.ad.ppskit.l;
import com.huawei.openalliance.ad.ppskit.le;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.te;
import com.huawei.openalliance.ad.ppskit.uriaction.p;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.cm;
import com.huawei.openalliance.ad.ppskit.utils.db;
import com.huawei.openalliance.ad.ppskit.utils.de;
import com.huawei.openalliance.ad.ppskit.utils.dg;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.utils.f;
import com.huawei.openalliance.ad.ppskit.utils.n;
import com.huawei.openalliance.ad.ppskit.utils.r;
import com.huawei.openalliance.ad.ppskit.views.PPSArView;
import com.huawei.openalliance.ad.ppskit.views.dialog.c;
import com.huawei.openalliance.ad.ppskit.xe;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Callable;
import org.json.JSONObject;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSArActivity extends PPSBaseActivity implements i, j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String f13724a = "xrinfo";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String f13725b = "1";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final int f13726c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f13727d = 1;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int f13728e = 2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f13729g = "PPSArActivity";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String[] f13730h = {"android.permission.CAMERA"};

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f13731i = "file:///android_asset/ar/sceneBackground.png";
    private static final int j = 1;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private PPSArView f13733k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private Context f13734l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Intent f13735m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private ContentRecord f13736n;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private IXrKitFeature f13738p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private IArSceneView f13739q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private ay f13740r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private String f13741s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f13742t;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    Map<String, String> f13732f = new HashMap();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private List<com.huawei.openalliance.ad.ppskit.augreality.view.a> f13737o = new ArrayList();
    private l u = new AnonymousClass1();

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity$1, reason: invalid class name */
    public class AnonymousClass1 implements l {
        public AnonymousClass1() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.l
        public void a() {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.1.2
                @Override // java.lang.Runnable
                public void run() {
                    lw.c(PPSArActivity.f13729g, "copy files error");
                    PPSArActivity.this.m();
                    PPSArActivity.this.finish();
                }
            });
        }

        @Override // com.huawei.openalliance.ad.ppskit.l
        public void a(final ContentRecord contentRecord) {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.1.1
                @Override // java.lang.Runnable
                public void run() {
                    lw.b(PPSArActivity.f13729g, "copy files success");
                    PPSArActivity.this.f13736n = contentRecord;
                    PPSArActivity.this.a(true);
                    PPSArActivity.this.c(false);
                    dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.1.1.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if (PPSArActivity.this.f13739q != null) {
                                lw.b(PPSArActivity.f13729g, "sceneView resume");
                                PPSArActivity.this.f13739q.resume();
                            }
                        }
                    });
                }
            });
        }
    }

    private com.huawei.openalliance.ad.ppskit.augreality.view.a a(XRInfo xRInfo) {
        String str = "1";
        try {
            String strC = xRInfo.a().c();
            ImageInfo imageInfoE = xRInfo.e();
            Drawable drawable = (imageInfoE == null || TextUtils.isEmpty(imageInfoE.c())) ? null : (Drawable) bk.a(this, imageInfoE.c(), aw.hq).first;
            if (drawable == null) {
                drawable = getResources().getDrawable(R.drawable.hiad_default_app_icon);
            }
            Drawable drawable2 = drawable;
            String strC2 = f13731i;
            ImageInfo imageInfoD = xRInfo.d();
            if (imageInfoD != null && !TextUtils.isEmpty(imageInfoD.c())) {
                strC2 = imageInfoD.c();
            }
            String str2 = strC2;
            ContentRecord contentRecord = this.f13736n;
            com.huawei.openalliance.ad.ppskit.augreality.view.a aVar = new com.huawei.openalliance.ad.ppskit.augreality.view.a(strC, drawable2, str2, "", de.e(xRInfo.f()), de.e(xRInfo.g()), contentRecord != null ? Uri.parse(contentRecord.w()) : null);
            if (!"1".equals(xRInfo.c())) {
                str = "0";
            }
            aVar.f(str);
            return aVar;
        } catch (Throwable th2) {
            q.e("Exception setCardItem:", f13729g, th2);
            return null;
        }
    }

    private String a(String str, boolean z10, String str2) {
        String strA;
        if (ao.k(str) || ao.k(str2)) {
            lw.b(f13729g, "file name is invalid");
            return null;
        }
        try {
            Uri uri = Uri.parse(str);
            if (Build.VERSION.SDK_INT >= 24 || TextUtils.equals("content", uri.getScheme())) {
                String strJ = ao.j(str);
                if (lw.a()) {
                    lw.a(f13729g, "file name:%s", strJ);
                }
                strA = ao.a(this.f13734l, uri, strJ, str2);
            } else {
                strA = ao.a(uri);
            }
            if (lw.a()) {
                lw.a(f13729g, "path:%s", strA);
            }
            if (!TextUtils.isEmpty(strA)) {
                if (!z10) {
                    return strA;
                }
                return et.f14873c + strA;
            }
        } catch (Throwable unused) {
            lw.c(f13729g, "copy image error");
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(ContentRecord contentRecord, l lVar) {
        lw.b(f13729g, "start to copy ar files");
        boolean z10 = true;
        List<XRInfo> listB = b(true);
        if (br.a(listB)) {
            lVar.a();
            return;
        }
        for (XRInfo xRInfo : listB) {
            ImageInfo imageInfoA = xRInfo.a();
            if (imageInfoA != null && a(xRInfo.d(), true, f13724a, 0) && a(xRInfo.e(), false, f13724a, 1)) {
                if (!a(imageInfoA, true, f13724a + File.separator + imageInfoA.j(), 2) || !a(imageInfoA.i(), imageInfoA.j())) {
                }
            }
            z10 = false;
        }
        if (lVar != null) {
            if (z10) {
                lVar.a(contentRecord);
            } else {
                lVar.a();
            }
        }
    }

    private void a(Map<String, String> map, final ContentRecord contentRecord) {
        if (bv.a(map)) {
            return;
        }
        String str = (String) (Build.VERSION.SDK_INT >= 24 ? j$.util.Map.EL.getOrDefault(map, di.B, null) : map.get(di.B));
        if (str == null || !de.d(str, "1")) {
            return;
        }
        lw.a(f13729g, "insert fat content");
        k();
        l();
        if (contentRecord != null) {
            r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.4
                @Override // java.lang.Runnable
                public void run() {
                    m.a(PPSArActivity.this).a(contentRecord);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(boolean z10) {
        List<XRInfo> listB = b(z10);
        if (br.a(listB)) {
            lw.c(f13729g, "there is no ar");
            return;
        }
        lw.b(f13729g, "size:" + listB.size());
        this.f13737o.clear();
        for (int i10 = 0; i10 < listB.size(); i10++) {
            com.huawei.openalliance.ad.ppskit.augreality.view.a aVarA = a(listB.get(i10));
            if (aVarA != null) {
                this.f13737o.add(aVarA);
            }
        }
    }

    private void a(String[] strArr) {
        c cVar = new c(this);
        cVar.a(this);
        cVar.show();
        lw.b(f13729g, "handlePermissionsRefuse");
    }

    private boolean a(ImageInfo imageInfo, boolean z10, String str, int i10) {
        if (imageInfo == null) {
            return true;
        }
        String strC = imageInfo.c();
        if (TextUtils.isEmpty(strC)) {
            return true;
        }
        if (lw.a()) {
            lw.a(f13729g, "try to copy file:%s", strC);
        }
        String strA = a(strC, z10, str);
        if (TextUtils.isEmpty(strA)) {
            if (i10 == 0) {
                strA = f13731i;
            } else {
                if (i10 != 1) {
                    return false;
                }
                strA = null;
            }
        }
        imageInfo.c(strA);
        return true;
    }

    private boolean a(List<String> list, String str) {
        if (!br.a(list) && !TextUtils.isEmpty(str)) {
            for (String str2 : list) {
                if (!TextUtils.isEmpty(str2)) {
                    StringBuilder sb2 = new StringBuilder(f13724a);
                    String str3 = File.separator;
                    sb2.append(str3);
                    sb2.append(str2.substring(str2.indexOf(str), str2.lastIndexOf(str3)));
                    String string = sb2.toString();
                    if (lw.a()) {
                        lw.a(f13729g, "copy attachment:%s, to subdir:%s", str2, string);
                    }
                    TextUtils.isEmpty(a(str2, false, string));
                }
            }
        }
        return true;
    }

    private List<XRInfo> b(boolean z10) {
        String str;
        ContentRecord contentRecord = this.f13736n;
        if (contentRecord == null) {
            str = "there is no adLandingPageData";
        } else {
            if (contentRecord.d() != null) {
                if (z10) {
                    List<XRInfo> listAx = this.f13736n.ax();
                    if (br.a(listAx)) {
                        return null;
                    }
                    return listAx;
                }
                List<XRInfo> listC = this.f13736n.d().C();
                if (br.a(listC)) {
                    return null;
                }
                f.b(this.f13734l, listC);
                return listC;
            }
            str = "there is no MetaData";
        }
        lw.c(f13729g, str);
        return null;
    }

    private void b(String str) {
        ay ayVar = this.f13740r;
        if (ayVar != null) {
            ayVar.d(this.f13741s, this.f13736n, str);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c(boolean z10) {
        if (this.f13733k != null) {
            this.f13733k = null;
        }
        this.f13733k = (PPSArView) findViewById(R.id.pps_ar_view);
        this.f13738p = XrKitFeatureFactory.createXrKitFeature(this.f13734l);
        lw.b(f13729g, "create ar sceneView");
        this.f13739q = this.f13738p.createArSceneView(this.f13734l);
        this.f13733k.setOnArViewLitener(this);
        this.f13733k.a(this.f13736n, this.f13739q, this.f13737o, this.f13742t, this.f13732f, z10);
    }

    private void j() {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.5
            @Override // java.lang.Runnable
            public void run() {
                StringBuilder sbD = androidx.appcompat.app.q.d(db.b(ah.f(PPSArActivity.this.f13734l)));
                String str = File.separator;
                String strG = androidx.transition.j.g(sbD, str, "pps", str, PPSArActivity.f13724a);
                if (lw.a()) {
                    lw.a(PPSArActivity.f13729g, "delete file:%s", strG);
                }
                ao.h(strG);
            }
        });
    }

    private void k() {
        r.b(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.6
            @Override // java.lang.Runnable
            public void run() {
                JSONObject jSONObject = new JSONObject();
                try {
                    jSONObject.put("caller_package_name", PPSArActivity.this.f13741s);
                    jSONObject.put("slotid", PPSArActivity.this.f13736n.g());
                    le.b(PPSArActivity.this).a(ez.f15649b, jSONObject.toString(), null, null);
                } catch (Throwable th2) {
                    lw.c(PPSArActivity.f13729g, "updateConfig error: %s", th2.getClass().getSimpleName());
                }
            }
        });
    }

    private void l() {
        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.7
            @Override // java.lang.Runnable
            public void run() {
                new te(PPSArActivity.this).b(af.a(PPSArActivity.this).k(PPSArActivity.this.f13741s));
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean m() {
        ContentRecord contentRecord;
        xe xeVarA = p.a((Context) this, this.f13736n, this.f13732f, false);
        ay ayVar = this.f13740r;
        if (ayVar != null && (contentRecord = this.f13736n) != null) {
            ayVar.d(contentRecord.ac(), this.f13736n, ac.f14093b);
        }
        return xeVarA.a();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void a() {
        setRequestedOrientation(1);
        dh.a((Activity) this, 14);
        setContentView(R.layout.hiad_activity_ar);
        this.f13757x = (ViewGroup) findViewById(R.id.hiad_ar_layout);
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.i
    public void a(String str) {
        if (str.equals("1")) {
            lw.b(f13729g, "onChangeDisplayModel: change to 3D");
            b(ac.f14094c);
        } else {
            if (!str.equals("2")) {
                lw.b(f13729g, "onChangeDisplayModel: other");
                return;
            }
            lw.b(f13729g, "onChangeDisplayModel: change to AR");
            b(ac.f14095d);
            String[] strArr = f13730h;
            if (cm.a(this, strArr)) {
                return;
            }
            cm.a(this, strArr, 1);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public String b() {
        return f13729g;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void b_() {
        ViewGroup viewGroup = this.f13757x;
        if (viewGroup != null) {
            ((ViewGroup) viewGroup.getParent()).removeView(this.f13757x);
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x00a6  */
    /* JADX WARN: Code duplicated, block: B:32:0x00ab A[Catch: all -> 0x00c1, TRY_LEAVE, TryCatch #1 {all -> 0x00c1, blocks: (B:28:0x0098, B:30:0x00a7, B:32:0x00ab), top: B:62:0x0098 }] */
    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity
    public void c_() {
        ContentRecord contentRecord;
        Context applicationContext = getApplicationContext();
        this.f13734l = applicationContext;
        try {
            if (!dh.Q(applicationContext)) {
                lw.c(f13729g, "Xr kit IS NOT EXIST");
                finish();
                return;
            }
        } catch (Throwable unused) {
            lw.c(f13729g, "XrKitFeatureFactory IS NOT EXIST");
            finish();
        }
        this.f13741s = c();
        Intent intent = getIntent();
        this.f13735m = intent;
        boolean z10 = true;
        Map<String, String> map = (Map) bq.b(intent.getStringExtra("arLinkedParams"), Map.class, String.class);
        if (map != null && !map.isEmpty()) {
            this.f13732f = map;
        }
        try {
            String str = this.f13741s;
            if (ga.a(str, n.d(this, str)) && this.f13736n == null) {
                String stringExtra = this.f13735m.getStringExtra("contentRecord");
                if (lw.a()) {
                    lw.a(f13729g, "adcontent from intent:%s", stringExtra);
                }
                if (TextUtils.isEmpty(stringExtra) || (contentRecord = (ContentRecord) bq.b(stringExtra, ContentRecord.class, new Class[0])) == null || br.a(contentRecord.ax())) {
                    z10 = false;
                } else {
                    this.f13736n = contentRecord;
                    contentRecord.x(this.f13741s);
                    try {
                        r.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.2
                            @Override // java.lang.Runnable
                            public void run() {
                                PPSArActivity pPSArActivity = PPSArActivity.this;
                                pPSArActivity.a(pPSArActivity.f13736n, PPSArActivity.this.u);
                            }
                        });
                        a(this.f13732f, contentRecord);
                    } catch (Throwable unused2) {
                        lw.c(b(), "fail to get adLandingPageData");
                    }
                }
                if (this.f13736n == null) {
                    final String stringExtra2 = this.f13735m.getStringExtra("content_id");
                    this.f13736n = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.3
                        @Override // java.util.concurrent.Callable
                        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                        public ContentRecord call() {
                            PPSArActivity pPSArActivity = PPSArActivity.this;
                            return com.huawei.openalliance.ad.ppskit.r.a(pPSArActivity, pPSArActivity.f13741s, stringExtra2, PPSArActivity.this.f13735m);
                        }
                    });
                }
            } else {
                z10 = false;
                if (this.f13736n == null) {
                    final String stringExtra3 = this.f13735m.getStringExtra("content_id");
                    this.f13736n = (ContentRecord) dg.b(new Callable<ContentRecord>() { // from class: com.huawei.openalliance.ad.ppskit.activity.PPSArActivity.3
                        @Override // java.util.concurrent.Callable
                        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                        public ContentRecord call() {
                            PPSArActivity pPSArActivity = PPSArActivity.this;
                            return com.huawei.openalliance.ad.ppskit.r.a(pPSArActivity, pPSArActivity.f13741s, stringExtra3, PPSArActivity.this.f13735m);
                        }
                    });
                }
            }
        } catch (Throwable unused3) {
            z10 = false;
        }
        if (this.f13736n == null) {
            lw.b(f13729g, "adLandingPageData is null");
            finish();
            return;
        }
        try {
            ActionBar actionBar = getActionBar();
            if (actionBar != null) {
                actionBar.hide();
            }
            List<Integer> listJ = this.f13736n.J();
            if (listJ != null) {
                for (int i10 = 0; i10 < listJ.size(); i10++) {
                    if (300 == listJ.get(i10).intValue()) {
                        listJ.remove(i10);
                    }
                }
            }
            this.f13736n.e(listJ);
            this.f13736n.e(a(this.f13735m));
            com.huawei.openalliance.ad.ppskit.ao aoVar = new com.huawei.openalliance.ad.ppskit.ao(this.f13734l);
            this.f13740r = aoVar;
            aoVar.d(this.f13741s, this.f13736n, ac.f14092a);
            if (z10) {
                return;
            }
            a(false);
            c(false);
        } catch (Throwable th2) {
            lw.c(b(), "onCreate ex: ".concat(th2.getClass().getSimpleName()));
            lw.a(5, th2);
            finish();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.i
    public void g() {
        lw.a(f13729g, "onClose");
        j();
        finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.j
    public void h() {
    }

    @Override // com.huawei.openalliance.ad.ppskit.inter.listeners.j
    public void i() {
        if (this.f13734l == null) {
            return;
        }
        Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS");
        intent.setFlags(268435456);
        intent.setData(Uri.fromParts(WiseOpenHianalyticsData.UNION_PACKAGE, this.f13734l.getPackageName(), null));
        startActivity(intent);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        lw.a(f13729g, "onBackPressed");
        j();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        if (configuration == null) {
            return;
        }
        lw.a(f13729g, "onConfigurationChanged");
        super.onConfigurationChanged(configuration);
        if (this.f13739q != null) {
            lw.b(f13729g, "sceneView destroy");
            this.f13739q.destroy();
        }
        c(true);
        if (this.f13739q != null) {
            lw.b(f13729g, "sceneView resume");
            this.f13739q.resume();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.f13742t = bundle.getInt("cardIndex");
        }
        lw.b(f13729g, "cardIndex:" + this.f13742t);
        try {
            c_();
        } catch (Throwable th2) {
            q.e("onCreate error:", f13729g, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        lw.b(f13729g, "onDestroy");
        if (this.f13739q != null) {
            lw.b(f13729g, "sceneView destroy");
            this.f13739q.destroy();
        }
        IXrKitFeature iXrKitFeature = this.f13738p;
        if (iXrKitFeature != null) {
            XrKitFeatureFactory.releaseFeature(iXrKitFeature);
        }
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() != 16908332) {
            return super.onOptionsItemSelected(menuItem);
        }
        finish();
        return true;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onPause() {
        super.onPause();
        lw.b(f13729g, "onPause");
        if (this.f13739q != null) {
            lw.b(f13729g, "sceneView pause");
            this.f13739q.pause();
        }
    }

    @Override // android.app.Activity
    public void onRequestPermissionsResult(int i10, String[] strArr, int[] iArr) {
        lw.b(f13729g, "requestCode:" + i10);
        if (1 == i10) {
            super.onRequestPermissionsResult(i10, strArr, iArr);
            lw.b(f13729g, "onRequestPermissionsResult counts: " + strArr.length + ':' + iArr.length);
            boolean z10 = false;
            for (int i11 = 0; i11 < iArr.length; i11++) {
                if (iArr[i11] != 0) {
                    if (!(Build.VERSION.SDK_INT >= 23 ? shouldShowRequestPermissionRationale(strArr[i11]) : false)) {
                        z10 = true;
                    }
                }
            }
            if (z10) {
                a(strArr);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onResume() {
        super.onResume();
        lw.b(f13729g, "onResume");
        if (this.f13739q != null) {
            lw.b(f13729g, "sceneView resume");
            this.f13739q.resume();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        if (bundle != null) {
            bundle.putInt("cardIndex", this.f13733k.getmCurrentIndex());
        }
    }
}
