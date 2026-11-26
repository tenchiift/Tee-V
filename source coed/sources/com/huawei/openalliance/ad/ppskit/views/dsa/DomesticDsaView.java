package com.huawei.openalliance.ad.ppskit.views.dsa;

import android.content.Context;
import android.graphics.Bitmap;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.bk;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.f;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import com.huawei.openalliance.ad.ppskit.views.PPSLabelView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class DomesticDsaView extends PPSBaseDialogContentView {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f19621q = "DomesticDsaView";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final float f19622r = 0.66f;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final float f19623s = 0.5f;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private static final float f19624t = 0.5f;
    private static final float u = 0.28f;
    private ContentRecord A;
    private PPSLabelView.c B;
    private a C;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected Boolean f19625p;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private RelativeLayout f19626v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private TextView f19627w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private View f19628x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private RelativeLayout f19629y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private TextView f19630z;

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

    private void a(final a aVar) {
        lw.b(f19621q, "initWhyThisAd");
        this.f19629y.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                a aVar2;
                lw.a(DomesticDsaView.f19621q, "why this ad click");
                boolean zA = ay.a(DomesticDsaView.this.getContext(), DomesticDsaView.this.A);
                lw.a(DomesticDsaView.f19621q, "jump to dsa page: %s", Boolean.valueOf(zA));
                if (!zA || (aVar2 = aVar) == null) {
                    return;
                }
                aVar2.a();
            }
        });
    }

    private void d() {
        a(this.C);
        e();
        a();
        f();
    }

    private void e() {
        if (this.f19628x == null || this.f19626v == null) {
            lw.b(f19621q, "partingLine or splashFeedbackClick view not init");
            return;
        }
        Boolean bool = this.f19625p;
        if (bool == null || !bool.booleanValue()) {
            lw.b(f19621q, "not need show splash feedback");
            return;
        }
        this.f19628x.setVisibility(0);
        this.f19626v.setVisibility(0);
        this.f19626v.setOnClickListener(new View.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (DomesticDsaView.this.B != null) {
                    DomesticDsaView.this.B.a(view);
                }
            }
        });
        if (ay.a(this.A.bl(), this.A.bk())) {
            return;
        }
        this.f19629y.setVisibility(8);
        this.f19628x.setVisibility(8);
    }

    private void f() {
        if (ay.h(getContext())) {
            TextView textView = this.f19627w;
            if (textView != null) {
                textView.setTextSize(1, 28.0f);
            }
            TextView textView2 = this.f19630z;
            if (textView2 != null) {
                textView2.setTextSize(1, 28.0f);
            }
        }
    }

    private void g() {
        if (this.f19067c != null) {
            this.f19067c.measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
            float measuredWidth = this.f19067c.getMeasuredWidth();
            float fP = f.p(getContext());
            float f10 = measuredWidth / fP;
            this.f19068d = f10;
            this.f19072h = (int) (fP * f10);
            lw.a(f19621q, "fitTvViewWidth: viewWidthPercent: %s, mViewWidth: %s", Float.valueOf(f10), Integer.valueOf(this.f19072h));
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void a() {
        try {
            lw.b(f19621q, "adapterView mFeedbackViewPaddingLeft = %s, mFeedbackViewPaddingRight= %s", Integer.valueOf(this.f19073k), Integer.valueOf(this.f19074l));
            if (b()) {
                this.f19066b.setPadding(this.f19073k, 0, this.f19074l, 0);
                this.f19066b.requestLayout();
                this.f19066b.getViewTreeObserver().addOnGlobalLayoutListener(this.f19077o);
            }
        } catch (Throwable th2) {
            lw.c(f19621q, "adapterView error, %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void a(Context context) {
        try {
            View viewInflate = ah.z(getContext()) ? LayoutInflater.from(context).inflate(R.layout.hiad_domestic_dsa_view_core_tv, this) : LayoutInflater.from(context).inflate(R.layout.hiad_domestic_dsa_view_core, this);
            if (viewInflate == null) {
                return;
            }
            this.f19066b = viewInflate.findViewById(R.id.dom_dsa_view_root);
            this.f19067c = viewInflate.findViewById(R.id.dsa_scrollview);
            this.f19628x = viewInflate.findViewById(R.id.splash_feedback_line);
            this.f19626v = (RelativeLayout) viewInflate.findViewById(R.id.splash_feedback_btn);
            this.f19627w = (TextView) viewInflate.findViewById(R.id.splash_feedback_tv);
            this.f19629y = (RelativeLayout) viewInflate.findViewById(R.id.why_this_ad_btn);
            this.f19630z = (TextView) viewInflate.findViewById(R.id.why_this_ad_tv);
        } catch (Throwable th2) {
            lw.c(f19621q, "initView error, %s", th2.getClass().getSimpleName());
        }
    }

    public void a(boolean z10, PPSLabelView.c cVar) {
        this.f19625p = Boolean.valueOf(z10);
        this.B = cVar;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void b(Context context) {
        if (dh.c()) {
            Bitmap bitmapB = bk.b(getResources().getDrawable(R.drawable.hiad_feedback_right_arrow));
            ImageView imageView = (ImageView) findViewById(R.id.why_this_ad_right_arrow);
            if (imageView != null) {
                imageView.setImageBitmap(bitmapB);
            }
            ImageView imageView2 = (ImageView) findViewById(R.id.splash_feedback_right_arrow);
            if (imageView2 != null) {
                imageView2.setImageBitmap(bitmapB);
            }
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void c() {
        RelativeLayout relativeLayout = this.f19629y;
        if (relativeLayout != null) {
            relativeLayout.performClick();
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void c(Context context) {
        if (ah.l(context)) {
            this.f19068d = 0.5f;
        } else if (ah.m(context) && ah.n(context)) {
            this.f19068d = 0.5f;
        } else {
            this.f19068d = ah.z(context) ? u : f19622r;
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void d(Context context) {
        if (ah.z(getContext())) {
            g();
        } else {
            super.d(context);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void setAdContentData(AdContentData adContentData) {
        if (adContentData == null) {
            return;
        }
        ContentRecord contentRecord = new ContentRecord();
        this.A = contentRecord;
        contentRecord.X(adContentData.aC());
        this.A.h(adContentData.aD());
        this.A.e(adContentData.i());
        this.A.d(adContentData.h());
        this.A.v(adContentData.av());
        this.A.P(adContentData.aw());
        this.A.x(adContentData.aE());
        d();
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void setContentInfo(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return;
        }
        this.A = contentRecord;
        d();
    }

    public void setDsaJumpListener(a aVar) {
        this.C = aVar;
    }
}
