package com.huawei.openalliance.ad.views;

import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.Resources;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.huawei.hms.ads.cl;
import com.huawei.hms.ads.ex;
import com.huawei.hms.ads.fs;
import com.huawei.hms.ads.splash.R;
import com.huawei.openalliance.ad.ppskit.constant.cz;
import com.huawei.openalliance.ad.utils.ax;
import com.huawei.openalliance.ad.utils.ba;
import com.huawei.openalliance.ad.utils.bb;
import com.huawei.openalliance.ad.utils.m;
import com.huawei.openalliance.ad.utils.w;
import java.util.IllegalFormatException;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class PPSSkipButton extends FrameLayout {
    private static int B = 4;
    private static int C = 16;
    private static final String Code = "PPSSkipButton";
    private static int D = 24;
    private static int F = 24;
    private static int I = 16;
    private static int S = 16;
    private static int V = 16;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private Context f20617b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f20618c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private String f20619d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private int f20620e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private int f20621f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private int f20622g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private final String f20623h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private fs f20624i;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private Resources f20625k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private TextView f20626l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private boolean f20627m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private int f20628n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private float f20629o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private int f20630p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f20631q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f20632r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f20633s;

    public PPSSkipButton(Context context, String str, int i10, int i11, int i12, String str2, boolean z10, int i13, float f10, int i14, boolean z11) {
        super(context);
        this.f20622g = 0;
        this.f20627m = false;
        this.f20631q = false;
        this.f20632r = true;
        this.f20633s = false;
        this.f20617b = context;
        this.f20625k = context.getResources();
        V();
        this.f20620e = i10;
        this.f20621f = i11;
        this.f20622g = i12;
        this.f20623h = str2 == null ? cz.f14672a : str2;
        this.f20618c = context.getString(R.string.hiad_default_skip_text);
        this.f20619d = Code(str);
        this.j = z10;
        this.f20628n = i13;
        this.f20629o = f10;
        this.f20630p = i14;
        this.f20631q = z11;
        this.f20632r = cl.V(context);
        I();
        this.f20633s = false;
        Z();
    }

    private int Code(boolean z10) {
        int i10 = z10 ? F : I;
        if (5 == this.f20621f) {
            return z10 ? D : S;
        }
        return i10;
    }

    private String Code(String str) {
        String strV = ax.V(str);
        return ax.Code(strV) ? this.f20617b.getString(R.string.hiad_default_skip_text_time) : strV;
    }

    @SuppressLint({"NewApi"})
    private void I() {
        View.inflate(getContext(), R.layout.hiad_view_skip_button, this);
        TextView textView = (TextView) findViewById(R.id.hiad_skip_text);
        this.f20626l = textView;
        textView.setText(this.f20618c);
        if (this.f20629o > 0.0f) {
            if (w.d(this.f20617b)) {
                this.f20626l.setTextSize(1, 24.0f);
                if (this.f20630p > 0) {
                    this.f20626l.setHeight(w.V(this.f20617b, 48.0f));
                }
            } else {
                this.f20626l.setTextSize(2, this.f20629o);
                int i10 = this.f20630p;
                if (i10 > 0) {
                    this.f20626l.setHeight(w.Z(this.f20617b, i10));
                }
            }
        }
        this.f20626l.setPadding(getSkipAdPaddingPx(), 0, getSkipAdPaddingPx(), 0);
        setPaddingRelative(getSkipAdLeftPaddingPx(), getSkipAdTopPaddingPx(), getSkipAdRightPaddingPx(), getSkipAdBottomPaddingPx());
        setClickable(true);
        setLayoutParams(getSkipAdLayoutParams());
    }

    private void V() {
        Context context;
        Resources resources = this.f20625k;
        if (resources == null || (context = this.f20617b) == null) {
            return;
        }
        V = w.I(context, resources.getDimension(R.dimen.hiad_splash_skip_phone_margin));
        I = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_phone_margin_top));
        B = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_third_margin));
        C = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_tablet_margin));
        S = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_tablet_margin_top));
        F = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_phone_margin_bottom));
        D = w.I(this.f20617b, this.f20625k.getDimension(R.dimen.hiad_splash_skip_tablet_margin_bottom));
    }

    private void Z() {
        setOnTouchListener(new View.OnTouchListener() { // from class: com.huawei.openalliance.ad.views.PPSSkipButton.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                float rawX = motionEvent.getRawX();
                float rawY = motionEvent.getRawY();
                if (motionEvent.getAction() == 0) {
                    if (ex.Code()) {
                        ex.Code(PPSSkipButton.Code, "touch down skipAdButton x=%f, y=%f", Float.valueOf(rawX), Float.valueOf(rawY));
                    }
                    if (!PPSSkipButton.this.f20633s && PPSSkipButton.this.f20624i != null) {
                        PPSSkipButton.this.f20633s = true;
                        PPSSkipButton.this.f20624i.Code((int) rawX, (int) rawY);
                    }
                }
                return true;
            }
        });
    }

    private int getHorizontalSideGapDpSize() {
        int i10 = V;
        if (5 == this.f20621f) {
            i10 = C;
        }
        return !this.f20632r ? B : i10;
    }

    private int getHorizontalSideMarginDp() {
        int horizontalSideGapDpSize = getHorizontalSideGapDpSize();
        int i10 = this.f20622g;
        if (horizontalSideGapDpSize < i10) {
            return 0;
        }
        return horizontalSideGapDpSize - i10;
    }

    private int getHorizontalSidePaddingDp() {
        return Math.min(getHorizontalSideGapDpSize(), this.f20622g);
    }

    private int getSkipAdBottomMarginPx() {
        if (!"lr".equals(this.f20623h)) {
            return 0;
        }
        int iCode = this.j ? 0 : ba.Code(this.f20617b);
        if (this.f20620e == 0 && 5 != this.f20621f && !m.S(this.f20617b) && !m.B(this.f20617b)) {
            iCode = 0;
        }
        if (!this.j && ex.Code()) {
            ex.Code(Code, "navigation bar h: %d", Integer.valueOf(iCode));
        }
        return ba.Code(this.f20617b, getVerticalSideBottomMarginDp()) + iCode;
    }

    private int getSkipAdBottomPaddingPx() {
        Context context;
        int verticalSidePaddingDp;
        if ("lr".equals(this.f20623h)) {
            context = this.f20617b;
            verticalSidePaddingDp = getVerticalSidePaddingDp();
        } else {
            context = this.f20617b;
            verticalSidePaddingDp = this.f20622g;
        }
        return ba.Code(context, verticalSidePaddingDp);
    }

    private RelativeLayout.LayoutParams getSkipAdLayoutParams() {
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.addRule("lr".equals(this.f20623h) ? 12 : 10);
        layoutParams.addRule(21);
        int skipAdLeftMarginPx = getSkipAdLeftMarginPx();
        int skipAdTopMarginPx = getSkipAdTopMarginPx();
        int skipAdRightMarginPx = getSkipAdRightMarginPx();
        int skipAdBottomMarginPx = getSkipAdBottomMarginPx();
        if (1 != this.f20620e) {
            if (!this.f20631q) {
                skipAdRightMarginPx += this.f20628n;
            }
            skipAdRightMarginPx = this.f20632r ? bb.I(this.f20617b) + skipAdRightMarginPx : bb.I(this.f20617b);
            if (cz.f14672a.equals(this.f20623h)) {
                skipAdTopMarginPx += w.V(this.f20617b, 12.0f);
            }
        } else if (cz.f14672a.equals(this.f20623h)) {
            skipAdTopMarginPx += this.f20628n;
        }
        layoutParams.setMargins(skipAdLeftMarginPx, skipAdTopMarginPx, skipAdRightMarginPx, skipAdBottomMarginPx);
        layoutParams.setMarginEnd(skipAdRightMarginPx);
        return layoutParams;
    }

    private int getSkipAdLeftMarginPx() {
        return 0;
    }

    private int getSkipAdLeftPaddingPx() {
        return this.f20625k.getDimensionPixelOffset(R.dimen.hiad_margin_m);
    }

    private int getSkipAdPaddingPx() {
        return this.f20625k.getDimensionPixelOffset(R.dimen.hiad_margin_l);
    }

    private int getSkipAdRightMarginPx() {
        return ba.Code(this.f20617b, getHorizontalSideMarginDp());
    }

    private int getSkipAdRightPaddingPx() {
        return ba.Code(this.f20617b, getHorizontalSidePaddingDp());
    }

    private int getSkipAdTopMarginPx() {
        if ("lr".equals(this.f20623h)) {
            return 0;
        }
        return ba.Code(this.f20617b, getVerticalSideMarginDp());
    }

    private int getSkipAdTopPaddingPx() {
        Context context;
        int topPaddingDp;
        if ("lr".equals(this.f20623h)) {
            context = this.f20617b;
            topPaddingDp = this.f20622g;
        } else {
            context = this.f20617b;
            topPaddingDp = getTopPaddingDp();
        }
        return ba.Code(context, topPaddingDp);
    }

    private int getTopPaddingDp() {
        return Math.min(5 == this.f20621f ? S : I, this.f20622g);
    }

    private int getVerticalSideBottomMarginDp() {
        int iCode = Code(true);
        int i10 = this.f20622g;
        if (iCode < i10) {
            return 0;
        }
        return iCode - i10;
    }

    private int getVerticalSideMarginDp() {
        int iCode = Code(false);
        int i10 = this.f20622g;
        if (iCode < i10) {
            return 0;
        }
        return iCode - i10;
    }

    private int getVerticalSidePaddingDp() {
        return Math.min(Code(false), this.f20622g);
    }

    public void Code(int i10) {
        if (this.f20627m && !TextUtils.isEmpty(this.f20619d)) {
            try {
                String str = String.format(Locale.getDefault(), this.f20619d, Integer.valueOf(i10));
                ex.Code(Code, "updateLeftTime : %s", str);
                this.f20626l.setText(str);
                return;
            } catch (IllegalFormatException unused) {
                ex.Z(Code, "updateLeftTime IllegalFormatException");
            }
        }
        this.f20626l.setText(this.f20618c);
    }

    public void setAdMediator(fs fsVar) {
        this.f20624i = fsVar;
    }

    public void setLinkedOnTouchListener(View.OnTouchListener onTouchListener) {
        setOnTouchListener(onTouchListener);
    }

    public void setShowLeftTime(boolean z10) {
        this.f20627m = z10;
    }
}
