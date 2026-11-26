package com.huawei.openalliance.ad.views.dsa;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.base.R;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.utils.z;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.views.PPSLabelView;

/* JADX INFO: loaded from: classes3.dex */
public class DomesticDsaView extends PPSBaseDialogContentView {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f20783g = "DomesticDsaView";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final float f20784h = 0.56f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final float f20785i = 0.4f;
    private static final float j = 0.4f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected Boolean f20786f;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private RelativeLayout f20787k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private TextView f20788l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private View f20789m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private RelativeLayout f20790n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private TextView f20791o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private AdContentData f20792p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private PPSLabelView.d f20793q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private a f20794r;

    public DomesticDsaView(Context context) {
        super(context);
    }

    public DomesticDsaView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public DomesticDsaView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    public DomesticDsaView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
    }

    private void B() {
        if (w.d(getContext())) {
            TextView textView = this.f20788l;
            if (textView != null) {
                textView.setTextSize(1, 28.0f);
            }
            TextView textView2 = this.f20791o;
            if (textView2 != null) {
                textView2.setTextSize(1, 28.0f);
            }
        }
    }

    private void C() {
        TextView textView = this.f20788l;
        if (textView == null || textView.getVisibility() != 0) {
            return;
        }
        this.f20788l.post(new Runnable() { // from class: com.huawei.openalliance.ad.views.dsa.DomesticDsaView.3
            @Override // java.lang.Runnable
            public void run() {
                if (DomesticDsaView.this.f20791o == null || DomesticDsaView.this.f20791o.getVisibility() != 0) {
                    return;
                }
                int iMax = Math.max(DomesticDsaView.this.f20791o.getWidth(), DomesticDsaView.this.f20788l.getWidth());
                DomesticDsaView.this.f20791o.setWidth(iMax);
                DomesticDsaView.this.f20788l.setWidth(iMax);
            }
        });
    }

    private void I() {
        if (this.f20789m == null || this.f20787k == null) {
            ex.V(f20783g, "partingLine or splashFeedbackClick view not init");
            return;
        }
        Boolean bool = this.f20786f;
        if (bool == null || !bool.booleanValue()) {
            ex.V(f20783g, "not need show splash feedback");
            return;
        }
        this.f20789m.setVisibility(0);
        this.f20787k.setVisibility(0);
        this.f20787k.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.dsa.DomesticDsaView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DomesticDsaView.this.f20793q != null) {
                    DomesticDsaView.this.f20793q.Code(view);
                }
            }
        });
        if (w.Code(this.f20792p.aP(), this.f20792p.aO())) {
            return;
        }
        this.f20790n.setVisibility(8);
        this.f20789m.setVisibility(8);
    }

    private void Z() {
        this.f20790n.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.views.dsa.DomesticDsaView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (!w.Code(DomesticDsaView.this.getContext(), DomesticDsaView.this.f20792p) || DomesticDsaView.this.f20794r == null) {
                    return;
                }
                DomesticDsaView.this.f20794r.Code();
            }
        });
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code() {
        try {
            ex.V(f20783g, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s", Integer.valueOf(this.f20495b), Integer.valueOf(this.f20496c));
            if (V()) {
                this.I.setPadding(this.f20495b, 0, this.f20496c, 0);
                this.I.requestLayout();
                this.I.getViewTreeObserver().addOnGlobalLayoutListener(this.f20498e);
            }
        } catch (Throwable th2) {
            ex.I(f20783g, "adapterView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Code(Context context) {
        try {
            View viewInflate = LayoutInflater.from(context).inflate(R.layout.hiad_domestic_dsa_view, this);
            this.I = viewInflate.findViewById(R.id.dom_dsa_view_root);
            this.B = viewInflate.findViewById(R.id.dsa_scrollview);
            this.f20789m = viewInflate.findViewById(R.id.splash_feedback_line);
            this.f20787k = (RelativeLayout) viewInflate.findViewById(R.id.splash_feedback_btn);
            this.f20788l = (TextView) viewInflate.findViewById(R.id.splash_feedback_tv);
            this.f20790n = (RelativeLayout) viewInflate.findViewById(R.id.why_this_ad_btn);
            this.f20791o = (TextView) viewInflate.findViewById(R.id.why_this_ad_tv);
        } catch (Throwable th2) {
            ex.I(f20783g, "initView error, %s", th2.getClass().getSimpleName());
        }
    }

    public void Code(boolean z10, PPSLabelView.d dVar) {
        this.f20786f = Boolean.valueOf(z10);
        this.f20793q = dVar;
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void I(Context context) {
        if (m.B(context)) {
            this.C = 0.4f;
        } else if (m.S(context) && m.F(context)) {
            this.C = 0.4f;
        } else {
            this.C = f20784h;
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void V(Context context) {
        if (bb.I()) {
            Bitmap bitmapV = z.V(getResources().getDrawable(R.drawable.hiad_feedback_right_arrow));
            ImageView imageView = (ImageView) findViewById(R.id.why_this_ad_right_arrow);
            if (imageView != null) {
                imageView.setImageBitmap(bitmapV);
            }
            ImageView imageView2 = (ImageView) findViewById(R.id.splash_feedback_right_arrow);
            if (imageView2 != null) {
                imageView2.setImageBitmap(bitmapV);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void Z(Context context) {
        super.Z(context);
        ViewGroup.LayoutParams layoutParams = this.B.getLayoutParams();
        layoutParams.width = -2;
        this.B.setLayoutParams(layoutParams);
        TextView textView = this.f20791o;
        if (textView != null && textView.getVisibility() == 0) {
            this.f20791o.setMaxWidth(this.L);
        }
        TextView textView2 = this.f20788l;
        if (textView2 == null || textView2.getVisibility() != 0) {
            return;
        }
        this.f20788l.setMaxWidth(this.L);
    }

    @Override // com.huawei.openalliance.ad.views.PPSBaseDialogContentView
    public void setAdContentData(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        this.f20792p = adContentData;
        Z();
        I();
        Code();
        B();
        C();
    }

    public void setDsaJumpListener(a aVar) {
        this.f20794r = aVar;
    }
}
