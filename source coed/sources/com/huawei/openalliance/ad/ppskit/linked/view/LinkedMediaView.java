package com.huawei.openalliance.ad.ppskit.linked.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import com.huawei.openalliance.ad.ppskit.ll;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.nw;
import com.huawei.openalliance.ad.ppskit.views.AutoScaleSizeRelativeLayout;

/* JADX INFO: loaded from: classes3.dex */
public abstract class LinkedMediaView extends AutoScaleSizeRelativeLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f16616a = "LinkedMediaView";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final int f16617b = 100;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f16618g = 10;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected ll f16619c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    boolean f16620d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    boolean f16621e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected nw f16622f;

    public LinkedMediaView(Context context) {
        super(context);
        this.f16620d = false;
        this.f16621e = false;
        this.f16622f = new nw(this) { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView.1
            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a() {
                LinkedMediaView.this.k();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(int i10) {
                LinkedMediaView.this.a(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(long j, int i10) {
                LinkedMediaView.this.a(0);
            }
        };
    }

    public LinkedMediaView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f16620d = false;
        this.f16621e = false;
        this.f16622f = new nw(this) { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView.1
            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a() {
                LinkedMediaView.this.k();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(int i10) {
                LinkedMediaView.this.a(i10);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(long j, int i10) {
                LinkedMediaView.this.a(0);
            }
        };
    }

    public LinkedMediaView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f16620d = false;
        this.f16621e = false;
        this.f16622f = new nw(this) { // from class: com.huawei.openalliance.ad.ppskit.linked.view.LinkedMediaView.1
            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a() {
                LinkedMediaView.this.k();
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(int i11) {
                LinkedMediaView.this.a(i11);
            }

            @Override // com.huawei.openalliance.ad.ppskit.nw
            public void a(long j, int i11) {
                LinkedMediaView.this.a(0);
            }
        };
    }

    public void a(int i10) {
        String str = f16616a;
        lw.b(str, "visiblePercentage is " + i10);
        if (i10 >= getAutoPlayAreaPercentageThresshold()) {
            this.f16621e = false;
            if (this.f16620d) {
                return;
            }
            this.f16620d = true;
            f();
            return;
        }
        this.f16620d = false;
        int hiddenAreaPercentageThreshhold = getHiddenAreaPercentageThreshhold();
        lw.b(str, "HiddenAreaPercentageThreshhold is " + hiddenAreaPercentageThreshhold);
        if (i10 > 100 - hiddenAreaPercentageThreshhold) {
            if (this.f16621e) {
                h();
            }
            this.f16621e = false;
        } else {
            if (this.f16621e) {
                return;
            }
            this.f16621e = true;
            g();
        }
    }

    public void f() {
    }

    public void g() {
    }

    public int getAutoPlayAreaPercentageThresshold() {
        return 100;
    }

    public int getHiddenAreaPercentageThreshhold() {
        return 10;
    }

    public void h() {
    }

    public void k() {
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        nw nwVar = this.f16622f;
        if (nwVar != null) {
            nwVar.e();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        nw nwVar = this.f16622f;
        if (nwVar != null) {
            nwVar.f();
        }
    }

    @Override // android.view.View
    public void onVisibilityChanged(View view, int i10) {
        super.onVisibilityChanged(view, i10);
        nw nwVar = this.f16622f;
        if (nwVar != null) {
            nwVar.g();
        }
    }

    public void setLinkedNativeAd(ll llVar) {
        if (llVar != null) {
            this.f16619c = llVar;
        } else {
            this.f16619c = null;
        }
    }
}
