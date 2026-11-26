package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;

/* JADX INFO: loaded from: classes3.dex */
public class WrapContentHeightGalleryView extends PPSGalleryView {
    public WrapContentHeightGalleryView(Context context) {
        super(context);
    }

    public WrapContentHeightGalleryView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.PPSGalleryView, android.view.View
    public void onMeasure(int i10, int i11) {
        int iMax = 0;
        for (int i12 = 0; i12 < getChildCount(); i12++) {
            View childAt = getChildAt(i12);
            childAt.measure(i10, View.MeasureSpec.makeMeasureSpec(0, 0));
            iMax = Math.max(childAt.getMeasuredHeight(), iMax);
        }
        super.onMeasure(i10, View.MeasureSpec.makeMeasureSpec(iMax, 1073741824));
    }
}
