package com.huawei.openalliance.ad.ppskit.activity;

import android.content.Intent;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.dn;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView;
import com.huawei.openalliance.ad.ppskit.yt;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class DomesticDsaActivity extends BaseDialogActivity {
    private static final float A = 6.0f;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public static final String f13625w = "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private static final String f13626z = "DomesticDsaActivity";
    private AdContentData B;

    public class a implements com.huawei.openalliance.ad.ppskit.views.dsa.a {
        private a() {
        }

        @Override // com.huawei.openalliance.ad.ppskit.views.dsa.a
        public void a() {
            DomesticDsaActivity.this.finish();
        }
    }

    private void i() {
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f13601m;
        if (pPSBaseDialogContentView instanceof DomesticDsaView) {
            ((DomesticDsaView) pPSBaseDialogContentView).setDsaJumpListener(new a());
        }
        PPSBaseDialogContentView pPSBaseDialogContentView2 = this.f13602n;
        if (pPSBaseDialogContentView2 instanceof DomesticDsaView) {
            ((DomesticDsaView) pPSBaseDialogContentView2).setDsaJumpListener(new a());
        }
    }

    private void j() {
        RelativeLayout relativeLayout = this.f13607s;
        if (relativeLayout == null || this.f13601m == null || this.f13602n == null) {
            return;
        }
        relativeLayout.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                DomesticDsaActivity.this.finish();
            }
        });
        this.f13601m.setViewClickListener(new yt() { // from class: com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.3
            @Override // com.huawei.openalliance.ad.ppskit.yt
            public void a() {
                DomesticDsaActivity.this.finish();
            }
        });
        this.f13602n.setViewClickListener(new yt() { // from class: com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.4
            @Override // com.huawei.openalliance.ad.ppskit.yt
            public void a() {
                DomesticDsaActivity.this.finish();
            }
        });
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity, com.huawei.openalliance.ad.ppskit.msgnotify.b
    public void a(String str, Intent intent) {
        if (TextUtils.isEmpty(str) || intent == null) {
            lw.b(f13626z, "msgName or msgData is empty!");
            return;
        }
        lw.a(f13626z, "onMessageNotify msgName:%s", str);
        try {
            String action = intent.getAction();
            lw.b(f13626z, "FeedbackEventReceiver action = %s", action);
            if (!"com.huawei.ads.feedback.action.ANCHOR_LOCATION_CHANGE".equals(action) && !"com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY".equals(action)) {
                return;
            }
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.activity.DomesticDsaActivity.1
                @Override // java.lang.Runnable
                public void run() {
                    DomesticDsaActivity.this.finish();
                }
            });
        } catch (Throwable th2) {
            q.e("error: ", f13626z, th2);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public int d() {
        return R.layout.hiad_activity_dsa;
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public void d_() {
        this.f13607s = (RelativeLayout) findViewById(R.id.dsa_activity_root);
        this.f13608t = findViewById(R.id.margin_view);
        this.u = findViewById(R.id.dsa_anchor_view);
        this.f13601m = (PPSBaseDialogContentView) findViewById(R.id.top_dsa_view);
        this.f13604p = (ImageView) findViewById(R.id.top_dsa_iv);
        this.f13602n = (PPSBaseDialogContentView) findViewById(R.id.bottom_dsa_view);
        this.f13605q = (ImageView) findViewById(R.id.bottom_dsa_iv);
        i();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public void e() {
        h();
        this.f13603o.a(this.j, this.f13599k);
        this.f13603o.setAdContentData(this.B);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public boolean e_() {
        this.B = (AdContentData) bq.b(this, new SafeIntent(getIntent()).getStringExtra("content_data"), AdContentData.class, new Class[0]);
        return super.e_();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void finish() {
        lw.a(f13626z, "finish");
        super.finish();
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity
    public void g() {
        ImageView imageView;
        float f10;
        int iA = ay.a(this, 36.0f);
        int i10 = this.f13595f;
        int i11 = (this.f13596g - i10) - iA;
        lw.a(f13626z, "mAnchorViewLoc: %s, mAnchorViewSize: %s", Integer.valueOf(this.j[0]), Integer.valueOf(this.f13599k[0]));
        int iA2 = ((this.j[0] + this.f13599k[0]) - ay.a(this, 6.0f)) - (iA / 2);
        if (iA2 >= i10) {
            i10 = iA2;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (dh.c()) {
            imageView = this.f13606r;
            f10 = -i11;
        } else {
            imageView = this.f13606r;
            f10 = i11;
        }
        imageView.setX(f10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.activity.BaseDialogActivity, com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity, com.huawei.openalliance.ad.ppskit.activity.SafeActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        lw.a(f13626z, "onCreate");
        super.onCreate(bundle);
        j();
    }
}
