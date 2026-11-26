package com.huawei.openalliance.ad.ppskit.views.dsa;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import com.huawei.openalliance.ad.ppskit.utils.ay;

/* JADX INFO: loaded from: classes3.dex */
public class DomesticDsaSplashView extends DomesticDsaView {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final int f19619q = 12;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final int f19620r = 5;

    public DomesticDsaSplashView(Context context) {
        super(context);
    }

    public DomesticDsaSplashView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public DomesticDsaSplashView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    public DomesticDsaSplashView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.dsa.DomesticDsaView, com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView
    public void a(Context context) {
        super.a(context);
        View view = this.f19067c;
        if (view != null) {
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) view.getLayoutParams();
            int iA = ay.a(getContext(), 12.0f);
            layoutParams.setMargins(iA, iA, iA, iA);
            this.f19067c.setLayoutParams(layoutParams);
            this.f19067c.setElevation(ay.a(getContext(), 5.0f));
        }
    }
}
