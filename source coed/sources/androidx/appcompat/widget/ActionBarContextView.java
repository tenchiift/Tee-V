package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarContextView extends AbsActionBarView {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f1703i;
    public CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View f1704k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f1705l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f1706m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public LinearLayout f1707n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public TextView f1708o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public TextView f1709p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f1710q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f1711r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f1712s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int f1713t;

    public class a implements View.OnClickListener {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ n.a f1714a;

        public a(n.a aVar) {
            this.f1714a = aVar;
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            this.f1714a.c();
        }
    }

    public ActionBarContextView(Context context, AttributeSet attributeSet) {
        int resourceId;
        super(context, attributeSet, R.attr.actionModeStyle);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24160d, R.attr.actionModeStyle, 0);
        setBackground((!typedArrayObtainStyledAttributes.hasValue(0) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0)) == 0) ? typedArrayObtainStyledAttributes.getDrawable(0) : cc.f.d(resourceId, context));
        this.f1710q = typedArrayObtainStyledAttributes.getResourceId(5, 0);
        this.f1711r = typedArrayObtainStyledAttributes.getResourceId(4, 0);
        this.f1687e = typedArrayObtainStyledAttributes.getLayoutDimension(3, 0);
        this.f1713t = typedArrayObtainStyledAttributes.getResourceId(2, R.layout.abc_action_mode_close_item_material);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void e(n.a aVar) {
        View view = this.f1704k;
        if (view == null) {
            View viewInflate = LayoutInflater.from(getContext()).inflate(this.f1713t, (ViewGroup) this, false);
            this.f1704k = viewInflate;
            addView(viewInflate);
        } else if (view.getParent() == null) {
            addView(this.f1704k);
        }
        View viewFindViewById = this.f1704k.findViewById(R.id.action_mode_close_button);
        this.f1705l = viewFindViewById;
        viewFindViewById.setOnClickListener(new a(aVar));
        androidx.appcompat.view.menu.h hVarE = aVar.e();
        ActionMenuPresenter actionMenuPresenter = this.f1686d;
        if (actionMenuPresenter != null) {
            actionMenuPresenter.j();
            ActionMenuPresenter.a aVar2 = actionMenuPresenter.f1752t;
            if (aVar2 != null && aVar2.b()) {
                aVar2.f1657i.dismiss();
            }
        }
        ActionMenuPresenter actionMenuPresenter2 = new ActionMenuPresenter(getContext());
        this.f1686d = actionMenuPresenter2;
        actionMenuPresenter2.f1744l = true;
        actionMenuPresenter2.f1745m = true;
        ViewGroup.LayoutParams layoutParams = new ViewGroup.LayoutParams(-2, -1);
        hVarE.b(this.f1686d, this.f1684b);
        ActionMenuPresenter actionMenuPresenter3 = this.f1686d;
        androidx.appcompat.view.menu.n nVar = actionMenuPresenter3.f1546h;
        if (nVar == null) {
            androidx.appcompat.view.menu.n nVar2 = (androidx.appcompat.view.menu.n) actionMenuPresenter3.f1542d.inflate(actionMenuPresenter3.f1544f, (ViewGroup) this, false);
            actionMenuPresenter3.f1546h = nVar2;
            nVar2.a(actionMenuPresenter3.f1541c);
            actionMenuPresenter3.e();
        }
        androidx.appcompat.view.menu.n nVar3 = actionMenuPresenter3.f1546h;
        if (nVar != nVar3) {
            ((ActionMenuView) nVar3).setPresenter(actionMenuPresenter3);
        }
        ActionMenuView actionMenuView = (ActionMenuView) nVar3;
        this.f1685c = actionMenuView;
        actionMenuView.setBackground(null);
        addView(this.f1685c, layoutParams);
    }

    public final void f() {
        if (this.f1707n == null) {
            LayoutInflater.from(getContext()).inflate(R.layout.abc_action_bar_title_item, this);
            LinearLayout linearLayout = (LinearLayout) getChildAt(getChildCount() - 1);
            this.f1707n = linearLayout;
            this.f1708o = (TextView) linearLayout.findViewById(R.id.action_bar_title);
            this.f1709p = (TextView) this.f1707n.findViewById(R.id.action_bar_subtitle);
            int i10 = this.f1710q;
            if (i10 != 0) {
                this.f1708o.setTextAppearance(getContext(), i10);
            }
            int i11 = this.f1711r;
            if (i11 != 0) {
                this.f1709p.setTextAppearance(getContext(), i11);
            }
        }
        this.f1708o.setText(this.f1703i);
        this.f1709p.setText(this.j);
        boolean zIsEmpty = TextUtils.isEmpty(this.f1703i);
        boolean zIsEmpty2 = TextUtils.isEmpty(this.j);
        this.f1709p.setVisibility(!zIsEmpty2 ? 0 : 8);
        this.f1707n.setVisibility((zIsEmpty && zIsEmpty2) ? 8 : 0);
        if (this.f1707n.getParent() == null) {
            addView(this.f1707n);
        }
    }

    public final void g() {
        removeAllViews();
        this.f1706m = null;
        this.f1685c = null;
        this.f1686d = null;
        View view = this.f1705l;
        if (view != null) {
            view.setOnClickListener(null);
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new ViewGroup.MarginLayoutParams(-1, -2);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new ViewGroup.MarginLayoutParams(getContext(), attributeSet);
    }

    @Override // androidx.appcompat.widget.AbsActionBarView
    public /* bridge */ /* synthetic */ int getAnimatedVisibility() {
        return super.getAnimatedVisibility();
    }

    @Override // androidx.appcompat.widget.AbsActionBarView
    public /* bridge */ /* synthetic */ int getContentHeight() {
        return super.getContentHeight();
    }

    public CharSequence getSubtitle() {
        return this.j;
    }

    public CharSequence getTitle() {
        return this.f1703i;
    }

    public final t0.p0 h(int i10, long j) {
        t0.p0 p0Var = this.f1688f;
        if (p0Var != null) {
            p0Var.b();
        }
        AbsActionBarView.a aVar = this.f1683a;
        if (i10 != 0) {
            t0.p0 p0VarA = t0.i0.a(this);
            p0VarA.a(0.0f);
            p0VarA.c(j);
            AbsActionBarView.this.f1688f = p0VarA;
            aVar.f1692b = i10;
            p0VarA.d(aVar);
            return p0VarA;
        }
        if (getVisibility() != 0) {
            setAlpha(0.0f);
        }
        t0.p0 p0VarA2 = t0.i0.a(this);
        p0VarA2.a(1.0f);
        p0VarA2.c(j);
        AbsActionBarView.this.f1688f = p0VarA2;
        aVar.f1692b = i10;
        p0VarA2.d(aVar);
        return p0VarA2;
    }

    public final void i() {
        ActionMenuPresenter actionMenuPresenter = this.f1686d;
        if (actionMenuPresenter != null) {
            actionMenuPresenter.l();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        ActionMenuPresenter actionMenuPresenter = this.f1686d;
        if (actionMenuPresenter != null) {
            actionMenuPresenter.j();
            ActionMenuPresenter.a aVar = this.f1686d.f1752t;
            if (aVar == null || !aVar.b()) {
                return;
            }
            aVar.f1657i.dismiss();
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        boolean z11 = c1.f1999a;
        boolean z12 = getLayoutDirection() == 1;
        int paddingRight = z12 ? (i12 - i10) - getPaddingRight() : getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingTop2 = ((i13 - i11) - getPaddingTop()) - getPaddingBottom();
        View view = this.f1704k;
        if (view != null && view.getVisibility() != 8) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.f1704k.getLayoutParams();
            int i14 = z12 ? marginLayoutParams.rightMargin : marginLayoutParams.leftMargin;
            int i15 = z12 ? marginLayoutParams.leftMargin : marginLayoutParams.rightMargin;
            int i16 = z12 ? paddingRight - i14 : paddingRight + i14;
            int iD = i16 + AbsActionBarView.d(this.f1704k, z12, i16, paddingTop, paddingTop2);
            paddingRight = z12 ? iD - i15 : iD + i15;
        }
        LinearLayout linearLayout = this.f1707n;
        if (linearLayout != null && this.f1706m == null && linearLayout.getVisibility() != 8) {
            paddingRight += AbsActionBarView.d(this.f1707n, z12, paddingRight, paddingTop, paddingTop2);
        }
        View view2 = this.f1706m;
        if (view2 != null) {
            AbsActionBarView.d(view2, z12, paddingRight, paddingTop, paddingTop2);
        }
        int paddingLeft = z12 ? getPaddingLeft() : (i12 - i10) - getPaddingRight();
        ActionMenuView actionMenuView = this.f1685c;
        if (actionMenuView != null) {
            AbsActionBarView.d(actionMenuView, !z12, paddingLeft, paddingTop, paddingTop2);
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i10, int i11) {
        if (View.MeasureSpec.getMode(i10) != 1073741824) {
            throw new IllegalStateException(getClass().getSimpleName().concat(" can only be used with android:layout_width=\"match_parent\" (or fill_parent)"));
        }
        if (View.MeasureSpec.getMode(i11) == 0) {
            throw new IllegalStateException(getClass().getSimpleName().concat(" can only be used with android:layout_height=\"wrap_content\""));
        }
        int size = View.MeasureSpec.getSize(i10);
        int size2 = this.f1687e;
        if (size2 <= 0) {
            size2 = View.MeasureSpec.getSize(i11);
        }
        int paddingBottom = getPaddingBottom() + getPaddingTop();
        int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
        int iMin = size2 - paddingBottom;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(iMin, Integer.MIN_VALUE);
        View view = this.f1704k;
        if (view != null) {
            int iC = AbsActionBarView.c(view, paddingLeft, iMakeMeasureSpec);
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) this.f1704k.getLayoutParams();
            paddingLeft = iC - (marginLayoutParams.leftMargin + marginLayoutParams.rightMargin);
        }
        ActionMenuView actionMenuView = this.f1685c;
        if (actionMenuView != null && actionMenuView.getParent() == this) {
            paddingLeft = AbsActionBarView.c(this.f1685c, paddingLeft, iMakeMeasureSpec);
        }
        LinearLayout linearLayout = this.f1707n;
        if (linearLayout != null && this.f1706m == null) {
            if (this.f1712s) {
                this.f1707n.measure(View.MeasureSpec.makeMeasureSpec(0, 0), iMakeMeasureSpec);
                int measuredWidth = this.f1707n.getMeasuredWidth();
                boolean z10 = measuredWidth <= paddingLeft;
                if (z10) {
                    paddingLeft -= measuredWidth;
                }
                this.f1707n.setVisibility(z10 ? 0 : 8);
            } else {
                paddingLeft = AbsActionBarView.c(linearLayout, paddingLeft, iMakeMeasureSpec);
            }
        }
        View view2 = this.f1706m;
        if (view2 != null) {
            ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
            int i12 = layoutParams.width;
            int i13 = i12 != -2 ? 1073741824 : Integer.MIN_VALUE;
            if (i12 >= 0) {
                paddingLeft = Math.min(i12, paddingLeft);
            }
            int i14 = layoutParams.height;
            int i15 = i14 == -2 ? Integer.MIN_VALUE : 1073741824;
            if (i14 >= 0) {
                iMin = Math.min(i14, iMin);
            }
            this.f1706m.measure(View.MeasureSpec.makeMeasureSpec(paddingLeft, i13), View.MeasureSpec.makeMeasureSpec(iMin, i15));
        }
        if (this.f1687e > 0) {
            setMeasuredDimension(size, size2);
            return;
        }
        int childCount = getChildCount();
        int i16 = 0;
        for (int i17 = 0; i17 < childCount; i17++) {
            int measuredHeight = getChildAt(i17).getMeasuredHeight() + paddingBottom;
            if (measuredHeight > i16) {
                i16 = measuredHeight;
            }
        }
        setMeasuredDimension(size, i16);
    }

    @Override // androidx.appcompat.widget.AbsActionBarView
    public void setContentHeight(int i10) {
        this.f1687e = i10;
    }

    public void setCustomView(View view) {
        LinearLayout linearLayout;
        View view2 = this.f1706m;
        if (view2 != null) {
            removeView(view2);
        }
        this.f1706m = view;
        if (view != null && (linearLayout = this.f1707n) != null) {
            removeView(linearLayout);
            this.f1707n = null;
        }
        if (view != null) {
            addView(view);
        }
        requestLayout();
    }

    public void setSubtitle(CharSequence charSequence) {
        this.j = charSequence;
        f();
    }

    public void setTitle(CharSequence charSequence) {
        this.f1703i = charSequence;
        f();
        t0.i0.r(this, charSequence);
    }

    public void setTitleOptional(boolean z10) {
        if (z10 != this.f1712s) {
            requestLayout();
        }
        this.f1712s = z10;
    }

    @Override // androidx.appcompat.widget.AbsActionBarView, android.view.View
    public /* bridge */ /* synthetic */ void setVisibility(int i10) {
        super.setVisibility(i10);
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }
}
