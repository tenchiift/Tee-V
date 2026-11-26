package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
abstract class AbsActionBarView extends ViewGroup {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f1683a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f1684b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ActionMenuView f1685c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ActionMenuPresenter f1686d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1687e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public t0.p0 f1688f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f1689g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1690h;

    public class a implements t0.q0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f1691a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f1692b;

        public a() {
        }

        @Override // t0.q0
        public final void a() {
            AbsActionBarView.super.setVisibility(0);
            this.f1691a = false;
        }

        @Override // t0.q0
        public final void b() {
            if (this.f1691a) {
                return;
            }
            AbsActionBarView absActionBarView = AbsActionBarView.this;
            absActionBarView.f1688f = null;
            AbsActionBarView.super.setVisibility(this.f1692b);
        }

        @Override // t0.q0
        public final void c() {
            this.f1691a = true;
        }
    }

    public AbsActionBarView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public AbsActionBarView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f1683a = new a();
        TypedValue typedValue = new TypedValue();
        if (!context.getTheme().resolveAttribute(R.attr.actionBarPopupTheme, typedValue, true) || typedValue.resourceId == 0) {
            this.f1684b = context;
        } else {
            this.f1684b = new ContextThemeWrapper(context, typedValue.resourceId);
        }
    }

    public static int c(View view, int i10, int i11) {
        view.measure(View.MeasureSpec.makeMeasureSpec(i10, Integer.MIN_VALUE), i11);
        return Math.max(0, i10 - view.getMeasuredWidth());
    }

    public static int d(View view, boolean z10, int i10, int i11, int i12) {
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        int i13 = ((i12 - measuredHeight) / 2) + i11;
        if (z10) {
            view.layout(i10 - measuredWidth, i13, i10, measuredHeight + i13);
        } else {
            view.layout(i10, i13, i10 + measuredWidth, measuredHeight + i13);
        }
        return z10 ? -measuredWidth : measuredWidth;
    }

    public int getAnimatedVisibility() {
        return this.f1688f != null ? this.f1683a.f1692b : getVisibility();
    }

    public int getContentHeight() {
        return this.f1687e;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        int i10;
        super.onConfigurationChanged(configuration);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(null, i.a.f24157a, R.attr.actionBarStyle, 0);
        setContentHeight(typedArrayObtainStyledAttributes.getLayoutDimension(13, 0));
        typedArrayObtainStyledAttributes.recycle();
        ActionMenuPresenter actionMenuPresenter = this.f1686d;
        if (actionMenuPresenter != null) {
            Configuration configuration2 = actionMenuPresenter.f1540b.getResources().getConfiguration();
            int i11 = configuration2.screenWidthDp;
            int i12 = configuration2.screenHeightDp;
            if (configuration2.smallestScreenWidthDp > 600 || i11 > 600 || ((i11 > 960 && i12 > 720) || (i11 > 720 && i12 > 960))) {
                i10 = 5;
            } else if (i11 >= 500 || ((i11 > 640 && i12 > 480) || (i11 > 480 && i12 > 640))) {
                i10 = 4;
            } else {
                i10 = i11 >= 360 ? 3 : 2;
            }
            actionMenuPresenter.f1748p = i10;
            androidx.appcompat.view.menu.h hVar = actionMenuPresenter.f1541c;
            if (hVar != null) {
                hVar.p(true);
            }
        }
    }

    @Override // android.view.View
    public boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.f1690h = false;
        }
        if (!this.f1690h) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.f1690h = true;
            }
        }
        if (actionMasked != 10 && actionMasked != 3) {
            return true;
        }
        this.f1690h = false;
        return true;
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.f1689g = false;
        }
        if (!this.f1689g) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.f1689g = true;
            }
        }
        if (actionMasked != 1 && actionMasked != 3) {
            return true;
        }
        this.f1689g = false;
        return true;
    }

    public void setContentHeight(int i10) {
        this.f1687e = i10;
        requestLayout();
    }

    @Override // android.view.View
    public void setVisibility(int i10) {
        if (i10 != getVisibility()) {
            t0.p0 p0Var = this.f1688f;
            if (p0Var != null) {
                p0Var.b();
            }
            super.setVisibility(i10);
        }
    }
}
