package com.huawei.openalliance.ad.ppskit.views;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.RelativeLayout;
import com.huawei.openalliance.ad.ppskit.download.app.AppStatus;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.yj;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public abstract class AppDownBtnContainer extends RelativeLayout implements View.OnClickListener, ProgressButton.a, yj {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18868a = 12;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18869c = "AppDownBtnContainer";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected a f18870b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private ProgressButton f18871d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private ImageView f18872e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private RelativeLayout.LayoutParams f18873f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f18874g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f18875h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f18876i;
    private int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private int f18877k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private int f18878l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private int f18879m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private boolean f18880n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private boolean f18881o;

    public AppDownBtnContainer(Context context) {
        super(context);
        this.f18875h = false;
        this.f18876i = true;
        this.f18880n = false;
        this.f18881o = false;
        a(context, (AttributeSet) null);
    }

    public AppDownBtnContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f18875h = false;
        this.f18876i = true;
        this.f18880n = false;
        this.f18881o = false;
        a(context, attributeSet);
    }

    public AppDownBtnContainer(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f18875h = false;
        this.f18876i = true;
        this.f18880n = false;
        this.f18881o = false;
        a(context, attributeSet);
    }

    @SuppressLint({"NewApi"})
    public AppDownBtnContainer(Context context, AttributeSet attributeSet, int i10, int i11) {
        super(context, attributeSet, i10, i11);
        this.f18875h = false;
        this.f18876i = true;
        this.f18880n = false;
        this.f18881o = false;
        a(context, attributeSet);
    }

    private void a(Context context) {
        if (context == null) {
            return;
        }
        this.f18872e = new ImageView(context);
        this.f18874g = ay.a(context, 16.0f);
        this.f18872e.setImageDrawable(context.getResources().getDrawable(R.drawable.hiad_app_down_cancel_btn));
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        this.f18873f = layoutParams;
        layoutParams.addRule(19, this.f18871d.getId());
        this.f18873f.addRule(15);
    }

    private void a(Context context, AttributeSet attributeSet) {
        b(context, attributeSet);
        lw.a(f18869c, "init, create with attrs: %s", Boolean.valueOf(this.f18875h));
        ProgressButton progressButton = new ProgressButton(context, attributeSet);
        this.f18871d = progressButton;
        progressButton.setId(R.id.haid_down_btn_cancel_btn);
        setOnClickListener(this);
        this.f18871d.setResetListener(this);
        this.f18871d.setOnClickListener(this);
        addView(this.f18871d);
        a(context);
    }

    private void b() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (layoutParams != null) {
            layoutParams.height = this.f18879m;
            layoutParams.width = this.f18878l;
            setLayoutParams(layoutParams);
        }
        if (this.f18880n) {
            b(this.f18879m);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b(int i10) {
        this.f18874g = i10 < ay.a(getContext(), 40.0f) ? ay.a(getContext(), 12.0f) : ay.a(getContext(), 16.0f);
        lw.a(f18869c, "btnHeight: %s, cancelBtnSize: %s", Integer.valueOf(i10), Integer.valueOf(this.f18874g));
        RelativeLayout.LayoutParams layoutParams = this.f18873f;
        layoutParams.height = i10;
        layoutParams.width = i10;
        layoutParams.setMarginEnd(0);
        int i11 = this.f18874g;
        int i12 = (i10 - i11) / 2;
        if (i12 <= 0) {
            RelativeLayout.LayoutParams layoutParams2 = this.f18873f;
            layoutParams2.height = i11;
            layoutParams2.width = i11;
            layoutParams2.setMarginEnd(ay.a(getContext(), 12.0f));
            i12 = 0;
        }
        this.f18872e.setPaddingRelative(i12, i12, i12, i12);
        try {
            if (this.f18872e.getParent() != this) {
                addView(this.f18872e, this.f18873f);
            }
        } catch (Throwable th2) {
            lw.c(f18869c, "add cancel btn ex: %s", th2.getClass().getSimpleName());
        }
    }

    private void b(Context context, AttributeSet attributeSet) {
        if (context == null || attributeSet == null) {
            return;
        }
        this.f18875h = true;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ga.d.f23391i);
        try {
            this.f18876i = typedArrayObtainStyledAttributes.getBoolean(4, true);
            this.j = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, 0);
            this.f18877k = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, 0);
            typedArrayObtainStyledAttributes.recycle();
        } catch (Throwable th2) {
            try {
                lw.c(f18869c, "parseAttrs ex: %s", th2.getClass().getSimpleName());
            } finally {
                typedArrayObtainStyledAttributes.recycle();
            }
        }
    }

    private void c(int i10) {
        if (this.f18876i || this.f18878l <= 0) {
            int i11 = this.j;
            if (i11 > 0 && i10 > i11) {
                this.f18878l = i11;
                return;
            }
            int i12 = this.f18877k;
            if (i12 <= 0 || i10 >= i12) {
                this.f18878l = i10;
            } else {
                this.f18878l = i12;
            }
        }
    }

    private Drawable getCancelBtnDrawable() {
        a aVar = this.f18870b;
        return aVar == null ? getContext().getResources().getDrawable(R.drawable.hiad_app_down_cancel_btn) : aVar.f19569d;
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void a(int i10) {
        this.f18871d.a(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.ProgressButton.a
    public void a(int i10, int i11) {
        lw.a(f18869c, "on size reset: %s, %s", Integer.valueOf(i10), Integer.valueOf(i11));
        if (i10 <= 0 || i11 <= 0) {
            return;
        }
        if (this.f18881o) {
            this.f18878l = i10;
            this.f18881o = false;
        } else {
            c(i10);
        }
        this.f18879m = i11;
        b();
    }

    public void a(int i10, int i11, int i12, int i13) {
        this.f18871d.setPadding(i10, i11, i12, i13);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void a(Drawable drawable, int i10) {
        this.f18871d.a(drawable, i10);
    }

    public void a(AppStatus appStatus) {
        if (appStatus == null) {
            return;
        }
        this.f18880n = AppStatus.PAUSE == appStatus;
        lw.a(f18869c, "configCancelBtn, status: %s", appStatus);
        if (this.f18880n) {
            this.f18872e.setImageDrawable(getCancelBtnDrawable());
            int measuredHeight = getMeasuredHeight();
            if (measuredHeight <= 0) {
                post(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.views.AppDownBtnContainer.1
                    @Override // java.lang.Runnable
                    public void run() {
                        lw.a(AppDownBtnContainer.f18869c, "post run");
                        AppDownBtnContainer appDownBtnContainer = AppDownBtnContainer.this;
                        appDownBtnContainer.b(appDownBtnContainer.getMeasuredHeight());
                    }
                });
                return;
            } else {
                b(measuredHeight);
                return;
            }
        }
        try {
            if (this.f18872e.getParent() == this) {
                removeView(this.f18872e);
            }
        } catch (Throwable th2) {
            lw.c(f18869c, "remove cancel btn ex: %s", th2.getClass().getSimpleName());
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public boolean a() {
        return this.f18871d.a();
    }

    public void b(int i10, int i11, int i12, int i13) {
        this.f18871d.setPaddingRelative(i10, i11, i12, i13);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public int getProgress() {
        return this.f18871d.getProgress();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public Drawable getProgressDrawable() {
        return this.f18871d.getProgressDrawable();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public Rect getPromptRect() {
        return this.f18871d.getPromptRect();
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public abstract AppStatus getStatus();

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public CharSequence getText() {
        return this.f18871d.getText();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
    }

    @Override // android.widget.RelativeLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        int i12;
        ProgressButton progressButton = this.f18871d;
        if (progressButton != null && this.f18875h) {
            ViewGroup.LayoutParams layoutParams = progressButton.getLayoutParams();
            layoutParams.height = View.MeasureSpec.getSize(i11);
            layoutParams.width = View.MeasureSpec.getSize(i10);
            int i13 = this.f18879m;
            if (i13 > 0) {
                layoutParams.height = i13;
            }
            if (this.f18876i && (i12 = this.f18878l) > 0) {
                layoutParams.width = i12;
            }
            int i14 = this.j;
            if (i14 > 0 && layoutParams.width > i14) {
                layoutParams.width = i14;
            }
            int i15 = this.f18877k;
            if (i15 > 0 && layoutParams.width < i15) {
                layoutParams.width = i15;
            }
            if (layoutParams.width > 0 && layoutParams.height > 0) {
                this.f18871d.setLayoutParams(layoutParams);
            }
        }
        super.onMeasure(i10, i11);
    }

    public void setCancelBtnClickListener(View.OnClickListener onClickListener) {
        this.f18872e.setOnClickListener(onClickListener);
    }

    public void setClickListenerInner(View.OnClickListener onClickListener) {
        setOnClickListener(onClickListener);
        this.f18871d.setOnClickListener(onClickListener);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setFixedWidth(boolean z10) {
        this.f18871d.setFixedWidth(z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setFontFamily(String str) {
        this.f18871d.setFontFamily(str);
    }

    public void setLayoutParamsInner(ViewGroup.LayoutParams layoutParams) {
        setLayoutParams(layoutParams);
        this.f18871d.setLayoutParams(layoutParams);
    }

    public void setLayoutParamsSkipSizeReset(ViewGroup.LayoutParams layoutParams) {
        this.f18881o = true;
        setLayoutParams(layoutParams);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMax(int i10) {
        this.f18871d.setMax(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMaxWidth(int i10) {
        this.f18871d.setMaxWidth(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setMinWidth(int i10) {
        this.f18871d.setMinWidth(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setPaintTypeface(Typeface typeface) {
        this.f18871d.setPaintTypeface(typeface);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setProgress(int i10) {
        this.f18871d.setProgress(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setProgressDrawable(Drawable drawable) {
        this.f18871d.setProgressDrawable(drawable);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setResetWidth(boolean z10) {
        this.f18876i = z10;
        this.f18871d.setResetWidth(z10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setText(CharSequence charSequence) {
        this.f18871d.a(charSequence, AppStatus.PAUSE == getStatus());
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setTextColor(int i10) {
        this.f18871d.setTextColor(i10);
    }

    @Override // com.huawei.openalliance.ad.ppskit.yj
    public void setTextSize(float f10) {
        this.f18871d.setTextSize(f10);
    }

    public void setVisibilityInner(int i10) {
        this.f18871d.setVisibility(i10);
    }
}
