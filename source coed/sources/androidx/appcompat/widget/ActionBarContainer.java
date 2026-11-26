package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.ctc.wstx.cfg.InputConfigFlags;
import com.huawei.hms.framework.common.NetworkUtil;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContainer extends FrameLayout {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f1694a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ScrollingTabContainerView f1695b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public View f1696c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public View f1697d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f1698e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f1699f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Drawable f1700g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f1701h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1702i;
    public final int j;

    public ActionBarContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        setBackground(new a(this));
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24157a);
        boolean z10 = false;
        this.f1698e = typedArrayObtainStyledAttributes.getDrawable(0);
        this.f1699f = typedArrayObtainStyledAttributes.getDrawable(2);
        this.j = typedArrayObtainStyledAttributes.getDimensionPixelSize(13, -1);
        if (getId() == R.id.split_action_bar) {
            this.f1701h = true;
            this.f1700g = typedArrayObtainStyledAttributes.getDrawable(1);
        }
        typedArrayObtainStyledAttributes.recycle();
        if (!this.f1701h ? !(this.f1698e != null || this.f1699f != null) : this.f1700g == null) {
            z10 = true;
        }
        setWillNotDraw(z10);
    }

    public static int a(View view) {
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
        return view.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f1698e;
        if (drawable != null && drawable.isStateful()) {
            this.f1698e.setState(getDrawableState());
        }
        Drawable drawable2 = this.f1699f;
        if (drawable2 != null && drawable2.isStateful()) {
            this.f1699f.setState(getDrawableState());
        }
        Drawable drawable3 = this.f1700g;
        if (drawable3 == null || !drawable3.isStateful()) {
            return;
        }
        this.f1700g.setState(getDrawableState());
    }

    public View getTabContainer() {
        return this.f1695b;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f1698e;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f1699f;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        Drawable drawable3 = this.f1700g;
        if (drawable3 != null) {
            drawable3.jumpToCurrentState();
        }
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        this.f1696c = findViewById(R.id.action_bar);
        this.f1697d = findViewById(R.id.action_context_bar);
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        super.onHoverEvent(motionEvent);
        return true;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return this.f1694a || super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        Drawable drawable;
        super.onLayout(z10, i10, i11, i12, i13);
        ScrollingTabContainerView scrollingTabContainerView = this.f1695b;
        boolean z11 = true;
        boolean z12 = false;
        boolean z13 = (scrollingTabContainerView == null || scrollingTabContainerView.getVisibility() == 8) ? false : true;
        if (scrollingTabContainerView != null && scrollingTabContainerView.getVisibility() != 8) {
            int measuredHeight = getMeasuredHeight();
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) scrollingTabContainerView.getLayoutParams();
            int measuredHeight2 = measuredHeight - scrollingTabContainerView.getMeasuredHeight();
            int i14 = layoutParams.bottomMargin;
            scrollingTabContainerView.layout(i10, measuredHeight2 - i14, i12, measuredHeight - i14);
        }
        if (this.f1701h) {
            Drawable drawable2 = this.f1700g;
            if (drawable2 != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            } else {
                z11 = false;
            }
        } else {
            if (this.f1698e != null) {
                if (this.f1696c.getVisibility() == 0) {
                    this.f1698e.setBounds(this.f1696c.getLeft(), this.f1696c.getTop(), this.f1696c.getRight(), this.f1696c.getBottom());
                } else {
                    View view = this.f1697d;
                    if (view == null || view.getVisibility() != 0) {
                        this.f1698e.setBounds(0, 0, 0, 0);
                    } else {
                        this.f1698e.setBounds(this.f1697d.getLeft(), this.f1697d.getTop(), this.f1697d.getRight(), this.f1697d.getBottom());
                    }
                }
                z12 = true;
            }
            this.f1702i = z13;
            if (!z13 || (drawable = this.f1699f) == null) {
                z11 = z12;
            } else {
                drawable.setBounds(scrollingTabContainerView.getLeft(), scrollingTabContainerView.getTop(), scrollingTabContainerView.getRight(), scrollingTabContainerView.getBottom());
            }
        }
        if (z11) {
            invalidate();
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i10, int i11) {
        int iA;
        int i12;
        if (this.f1696c == null && View.MeasureSpec.getMode(i11) == Integer.MIN_VALUE && (i12 = this.j) >= 0) {
            i11 = View.MeasureSpec.makeMeasureSpec(Math.min(i12, View.MeasureSpec.getSize(i11)), Integer.MIN_VALUE);
        }
        super.onMeasure(i10, i11);
        if (this.f1696c == null) {
            return;
        }
        int mode = View.MeasureSpec.getMode(i11);
        ScrollingTabContainerView scrollingTabContainerView = this.f1695b;
        if (scrollingTabContainerView == null || scrollingTabContainerView.getVisibility() == 8 || mode == 1073741824) {
            return;
        }
        View view = this.f1696c;
        if (view == null || view.getVisibility() == 8 || view.getMeasuredHeight() == 0) {
            View view2 = this.f1697d;
            iA = (view2 == null || view2.getVisibility() == 8 || view2.getMeasuredHeight() == 0) ? 0 : a(this.f1697d);
        } else {
            iA = a(this.f1696c);
        }
        setMeasuredDimension(getMeasuredWidth(), Math.min(a(this.f1695b) + iA, mode == Integer.MIN_VALUE ? View.MeasureSpec.getSize(i11) : NetworkUtil.UNAVAILABLE));
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    public void setPrimaryBackground(Drawable drawable) {
        Drawable drawable2 = this.f1698e;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f1698e);
        }
        this.f1698e = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            View view = this.f1696c;
            if (view != null) {
                this.f1698e.setBounds(view.getLeft(), this.f1696c.getTop(), this.f1696c.getRight(), this.f1696c.getBottom());
            }
        }
        boolean z10 = false;
        if (!this.f1701h ? !(this.f1698e != null || this.f1699f != null) : this.f1700g == null) {
            z10 = true;
        }
        setWillNotDraw(z10);
        invalidate();
        invalidateOutline();
    }

    public void setSplitBackground(Drawable drawable) {
        Drawable drawable2;
        Drawable drawable3 = this.f1700g;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f1700g);
        }
        this.f1700g = drawable;
        boolean z10 = this.f1701h;
        boolean z11 = false;
        if (drawable != null) {
            drawable.setCallback(this);
            if (z10 && (drawable2 = this.f1700g) != null) {
                drawable2.setBounds(0, 0, getMeasuredWidth(), getMeasuredHeight());
            }
        }
        if (!z10 ? !(this.f1698e != null || this.f1699f != null) : this.f1700g == null) {
            z11 = true;
        }
        setWillNotDraw(z11);
        invalidate();
        invalidateOutline();
    }

    public void setStackedBackground(Drawable drawable) {
        Drawable drawable2;
        Drawable drawable3 = this.f1699f;
        if (drawable3 != null) {
            drawable3.setCallback(null);
            unscheduleDrawable(this.f1699f);
        }
        this.f1699f = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            if (this.f1702i && (drawable2 = this.f1699f) != null) {
                drawable2.setBounds(this.f1695b.getLeft(), this.f1695b.getTop(), this.f1695b.getRight(), this.f1695b.getBottom());
            }
        }
        boolean z10 = false;
        if (!this.f1701h ? !(this.f1698e != null || this.f1699f != null) : this.f1700g == null) {
            z10 = true;
        }
        setWillNotDraw(z10);
        invalidate();
        invalidateOutline();
    }

    public void setTabContainer(ScrollingTabContainerView scrollingTabContainerView) {
        ScrollingTabContainerView scrollingTabContainerView2 = this.f1695b;
        if (scrollingTabContainerView2 != null) {
            removeView(scrollingTabContainerView2);
        }
        this.f1695b = scrollingTabContainerView;
        if (scrollingTabContainerView != null) {
            addView(scrollingTabContainerView);
            ViewGroup.LayoutParams layoutParams = scrollingTabContainerView.getLayoutParams();
            layoutParams.width = -1;
            layoutParams.height = -2;
            scrollingTabContainerView.setAllowCollapse(false);
        }
    }

    public void setTransitioning(boolean z10) {
        this.f1694a = z10;
        setDescendantFocusability(z10 ? 393216 : InputConfigFlags.CFG_LAZY_PARSING);
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        super.setVisibility(i10);
        boolean z10 = i10 == 0;
        Drawable drawable = this.f1698e;
        if (drawable != null) {
            drawable.setVisible(z10, false);
        }
        Drawable drawable2 = this.f1699f;
        if (drawable2 != null) {
            drawable2.setVisible(z10, false);
        }
        Drawable drawable3 = this.f1700g;
        if (drawable3 != null) {
            drawable3.setVisible(z10, false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final ActionMode startActionModeForChild(View view, ActionMode.Callback callback) {
        return null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final ActionMode startActionModeForChild(View view, ActionMode.Callback callback, int i10) {
        if (i10 != 0) {
            return super.startActionModeForChild(view, callback, i10);
        }
        return null;
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        Drawable drawable2 = this.f1698e;
        boolean z10 = this.f1701h;
        if (drawable == drawable2 && !z10) {
            return true;
        }
        if (drawable == this.f1699f && this.f1702i) {
            return true;
        }
        return (drawable == this.f1700g && z10) || super.verifyDrawable(drawable);
    }
}
