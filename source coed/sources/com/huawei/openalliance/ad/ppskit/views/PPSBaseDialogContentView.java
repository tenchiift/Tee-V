package com.huawei.openalliance.ad.ppskit.views;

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
import com.huawei.openalliance.ad.ppskit.beans.inner.AdContentData;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.openalliance.ad.ppskit.yt;
import java.util.Arrays;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSBaseDialogContentView extends LinearLayout {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final float f19060i = 0.8f;
    public static final float j = 6.0f;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private static final String f19061p = "PPSBaseDialogContentView";

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private static final float f19062q = 0.86f;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private static final float f19063r = 0.6f;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private static final float f19064s = 0.6f;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected View f19065a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected View f19066b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected View f19067c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected float f19068d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected int[] f19069e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    protected int[] f19070f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    protected int f19071g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    protected int f19072h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    protected int f19073k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    protected int f19074l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    protected Boolean f19075m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    protected a f19076n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    protected ViewTreeObserver.OnGlobalLayoutListener f19077o;

    public interface a {
        void a();
    }

    public PPSBaseDialogContentView(Context context) {
        super(context);
        this.f19071g = (int) (com.huawei.openalliance.ad.ppskit.utils.f.o(getContext()) * 0.8f);
        this.f19077o = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.f19066b;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.f19066b.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.a(pPSBaseDialogContentView.f19066b, Math.min(measuredHeight, pPSBaseDialogContentView.f19071g));
                } catch (Throwable th2) {
                    lw.c(PPSBaseDialogContentView.f19061p, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        e(context);
    }

    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f19071g = (int) (com.huawei.openalliance.ad.ppskit.utils.f.o(getContext()) * 0.8f);
        this.f19077o = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.f19066b;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.f19066b.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.a(pPSBaseDialogContentView.f19066b, Math.min(measuredHeight, pPSBaseDialogContentView.f19071g));
                } catch (Throwable th2) {
                    lw.c(PPSBaseDialogContentView.f19061p, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        e(context);
    }

    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f19071g = (int) (com.huawei.openalliance.ad.ppskit.utils.f.o(getContext()) * 0.8f);
        this.f19077o = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.f19066b;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.f19066b.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.a(pPSBaseDialogContentView.f19066b, Math.min(measuredHeight, pPSBaseDialogContentView.f19071g));
                } catch (Throwable th2) {
                    lw.c(PPSBaseDialogContentView.f19061p, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        e(context);
    }

    @SuppressLint({"NewApi"})
    public PPSBaseDialogContentView(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f19071g = (int) (com.huawei.openalliance.ad.ppskit.utils.f.o(getContext()) * 0.8f);
        this.f19077o = new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.huawei.openalliance.ad.ppskit.views.PPSBaseDialogContentView.1
            @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
            public void onGlobalLayout() {
                try {
                    View view = PPSBaseDialogContentView.this.f19066b;
                    if (view == null) {
                        return;
                    }
                    view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                    int measuredHeight = PPSBaseDialogContentView.this.f19066b.getMeasuredHeight();
                    PPSBaseDialogContentView pPSBaseDialogContentView = PPSBaseDialogContentView.this;
                    pPSBaseDialogContentView.a(pPSBaseDialogContentView.f19066b, Math.min(measuredHeight, pPSBaseDialogContentView.f19071g));
                } catch (Throwable th2) {
                    lw.c(PPSBaseDialogContentView.f19061p, "onGlobalLayout error: %s", th2.getClass().getSimpleName());
                }
            }
        };
        e(context);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(View view, int i10) {
        if (view == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        layoutParams.height = i10;
        view.setLayoutParams(layoutParams);
    }

    private void e(Context context) {
        try {
            a(context);
            c(context);
            d(context);
            b(context);
            a();
        } catch (Throwable th2) {
            lw.c(f19061p, "init ex: %s", th2.getClass().getSimpleName());
        }
    }

    public abstract void a();

    public void a(int i10) {
        int i11 = this.f19073k;
        if (i11 > i10) {
            this.f19073k = i11 - i10;
        }
        int i12 = this.f19074l;
        if (i12 > i10) {
            this.f19074l = i12 - i10;
        }
        a();
    }

    public abstract void a(Context context);

    public void a(int[] iArr, int[] iArr2) {
        if (iArr == null || iArr2 == null) {
            return;
        }
        this.f19069e = Arrays.copyOf(iArr, iArr.length);
        this.f19070f = Arrays.copyOf(iArr2, iArr2.length);
    }

    public abstract void b(Context context);

    public boolean b() {
        return (this.f19070f == null || this.f19069e == null) ? false : true;
    }

    public void c() {
    }

    public void c(Context context) {
        if (ah.l(context)) {
            this.f19068d = 0.6f;
        } else if (ah.m(context) && ah.n(context)) {
            this.f19068d = 0.6f;
        } else {
            this.f19068d = f19062q;
        }
    }

    public void d(Context context) {
        int iWidth;
        int iHeight;
        if (this.f19067c != null) {
            int iP = com.huawei.openalliance.ad.ppskit.utils.f.p(context);
            int iO = com.huawei.openalliance.ad.ppskit.utils.f.o(context);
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
                iO = iHeight;
                iP = i10;
            }
            ViewGroup.LayoutParams layoutParams = this.f19067c.getLayoutParams();
            this.f19072h = (int) ((dh.y(context) == 1 ? iP : Math.min(iP, iO)) * this.f19068d);
            layoutParams.width = this.f19072h;
            this.f19067c.setLayoutParams(layoutParams);
        }
    }

    public float getViewWidthPercent() {
        return this.f19068d;
    }

    public int getViewWith() {
        return this.f19072h;
    }

    public void setAdContentData(AdContentData adContentData) {
    }

    public void setContentInfo(ContentRecord contentRecord) {
    }

    public void setPaddingStart(int i10) {
        if (dh.c()) {
            this.f19073k = 0;
            this.f19074l = i10;
        } else {
            this.f19073k = i10;
            this.f19074l = 0;
        }
        a();
    }

    public void setShowWhyThisAd(boolean z10) {
        this.f19075m = Boolean.valueOf(z10);
    }

    public void setViewClickListener(yt ytVar) {
    }

    public void setWhyThisAdClickListener(a aVar) {
        this.f19076n = aVar;
    }
}
