package com.google.android.material.tabs;

import android.animation.Animator;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.text.Layout;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.w0;
import androidx.viewpager.widget.ViewPager;
import com.applovin.impl.v8;
import d9.m;
import s0.e;
import studio.scillarium.ottnavigator.R;
import t0.i0;
import t0.x;
import w0.f;

/* JADX INFO: loaded from: classes.dex */
public class TabLayout extends HorizontalScrollView {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final e f12059p = new e(16);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public c f12060a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ColorStateList f12061b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ColorStateList f12062c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ColorStateList f12063d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f12064e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f12065f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f12066g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f12067h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f12068i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f12069k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f12070l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f12071m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f12072n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public g2.a f12073o;

    public class SlidingTabIndicator extends LinearLayout {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final /* synthetic */ int f12074b = 0;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f12075a;

        @Override // android.view.View
        public final void draw(Canvas canvas) {
            throw null;
        }

        @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
        public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
            super.onLayout(z10, i10, i11, i12, i13);
            Object obj = null;
            obj.getClass();
            throw null;
        }

        @Override // android.widget.LinearLayout, android.view.View
        public final void onMeasure(int i10, int i11) {
            super.onMeasure(i10, i11);
            if (View.MeasureSpec.getMode(i10) == 1073741824) {
                throw null;
            }
        }

        @Override // android.widget.LinearLayout, android.view.View
        public final void onRtlPropertiesChanged(int i10) {
            super.onRtlPropertiesChanged(i10);
            if (Build.VERSION.SDK_INT >= 23 || this.f12075a == i10) {
                return;
            }
            requestLayout();
            this.f12075a = i10;
        }
    }

    public final class TabView extends LinearLayout {

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public static final /* synthetic */ int f12076i = 0;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public c f12077a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public TextView f12078b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public ImageView f12079c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public View f12080d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public com.google.android.material.badge.a f12081e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public View f12082f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f12083g;

        public TabView(Context context) {
            GradientDrawable gradientDrawable;
            super(context);
            this.f12083g = 2;
            GradientDrawable gradientDrawable2 = new GradientDrawable();
            gradientDrawable2.setColor(0);
            Drawable rippleDrawable = gradientDrawable2;
            if (TabLayout.this.f12063d != null) {
                GradientDrawable gradientDrawable3 = new GradientDrawable();
                gradientDrawable3.setCornerRadius(1.0E-5f);
                gradientDrawable3.setColor(-1);
                ColorStateList colorStateListA = j9.a.a(TabLayout.this.f12063d);
                boolean z10 = TabLayout.this.f12072n;
                if (z10) {
                    gradientDrawable = gradientDrawable2;
                    gradientDrawable = null;
                }
                rippleDrawable = new RippleDrawable(colorStateListA, gradientDrawable, z10 ? null : gradientDrawable3);
            }
            setBackground(rippleDrawable);
            TabLayout.this.invalidate();
            setPaddingRelative(0, 0, 0, 0);
            setGravity(17);
            setOrientation(!TabLayout.this.f12069k ? 1 : 0);
            setClickable(true);
            i0.t(this, Build.VERSION.SDK_INT >= 24 ? new x(x.a.a(getContext())) : new x(null));
        }

        private com.google.android.material.badge.a getBadge() {
            return this.f12081e;
        }

        private com.google.android.material.badge.a getOrCreateBadge() {
            if (this.f12081e == null) {
                this.f12081e = new com.google.android.material.badge.a(getContext());
            }
            b();
            com.google.android.material.badge.a aVar = this.f12081e;
            if (aVar != null) {
                return aVar;
            }
            throw new IllegalStateException("Unable to create badge");
        }

        public final void a() {
            if (this.f12081e != null) {
                setClipChildren(true);
                setClipToPadding(true);
                ViewGroup viewGroup = (ViewGroup) getParent();
                if (viewGroup != null) {
                    viewGroup.setClipChildren(true);
                    viewGroup.setClipToPadding(true);
                }
                View view = this.f12080d;
                if (view != null) {
                    com.google.android.material.badge.a aVar = this.f12081e;
                    if (aVar != null) {
                        if (aVar.e() != null) {
                            aVar.e().setForeground(null);
                        } else {
                            view.getOverlay().remove(aVar);
                        }
                    }
                    this.f12080d = null;
                }
            }
        }

        public final void b() {
            if (this.f12081e != null) {
                if (this.f12082f != null) {
                    a();
                    return;
                }
                TextView textView = this.f12078b;
                if (textView == null || this.f12077a == null) {
                    a();
                    return;
                }
                if (this.f12080d == textView) {
                    c(textView);
                    return;
                }
                a();
                TextView textView2 = this.f12078b;
                if (this.f12081e == null || textView2 == null) {
                    return;
                }
                setClipChildren(false);
                setClipToPadding(false);
                ViewGroup viewGroup = (ViewGroup) getParent();
                if (viewGroup != null) {
                    viewGroup.setClipChildren(false);
                    viewGroup.setClipToPadding(false);
                }
                com.google.android.material.badge.a aVar = this.f12081e;
                Rect rect = new Rect();
                textView2.getDrawingRect(rect);
                aVar.setBounds(rect);
                aVar.j(textView2, null);
                if (aVar.e() != null) {
                    aVar.e().setForeground(aVar);
                } else {
                    textView2.getOverlay().add(aVar);
                }
                this.f12080d = textView2;
            }
        }

        public final void c(View view) {
            com.google.android.material.badge.a aVar = this.f12081e;
            if (aVar == null || view != this.f12080d) {
                return;
            }
            Rect rect = new Rect();
            view.getDrawingRect(rect);
            aVar.setBounds(rect);
            aVar.j(view, null);
        }

        /* JADX WARN: Code duplicated, block: B:83:0x013d  */
        public final void d() {
            boolean z10;
            boolean z11;
            c cVar = this.f12077a;
            View view = this.f12082f;
            if (view != null) {
                removeView(view);
                this.f12082f = null;
            }
            if (this.f12082f == null) {
                if (this.f12079c == null) {
                    ImageView imageView = (ImageView) LayoutInflater.from(getContext()).inflate(R.layout.design_layout_tab_icon, (ViewGroup) this, false);
                    this.f12079c = imageView;
                    addView(imageView, 0);
                }
                if (this.f12078b == null) {
                    TextView textView = (TextView) LayoutInflater.from(getContext()).inflate(R.layout.design_layout_tab_text, (ViewGroup) this, false);
                    this.f12078b = textView;
                    addView(textView);
                    this.f12083g = this.f12078b.getMaxLines();
                }
                TextView textView2 = this.f12078b;
                e eVar = TabLayout.f12059p;
                f.f(textView2, 0);
                if (isSelected()) {
                    f.f(this.f12078b, 0);
                } else {
                    f.f(this.f12078b, 0);
                }
                TabLayout tabLayout = TabLayout.this;
                ColorStateList colorStateList = tabLayout.f12061b;
                if (colorStateList != null) {
                    this.f12078b.setTextColor(colorStateList);
                }
                TextView textView3 = this.f12078b;
                ImageView imageView2 = this.f12079c;
                if (imageView2 != null) {
                    imageView2.setVisibility(8);
                    imageView2.setImageDrawable(null);
                }
                boolean zIsEmpty = TextUtils.isEmpty(null);
                if (textView3 != null) {
                    if (zIsEmpty) {
                        z11 = false;
                    } else {
                        this.f12077a.getClass();
                        z11 = true;
                    }
                    textView3.setText((CharSequence) null);
                    textView3.setVisibility(z11 ? 0 : 8);
                    if (!zIsEmpty) {
                        setVisibility(0);
                    }
                } else {
                    z11 = false;
                }
                if (imageView2 != null) {
                    ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) imageView2.getLayoutParams();
                    int iA = (z11 && imageView2.getVisibility() == 0) ? (int) m.a(8, getContext()) : 0;
                    if (tabLayout.f12069k) {
                        if (iA != marginLayoutParams.getMarginEnd()) {
                            marginLayoutParams.setMarginEnd(iA);
                            marginLayoutParams.bottomMargin = 0;
                            imageView2.setLayoutParams(marginLayoutParams);
                            imageView2.requestLayout();
                        }
                    } else if (iA != marginLayoutParams.bottomMargin) {
                        marginLayoutParams.bottomMargin = iA;
                        marginLayoutParams.setMarginEnd(0);
                        imageView2.setLayoutParams(marginLayoutParams);
                        imageView2.requestLayout();
                    }
                }
                c cVar2 = this.f12077a;
                CharSequence charSequence = cVar2 != null ? cVar2.f12085a : null;
                if (Build.VERSION.SDK_INT > 23) {
                    w0.a(this, zIsEmpty ? charSequence : null);
                }
                b();
                ImageView imageView3 = this.f12079c;
                if (imageView3 != null) {
                    imageView3.addOnLayoutChangeListener(new com.google.android.material.tabs.a(this, imageView3));
                }
                TextView textView4 = this.f12078b;
                if (textView4 != null) {
                    textView4.addOnLayoutChangeListener(new com.google.android.material.tabs.a(this, textView4));
                }
            }
            if (cVar != null && !TextUtils.isEmpty(cVar.f12085a)) {
                setContentDescription(cVar.f12085a);
            }
            c cVar3 = this.f12077a;
            if (cVar3 != null) {
                TabLayout tabLayout2 = cVar3.f12086b;
                if (tabLayout2 == null) {
                    throw new IllegalArgumentException("Tab not attached to a TabLayout");
                }
                int selectedTabPosition = tabLayout2.getSelectedTabPosition();
                z10 = selectedTabPosition != -1 && selectedTabPosition == -1;
            }
            setSelected(z10);
        }

        @Override // android.view.ViewGroup, android.view.View
        public final void drawableStateChanged() {
            super.drawableStateChanged();
            getDrawableState();
        }

        public int getContentHeight() {
            View[] viewArr = {this.f12078b, this.f12079c, this.f12082f};
            int iMax = 0;
            int iMin = 0;
            boolean z10 = false;
            for (int i10 = 0; i10 < 3; i10++) {
                View view = viewArr[i10];
                if (view != null && view.getVisibility() == 0) {
                    iMin = z10 ? Math.min(iMin, view.getTop()) : view.getTop();
                    iMax = z10 ? Math.max(iMax, view.getBottom()) : view.getBottom();
                    z10 = true;
                }
            }
            return iMax - iMin;
        }

        public int getContentWidth() {
            View[] viewArr = {this.f12078b, this.f12079c, this.f12082f};
            int iMax = 0;
            int iMin = 0;
            boolean z10 = false;
            for (int i10 = 0; i10 < 3; i10++) {
                View view = viewArr[i10];
                if (view != null && view.getVisibility() == 0) {
                    iMin = z10 ? Math.min(iMin, view.getLeft()) : view.getLeft();
                    iMax = z10 ? Math.max(iMax, view.getRight()) : view.getRight();
                    z10 = true;
                }
            }
            return iMax - iMin;
        }

        public c getTab() {
            return this.f12077a;
        }

        @Override // android.view.View
        public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
            super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
            com.google.android.material.badge.a aVar = this.f12081e;
            if (aVar != null && aVar.isVisible()) {
                accessibilityNodeInfo.setContentDescription(this.f12081e.d());
            }
            this.f12077a.getClass();
            accessibilityNodeInfo.setCollectionItemInfo((AccessibilityNodeInfo.CollectionItemInfo) u0.b.g.a(0, 1, -1, 1, isSelected()).f34557a);
            if (isSelected()) {
                accessibilityNodeInfo.setClickable(false);
                accessibilityNodeInfo.removeAction((AccessibilityNodeInfo.AccessibilityAction) u0.b.a.f34541e.f34552a);
            }
            accessibilityNodeInfo.getExtras().putCharSequence("AccessibilityNodeInfo.roleDescription", getResources().getString(R.string.item_view_role_description));
        }

        @Override // android.widget.LinearLayout, android.view.View
        public final void onMeasure(int i10, int i11) {
            int size = View.MeasureSpec.getSize(i10);
            int mode = View.MeasureSpec.getMode(i10);
            TabLayout tabLayout = TabLayout.this;
            int tabMaxWidth = tabLayout.getTabMaxWidth();
            if (tabMaxWidth > 0 && (mode == 0 || size > tabMaxWidth)) {
                i10 = View.MeasureSpec.makeMeasureSpec(tabLayout.f12066g, Integer.MIN_VALUE);
            }
            super.onMeasure(i10, i11);
            if (this.f12078b != null) {
                tabLayout.getClass();
                if (isSelected()) {
                    tabLayout.getClass();
                    tabLayout.getClass();
                }
                int i12 = this.f12083g;
                ImageView imageView = this.f12079c;
                if (imageView == null || imageView.getVisibility() != 0) {
                    TextView textView = this.f12078b;
                    if (textView != null && textView.getLineCount() > 1) {
                        tabLayout.getClass();
                    }
                } else {
                    i12 = 1;
                }
                float textSize = this.f12078b.getTextSize();
                int lineCount = this.f12078b.getLineCount();
                int maxLines = this.f12078b.getMaxLines();
                if (0.0f != textSize || (maxLines >= 0 && i12 != maxLines)) {
                    if (tabLayout.j == 1 && 0.0f > textSize && lineCount == 1) {
                        Layout layout = this.f12078b.getLayout();
                        if (layout == null) {
                            return;
                        }
                        if ((0.0f / layout.getPaint().getTextSize()) * layout.getLineWidth(0) > (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight()) {
                            return;
                        }
                    }
                    this.f12078b.setTextSize(0, 0.0f);
                    this.f12078b.setMaxLines(i12);
                    super.onMeasure(i10, i11);
                }
            }
        }

        @Override // android.view.View
        public final boolean performClick() {
            boolean zPerformClick = super.performClick();
            if (this.f12077a == null) {
                return zPerformClick;
            }
            if (!zPerformClick) {
                playSoundEffect(0);
            }
            c cVar = this.f12077a;
            TabLayout tabLayout = cVar.f12086b;
            if (tabLayout == null) {
                throw new IllegalArgumentException("Tab not attached to a TabLayout");
            }
            c cVar2 = tabLayout.f12060a;
            if (cVar2 == cVar) {
                if (cVar2 == null) {
                    return true;
                }
                throw null;
            }
            tabLayout.f12060a = cVar;
            if ((cVar2 == null || cVar2.f12086b == null) && cVar == null) {
                return true;
            }
            throw null;
        }

        @Override // android.view.View
        public void setSelected(boolean z10) {
            isSelected();
            super.setSelected(z10);
            TextView textView = this.f12078b;
            if (textView != null) {
                textView.setSelected(z10);
            }
            ImageView imageView = this.f12079c;
            if (imageView != null) {
                imageView.setSelected(z10);
            }
            View view = this.f12082f;
            if (view != null) {
                view.setSelected(z10);
            }
        }

        public void setTab(c cVar) {
            if (cVar != this.f12077a) {
                this.f12077a = cVar;
                d();
            }
        }
    }

    @Deprecated
    public interface a<T extends c> {
    }

    public interface b extends a<c> {
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public CharSequence f12085a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public TabLayout f12086b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public TabView f12087c;
    }

    private int getDefaultHeight() {
        throw null;
    }

    private int getTabMinWidth() {
        return 0;
    }

    private int getTabScrollRange() {
        throw null;
    }

    private void setSelectedTabView(int i10) {
        throw null;
    }

    public final void a(View view) {
        if (!(view instanceof TabItem)) {
            throw new IllegalArgumentException("Only TabItem instances can be added to TabLayout");
        }
        TabItem tabItem = (TabItem) view;
        c cVar = (c) f12059p.a();
        if (cVar == null) {
            cVar = new c();
        }
        cVar.f12086b = this;
        TabView tabView = new TabView(getContext());
        tabView.setTab(cVar);
        tabView.setFocusable(true);
        tabView.setMinimumWidth(getTabMinWidth());
        if (TextUtils.isEmpty(cVar.f12085a)) {
            tabView.setContentDescription(null);
        } else {
            tabView.setContentDescription(cVar.f12085a);
        }
        cVar.f12087c = tabView;
        if (TextUtils.isEmpty(tabItem.getContentDescription())) {
            throw null;
        }
        cVar.f12085a = tabItem.getContentDescription();
        TabView tabView2 = cVar.f12087c;
        if (tabView2 == null) {
            throw null;
        }
        tabView2.d();
        throw null;
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view) {
        a(view);
        throw null;
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view, int i10) {
        a(view);
        throw null;
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view, int i10, ViewGroup.LayoutParams layoutParams) {
        a(view);
        throw null;
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup, android.view.ViewManager
    public final void addView(View view, ViewGroup.LayoutParams layoutParams) {
        a(view);
        throw null;
    }

    public final void b(ViewPager viewPager) {
        Object obj = null;
        obj.getClass();
        throw null;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return generateDefaultLayoutParams();
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return generateDefaultLayoutParams();
    }

    public int getSelectedTabPosition() {
        return -1;
    }

    public int getTabCount() {
        throw null;
    }

    public int getTabGravity() {
        return this.f12067h;
    }

    public ColorStateList getTabIconTint() {
        return this.f12062c;
    }

    public int getTabIndicatorAnimationMode() {
        return this.f12071m;
    }

    public int getTabIndicatorGravity() {
        return this.f12068i;
    }

    public int getTabMaxWidth() {
        return this.f12066g;
    }

    public int getTabMode() {
        return this.j;
    }

    public ColorStateList getTabRippleColor() {
        return this.f12063d;
    }

    public Drawable getTabSelectedIndicator() {
        return this.f12064e;
    }

    public ColorStateList getTabTextColors() {
        return this.f12061b;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        a4.b.p(this);
        ViewParent parent = getParent();
        if (parent instanceof ViewPager) {
            b((ViewPager) parent);
            throw null;
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        throw null;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) u0.b.f.a(1, getTabCount(), 1).f34556a);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return (getTabMode() == 0 || getTabMode() == 2) && super.onInterceptTouchEvent(motionEvent);
    }

    /* JADX WARN: Code duplicated, block: B:32:? A[RETURN, SYNTHETIC] */
    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        int iRound = Math.round(m.a(getDefaultHeight(), getContext()));
        int mode = View.MeasureSpec.getMode(i11);
        if (mode != Integer.MIN_VALUE) {
            if (mode == 0) {
                i11 = View.MeasureSpec.makeMeasureSpec(getPaddingBottom() + getPaddingTop() + iRound, 1073741824);
            }
        } else if (getChildCount() == 1 && View.MeasureSpec.getSize(i11) >= iRound) {
            getChildAt(0).setMinimumHeight(iRound);
        }
        int size = View.MeasureSpec.getSize(i10);
        if (View.MeasureSpec.getMode(i10) != 0) {
            this.f12066g = (int) (size - m.a(56, getContext()));
        }
        super.onMeasure(i10, i11);
        if (getChildCount() == 1) {
            View childAt = getChildAt(0);
            int i12 = this.j;
            if (i12 == 0) {
                if (childAt.getMeasuredWidth() >= getMeasuredWidth()) {
                    return;
                }
            } else if (i12 != 1) {
                if (i12 != 2) {
                    return;
                }
                if (childAt.getMeasuredWidth() >= getMeasuredWidth()) {
                    return;
                }
            } else if (childAt.getMeasuredWidth() == getMeasuredWidth()) {
                return;
            }
            childAt.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), ViewGroup.getChildMeasureSpec(i11, getPaddingBottom() + getPaddingTop(), childAt.getLayoutParams().height));
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() != 8 || getTabMode() == 0 || getTabMode() == 2) {
            return super.onTouchEvent(motionEvent);
        }
        return false;
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        a4.b.n(this, f10);
    }

    public void setInlineLabel(boolean z10) {
        if (this.f12069k == z10) {
            return;
        }
        this.f12069k = z10;
        throw null;
    }

    public void setInlineLabelResource(int i10) {
        setInlineLabel(getResources().getBoolean(i10));
    }

    @Deprecated
    public void setOnTabSelectedListener(a aVar) {
        if (aVar != null) {
            throw null;
        }
    }

    @Deprecated
    public void setOnTabSelectedListener(b bVar) {
        setOnTabSelectedListener((a) bVar);
    }

    public void setScrollAnimatorListener(Animator.AnimatorListener animatorListener) {
        throw null;
    }

    public void setSelectedTabIndicator(int i10) {
        if (i10 != 0) {
            setSelectedTabIndicator(cc.f.d(i10, getContext()));
        } else {
            setSelectedTabIndicator((Drawable) null);
        }
    }

    public void setSelectedTabIndicator(Drawable drawable) {
        if (drawable == null) {
            drawable = new GradientDrawable();
        }
        Drawable drawableMutate = m0.a.g(drawable).mutate();
        this.f12064e = drawableMutate;
        a9.c.f(drawableMutate, this.f12065f);
        if (this.f12070l == -1) {
            this.f12064e.getIntrinsicHeight();
        }
        throw null;
    }

    public void setSelectedTabIndicatorColor(int i10) {
        this.f12065f = i10;
        a9.c.f(this.f12064e, i10);
        throw null;
    }

    public void setSelectedTabIndicatorGravity(int i10) {
        if (this.f12068i == i10) {
            return;
        }
        this.f12068i = i10;
        throw null;
    }

    @Deprecated
    public void setSelectedTabIndicatorHeight(int i10) {
        this.f12070l = i10;
        throw null;
    }

    public void setTabGravity(int i10) {
        if (this.f12067h == i10) {
            return;
        }
        this.f12067h = i10;
        int i11 = this.j;
        if (i11 == 0 || i11 == 2) {
            Math.max(0, 0);
        }
        throw null;
    }

    public void setTabIconTint(ColorStateList colorStateList) {
        if (this.f12062c == colorStateList) {
            return;
        }
        this.f12062c = colorStateList;
        throw null;
    }

    public void setTabIconTintResource(int i10) {
        setTabIconTint(j0.a.c(i10, getContext()));
    }

    public void setTabIndicatorAnimationMode(int i10) {
        this.f12071m = i10;
        if (i10 != 0 && i10 != 1 && i10 != 2) {
            throw new IllegalArgumentException(v8.c(i10, " is not a valid TabIndicatorAnimationMode"));
        }
    }

    public void setTabIndicatorFullWidth(boolean z10) {
        int i10 = SlidingTabIndicator.f12074b;
        throw null;
    }

    public void setTabMode(int i10) {
        if (i10 == this.j) {
            return;
        }
        this.j = i10;
        if (i10 == 0 || i10 == 2) {
            Math.max(0, 0);
        }
        throw null;
    }

    public void setTabRippleColor(ColorStateList colorStateList) {
        if (this.f12063d == colorStateList) {
            return;
        }
        this.f12063d = colorStateList;
        throw null;
    }

    public void setTabRippleColorResource(int i10) {
        setTabRippleColor(j0.a.c(i10, getContext()));
    }

    public void setTabTextColors(ColorStateList colorStateList) {
        if (this.f12061b == colorStateList) {
            return;
        }
        this.f12061b = colorStateList;
        throw null;
    }

    @Deprecated
    public void setTabsFromPagerAdapter(g2.a aVar) {
        g2.a aVar2 = this.f12073o;
        if (aVar2 != null) {
            aVar2.f23088a.unregisterObserver(null);
        }
        this.f12073o = aVar;
        throw null;
    }

    public void setUnboundedRipple(boolean z10) {
        if (this.f12072n == z10) {
            return;
        }
        this.f12072n = z10;
        throw null;
    }

    public void setUnboundedRippleResource(int i10) {
        setUnboundedRipple(getResources().getBoolean(i10));
    }

    public void setupWithViewPager(ViewPager viewPager) {
        b(viewPager);
        throw null;
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return getTabScrollRange() > 0;
    }
}
