package com.google.android.material.internal;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.CheckedTextView;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.appcompat.view.menu.j;
import androidx.appcompat.view.menu.n;
import androidx.appcompat.widget.LinearLayoutCompat;
import androidx.appcompat.widget.w0;
import k0.h;
import t0.i0;
import u0.b;
import w0.f;

/* JADX INFO: loaded from: classes.dex */
public class NavigationMenuItemView extends ForegroundLinearLayout implements n.a {
    public static final int[] G = {R.attr.state_checked};
    public FrameLayout A;
    public j B;
    public ColorStateList C;
    public boolean D;
    public Drawable E;
    public final a F;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f11818v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f11819w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f11820x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final boolean f11821y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final CheckedTextView f11822z;

    public class a extends t0.a {
        public a() {
        }

        @Override // t0.a
        public final void d(View view, b bVar) {
            AccessibilityNodeInfo accessibilityNodeInfo = bVar.f34539a;
            this.f33862a.onInitializeAccessibilityNodeInfo(view, accessibilityNodeInfo);
            accessibilityNodeInfo.setCheckable(NavigationMenuItemView.this.f11820x);
        }
    }

    public NavigationMenuItemView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        this.f11821y = true;
        a aVar = new a();
        this.F = aVar;
        setOrientation(0);
        LayoutInflater.from(context).inflate(studio.scillarium.ottnavigator.R.layout.design_navigation_menu_item, (ViewGroup) this, true);
        setIconSize(context.getResources().getDimensionPixelSize(studio.scillarium.ottnavigator.R.dimen.design_navigation_icon_size));
        CheckedTextView checkedTextView = (CheckedTextView) findViewById(studio.scillarium.ottnavigator.R.id.design_menu_item_text);
        this.f11822z = checkedTextView;
        i0.q(checkedTextView, aVar);
    }

    private void setActionView(View view) {
        if (view != null) {
            if (this.A == null) {
                this.A = (FrameLayout) ((ViewStub) findViewById(studio.scillarium.ottnavigator.R.id.design_menu_item_action_area_stub)).inflate();
            }
            if (view.getParent() != null) {
                ((ViewGroup) view.getParent()).removeView(view);
            }
            this.A.removeAllViews();
            this.A.addView(view);
        }
    }

    @Override // androidx.appcompat.view.menu.n.a
    public final void c(j jVar) {
        StateListDrawable stateListDrawable;
        this.B = jVar;
        int i10 = jVar.f1623a;
        if (i10 > 0) {
            setId(i10);
        }
        setVisibility(jVar.isVisible() ? 0 : 8);
        if (getBackground() == null) {
            TypedValue typedValue = new TypedValue();
            if (getContext().getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.colorControlHighlight, typedValue, true)) {
                stateListDrawable = new StateListDrawable();
                stateListDrawable.addState(G, new ColorDrawable(typedValue.data));
                stateListDrawable.addState(ViewGroup.EMPTY_STATE_SET, new ColorDrawable(0));
            } else {
                stateListDrawable = null;
            }
            setBackground(stateListDrawable);
        }
        setCheckable(jVar.isCheckable());
        setChecked(jVar.isChecked());
        setEnabled(jVar.isEnabled());
        setTitle(jVar.f1627e);
        setIcon(jVar.getIcon());
        setActionView(jVar.getActionView());
        setContentDescription(jVar.f1638q);
        w0.a(this, jVar.f1639r);
        j jVar2 = this.B;
        CharSequence charSequence = jVar2.f1627e;
        CheckedTextView checkedTextView = this.f11822z;
        if (charSequence == null && jVar2.getIcon() == null && this.B.getActionView() != null) {
            checkedTextView.setVisibility(8);
            FrameLayout frameLayout = this.A;
            if (frameLayout != null) {
                LinearLayoutCompat.a aVar = (LinearLayoutCompat.a) frameLayout.getLayoutParams();
                ((LinearLayout.LayoutParams) aVar).width = -1;
                this.A.setLayoutParams(aVar);
                return;
            }
            return;
        }
        checkedTextView.setVisibility(0);
        FrameLayout frameLayout2 = this.A;
        if (frameLayout2 != null) {
            LinearLayoutCompat.a aVar2 = (LinearLayoutCompat.a) frameLayout2.getLayoutParams();
            ((LinearLayout.LayoutParams) aVar2).width = -2;
            this.A.setLayoutParams(aVar2);
        }
    }

    @Override // androidx.appcompat.view.menu.n.a
    public j getItemData() {
        return this.B;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i10) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i10 + 1);
        j jVar = this.B;
        if (jVar != null && jVar.isCheckable() && this.B.isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, G);
        }
        return iArrOnCreateDrawableState;
    }

    public void setCheckable(boolean z10) {
        refreshDrawableState();
        if (this.f11820x != z10) {
            this.f11820x = z10;
            this.F.h(this.f11822z, 2048);
        }
    }

    public void setChecked(boolean z10) {
        refreshDrawableState();
        CheckedTextView checkedTextView = this.f11822z;
        checkedTextView.setChecked(z10);
        checkedTextView.setTypeface(checkedTextView.getTypeface(), (z10 && this.f11821y) ? 1 : 0);
    }

    public void setHorizontalPadding(int i10) {
        setPadding(i10, getPaddingTop(), i10, getPaddingBottom());
    }

    public void setIcon(Drawable drawable) {
        if (drawable != null) {
            if (this.D) {
                Drawable.ConstantState constantState = drawable.getConstantState();
                if (constantState != null) {
                    drawable = constantState.newDrawable();
                }
                drawable = m0.a.g(drawable).mutate();
                drawable.setTintList(this.C);
            }
            int i10 = this.f11818v;
            drawable.setBounds(0, 0, i10, i10);
        } else if (this.f11819w) {
            if (this.E == null) {
                Resources resources = getResources();
                Resources.Theme theme = getContext().getTheme();
                ThreadLocal<TypedValue> threadLocal = h.f26118a;
                Drawable drawable2 = resources.getDrawable(studio.scillarium.ottnavigator.R.drawable.navigation_empty_icon, theme);
                this.E = drawable2;
                if (drawable2 != null) {
                    int i11 = this.f11818v;
                    drawable2.setBounds(0, 0, i11, i11);
                }
            }
            drawable = this.E;
        }
        this.f11822z.setCompoundDrawablesRelative(drawable, null, null, null);
    }

    public void setIconPadding(int i10) {
        this.f11822z.setCompoundDrawablePadding(i10);
    }

    public void setIconSize(int i10) {
        this.f11818v = i10;
    }

    public void setIconTintList(ColorStateList colorStateList) {
        this.C = colorStateList;
        this.D = colorStateList != null;
        j jVar = this.B;
        if (jVar != null) {
            setIcon(jVar.getIcon());
        }
    }

    public void setMaxLines(int i10) {
        this.f11822z.setMaxLines(i10);
    }

    public void setNeedsEmptyIcon(boolean z10) {
        this.f11819w = z10;
    }

    public void setTextAppearance(int i10) {
        f.f(this.f11822z, i10);
    }

    public void setTextColor(ColorStateList colorStateList) {
        this.f11822z.setTextColor(colorStateList);
    }

    public void setTitle(CharSequence charSequence) {
        this.f11822z.setText(charSequence);
    }
}
