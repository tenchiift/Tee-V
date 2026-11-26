package com.huawei.openalliance.ad.ppskit.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.nz;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class PPSLabelSourceView extends RelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private PPSLabelView f19187a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private TextView f19188b;

    public PPSLabelSourceView(Context context) {
        super(context, null);
    }

    public PPSLabelSourceView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public PPSLabelSourceView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
    }

    public PPSLabelSourceView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10);
    }

    private int a(boolean z10) {
        return z10 ? R.layout.hiad_ad_label_source_with_click_core : R.layout.hiad_ad_label_source_core;
    }

    public void a(Context context, boolean z10) {
        View.inflate(context, a(z10), this);
        this.f19187a = (PPSLabelView) findViewById(R.id.hiad_ad_label);
        this.f19188b = (TextView) findViewById(R.id.hiad_ad_source);
    }

    public void a(nz nzVar, ContentRecord contentRecord, boolean z10) {
        PPSLabelView pPSLabelView = this.f19187a;
        if (pPSLabelView != null) {
            pPSLabelView.a(nzVar, contentRecord, z10);
        }
    }

    public PPSLabelView getAdLabel() {
        return this.f19187a;
    }

    public TextView getAdSource() {
        return this.f19188b;
    }
}
