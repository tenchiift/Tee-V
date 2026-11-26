package com.huawei.openalliance.ad.ppskit.views.dialog;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.s;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.utils.f;
import com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView;
import java.lang.ref.WeakReference;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseDialog extends RelativeLayout {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final String f19580q = "PPSAdvertiserInfoDialog";

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final int f19581r = 40;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final int f19582s = 12;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected int[] f19583a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int[] f19584b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected float f19585c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected int f19586d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected int f19587e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected RelativeLayout f19588f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected View f19589g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected View f19590h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    protected PPSBaseDialogContentView f19591i;
    protected PPSBaseDialogContentView j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected PPSBaseDialogContentView f19592k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected ImageView f19593l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected ImageView f19594m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected ImageView f19595n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected Context f19596o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    protected int f19597p;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f19598t;
    private int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private PPSBaseDialogContentView.a f19599v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private Boolean f19600w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private boolean f19601x;

    public static class a implements View.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private WeakReference<View> f19602a;

        public a(View view) {
            this.f19602a = new WeakReference<>(view);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            View view2 = this.f19602a.get();
            if (view2 != null) {
                view2.setVisibility(8);
            }
        }
    }

    public PPSBaseDialog(Context context) {
        super(context);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        a(context);
    }

    public PPSBaseDialog(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        a(context);
    }

    public PPSBaseDialog(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        a(context);
    }

    public PPSBaseDialog(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        a(context);
    }

    public PPSBaseDialog(Context context, int[] iArr, int[] iArr2) {
        super(context);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        this.f19583a = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f19584b = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        a(context);
    }

    public PPSBaseDialog(Context context, int[] iArr, int[] iArr2, int i10) {
        super(context);
        this.f19585c = 6.0f;
        this.f19597p = i10;
        this.f19583a = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f19584b = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        a(context);
    }

    public PPSBaseDialog(Context context, int[] iArr, int[] iArr2, Boolean bool) {
        super(context);
        this.f19585c = 6.0f;
        this.f19597p = -1;
        this.f19583a = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f19584b = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        this.f19600w = bool;
        a(context);
    }

    private void a(Context context) {
        LayoutInflater.from(context).inflate(getLayoutId(), this);
        this.f19596o = context.getApplicationContext();
        this.f19601x = dh.d(dh.e(this));
        e();
        l();
        m();
        k();
    }

    private void a(boolean z10) {
        int i10 = z10 ? 8 : 0;
        int i11 = z10 ? 0 : 8;
        this.f19591i.setVisibility(i10);
        this.f19593l.setVisibility(i10);
        this.f19594m.setVisibility(i11);
        this.j.setVisibility(i11);
        this.f19592k = z10 ? this.j : this.f19591i;
        this.f19595n = z10 ? this.f19594m : this.f19593l;
    }

    private RelativeLayout.LayoutParams b(boolean z10) {
        int iA;
        int i10;
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f19592k;
        if (pPSBaseDialogContentView == null) {
            return null;
        }
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) pPSBaseDialogContentView.getLayoutParams();
        boolean zL = ah.l(this.f19596o);
        boolean z11 = ah.k(this.f19596o) && (1 == (i10 = this.u) || 9 == i10);
        boolean z12 = ah.m(this.f19596o) && ah.n(this.f19596o);
        if (z10) {
            if (!zL && !z11 && !z12) {
                return layoutParams;
            }
            layoutParams.setMargins(0, 0, 0, Math.max(ay.a(this.f19596o, 40.0f), dh.M(this.f19596o)));
            return layoutParams;
        }
        if (this.f19601x) {
            iA = dh.L(this.f19596o);
        } else {
            iA = ay.a(this.f19596o);
            if (s.a(this.f19596o).a(this.f19596o)) {
                iA = Math.max(iA, s.a(this.f19596o).a(this.f19588f));
            }
        }
        layoutParams.setMargins(0, iA, 0, 0);
        return layoutParams;
    }

    private void k() {
        if (!g()) {
            d();
            return;
        }
        RelativeLayout relativeLayout = this.f19588f;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(0);
        }
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f19592k;
        if (pPSBaseDialogContentView != null) {
            pPSBaseDialogContentView.a(this.f19583a, this.f19584b);
            this.f19592k.setWhyThisAdClickListener(this.f19599v);
        }
        o();
        n();
        f();
        p();
    }

    private void l() {
        a();
        if (Build.VERSION.SDK_INT >= 29) {
            this.f19588f.setForceDarkAllowed(false);
        }
        RelativeLayout relativeLayout = this.f19588f;
        relativeLayout.setOnClickListener(new a(relativeLayout));
    }

    private void m() {
        if (g() && dh.c()) {
            int[] iArr = this.f19583a;
            int i10 = (this.f19586d - iArr[0]) - this.f19584b[0];
            iArr[0] = i10;
            lw.b(f19580q, "rtl mAnchorViewLoc[x,y]= %d, %d", Integer.valueOf(i10), Integer.valueOf(this.f19583a[1]));
        }
    }

    private void n() {
        if (!g()) {
            d();
            return;
        }
        ViewGroup.LayoutParams layoutParams = this.f19589g.getLayoutParams();
        if (layoutParams instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams2 = (RelativeLayout.LayoutParams) layoutParams;
            int[] iArr = this.f19583a;
            layoutParams2.width = iArr[0];
            layoutParams2.height = this.f19601x ? iArr[1] - this.f19584b[1] : iArr[1];
            this.f19589g.setLayoutParams(layoutParams2);
        }
        ViewGroup.LayoutParams layoutParams3 = this.f19590h.getLayoutParams();
        if (layoutParams3 instanceof RelativeLayout.LayoutParams) {
            RelativeLayout.LayoutParams layoutParams4 = (RelativeLayout.LayoutParams) layoutParams3;
            int[] iArr2 = this.f19584b;
            layoutParams4.width = iArr2[0];
            layoutParams4.height = iArr2[1];
            this.f19590h.setLayoutParams(layoutParams4);
        }
    }

    private void o() {
        if (!g()) {
            d();
            return;
        }
        boolean zBooleanValue = (this.f19584b[1] / 2) + this.f19583a[1] <= this.f19598t / 2;
        Boolean bool = this.f19600w;
        if (bool != null) {
            zBooleanValue = bool.booleanValue();
        }
        a(zBooleanValue);
        RelativeLayout.LayoutParams layoutParamsB = b(zBooleanValue);
        PPSBaseDialogContentView pPSBaseDialogContentView = this.f19592k;
        if (pPSBaseDialogContentView == null || layoutParamsB == null) {
            return;
        }
        pPSBaseDialogContentView.setLayoutParams(layoutParamsB);
    }

    private void p() {
        if (!g()) {
            d();
        } else if (h()) {
            b.a(this.f19596o, this.u, this.f19595n, this.f19592k, this.f19586d, 12);
        } else {
            b.a(this.f19596o, this.u, this.f19595n, this.f19592k, this.f19586d);
        }
    }

    public abstract void a();

    public void a(int[] iArr, int[] iArr2) {
        this.f19583a = iArr == null ? null : Arrays.copyOf(iArr, iArr.length);
        this.f19584b = iArr2 != null ? Arrays.copyOf(iArr2, iArr2.length) : null;
        k();
    }

    public void b() {
        k();
    }

    public void c() {
        this.f19592k.c();
    }

    public void d() {
        RelativeLayout relativeLayout = this.f19588f;
        if (relativeLayout != null) {
            relativeLayout.setVisibility(8);
        }
    }

    public void e() {
        this.f19586d = f.p(this.f19596o);
        this.f19598t = f.o(this.f19596o);
        this.u = dh.y(this.f19596o);
        this.f19587e = ay.a(this.f19596o, 22.0f);
    }

    public void f() {
        ImageView imageView;
        float f10;
        if (!g()) {
            d();
            return;
        }
        int iA = ay.a(this.f19596o, 36.0f);
        int i10 = this.f19587e;
        int i11 = (this.f19586d - i10) - iA;
        int i12 = ((this.f19584b[0] / 2) + this.f19583a[0]) - (iA / 2);
        if (i12 >= i10) {
            i10 = i12;
        }
        if (i10 <= i11) {
            i11 = i10;
        }
        if (dh.c()) {
            imageView = this.f19595n;
            f10 = -i11;
        } else {
            imageView = this.f19595n;
            f10 = i11;
        }
        imageView.setX(f10);
    }

    public boolean g() {
        int[] iArr = this.f19583a;
        boolean z10 = iArr != null && iArr.length == 2;
        int[] iArr2 = this.f19584b;
        return z10 && (iArr2 != null && iArr2.length == 2);
    }

    public PPSBaseDialogContentView getBottomDialogView() {
        return this.j;
    }

    public abstract int getLayoutId();

    @Override // android.view.View
    public RelativeLayout getRootView() {
        return this.f19588f;
    }

    public PPSBaseDialogContentView getTopDialogView() {
        return this.f19591i;
    }

    public boolean h() {
        return this.f19597p == 1;
    }

    public void i() {
        d();
    }

    public boolean j() {
        RelativeLayout relativeLayout = this.f19588f;
        return relativeLayout != null && relativeLayout.getVisibility() == 0;
    }

    @Override // android.view.View
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        d();
    }

    public void setAdContent(ContentRecord contentRecord) {
        this.f19592k.setContentInfo(contentRecord);
        k();
    }

    public void setScreenHeight(int i10) {
        if (i10 > 0) {
            this.f19598t = i10;
        }
    }

    public void setScreenWidth(int i10) {
        if (i10 > 0) {
            this.f19586d = i10;
        }
    }

    public void setWhyThisAdClickListener(PPSBaseDialogContentView.a aVar) {
        this.f19599v = aVar;
    }
}
