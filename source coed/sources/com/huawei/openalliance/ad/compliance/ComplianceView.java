package com.huawei.openalliance.ad.compliance;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.AdvertiserInfo;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.eu;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.ad;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.utils.z;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class ComplianceView extends PPSBaseDialogContentView {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f13141f = "ComplianceView";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private static final String f13142n = ", ";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private View f13143g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private TextView f13144h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private RelativeLayout f13145i;
    private AdContentData j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private TextView f13146k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private eu f13147l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private ImageView f13148m;

    public ComplianceView(Context context) {
        super(context);
    }

    public ComplianceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public ComplianceView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    private void B() {
        TextView textView;
        if (!w.d(getContext()) || (textView = this.f13144h) == null || this.f13146k == null) {
            return;
        }
        textView.setTextSize(1, 28.0f);
        this.f13146k.setTextSize(1, 28.0f);
    }

    private void I() {
        if (this.f13143g == null || this.f13145i == null) {
            ex.V(f13141f, "partingLine or whyThisAdClick view not init");
            return;
        }
        Boolean bool = this.f20497d;
        if (bool != null && !bool.booleanValue()) {
            ex.V(f13141f, "not need show why this ad");
            return;
        }
        this.f13143g.setVisibility(0);
        this.f13145i.setVisibility(0);
        this.f13145i.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.compliance.ComplianceView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (ComplianceView.this.j != null) {
                    w.Code(ComplianceView.this.getContext(), ComplianceView.this.j);
                    if (ComplianceView.this.f13147l != null) {
                        ComplianceView.this.f13147l.Code();
                    }
                }
            }
        });
    }

    private void Z() {
        String value;
        AdContentData adContentData = this.j;
        if (adContentData != null) {
            List<AdvertiserInfo> listAK = adContentData.aK();
            StringBuffer stringBuffer = new StringBuffer();
            if (ad.Code(listAK)) {
                ex.V(f13141f, "complianceInfo is null");
                return;
            }
            for (int i10 = 0; i10 < listAK.size(); i10++) {
                if (i10 != listAK.size() - 1) {
                    stringBuffer.append(listAK.get(i10).getValue());
                    value = f13142n;
                } else {
                    value = listAK.get(i10).getValue();
                }
                stringBuffer.append(value);
            }
            TextView textView = this.f13144h;
            if (textView != null) {
                textView.setText(stringBuffer);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code() {
        try {
            ex.V(f13141f, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s", Integer.valueOf(this.f20495b), Integer.valueOf(this.f20496c));
            if (V()) {
                this.I.setPadding(this.f20495b, 0, this.f20496c, 0);
                this.I.requestLayout();
                this.I.getViewTreeObserver().addOnGlobalLayoutListener(this.f20498e);
            }
        } catch (Throwable th2) {
            ex.I(f13141f, "adapterView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code(Context context) {
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.hiad_compliance_choice_view, this);
        this.I = viewInflate.findViewById(R.id.compliance_view_root);
        this.f13143g = viewInflate.findViewById(R.id.why_this_ad_line);
        this.f13144h = (TextView) viewInflate.findViewById(R.id.compliance_info);
        this.f13145i = (RelativeLayout) viewInflate.findViewById(R.id.why_this_ad_btn);
        this.B = viewInflate.findViewById(R.id.compliance_scrollview);
        this.f13146k = (TextView) viewInflate.findViewById(R.id.why_this_ad_tv);
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void V(Context context) {
        ImageView imageView = (ImageView) findViewById(R.id.right_arrow);
        this.f13148m = imageView;
        if (imageView != null) {
            Drawable drawable = getResources().getDrawable(R.drawable.hiad_feedback_right_arrow);
            if (bb.I()) {
                this.f13148m.setImageBitmap(z.V(drawable));
            }
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void setAdContentData(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        this.j = adContentData;
        I();
        Z();
        Code();
        B();
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void setViewClickListener(eu euVar) {
        this.f13147l = euVar;
    }
}
