package com.huawei.openalliance.ad.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fx;
import com.huawei.hms.ads.fy;
import com.huawei.openalliance.ad.inter.data.m;

/* JADX INFO: loaded from: classes3.dex */
public abstract class NativeMediaView extends AutoScaleSizeRelativeLayout {
    private static final String S = "NativeMediaView";
    protected m B;
    protected fx C;
    private fy D;
    boolean I;
    boolean V;

    public NativeMediaView(Context context) {
        super(context);
        this.V = false;
        this.I = false;
        this.C = new fx(this) { // from class: com.huawei.openalliance.ad.views.NativeMediaView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                NativeMediaView.this.Code();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(int i10) {
                NativeMediaView.this.Code(i10);
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i10) {
                NativeMediaView.this.Code(0);
            }
        };
    }

    public NativeMediaView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.V = false;
        this.I = false;
        this.C = new fx(this) { // from class: com.huawei.openalliance.ad.views.NativeMediaView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                NativeMediaView.this.Code();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(int i10) {
                NativeMediaView.this.Code(i10);
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i10) {
                NativeMediaView.this.Code(0);
            }
        };
    }

    public NativeMediaView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.V = false;
        this.I = false;
        this.C = new fx(this) { // from class: com.huawei.openalliance.ad.views.NativeMediaView.1
            @Override // com.huawei.hms.ads.fx
            public void Code() {
                NativeMediaView.this.Code();
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(int i11) {
                NativeMediaView.this.Code(i11);
            }

            @Override // com.huawei.hms.ads.fx
            public void Code(long j, int i11) {
                NativeMediaView.this.Code(0);
            }
        };
    }

    public void B() {
    }

    public void Code() {
    }

    public void Code(int i10) {
        String str = S;
        ex.V(str, "visiblePercentage is " + i10);
        fy fyVar = this.D;
        if (fyVar != null) {
            fyVar.Code(i10);
        }
        if (i10 >= getAutoPlayAreaPercentageThresshold()) {
            this.I = false;
            if (this.V) {
                return;
            }
            this.V = true;
            V();
            return;
        }
        this.V = false;
        int hiddenAreaPercentageThreshhold = getHiddenAreaPercentageThreshhold();
        ex.V(str, "HiddenAreaPercentageThreshhold is " + hiddenAreaPercentageThreshhold);
        if (i10 > 100 - hiddenAreaPercentageThreshhold) {
            if (this.I) {
                B();
            }
            this.I = false;
        } else {
            if (this.I) {
                return;
            }
            this.I = true;
            I();
        }
    }

    public void I() {
    }

    public void V() {
    }

    public int getAutoPlayAreaPercentageThresshold() {
        return 100;
    }

    public int getHiddenAreaPercentageThreshhold() {
        return 10;
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        fx fxVar = this.C;
        if (fxVar != null) {
            fxVar.D();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        fx fxVar = this.C;
        if (fxVar != null) {
            fxVar.L();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        fx fxVar = this.C;
        if (fxVar != null) {
            fxVar.a();
        }
    }

    public void setNativeAd(com.huawei.openalliance.ad.inter.data.g gVar) {
        this.B = gVar instanceof m ? (m) gVar : null;
    }

    public void setViewShowAreaListener(fy fyVar) {
        this.D = fyVar;
    }
}
