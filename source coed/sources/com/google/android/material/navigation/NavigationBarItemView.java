package com.google.android.material.navigation;

import android.R;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.view.menu.n;
import androidx.appcompat.widget.w0;
import com.google.android.material.badge.BadgeState;
import com.google.android.material.internal.BaselineLayout;
import com.google.android.material.navigation.NavigationBarItemView;
import w0.f;

/* JADX INFO: loaded from: classes.dex */
public abstract class NavigationBarItemView extends FrameLayout implements n.a {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final int[] f11840j0 = {R.attr.state_checked};

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final b f11841k0 = new b();

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final c f11842l0 = new c();
    public BaselineLayout A;
    public int B;
    public int C;
    public int D;
    public int E;
    public int F;
    public ColorStateList G;
    public boolean H;
    public j I;
    public ColorStateList J;
    public Drawable K;
    public Drawable L;
    public ValueAnimator M;
    public b N;
    public float O;
    public boolean P;
    public int Q;
    public int R;
    public int S;
    public int T;
    public boolean U;
    public int V;
    public int W;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f11843a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public com.google.android.material.badge.a f11844a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f11845b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f11846b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Drawable f11847c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f11848c0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f11849d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f11850d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f11851e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f11852e0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f11853f;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public boolean f11854f0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f11855g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f11856g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f11857h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public boolean f11858h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f11859i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Rect f11860i0;
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f11861k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f11862l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public float f11863m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f11864n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f11865o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LinearLayout f11866p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final LinearLayout f11867q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final View f11868r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final FrameLayout f11869s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ImageView f11870t;
    public final BaselineLayout u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final TextView f11871v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final TextView f11872w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final BaselineLayout f11873x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final TextView f11874y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final TextView f11875z;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ int f11876a;

        public a(int i10) {
            this.f11876a = i10;
        }

        @Override // java.lang.Runnable
        public final void run() {
            NavigationBarItemView.this.j(this.f11876a);
        }
    }

    public static class b {
        public float a(float f10) {
            return 1.0f;
        }
    }

    public static class c extends b {
        @Override // com.google.android.material.navigation.NavigationBarItemView.b
        public final float a(float f10) {
            return o8.a.a(0.4f, 1.0f, f10);
        }
    }

    public NavigationBarItemView(Context context) {
        super(context);
        this.f11843a = false;
        this.B = -1;
        this.C = 0;
        this.D = 0;
        this.E = 0;
        this.F = 0;
        this.H = false;
        this.N = f11841k0;
        this.O = 0.0f;
        this.P = false;
        this.Q = 0;
        this.R = 0;
        this.S = -2;
        this.T = 0;
        this.U = false;
        this.V = 0;
        this.W = 0;
        this.f11848c0 = 0;
        this.f11850d0 = 49;
        this.f11852e0 = false;
        this.f11854f0 = false;
        this.f11856g0 = false;
        this.f11858h0 = false;
        this.f11860i0 = new Rect();
        LayoutInflater.from(context).inflate(getItemLayoutResId(), (ViewGroup) this, true);
        this.f11866p = (LinearLayout) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_content_container);
        LinearLayout linearLayout = (LinearLayout) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_inner_content_container);
        this.f11867q = linearLayout;
        this.f11868r = findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_active_indicator_view);
        this.f11869s = (FrameLayout) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_icon_container);
        this.f11870t = (ImageView) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_icon_view);
        BaselineLayout baselineLayout = (BaselineLayout) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_labels_group);
        this.u = baselineLayout;
        TextView textView = (TextView) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_small_label_view);
        this.f11871v = textView;
        TextView textView2 = (TextView) findViewById(studio.scillarium.ottnavigator.R.id.navigation_bar_item_large_label_view);
        this.f11872w = textView2;
        float dimension = getResources().getDimension(studio.scillarium.ottnavigator.R.dimen.default_navigation_text_size);
        float dimension2 = getResources().getDimension(studio.scillarium.ottnavigator.R.dimen.default_navigation_active_text_size);
        BaselineLayout baselineLayout2 = new BaselineLayout(getContext(), null, 0);
        baselineLayout2.f11801a = -1;
        this.f11873x = baselineLayout2;
        baselineLayout2.setVisibility(8);
        this.f11873x.setDuplicateParentStateEnabled(true);
        this.f11873x.setMeasurePaddingFromBaseline(this.f11856g0);
        TextView textView3 = new TextView(getContext());
        this.f11874y = textView3;
        textView3.setMaxLines(1);
        TextView textView4 = this.f11874y;
        TextUtils.TruncateAt truncateAt = TextUtils.TruncateAt.END;
        textView4.setEllipsize(truncateAt);
        this.f11874y.setDuplicateParentStateEnabled(true);
        this.f11874y.setIncludeFontPadding(false);
        this.f11874y.setGravity(16);
        this.f11874y.setTextSize(dimension);
        TextView textView5 = new TextView(getContext());
        this.f11875z = textView5;
        textView5.setMaxLines(1);
        this.f11875z.setEllipsize(truncateAt);
        this.f11875z.setDuplicateParentStateEnabled(true);
        this.f11875z.setVisibility(4);
        this.f11875z.setIncludeFontPadding(false);
        this.f11875z.setGravity(16);
        this.f11875z.setTextSize(dimension2);
        this.f11873x.addView(this.f11874y);
        this.f11873x.addView(this.f11875z);
        this.A = baselineLayout;
        setBackgroundResource(getItemBackgroundResId());
        this.f11849d = getResources().getDimensionPixelSize(getItemDefaultMarginResId());
        this.f11851e = baselineLayout.getPaddingBottom();
        this.f11853f = 0;
        this.f11855g = 0;
        textView.setImportantForAccessibility(2);
        textView2.setImportantForAccessibility(2);
        this.f11874y.setImportantForAccessibility(2);
        this.f11875z.setImportantForAccessibility(2);
        setFocusable(true);
        a();
        this.T = getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.m3_navigation_item_expanded_active_indicator_height_default);
        linearLayout.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: g9.b
            @Override // android.view.View.OnLayoutChangeListener
            public final void onLayoutChange(View view, int i10, int i11, int i12, int i13, int i14, int i15, int i16, int i17) {
                boolean z10;
                com.google.android.material.badge.a aVar;
                NavigationBarItemView navigationBarItemView = this.f23378a;
                View view2 = navigationBarItemView.f11868r;
                ImageView imageView = navigationBarItemView.f11870t;
                if (imageView.getVisibility() == 0 && (aVar = navigationBarItemView.f11844a0) != null) {
                    Rect rect = new Rect();
                    imageView.getDrawingRect(rect);
                    aVar.setBounds(rect);
                    aVar.j(imageView, null);
                }
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) navigationBarItemView.f11867q.getLayoutParams();
                int i18 = (i12 - i10) + layoutParams.rightMargin + layoutParams.leftMargin;
                int i19 = (i13 - i11) + layoutParams.topMargin + layoutParams.bottomMargin;
                boolean z11 = true;
                if (navigationBarItemView.f11846b0 == 1 && navigationBarItemView.S == -2) {
                    FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) view2.getLayoutParams();
                    if (navigationBarItemView.S != -2 || view2.getMeasuredWidth() == i18) {
                        z10 = false;
                    } else {
                        layoutParams2.width = Math.max(i18, Math.min(navigationBarItemView.Q, navigationBarItemView.getMeasuredWidth() - (navigationBarItemView.V * 2)));
                        z10 = true;
                    }
                    if (view2.getMeasuredHeight() < i19) {
                        layoutParams2.height = i19;
                    } else {
                        z11 = z10;
                    }
                    if (z11) {
                        view2.setLayoutParams(layoutParams2);
                    }
                }
            }
        });
    }

    private int getItemVisiblePosition() {
        ViewGroup viewGroup = (ViewGroup) getParent();
        int iIndexOfChild = viewGroup.indexOfChild(this);
        int i10 = 0;
        for (int i11 = 0; i11 < iIndexOfChild; i11++) {
            View childAt = viewGroup.getChildAt(i11);
            if ((childAt instanceof NavigationBarItemView) && childAt.getVisibility() == 0) {
                i10++;
            }
        }
        return i10;
    }

    private int getSuggestedIconWidth() {
        com.google.android.material.badge.a aVar = this.f11844a0;
        int minimumWidth = aVar == null ? 0 : aVar.getMinimumWidth() - this.f11844a0.f11365e.f11327b.f11357w.intValue();
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f11869s.getLayoutParams();
        return Math.max(minimumWidth, layoutParams.rightMargin) + this.f11870t.getMeasuredWidth() + Math.max(minimumWidth, layoutParams.leftMargin);
    }

    public static void i(View view, int i10, int i11, int i12) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
        layoutParams.topMargin = i10;
        layoutParams.bottomMargin = i11;
        layoutParams.gravity = i12;
        view.setLayoutParams(layoutParams);
    }

    private void setLabelPivots(TextView textView) {
        textView.setPivotX(textView.getWidth() / 2);
        textView.setPivotY(textView.getBaseline());
    }

    public final void a() {
        float textSize = this.f11871v.getTextSize();
        float textSize2 = this.f11872w.getTextSize();
        this.f11857h = textSize - textSize2;
        this.f11859i = (textSize2 * 1.0f) / textSize;
        this.j = (textSize * 1.0f) / textSize2;
        float textSize3 = this.f11874y.getTextSize();
        float textSize4 = this.f11875z.getTextSize();
        this.f11861k = textSize3 - textSize4;
        this.f11862l = (textSize4 * 1.0f) / textSize3;
        this.f11863m = (textSize3 * 1.0f) / textSize4;
    }

    public final void b() {
        Drawable rippleDrawable = this.f11847c;
        RippleDrawable rippleDrawable2 = null;
        boolean z10 = true;
        if (this.f11845b != null) {
            Drawable activeIndicatorDrawable = getActiveIndicatorDrawable();
            if (this.P && getActiveIndicatorDrawable() != null && activeIndicatorDrawable != null) {
                rippleDrawable2 = new RippleDrawable(j9.a.c(this.f11845b), null, activeIndicatorDrawable);
                z10 = false;
            } else if (rippleDrawable == null) {
                rippleDrawable = new RippleDrawable(j9.a.a(this.f11845b), null, null);
            }
        }
        FrameLayout frameLayout = this.f11869s;
        frameLayout.setPadding(0, 0, 0, 0);
        frameLayout.setForeground(rippleDrawable2);
        setBackground(rippleDrawable);
        if (Build.VERSION.SDK_INT >= 26) {
            setDefaultFocusHighlightEnabled(z10);
        }
    }

    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        this.I = jVar;
        setCheckable(jVar.isCheckable());
        setChecked(jVar.isChecked());
        setEnabled(jVar.isEnabled());
        setIcon(jVar.getIcon());
        setTitle(jVar.f1627e);
        setId(jVar.f1623a);
        if (!TextUtils.isEmpty(jVar.f1638q)) {
            setContentDescription(jVar.f1638q);
        }
        CharSequence charSequence = !TextUtils.isEmpty(jVar.f1639r) ? jVar.f1639r : jVar.f1627e;
        if (Build.VERSION.SDK_INT > 23) {
            w0.a(this, charSequence);
        }
        l();
        this.f11843a = true;
    }

    public final void d(float f10, float f11) {
        b bVar = this.N;
        bVar.getClass();
        float fA = o8.a.a(0.4f, 1.0f, f10);
        View view = this.f11868r;
        view.setScaleX(fA);
        view.setScaleY(bVar.a(f10));
        view.setAlpha(o8.a.b(0.0f, 1.0f, f11 == 0.0f ? 0.8f : 0.0f, f11 == 0.0f ? 1.0f : 0.2f, f10));
        this.O = f10;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.P) {
            this.f11869s.dispatchTouchEvent(motionEvent);
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final void e() {
        int i10 = this.f11870t.getLayoutParams().width > 0 ? this.f11855g : 0;
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f11873x.getLayoutParams();
        if (layoutParams != null) {
            layoutParams.rightMargin = getLayoutDirection() == 1 ? i10 : 0;
            layoutParams.leftMargin = getLayoutDirection() != 1 ? i10 : 0;
        }
    }

    public final void f(TextView textView, TextView textView2, float f10, float f11) {
        i(this.f11866p, this.f11846b0 == 0 ? (int) (this.f11849d + f11) : 0, 0, this.f11850d0);
        int i10 = this.f11846b0;
        i(this.f11867q, i10 == 0 ? 0 : this.f11860i0.top, i10 == 0 ? 0 : this.f11860i0.bottom, i10 == 0 ? 17 : 8388627);
        int i11 = this.f11851e;
        BaselineLayout baselineLayout = this.u;
        baselineLayout.setPadding(baselineLayout.getPaddingLeft(), baselineLayout.getPaddingTop(), baselineLayout.getPaddingRight(), i11);
        this.A.setVisibility(0);
        textView.setScaleX(1.0f);
        textView.setScaleY(1.0f);
        textView.setVisibility(0);
        textView2.setScaleX(f10);
        textView2.setScaleY(f10);
        textView2.setVisibility(4);
    }

    public final void g() {
        int i10 = this.f11849d;
        i(this.f11866p, i10, i10, this.f11846b0 == 0 ? 17 : this.f11850d0);
        i(this.f11867q, 0, 0, 17);
        BaselineLayout baselineLayout = this.u;
        baselineLayout.setPadding(baselineLayout.getPaddingLeft(), baselineLayout.getPaddingTop(), baselineLayout.getPaddingRight(), 0);
        this.A.setVisibility(8);
    }

    public Drawable getActiveIndicatorDrawable() {
        return this.f11868r.getBackground();
    }

    public com.google.android.material.badge.a getBadge() {
        return this.f11844a0;
    }

    public BaselineLayout getExpandedLabelGroup() {
        return this.f11873x;
    }

    public int getItemBackgroundResId() {
        return studio.scillarium.ottnavigator.R.drawable.mtrl_navigation_bar_item_background;
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return this.I;
    }

    public int getItemDefaultMarginResId() {
        return studio.scillarium.ottnavigator.R.dimen.mtrl_navigation_bar_item_default_margin;
    }

    public abstract int getItemLayoutResId();

    public int getItemPosition() {
        return this.B;
    }

    public BaselineLayout getLabelGroup() {
        return this.u;
    }

    @Override // android.view.View
    public int getSuggestedMinimumHeight() {
        LinearLayout linearLayout = this.f11866p;
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) linearLayout.getLayoutParams();
        return linearLayout.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    @Override // android.view.View
    public int getSuggestedMinimumWidth() {
        if (this.f11846b0 == 1) {
            LinearLayout linearLayout = this.f11867q;
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) linearLayout.getLayoutParams();
            return linearLayout.getMeasuredWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
        }
        BaselineLayout baselineLayout = this.u;
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) baselineLayout.getLayoutParams();
        return Math.max(getSuggestedIconWidth(), baselineLayout.getMeasuredWidth() + layoutParams2.leftMargin + layoutParams2.rightMargin);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0027  */
    public final void h(TextView textView, int i10) {
        int iRound;
        if (this.f11858h0) {
            f.f(textView, i10);
            return;
        }
        f.f(textView, i10);
        Context context = textView.getContext();
        if (i10 == 0) {
            iRound = 0;
        } else {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i10, i.a.f24177w);
            TypedValue typedValue = new TypedValue();
            boolean value = typedArrayObtainStyledAttributes.getValue(0, typedValue);
            typedArrayObtainStyledAttributes.recycle();
            if (value) {
                iRound = i9.c.c(typedValue) == 2 ? Math.round(TypedValue.complexToFloat(typedValue.data) * context.getResources().getDisplayMetrics().density) : TypedValue.complexToDimensionPixelSize(typedValue.data, context.getResources().getDisplayMetrics());
            } else {
                iRound = 0;
            }
        }
        if (iRound != 0) {
            textView.setTextSize(0, iRound);
        }
    }

    public final void j(int i10) {
        if (i10 > 0 || getVisibility() != 0) {
            int iMin = Math.min(this.Q, i10 - (this.V * 2));
            int iMax = this.R;
            if (this.f11846b0 == 1) {
                int measuredWidth = i10 - (this.W * 2);
                int i11 = this.S;
                if (i11 != -1) {
                    measuredWidth = i11 == -2 ? this.f11866p.getMeasuredWidth() : Math.min(i11, measuredWidth);
                }
                iMin = measuredWidth;
                iMax = Math.max(this.T, this.f11867q.getMeasuredHeight());
            }
            View view = this.f11868r;
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
            if (this.U && this.f11864n == 2) {
                iMax = iMin;
            }
            layoutParams.height = iMax;
            layoutParams.width = Math.max(0, iMin);
            view.setLayoutParams(layoutParams);
        }
    }

    public final void k(TextView textView, int i10) {
        if (textView == null) {
            return;
        }
        h(textView, i10);
        a();
        textView.setMinimumHeight(i9.c.e(i10, textView.getContext()));
        ColorStateList colorStateList = this.G;
        if (colorStateList != null) {
            textView.setTextColor(colorStateList);
        }
        TextView textView2 = this.f11872w;
        textView2.setTypeface(textView2.getTypeface(), this.H ? 1 : 0);
        TextView textView3 = this.f11875z;
        textView3.setTypeface(textView3.getTypeface(), this.H ? 1 : 0);
    }

    public final void l() {
        j jVar = this.I;
        if (jVar != null) {
            setVisibility((!jVar.isVisible() || (!this.f11852e0 && this.f11854f0)) ? 8 : 0);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 1);
        j jVar = this.I;
        if (jVar != null && jVar.isCheckable() && this.I.isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f11840j0);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        com.google.android.material.badge.a aVar = this.f11844a0;
        if (aVar != null && aVar.isVisible()) {
            j jVar = this.I;
            CharSequence charSequence = jVar.f1627e;
            if (!TextUtils.isEmpty(jVar.f1638q)) {
                charSequence = this.I.f1638q;
            }
            accessibilityNodeInfo.setContentDescription(((Object) charSequence) + ", " + ((Object) this.f11844a0.d()));
        }
        accessibilityNodeInfo.setCollectionItemInfo((AccessibilityNodeInfo.CollectionItemInfo) u0.b.g.a(0, 1, getItemVisiblePosition(), 1, isSelected()).f34557a);
        if (isSelected()) {
            accessibilityNodeInfo.setClickable(false);
            accessibilityNodeInfo.removeAction((AccessibilityNodeInfo.AccessibilityAction) u0.b.a.f34541e.f34552a);
        }
        accessibilityNodeInfo.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", getResources().getString(studio.scillarium.ottnavigator.R.string.item_view_role_description));
    }

    @Override // android.view.View
    public final void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        post(new a(i10));
    }

    public void setActiveIndicatorDrawable(Drawable drawable) {
        this.f11868r.setBackground(drawable);
        b();
    }

    public void setActiveIndicatorEnabled(boolean z10) {
        this.P = z10;
        b();
        this.f11868r.setVisibility(z10 ? 0 : 8);
        requestLayout();
    }

    public void setActiveIndicatorExpandedHeight(int i10) {
        this.T = i10;
        j(getWidth());
    }

    public void setActiveIndicatorExpandedMarginHorizontal(int i10) {
        this.W = i10;
        if (this.f11846b0 == 1) {
            setPadding(i10, 0, i10, 0);
        }
        j(getWidth());
    }

    public void setActiveIndicatorExpandedPadding(Rect rect) {
        this.f11860i0 = rect;
    }

    public void setActiveIndicatorExpandedWidth(int i10) {
        this.S = i10;
        j(getWidth());
    }

    public void setActiveIndicatorHeight(int i10) {
        this.R = i10;
        j(getWidth());
    }

    public void setActiveIndicatorLabelPadding(int i10) {
        if (this.f11853f != i10) {
            this.f11853f = i10;
            ((LinearLayout.LayoutParams) this.u.getLayoutParams()).topMargin = i10;
            if (this.f11873x.getLayoutParams() != null) {
                LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) this.f11873x.getLayoutParams();
                layoutParams.rightMargin = getLayoutDirection() == 1 ? i10 : 0;
                if (getLayoutDirection() == 1) {
                    i10 = 0;
                }
                layoutParams.leftMargin = i10;
                requestLayout();
            }
        }
    }

    public void setActiveIndicatorMarginHorizontal(int i10) {
        this.V = i10;
        j(getWidth());
    }

    public void setActiveIndicatorResizeable(boolean z10) {
        this.U = z10;
    }

    public void setActiveIndicatorWidth(int i10) {
        this.Q = i10;
        j(getWidth());
    }

    public void setBadge(com.google.android.material.badge.a aVar) {
        com.google.android.material.badge.a aVar2 = this.f11844a0;
        if (aVar2 == aVar) {
            return;
        }
        ImageView imageView = this.f11870t;
        if (aVar2 != null && imageView != null) {
            Log.w("NavigationBar", "Multiple badges shouldn't be attached to one item.");
            if (this.f11844a0 != null) {
                setClipChildren(true);
                setClipToPadding(true);
                com.google.android.material.badge.a aVar3 = this.f11844a0;
                if (aVar3 != null) {
                    if (aVar3.e() != null) {
                        aVar3.e().setForeground(null);
                    } else {
                        imageView.getOverlay().remove(aVar3);
                    }
                }
                this.f11844a0 = null;
            }
        }
        this.f11844a0 = aVar;
        int i10 = this.f11848c0;
        BadgeState badgeState = aVar.f11365e;
        if (badgeState.f11336l != i10) {
            badgeState.f11336l = i10;
            aVar.k();
        }
        if (imageView == null || this.f11844a0 == null) {
            return;
        }
        setClipChildren(false);
        setClipToPadding(false);
        com.google.android.material.badge.a aVar4 = this.f11844a0;
        Rect rect = new Rect();
        imageView.getDrawingRect(rect);
        aVar4.setBounds(rect);
        aVar4.j(imageView, null);
        if (aVar4.e() != null) {
            aVar4.e().setForeground(aVar4);
        } else {
            imageView.getOverlay().add(aVar4);
        }
    }

    public void setCheckable(boolean z10) {
        refreshDrawableState();
    }

    public void setChecked(boolean z10) {
        TextView textView = this.f11872w;
        setLabelPivots(textView);
        TextView textView2 = this.f11871v;
        setLabelPivots(textView2);
        TextView textView3 = this.f11875z;
        setLabelPivots(textView3);
        TextView textView4 = this.f11874y;
        setLabelPivots(textView4);
        float f10 = z10 ? 1.0f : 0.0f;
        if (this.P && this.f11843a && isAttachedToWindow()) {
            ValueAnimator valueAnimator = this.M;
            if (valueAnimator != null) {
                valueAnimator.cancel();
                this.M = null;
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(this.O, f10);
            this.M = valueAnimatorOfFloat;
            valueAnimatorOfFloat.addUpdateListener(new g9.c(this, f10));
            this.M.setInterpolator(f9.c.d(getContext(), studio.scillarium.ottnavigator.R.attr.motionEasingEmphasizedInterpolator, o8.a.f29733b));
            this.M.setDuration(f9.c.c(getContext(), studio.scillarium.ottnavigator.R.attr.motionDurationLong2, getResources().getInteger(studio.scillarium.ottnavigator.R.integer.material_motion_duration_long_1)));
            this.M.start();
        } else {
            d(f10, f10);
        }
        float f11 = this.f11857h;
        float f12 = this.f11859i;
        float f13 = this.j;
        if (this.f11846b0 == 1) {
            f11 = this.f11861k;
            f12 = this.f11862l;
            f13 = this.f11863m;
            textView = textView3;
            textView2 = textView4;
        }
        int i10 = this.f11864n;
        if (i10 != -1) {
            if (i10 != 0) {
                if (i10 != 1) {
                    if (i10 == 2) {
                        g();
                    }
                } else if (z10) {
                    f(textView, textView2, f12, f11);
                } else {
                    f(textView2, textView, f13, 0.0f);
                }
            } else if (z10) {
                f(textView, textView2, f12, 0.0f);
            } else {
                g();
            }
        } else if (this.f11865o) {
            if (z10) {
                f(textView, textView2, f12, 0.0f);
            } else {
                g();
            }
        } else if (z10) {
            f(textView, textView2, f12, f11);
        } else {
            f(textView2, textView, f13, 0.0f);
        }
        refreshDrawableState();
        setSelected(z10);
    }

    @Override // android.view.View
    public void setEnabled(boolean z10) {
        super.setEnabled(z10);
        this.f11871v.setEnabled(z10);
        this.f11872w.setEnabled(z10);
        this.f11874y.setEnabled(z10);
        this.f11875z.setEnabled(z10);
        this.f11870t.setEnabled(z10);
    }

    public void setExpanded(boolean z10) {
        this.f11852e0 = z10;
        l();
    }

    public void setHorizontalTextAppearanceActive(int i10) {
        this.E = i10;
        if (i10 == 0) {
            i10 = this.C;
        }
        k(this.f11875z, i10);
    }

    public void setHorizontalTextAppearanceInactive(int i10) {
        this.F = i10;
        if (i10 == 0) {
            i10 = this.D;
        }
        TextView textView = this.f11874y;
        if (textView == null) {
            return;
        }
        h(textView, i10);
        a();
        textView.setMinimumHeight(i9.c.e(i10, textView.getContext()));
        ColorStateList colorStateList = this.G;
        if (colorStateList != null) {
            textView.setTextColor(colorStateList);
        }
    }

    public void setIcon(Drawable drawable) {
        if (drawable == this.K) {
            return;
        }
        this.K = drawable;
        if (drawable != null) {
            Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState != null) {
                drawable = constantState.newDrawable();
            }
            drawable = m0.a.g(drawable).mutate();
            this.L = drawable;
            ColorStateList colorStateList = this.J;
            if (colorStateList != null) {
                drawable.setTintList(colorStateList);
            }
        }
        this.f11870t.setImageDrawable(drawable);
    }

    public void setIconLabelHorizontalSpacing(int i10) {
        if (this.f11855g != i10) {
            this.f11855g = i10;
            e();
            requestLayout();
        }
    }

    public void setIconSize(int i10) {
        ImageView imageView = this.f11870t;
        LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) imageView.getLayoutParams();
        layoutParams.width = i10;
        layoutParams.height = i10;
        imageView.setLayoutParams(layoutParams);
        e();
    }

    public void setIconTintList(ColorStateList colorStateList) {
        Drawable drawable;
        this.J = colorStateList;
        if (this.I == null || (drawable = this.L) == null) {
            return;
        }
        drawable.setTintList(colorStateList);
        this.L.invalidateSelf();
    }

    public void setItemBackground(int i10) {
        setItemBackground(i10 == 0 ? null : getContext().getDrawable(i10));
    }

    public void setItemBackground(Drawable drawable) {
        if (drawable != null && drawable.getConstantState() != null) {
            drawable = drawable.getConstantState().newDrawable().mutate();
        }
        this.f11847c = drawable;
        b();
    }

    public void setItemGravity(int i10) {
        this.f11850d0 = i10;
        requestLayout();
    }

    public void setItemIconGravity(int i10) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        if (this.f11846b0 != i10) {
            this.f11846b0 = i10;
            this.f11848c0 = 0;
            BaselineLayout baselineLayout = this.u;
            this.A = baselineLayout;
            LinearLayout linearLayout = this.f11867q;
            int i17 = 8;
            if (i10 == 1) {
                if (this.f11873x.getParent() == null) {
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams.gravity = 17;
                    linearLayout.addView(this.f11873x, layoutParams);
                    e();
                }
                Rect rect = this.f11860i0;
                int i18 = rect.left;
                int i19 = rect.right;
                int i20 = rect.top;
                i11 = rect.bottom;
                this.f11848c0 = 1;
                int i21 = this.W;
                this.A = this.f11873x;
                i16 = i20;
                i15 = i19;
                i14 = i18;
                i13 = i21;
                i12 = 0;
            } else {
                i11 = 0;
                i17 = 0;
                i12 = 8;
                i13 = 0;
                i14 = 0;
                i15 = 0;
                i16 = 0;
            }
            baselineLayout.setVisibility(i17);
            this.f11873x.setVisibility(i12);
            ((FrameLayout.LayoutParams) this.f11866p.getLayoutParams()).gravity = this.f11850d0;
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) linearLayout.getLayoutParams();
            layoutParams2.leftMargin = i14;
            layoutParams2.rightMargin = i15;
            layoutParams2.topMargin = i16;
            layoutParams2.bottomMargin = i11;
            setPadding(i13, 0, i13, 0);
            j(getWidth());
            b();
        }
    }

    public void setItemPaddingBottom(int i10) {
        if (this.f11851e != i10) {
            this.f11851e = i10;
            j jVar = this.I;
            if (jVar != null) {
                setChecked(jVar.isChecked());
            }
        }
    }

    public void setItemPaddingTop(int i10) {
        if (this.f11849d != i10) {
            this.f11849d = i10;
            j jVar = this.I;
            if (jVar != null) {
                setChecked(jVar.isChecked());
            }
        }
    }

    public void setItemPosition(int i10) {
        this.B = i10;
    }

    public void setItemRippleColor(ColorStateList colorStateList) {
        this.f11845b = colorStateList;
        b();
    }

    public void setLabelFontScalingEnabled(boolean z10) {
        this.f11858h0 = z10;
        setTextAppearanceActive(this.C);
        setTextAppearanceInactive(this.D);
        setHorizontalTextAppearanceActive(this.E);
        setHorizontalTextAppearanceInactive(this.F);
    }

    public void setLabelMaxLines(int i10) {
        TextView textView = this.f11871v;
        textView.setMaxLines(i10);
        TextView textView2 = this.f11872w;
        textView2.setMaxLines(i10);
        this.f11874y.setMaxLines(i10);
        this.f11875z.setMaxLines(i10);
        if (Build.VERSION.SDK_INT > 34) {
            textView.setGravity(17);
            textView2.setGravity(17);
        } else if (i10 > 1) {
            textView.setEllipsize(null);
            textView2.setEllipsize(null);
            textView.setGravity(17);
            textView2.setGravity(17);
        } else {
            textView.setGravity(16);
            textView2.setGravity(16);
        }
        requestLayout();
    }

    public void setLabelVisibilityMode(int i10) {
        if (this.f11864n != i10) {
            this.f11864n = i10;
            if (this.U && i10 == 2) {
                this.N = f11842l0;
            } else {
                this.N = f11841k0;
            }
            j(getWidth());
            j jVar = this.I;
            if (jVar != null) {
                setChecked(jVar.isChecked());
            }
        }
    }

    public void setMeasureBottomPaddingFromLabelBaseline(boolean z10) {
        this.f11856g0 = z10;
        this.u.setMeasurePaddingFromBaseline(z10);
        this.f11871v.setIncludeFontPadding(z10);
        this.f11872w.setIncludeFontPadding(z10);
        this.f11873x.setMeasurePaddingFromBaseline(z10);
        this.f11874y.setIncludeFontPadding(z10);
        this.f11875z.setIncludeFontPadding(z10);
        requestLayout();
    }

    public void setOnlyShowWhenExpanded(boolean z10) {
        this.f11854f0 = z10;
        l();
    }

    public void setShifting(boolean z10) {
        if (this.f11865o != z10) {
            this.f11865o = z10;
            j jVar = this.I;
            if (jVar != null) {
                setChecked(jVar.isChecked());
            }
        }
    }

    public void setTextAppearanceActive(int i10) {
        this.C = i10;
        k(this.f11872w, i10);
    }

    public void setTextAppearanceActiveBoldEnabled(boolean z10) {
        this.H = z10;
        setTextAppearanceActive(this.C);
        setHorizontalTextAppearanceActive(this.E);
        TextView textView = this.f11872w;
        textView.setTypeface(textView.getTypeface(), this.H ? 1 : 0);
        TextView textView2 = this.f11875z;
        textView2.setTypeface(textView2.getTypeface(), this.H ? 1 : 0);
    }

    public void setTextAppearanceInactive(int i10) {
        this.D = i10;
        TextView textView = this.f11871v;
        if (textView == null) {
            return;
        }
        h(textView, i10);
        a();
        textView.setMinimumHeight(i9.c.e(i10, textView.getContext()));
        ColorStateList colorStateList = this.G;
        if (colorStateList != null) {
            textView.setTextColor(colorStateList);
        }
    }

    public void setTextColor(ColorStateList colorStateList) {
        this.G = colorStateList;
        if (colorStateList != null) {
            this.f11871v.setTextColor(colorStateList);
            this.f11872w.setTextColor(colorStateList);
            this.f11874y.setTextColor(colorStateList);
            this.f11875z.setTextColor(colorStateList);
        }
    }

    public void setTitle(CharSequence charSequence) {
        this.f11871v.setText(charSequence);
        this.f11872w.setText(charSequence);
        this.f11874y.setText(charSequence);
        this.f11875z.setText(charSequence);
        j jVar = this.I;
        if (jVar == null || TextUtils.isEmpty(jVar.f1638q)) {
            setContentDescription(charSequence);
        }
        j jVar2 = this.I;
        if (jVar2 != null && !TextUtils.isEmpty(jVar2.f1639r)) {
            charSequence = this.I.f1639r;
        }
        if (Build.VERSION.SDK_INT > 23) {
            w0.a(this, charSequence);
        }
    }
}
