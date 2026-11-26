package com.huawei.openalliance.ad.views.dialog;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.d;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import com.huawei.openalliance.ad.views.PPSBaseDialogContentView;
import java.lang.ref.WeakReference;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseDialog extends RelativeLayout {
    protected int B;
    protected int C;
    protected View D;
    protected View F;
    protected int I;
    protected int[] L;
    protected RelativeLayout S;
    protected int V;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int[] f20771a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected float f20772b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected PPSBaseDialogContentView f20773c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected PPSBaseDialogContentView f20774d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected PPSBaseDialogContentView f20775e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected ImageView f20776f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected ImageView f20777g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected ImageView f20778h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected Context f20779i;
    protected int j;

    public static class a implements View.OnClickListener {
        private WeakReference<View> Code;

        public a(View view) {
            this.Code = new WeakReference<>(view);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            View view2 = this.Code.get();
            if (view2 != null) {
                view2.setVisibility(8);
            }
        }
    }

    public PPSBaseDialog(Context context) {
        super(context);
        this.f20772b = 6.0f;
        this.j = -1;
        Code(context);
    }

    public PPSBaseDialog(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f20772b = 6.0f;
        this.j = -1;
        Code(context);
    }

    public PPSBaseDialog(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f20772b = 6.0f;
        this.j = -1;
        Code(context);
    }

    public PPSBaseDialog(Context context, int[] iArr, int[] iArr2) {
        super(context);
        this.f20772b = 6.0f;
        this.j = -1;
        this.L = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f20771a = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        Code(context);
    }

    public PPSBaseDialog(Context context, int[] iArr, int[] iArr2, int i10) {
        super(context);
        this.f20772b = 6.0f;
        this.j = i10;
        this.L = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f20771a = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        Code(context);
    }

    private void Code(Context context) {
        LayoutInflater.from(context).inflate(getLayoutId(), this);
        this.f20779i = context.getApplicationContext();
        I();
        F();
        D();
        S();
    }

    private void Code(boolean z10) {
        int i10 = z10 ? 8 : 0;
        int i11 = z10 ? 0 : 8;
        this.f20773c.setVisibility(i10);
        this.f20776f.setVisibility(i10);
        this.f20777g.setVisibility(i11);
        this.f20774d.setVisibility(i11);
        this.f20775e = z10 ? this.f20774d : this.f20773c;
        this.f20778h = z10 ? this.f20777g : this.f20776f;
    }

    private void D() {
        if (B() && bb.I()) {
            int[] iArr = this.L;
            int i10 = (this.V - iArr[0]) - this.f20771a[0];
            iArr[0] = i10;
            ex.V("PPSAdvertiserInfoDialog", "rtl mAnchorViewLoc[x,y]= %d, %d", Integer.valueOf(i10), Integer.valueOf(this.L[1]));
        }
    }

    private void F() {
        Code();
        if (Build.VERSION.SDK_INT >= 29) {
            this.S.setForceDarkAllowed(false);
        }
        RelativeLayout relativeLayout = this.S;
        relativeLayout.setOnClickListener(new a(relativeLayout));
    }

    private void L() {
        if (!B()) {
            V();
            return;
        }
        ViewGroup.LayoutParams layoutParams = this.F.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            int[] iArr = this.L;
            layoutParams2.width = iArr[0];
            layoutParams2.height = iArr[1];
            this.F.setLayoutParams(layoutParams2);
        }
        ViewGroup.LayoutParams layoutParams3 = this.D.getLayoutParams();
        if (layoutParams3 instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) layoutParams3;
            int[] iArr2 = this.f20771a;
            layoutParams4.width = iArr2[0];
            layoutParams4.height = iArr2[1];
            this.D.setLayoutParams(layoutParams4);
        }
    }

    private void S() {
        if (!B()) {
            V();
            return;
        }
        RelativeLayout relativeLayout = this.S;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(0);
        }
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f20775e;
        if (pPSBaseDialogContentView != null) {
            pPSBaseDialogContentView.Code(this.L, this.f20771a);
        }
        a();
        L();
        Z();
        b();
    }

    private RelativeLayout.LayoutParams V(boolean z10) {
        int i10;
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f20775e;
        if (pPSBaseDialogContentView == null) {
            return null;
        }
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) pPSBaseDialogContentView.getLayoutParams();
        boolean zB = m.B(this.f20779i);
        boolean z11 = m.C(this.f20779i) && (1 == (i10 = this.B) || 9 == i10);
        boolean z12 = m.S(this.f20779i) && m.F(this.f20779i);
        if (!z10) {
            int iF = w.f(this.f20779i);
            if (cl.Code(this.f20779i).Code(this.f20779i)) {
                iF = Math.max(iF, cl.Code(this.f20779i).Code(this.S));
            }
            layoutParams.setMargins(0, iF, 0, 0);
            return layoutParams;
        }
        if (!zB && !z11 && !z12) {
            return layoutParams;
        }
        layoutParams.setMargins(0, 0, 0, Math.max(w.V(this.f20779i, 40.0f), bb.S(this.f20779i)));
        return layoutParams;
    }

    private void a() {
        if (!B()) {
            V();
            return;
        }
        boolean z10 = (this.f20771a[1] / 2) + this.L[1] <= this.I / 2;
        Code(z10);
        RelativeLayout.LayoutParams layoutParamsV = V(z10);
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f20775e;
        if (pPSBaseDialogContentView == null || layoutParamsV == null) {
            return;
        }
        pPSBaseDialogContentView.setLayoutParams(layoutParamsV);
    }

    private void b() {
        if (!B()) {
            V();
            return;
        }
        ex.V("PPSAdvertiserInfoDialog", "getRealOrientation orientation %s", Integer.valueOf(this.B));
        if (C()) {
            com.huawei.openalliance.ad.views.dialog.a.Code(this.f20779i, this.B, this.f20778h, this.f20775e, this.V, 12);
        } else {
            com.huawei.openalliance.ad.views.dialog.a.Code(this.f20779i, this.B, this.f20778h, this.f20775e, this.V);
        }
    }

    public boolean B() {
        int[] iArr = this.L;
        boolean z10 = iArr != null && iArr.length == 2;
        int[] iArr2 = this.f20771a;
        return z10 && (iArr2 != null && iArr2.length == 2);
    }

    public boolean C() {
        return this.j == 1;
    }

    public abstract void Code();

    public void I() {
        this.V = d.V(this.f20779i);
        this.I = d.Code(this.f20779i);
        this.B = bb.c(this.f20779i);
        this.C = w.V(this.f20779i, 22.0f);
    }

    public void V() {
        RelativeLayout relativeLayout = this.S;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(8);
        }
    }

    public void Z() {
        ImageView imageView;
        float f10;
        if (!B()) {
            V();
            return;
        }
        int iV = w.V(this.f20779i, 36.0f);
        int i10 = this.C;
        int i11 = (this.V - i10) - iV;
        int i12 = ((this.f20771a[0] / 2) + this.L[0]) - (iV / 2);
        if (i12 >= i10) {
            i10 = i12;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (bb.I()) {
            imageView = this.f20778h;
            f10 = -i11;
        } else {
            imageView = this.f20778h;
            f10 = i11;
        }
        imageView.setX(f10);
    }

    public PPSBaseDialogContentView getBottomDialogView() {
        return this.f20774d;
    }

    public abstract int getLayoutId();

    @Override // android.view.View
    public RelativeLayout getRootView() {
        return this.S;
    }

    public PPSBaseDialogContentView getTopDialogView() {
        return this.f20773c;
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        V();
    }

    public void setAdContent(AdContentData adContentData) {
        this.f20775e.setAdContentData(adContentData);
        S();
    }

    public void setScreenHeight(int i10) {
        if (i10 > 0) {
            this.I = i10;
        }
    }

    public void setScreenWidth(int i10) {
        if (i10 > 0) {
            this.V = i10;
        }
    }
}
