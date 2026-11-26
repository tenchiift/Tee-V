package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.inter.data.AppInfo;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.Cdo;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSAppDetailTemplateView extends PPSAppDetailView {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18988d = "PPSAppDetailTemplateView";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private TextView f18989e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private TextView f18990f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f18991g;

    public PPSAppDetailTemplateView(Context context) {
        super(context);
    }

    public PPSAppDetailTemplateView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSAppDetailTemplateView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    private void a(TextView textView, int i10) {
        if (textView != null) {
            textView.setTextSize(1, i10);
        }
    }

    private void b(Context context) {
        if (!ay.h(context)) {
            lw.b(f18988d, "do not deal elderly font.");
            return;
        }
        TextView textView = this.f18989e;
        if (textView == null || this.f18990f == null) {
            lw.c(f18988d, "appName or appDeveloper tv is null.");
            return;
        }
        a(textView, 28);
        a(this.f18990f, 21);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, (int) Cdo.a(context, 4), 0, 0);
        if (this.f18991g == 4) {
            this.f18990f.setLayoutParams(layoutParams);
        } else {
            this.f18989e.setLayoutParams(layoutParams);
            this.f18990f.setLayoutParams(layoutParams);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView
    public int a(Context context) {
        return this.f18991g == 4 ? R.layout.hiad_landing_app_detail_insretemplate4 : R.layout.hiad_landing_app_detail_template_custom;
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView
    public void a() {
        super.a();
        this.f18989e = (TextView) findViewById(R.id.app_name);
        this.f18990f = (TextView) findViewById(R.id.app_develop_name);
        AppInfo appInfo = getAppInfo();
        if (appInfo != null) {
            this.f18989e.setText(appInfo.getAppName());
            this.f18990f.setText(appInfo.getDeveloperName());
        }
        b(getContext());
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.PPSAppDetailView
    public void a(Context context, AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes;
        if (attributeSet == null || (typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23384b)) == null) {
            return;
        }
        try {
            int integer = typedArrayObtainStyledAttributes.getInteger(0, 2);
            this.f18991g = integer;
            lw.a(f18988d, "insreTemplate %s", Integer.valueOf(integer));
        } finally {
            typedArrayObtainStyledAttributes.recycle();
        }
    }
}
