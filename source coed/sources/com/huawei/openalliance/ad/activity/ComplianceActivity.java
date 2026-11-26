package com.huawei.openalliance.ad.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.AdvertiserInfo;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.eu;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.constant.w;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.SafeIntent;
import com.huawei.openalliance.ad.utils.aa;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.p;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ComplianceActivity extends a {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private static final String f13087m = "ComplianceActivity";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final int f13088n = 2;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private static b f13089o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private boolean f13090p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private final AdContentData f13091q = new AdContentData();

    public static void Code(Context context, View view, AdContentData adContentData, boolean z10) {
        if (view == null) {
            return;
        }
        try {
            int[] iArr = new int[2];
            view.getLocationInWindow(iArr);
            ex.V(f13087m, "startFeedbackActivity, anchorView.getLocationInWindow [x,y]= %d, %d", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
            int[] iArr2 = new int[2];
            view.getLocationOnScreen(iArr2);
            int[] iArr3 = {view.getMeasuredWidth(), view.getMeasuredHeight()};
            view.getViewTreeObserver().addOnGlobalLayoutListener(new a.ViewTreeObserverOnGlobalLayoutListenerC0137a(view, context, iArr2));
            Code(context, iArr, iArr3, adContentData, z10);
        } catch (Throwable th2) {
            ex.I(f13087m, "start Activity error: %s", th2.getClass().getSimpleName());
        }
    }

    public static void Code(Context context, int[] iArr, int[] iArr2, AdContentData adContentData, boolean z10) {
        if (Code(adContentData)) {
            return;
        }
        Intent intent = new Intent(context, (Class<?>) ComplianceActivity.class);
        intent.putExtra("anchor_location", iArr);
        intent.putExtra("anchor_size", iArr2);
        intent.setFlags(65536);
        if (!(context instanceof Activity)) {
            intent.addFlags(268435456);
        }
        String strAc = adContentData.ac();
        if (TextUtils.isEmpty(strAc)) {
            strAc = adContentData.ab();
        }
        intent.putExtra("why_this_ad_url", strAc);
        intent.putExtra("dsa_url", adContentData.aO());
        intent.putExtra("dsa_switch", adContentData.aP());
        intent.putExtra("compliance", aa.V(adContentData.aK()));
        intent.putExtra("show_why_this_Ad", z10);
        intent.setClipData(w.cH);
        bb.Code(context, intent);
    }

    public static void Code(b bVar) {
        f13089o = bVar;
    }

    private static boolean Code(AdContentData adContentData) {
        if (!p.Code()) {
            return adContentData == null;
        }
        ex.V(f13087m, "repeat click too fast");
        return true;
    }

    private void F() {
        RelativeLayout relativeLayout = this.f13110i;
        if (relativeLayout == null || this.f13104c == null || this.f13105d == null) {
            return;
        }
        relativeLayout.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.activity.ComplianceActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ComplianceActivity.this.finish();
            }
        });
        this.f13104c.setViewClickListener(new eu() { // from class: com.huawei.openalliance.ad.activity.ComplianceActivity.2
            @Override // com.huawei.hms.ads.eu
            public void Code() {
                ComplianceActivity.this.finish();
            }
        });
        this.f13105d.setViewClickListener(new eu() { // from class: com.huawei.openalliance.ad.activity.ComplianceActivity.3
            @Override // com.huawei.hms.ads.eu
            public void Code() {
                ComplianceActivity.this.finish();
            }
        });
    }

    public static void S() {
        f13089o = null;
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public boolean B() {
        SafeIntent safeIntent = new SafeIntent(getIntent());
        String stringExtra = safeIntent.getStringExtra("why_this_ad_url");
        String stringExtra2 = safeIntent.getStringExtra("compliance");
        if (!TextUtils.isEmpty(stringExtra2)) {
            this.f13091q.D((List<AdvertiserInfo>) aa.V(stringExtra2, List.class, AdvertiserInfo.class));
        }
        this.f13090p = safeIntent.getBooleanExtra("show_why_this_Ad", false);
        String stringExtra3 = safeIntent.getStringExtra("dsa_url");
        boolean booleanExtra = safeIntent.getBooleanExtra("dsa_switch", false);
        this.f13091q.L(stringExtra);
        this.f13091q.L(booleanExtra);
        this.f13091q.w(stringExtra3);
        return super.B();
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public void Code() {
        this.f13110i = (RelativeLayout) findViewById(R.id.compliance_activity_root);
        this.j = findViewById(R.id.margin_view);
        this.f13111k = findViewById(R.id.compliance_anchor_view);
        this.f13104c = (PPSBaseDialogContentView) findViewById(R.id.top_compliance_view);
        this.f13107f = (ImageView) findViewById(R.id.top_compliance_iv);
        this.f13105d = (PPSBaseDialogContentView) findViewById(R.id.bottom_compliance_view);
        this.f13108g = (ImageView) findViewById(R.id.bottom_compliance_iv);
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public void I() {
        C();
        this.f13106e.Code(this.L, this.f13102a);
        this.f13106e.setShowWhyThisAd(this.f13090p);
        this.f13106e.setAdContentData(this.f13091q);
    }

    @Override // com.huawei.openalliance.ad.activity.a
    public int V() {
        return R.layout.hiad_activity_compliance;
    }

    @Override // com.huawei.openalliance.ad.activity.a, com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void finish() {
        super.finish();
        b bVar = f13089o;
        if (bVar != null) {
            bVar.V();
        }
    }

    @Override // com.huawei.openalliance.ad.activity.a, com.huawei.openalliance.ad.activity.c, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        F();
        b bVar = f13089o;
        if (bVar != null) {
            bVar.Code();
        }
    }
}
