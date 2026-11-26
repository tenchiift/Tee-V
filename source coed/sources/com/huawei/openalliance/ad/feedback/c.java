package com.huawei.openalliance.ad.feedback;

import android.view.View;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.utils.ad;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public class c {
    private int I;
    private final List<View> V = new ArrayList();
    private int Z = 0;

    public int Code() {
        return this.I;
    }

    public void Code(int i10) {
        this.Z = i10;
    }

    public void Code(int i10, int i11, int i12, int i13, int i14, int i15) {
        if (ad.Code(this.V)) {
            return;
        }
        if (i10 == -1) {
            int measuredWidth = (i14 - this.Z) + i12 + i11 + i15;
            for (int size = this.V.size() - 1; size >= 0; size--) {
                this.V.get(size).layout(measuredWidth, i13, this.V.get(size).getMeasuredWidth() + measuredWidth, this.V.get(size).getMeasuredHeight() + i13);
                measuredWidth += this.V.get(size).getMeasuredWidth() + i15;
            }
            return;
        }
        if (i10 == 0) {
            int size2 = ((((this.V.size() - 1) * i15) + i14) - this.Z) / (this.V.size() + 1);
            for (View view : this.V) {
                int i16 = i12 + size2;
                view.layout(i16, i13, view.getMeasuredWidth() + i16, view.getMeasuredHeight() + i13);
                i12 = i16 + view.getMeasuredWidth();
            }
            return;
        }
        if (i10 != 1) {
            ex.V("FlowLayoutLine", "lineMode error");
            return;
        }
        for (View view2 : this.V) {
            view2.layout(i12, i13, view2.getMeasuredWidth() + i12, view2.getMeasuredHeight() + i13);
            i12 += view2.getMeasuredWidth() + i15;
        }
    }

    public void Code(View view) {
        this.V.add(view);
        if (this.I < view.getMeasuredHeight()) {
            this.I = view.getMeasuredHeight();
        }
    }
}
