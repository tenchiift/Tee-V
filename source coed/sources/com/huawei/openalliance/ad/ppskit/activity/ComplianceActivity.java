package com.huawei.openalliance.ad.ppskit.activity;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.k;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.an;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.ppskit.yt;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class ComplianceActivity extends BaseDialogActivity {
    private static k B = null;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private static final String f13620w = "ComplianceActivity";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final int f13621z = 2;
    private final AdContentData A = new AdContentData();
    private boolean C;

    public static void a(Context context, View view, AdContentData adContentData, boolean z10) {
        if (an.a()) {
            lw.b(f13620w, "repeat click too fast");
            return;
        }
        if (adContentData == null || view == null) {
            return;
        }
        try {
            int[] iArr = new int[2];
            view.getLocationInWindow(iArr);
            lw.b(f13620w, "startFeedbackActivity, anchorView.getLocationInWindow [x,y]= %d, %d", Integer.valueOf(iArr[0]), Integer.valueOf(iArr[1]));
            int[] iArr2 = new int[2];
            view.getLocationOnScreen(iArr2);
            view.getViewTreeObserver().addOnGlobalLayoutListener(new BaseDialogActivity.b(view, context, iArr2));
            int[] iArr3 = {view.getMeasuredWidth(), view.getMeasuredHeight()};
            Intent intent = new Intent(context, (Class<?>) ComplianceActivity.class);
            intent.putExtra("anchor_location", iArr);
            intent.putExtra("anchor_size", iArr3);
            intent.setFlags(65536);
            if (!(context instanceof Activity)) {
                intent.addFlags(268435456);
            }
            String strAb = adContentData.ab();
            if (TextUtils.isEmpty(strAb)) {
                strAb = adContentData.aa();
            }
            intent.putExtra("why_this_ad_url", strAb);
            intent.putExtra("compliance", bq.b(adContentData.az()));
            intent.putExtra("show_why_this_Ad", z10);
            intent.putExtra("dsa_url", adContentData.aC());
            intent.putExtra("dsa_switch", adContentData.aD());
            intent.setClipData(aw.ko);
            dh.a(context, intent);
        } catch (Throwable th2) {
            lw.c(f13620w, "start Activity error: %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(k kVar) {
        B = kVar;
    }

    public static void i() {
        B = null;
    }

    private void j() {
        RelativeLayout relativeLayout = this.f13607s;
        if (relativeLayout == null || this.f13601m == null || this.f13602n == null) {
            return;
        }
        relativeLayout.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ComplianceActivity.this.finish();
            }
        });
        this.f13601m.setViewClickListener(new yt() { // from class: com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.2
            @Override // com.huawei.openalliance.ad.ppskit.yt
            public void a() {
                ComplianceActivity.this.finish();
            }
        });
        this.f13602n.setViewClickListener(new yt() { // from class: com.huawei.openalliance.ad.ppskit.activity.ComplianceActivity.3
            @Override // com.huawei.openalliance.ad.ppskit.yt
            public void a() {
                ComplianceActivity.this.finish();
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public int d() {
        return R.layout.hiad_compliance_activity;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public void d_() {
        this.f13607s = (RelativeLayout) findViewById(R.id.compliance_activity_adcore);
        this.f13608t = findViewById(R.id.margin_view);
        this.u = findViewById(R.id.compliance_anchor_view);
        this.f13601m = (PPSBaseDialogContentView) findViewById(R.id.top_compliance_view);
        this.f13604p = (ImageView) findViewById(R.id.top_compliance_iv);
        this.f13602n = (PPSBaseDialogContentView) findViewById(R.id.bottom_compliance_view);
        this.f13605q = (ImageView) findViewById(R.id.bottom_compliance_iv);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public void e() {
        h();
        this.f13603o.a(this.j, this.f13599k);
        this.f13603o.setShowWhyThisAd(this.C);
        this.f13603o.setAdContentData(this.A);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public boolean e_() {
        SafeIntent safeIntent = new SafeIntent(getIntent());
        String stringExtra = safeIntent.getStringExtra("why_this_ad_url");
        String stringExtra2 = safeIntent.getStringExtra("compliance");
        if (!TextUtils.isEmpty(stringExtra2)) {
            this.A.j((List<AdvertiserInfo>) bq.b(stringExtra2, List.class, AdvertiserInfo.class));
        }
        String stringExtra3 = safeIntent.getStringExtra("dsa_url");
        boolean booleanExtra = safeIntent.getBooleanExtra("dsa_switch", false);
        this.C = safeIntent.getBooleanExtra("show_why_this_Ad", false);
        this.A.h(booleanExtra);
        this.A.H(stringExtra3);
        this.A.z(stringExtra);
        return super.e_();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void finish() {
        k kVar = B;
        if (kVar != null) {
            kVar.b();
        }
        super.finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        j();
        k kVar = B;
        if (kVar != null) {
            kVar.a();
        }
    }
}
