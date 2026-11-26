package com.huawei.openalliance.ad.views;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.graphics.Point;
import android.os.Build;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import com.huawei.hms.ads.eu;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.data.AdContentData;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.m;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseDialogContentView extends LinearLayout {
    public static final float Code = 6.0f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final float f20490a = 0.8f;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f20491f = "PPSBaseDialogContentView";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final float f20492g = 0.86f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final float f20493h = 0.6f;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final float f20494i = 0.6f;
    protected View B;
    protected float C;
    protected int D;
    protected int[] F;
    protected View I;
    protected int L;
    protected int[] S;
    protected View V;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected int f20495b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected int f20496c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected Boolean f20497d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected ViewTreeObserver.OnGlobalLayoutListener f20498e;

    public PPSBaseDialogContentView(Context context) {
        super(context);
        this.D = (int) (com.huawei.openalliance.ad.utils.d.Code(getContext()) * 0.8f);
        this.f20498e = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.I;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.I.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.Code(pPSBaseDialogContentView.I, Math.min(measuredHeight, pPSBaseDialogContentView.D));
                } catch (Throwable th2) {
                    ex.I(PPSBaseDialogContentView.f20491f, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        B(context);
    }

    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.D = (int) (com.huawei.openalliance.ad.utils.d.Code(getContext()) * 0.8f);
        this.f20498e = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.I;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.I.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.Code(pPSBaseDialogContentView.I, Math.min(measuredHeight, pPSBaseDialogContentView.D));
                } catch (Throwable th2) {
                    ex.I(PPSBaseDialogContentView.f20491f, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        B(context);
    }

    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.D = (int) (com.huawei.openalliance.ad.utils.d.Code(getContext()) * 0.8f);
        this.f20498e = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.I;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.I.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.Code(pPSBaseDialogContentView.I, Math.min(measuredHeight, pPSBaseDialogContentView.D));
                } catch (Throwable th2) {
                    ex.I(PPSBaseDialogContentView.f20491f, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        B(context);
    }

    @SuppressLint({"NewApi"})
    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.D = (int) (com.huawei.openalliance.ad.utils.d.Code(getContext()) * 0.8f);
        this.f20498e = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.I;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.I.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.Code(pPSBaseDialogContentView.I, Math.min(measuredHeight, pPSBaseDialogContentView.D));
                } catch (Throwable th2) {
                    ex.I(PPSBaseDialogContentView.f20491f, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        B(context);
    }

    private void B(Context context) {
        try {
            Code(context);
            I(context);
            Z(context);
            V(context);
            Code();
        } catch (Throwable th2) {
            ex.I(f20491f, "init ex: %s", th2.getClass().getSimpleName());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void Code(View view, int i10) {
        if (view == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        layoutParams.height = i10;
        view.setLayoutParams(layoutParams);
    }

    public abstract void Code();

    public void Code(int i10) {
        int i11 = this.f20495b;
        if (i11 > i10) {
            this.f20495b = i11 - i10;
        }
        int i12 = this.f20496c;
        if (i12 > i10) {
            this.f20496c = i12 - i10;
        }
        Code();
    }

    public abstract void Code(Context context);

    public void Code(int[] iArr, int[] iArr2) {
        if (iArr == null || iArr2 == null) {
            return;
        }
        this.S = Arrays.copyOf(iArr, iArr.length);
        this.F = Arrays.copyOf(iArr2, iArr2.length);
    }

    public void I(Context context) {
        if (m.B(context)) {
            this.C = 0.6f;
        } else if (m.S(context) && m.F(context)) {
            this.C = 0.6f;
        } else {
            this.C = f20492g;
        }
    }

    public abstract void V(Context context);

    public boolean V() {
        return (this.F == null || this.S == null) ? false : true;
    }

    public void Z(Context context) {
        int iWidth;
        int iHeight;
        if (this.B != null) {
            int iV = com.huawei.openalliance.ad.utils.d.V(context);
            int iCode = com.huawei.openalliance.ad.utils.d.Code(context);
            if (context instanceof Activity) {
                if (Build.VERSION.SDK_INT >= 30) {
                    Activity activity = (Activity) context;
                    iWidth = activity.getWindowManager().getCurrentWindowMetrics().getBounds().width();
                    iHeight = activity.getWindowManager().getCurrentWindowMetrics().getBounds().height();
                } else {
                    Point point = new Point();
                    ((Activity) context).getWindowManager().getDefaultDisplay().getSize(point);
                    iWidth = point.x;
                    iHeight = point.y;
                }
                int i10 = iWidth;
                iCode = iHeight;
                iV = i10;
            }
            ViewGroup.LayoutParams layoutParams = this.B.getLayoutParams();
            this.L = (int) ((bb.c(context) == 1 ? iV : Math.min(iV, iCode)) * this.C);
            layoutParams.width = this.L;
            this.B.setLayoutParams(layoutParams);
        }
    }

    public float getViewWidthPercent() {
        return this.C;
    }

    public int getViewWith() {
        return this.L;
    }

    public void setAdContentData(AdContentData adContentData) {
    }

    public void setFeedbackListener(com.huawei.openalliance.ad.compliance.a aVar) {
    }

    public void setPaddingStart(int i10) {
        if (bb.I()) {
            this.f20495b = 0;
            this.f20496c = i10;
        } else {
            this.f20495b = i10;
            this.f20496c = 0;
        }
        Code();
    }

    public void setShowWhyThisAd(boolean z10) {
        this.f20497d = Boolean.valueOf(z10);
    }

    public void setViewClickListener(eu euVar) {
    }
}
