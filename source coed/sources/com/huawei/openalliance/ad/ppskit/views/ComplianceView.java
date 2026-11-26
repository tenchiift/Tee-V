package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdvertiserInfo;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.br;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.yt;
import java.util.List;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class ComplianceView extends PPSBaseDialogContentView {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f18934p = "ComplianceView";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private static final String f18935x = ", ";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private View f18936q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private TextView f18937r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private RelativeLayout f18938s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private AdContentData f18939t;
    private ImageView u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private TextView f18940v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private yt f18941w;

    public ComplianceView(Context context) {
        super(context);
    }

    public ComplianceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public ComplianceView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    private void d() {
        if (this.f18936q == null || this.f18938s == null) {
            lw.b(f18934p, "partingLine or whyThisAdClick view not init");
            return;
        }
        Boolean bool = this.f19075m;
        if (bool != null && !bool.booleanValue()) {
            lw.b(f18934p, "not need show why this ad");
            return;
        }
        this.f18936q.setVisibility(0);
        this.f18938s.setVisibility(0);
        this.f18938s.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.ComplianceView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PPSBaseDialogContentView.a aVar;
                if (ComplianceView.this.f18939t != null) {
                    if (ay.a(ComplianceView.this.getContext(), ComplianceView.this.f18939t) && (aVar = ComplianceView.this.f19076n) != null) {
                        aVar.a();
                    }
                    if (ComplianceView.this.f18941w != null) {
                        ComplianceView.this.f18941w.a();
                    }
                }
            }
        });
    }

    private void e() {
        String value;
        AdContentData adContentData = this.f18939t;
        if (adContentData != null) {
            List<AdvertiserInfo> listAz = adContentData.az();
            StringBuffer stringBuffer = new StringBuffer();
            if (br.a(listAz)) {
                lw.b(f18934p, "complianceInfo is null");
                return;
            }
            for (int i10 = 0; i10 < listAz.size(); i10++) {
                if (i10 != listAz.size() - 1) {
                    stringBuffer.append(listAz.get(i10).getValue());
                    value = f18935x;
                } else {
                    value = listAz.get(i10).getValue();
                }
                stringBuffer.append(value);
            }
            TextView textView = this.f18937r;
            if (textView != null) {
                textView.setText(stringBuffer);
            }
        }
    }

    private void f() {
        d();
        e();
        a();
        g();
    }

    private void g() {
        TextView textView;
        if (!ay.h(getContext()) || (textView = this.f18937r) == null || this.f18940v == null) {
            return;
        }
        textView.setTextSize(1, 28.0f);
        this.f18940v.setTextSize(1, 28.0f);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void a() {
        try {
            lw.b(f18934p, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s", Integer.valueOf(this.f19073k), Integer.valueOf(this.f19074l));
            if (b()) {
                this.f19066b.setPadding(this.f19073k, 0, this.f19074l, 0);
                this.f19066b.requestLayout();
                this.f19066b.getViewTreeObserver().addOnGlobalLayoutListener(this.f19077o);
            }
        } catch (Throwable th2) {
            lw.c(f18934p, "adapterView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void a(Context context) {
        try {
            View viewInflate = LayoutInflater.from(context).inflate(R.layout.hiad_compliance_choice_view, this);
            this.f19066b = viewInflate.findViewById(R.id.compliance_view_root);
            this.f18936q = viewInflate.findViewById(R.id.why_this_ad_line);
            this.f18937r = (TextView) viewInflate.findViewById(R.id.compliance_info);
            this.f18938s = (RelativeLayout) viewInflate.findViewById(R.id.why_this_ad_btn);
            this.f19067c = viewInflate.findViewById(R.id.compliance_scrollview);
            this.f18940v = (TextView) viewInflate.findViewById(R.id.why_this_ad_tv);
        } catch (Throwable th2) {
            lw.c(f18934p, "initView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void b(Context context) {
        ImageView imageView = (ImageView) findViewById(R.id.right_arrow);
        this.u = imageView;
        if (imageView != null) {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_feedback_right_arrow);
            if (dh.c()) {
                this.u.setImageBitmap(bk.b(drawable));
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void setAdContentData(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        this.f18939t = adContentData;
        f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void setContentInfo(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        AdContentData adContentData = new AdContentData();
        this.f18939t = adContentData;
        adContentData.j(contentRecord.bb());
        this.f18939t.z(contentRecord.ad());
        f();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void setViewClickListener(yt ytVar) {
        this.f18941w = ytVar;
    }
}
