package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import androidx.appcompat.widget.Toolbar.f;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class v0 implements w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Toolbar f2156a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f2157b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f2158c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Drawable f2159d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f2160e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Drawable f2161f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f2162g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public CharSequence f2163h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CharSequence f2164i;
    public final CharSequence j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Window.Callback f2165k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2166l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ActionMenuPresenter f2167m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f2168n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Drawable f2169o;

    public class a extends ag.w {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f2170a = false;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f2171b;

        public a(int i10) {
            this.f2171b = i10;
        }

        @Override // ag.w, t0.q0
        public final void a() {
            v0.this.f2156a.setVisibility(0);
        }

        @Override // t0.q0
        public final void b() {
            if (this.f2170a) {
                return;
            }
            v0.this.f2156a.setVisibility(this.f2171b);
        }

        @Override // ag.w, t0.q0
        public final void c() {
            this.f2170a = true;
        }
    }

    public v0(Toolbar toolbar, boolean z10) {
        Drawable drawable;
        this.f2168n = 0;
        this.f2156a = toolbar;
        this.f2163h = toolbar.getTitle();
        this.f2164i = toolbar.getSubtitle();
        this.f2162g = this.f2163h != null;
        this.f2161f = toolbar.getNavigationIcon();
        q0 q0VarE = q0.e(toolbar.getContext(), null, i.a.f24157a, R.attr.actionBarStyle);
        TypedArray typedArray = q0VarE.f2114b;
        int i10 = 15;
        this.f2169o = q0VarE.b(15);
        if (z10) {
            CharSequence text = typedArray.getText(27);
            if (!TextUtils.isEmpty(text)) {
                setTitle(text);
            }
            CharSequence text2 = typedArray.getText(25);
            if (!TextUtils.isEmpty(text2)) {
                j(text2);
            }
            Drawable drawableB = q0VarE.b(20);
            if (drawableB != null) {
                this.f2160e = drawableB;
                v();
            }
            Drawable drawableB2 = q0VarE.b(17);
            if (drawableB2 != null) {
                setIcon(drawableB2);
            }
            if (this.f2161f == null && (drawable = this.f2169o) != null) {
                this.f2161f = drawable;
                if ((this.f2157b & 4) != 0) {
                    toolbar.setNavigationIcon(drawable);
                } else {
                    toolbar.setNavigationIcon((Drawable) null);
                }
            }
            i(typedArray.getInt(10, 0));
            int resourceId = typedArray.getResourceId(9, 0);
            if (resourceId != 0) {
                View viewInflate = LayoutInflater.from(toolbar.getContext()).inflate(resourceId, (ViewGroup) toolbar, false);
                View view = this.f2158c;
                if (view != null && (this.f2157b & 16) != 0) {
                    toolbar.removeView(view);
                }
                this.f2158c = viewInflate;
                if (viewInflate != null && (this.f2157b & 16) != 0) {
                    toolbar.addView(viewInflate);
                }
                i(this.f2157b | 16);
            }
            int layoutDimension = typedArray.getLayoutDimension(13, 0);
            if (layoutDimension > 0) {
                ViewGroup.LayoutParams layoutParams = toolbar.getLayoutParams();
                layoutParams.height = layoutDimension;
                toolbar.setLayoutParams(layoutParams);
            }
            int dimensionPixelOffset = typedArray.getDimensionPixelOffset(7, -1);
            int dimensionPixelOffset2 = typedArray.getDimensionPixelOffset(3, -1);
            if (dimensionPixelOffset >= 0 || dimensionPixelOffset2 >= 0) {
                int iMax = Math.max(dimensionPixelOffset, 0);
                int iMax2 = Math.max(dimensionPixelOffset2, 0);
                toolbar.d();
                toolbar.f1954t.a(iMax, iMax2);
            }
            int resourceId2 = typedArray.getResourceId(28, 0);
            if (resourceId2 != 0) {
                Context context = toolbar.getContext();
                toolbar.f1946l = resourceId2;
                AppCompatTextView appCompatTextView = toolbar.f1937b;
                if (appCompatTextView != null) {
                    appCompatTextView.setTextAppearance(context, resourceId2);
                }
            }
            int resourceId3 = typedArray.getResourceId(26, 0);
            if (resourceId3 != 0) {
                Context context2 = toolbar.getContext();
                toolbar.f1947m = resourceId3;
                AppCompatTextView appCompatTextView2 = toolbar.f1938c;
                if (appCompatTextView2 != null) {
                    appCompatTextView2.setTextAppearance(context2, resourceId3);
                }
            }
            int resourceId4 = typedArray.getResourceId(22, 0);
            if (resourceId4 != 0) {
                toolbar.setPopupTheme(resourceId4);
            }
        } else {
            if (toolbar.getNavigationIcon() != null) {
                this.f2169o = toolbar.getNavigationIcon();
            } else {
                i10 = 11;
            }
            this.f2157b = i10;
        }
        q0VarE.f();
        if (R.string.abc_action_bar_up_description != this.f2168n) {
            this.f2168n = R.string.abc_action_bar_up_description;
            if (TextUtils.isEmpty(toolbar.getNavigationContentDescription())) {
                int i11 = this.f2168n;
                this.j = i11 != 0 ? toolbar.getContext().getString(i11) : null;
                u();
            }
        }
        this.j = toolbar.getNavigationContentDescription();
        toolbar.setNavigationOnClickListener(new u0(this));
    }

    @Override // androidx.appcompat.widget.w
    public final boolean a() {
        ActionMenuView actionMenuView;
        Toolbar toolbar = this.f2156a;
        return toolbar.getVisibility() == 0 && (actionMenuView = toolbar.f1936a) != null && actionMenuView.f1765s;
    }

    @Override // androidx.appcompat.widget.w
    public final boolean b() {
        ActionMenuPresenter actionMenuPresenter;
        ActionMenuView actionMenuView = this.f2156a.f1936a;
        return (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null || !actionMenuPresenter.j()) ? false : true;
    }

    @Override // androidx.appcompat.widget.w
    public final boolean c() {
        return this.f2156a.u();
    }

    @Override // androidx.appcompat.widget.w
    public final void collapseActionView() {
        Toolbar.f fVar = this.f2156a.M;
        androidx.appcompat.view.menu.j jVar = fVar == null ? null : fVar.f1967b;
        if (jVar != null) {
            jVar.collapseActionView();
        }
    }

    @Override // androidx.appcompat.widget.w
    public final void d(Menu menu, androidx.appcompat.view.menu.m.a aVar) {
        ActionMenuPresenter actionMenuPresenter = this.f2167m;
        Toolbar toolbar = this.f2156a;
        if (actionMenuPresenter == null) {
            this.f2167m = new ActionMenuPresenter(toolbar.getContext());
        }
        ActionMenuPresenter actionMenuPresenter2 = this.f2167m;
        actionMenuPresenter2.f1543e = aVar;
        androidx.appcompat.view.menu.h hVar = (androidx.appcompat.view.menu.h) menu;
        if (hVar == null && toolbar.f1936a == null) {
            return;
        }
        toolbar.f();
        androidx.appcompat.view.menu.h hVar2 = toolbar.f1936a.f1762p;
        if (hVar2 == hVar) {
            return;
        }
        if (hVar2 != null) {
            hVar2.r(toolbar.L);
            hVar2.r(toolbar.M);
        }
        if (toolbar.M == null) {
            toolbar.M = toolbar.new f();
        }
        actionMenuPresenter2.f1749q = true;
        if (hVar != null) {
            hVar.b(actionMenuPresenter2, toolbar.j);
            hVar.b(toolbar.M, toolbar.j);
        } else {
            actionMenuPresenter2.i(toolbar.j, null);
            toolbar.M.i(toolbar.j, null);
            actionMenuPresenter2.e();
            toolbar.M.e();
        }
        toolbar.f1936a.setPopupTheme(toolbar.f1945k);
        toolbar.f1936a.setPresenter(actionMenuPresenter2);
        toolbar.L = actionMenuPresenter2;
        toolbar.v();
    }

    @Override // androidx.appcompat.widget.w
    public final boolean e() {
        ActionMenuPresenter actionMenuPresenter;
        ActionMenuView actionMenuView = this.f2156a.f1936a;
        return (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null || !actionMenuPresenter.k()) ? false : true;
    }

    @Override // androidx.appcompat.widget.w
    public final void f() {
        this.f2166l = true;
    }

    @Override // androidx.appcompat.widget.w
    public final boolean g() {
        ActionMenuPresenter actionMenuPresenter;
        ActionMenuView actionMenuView = this.f2156a.f1936a;
        if (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null) {
            return false;
        }
        return actionMenuPresenter.u != null || actionMenuPresenter.k();
    }

    @Override // androidx.appcompat.widget.w
    public final Context getContext() {
        return this.f2156a.getContext();
    }

    @Override // androidx.appcompat.widget.w
    public final CharSequence getTitle() {
        return this.f2156a.getTitle();
    }

    @Override // androidx.appcompat.widget.w
    public final boolean h() {
        Toolbar.f fVar = this.f2156a.M;
        return (fVar == null || fVar.f1967b == null) ? false : true;
    }

    @Override // androidx.appcompat.widget.w
    public final void i(int i10) {
        View view;
        int i11 = this.f2157b ^ i10;
        this.f2157b = i10;
        if (i11 != 0) {
            int i12 = i11 & 4;
            Toolbar toolbar = this.f2156a;
            if (i12 != 0) {
                if ((i10 & 4) != 0) {
                    u();
                }
                if ((this.f2157b & 4) != 0) {
                    Drawable drawable = this.f2161f;
                    if (drawable == null) {
                        drawable = this.f2169o;
                    }
                    toolbar.setNavigationIcon(drawable);
                } else {
                    toolbar.setNavigationIcon((Drawable) null);
                }
            }
            if ((i11 & 3) != 0) {
                v();
            }
            if ((i11 & 8) != 0) {
                if ((i10 & 8) != 0) {
                    toolbar.setTitle(this.f2163h);
                    toolbar.setSubtitle(this.f2164i);
                } else {
                    toolbar.setTitle((CharSequence) null);
                    toolbar.setSubtitle((CharSequence) null);
                }
            }
            if ((i11 & 16) == 0 || (view = this.f2158c) == null) {
                return;
            }
            if ((i10 & 16) != 0) {
                toolbar.addView(view);
            } else {
                toolbar.removeView(view);
            }
        }
    }

    @Override // androidx.appcompat.widget.w
    public final void j(CharSequence charSequence) {
        this.f2164i = charSequence;
        if ((this.f2157b & 8) != 0) {
            this.f2156a.setSubtitle(charSequence);
        }
    }

    @Override // androidx.appcompat.widget.w
    public final t0.p0 k(int i10, long j) {
        t0.p0 p0VarA = t0.i0.a(this.f2156a);
        p0VarA.a(i10 == 0 ? 1.0f : 0.0f);
        p0VarA.c(j);
        p0VarA.d(new a(i10));
        return p0VarA;
    }

    @Override // androidx.appcompat.widget.w
    public final void l() {
        Toolbar toolbar = this.f2156a;
        Drawable drawableD = cc.f.d(R.drawable.quantum_ic_keyboard_arrow_down_white_36, toolbar.getContext());
        this.f2161f = drawableD;
        if ((this.f2157b & 4) == 0) {
            toolbar.setNavigationIcon((Drawable) null);
            return;
        }
        if (drawableD == null) {
            drawableD = this.f2169o;
        }
        toolbar.setNavigationIcon(drawableD);
    }

    @Override // androidx.appcompat.widget.w
    public final void m() {
        Log.i("ToolbarWidgetWrapper", "Progress display unsupported");
    }

    @Override // androidx.appcompat.widget.w
    public final void n(boolean z10) {
        this.f2156a.setCollapsible(z10);
    }

    @Override // androidx.appcompat.widget.w
    public final void o() {
        ActionMenuPresenter actionMenuPresenter;
        ActionMenuView actionMenuView = this.f2156a.f1936a;
        if (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null) {
            return;
        }
        actionMenuPresenter.j();
        ActionMenuPresenter.a aVar = actionMenuPresenter.f1752t;
        if (aVar == null || !aVar.b()) {
            return;
        }
        aVar.f1657i.dismiss();
    }

    @Override // androidx.appcompat.widget.w
    public final void p() {
    }

    @Override // androidx.appcompat.widget.w
    public final void q(int i10) {
        this.f2160e = i10 != 0 ? cc.f.d(i10, this.f2156a.getContext()) : null;
        v();
    }

    @Override // androidx.appcompat.widget.w
    public final void r(int i10) {
        this.f2156a.setVisibility(i10);
    }

    @Override // androidx.appcompat.widget.w
    public final int s() {
        return this.f2157b;
    }

    @Override // androidx.appcompat.widget.w
    public final void setIcon(int i10) {
        setIcon(i10 != 0 ? cc.f.d(i10, this.f2156a.getContext()) : null);
    }

    @Override // androidx.appcompat.widget.w
    public final void setIcon(Drawable drawable) {
        this.f2159d = drawable;
        v();
    }

    @Override // androidx.appcompat.widget.w
    public final void setTitle(CharSequence charSequence) {
        this.f2162g = true;
        this.f2163h = charSequence;
        if ((this.f2157b & 8) != 0) {
            Toolbar toolbar = this.f2156a;
            toolbar.setTitle(charSequence);
            if (this.f2162g) {
                t0.i0.r(toolbar.getRootView(), charSequence);
            }
        }
    }

    @Override // androidx.appcompat.widget.w
    public final void setWindowCallback(Window.Callback callback) {
        this.f2165k = callback;
    }

    @Override // androidx.appcompat.widget.w
    public final void setWindowTitle(CharSequence charSequence) {
        if (this.f2162g) {
            return;
        }
        this.f2163h = charSequence;
        if ((this.f2157b & 8) != 0) {
            Toolbar toolbar = this.f2156a;
            toolbar.setTitle(charSequence);
            if (this.f2162g) {
                t0.i0.r(toolbar.getRootView(), charSequence);
            }
        }
    }

    @Override // androidx.appcompat.widget.w
    public final void t() {
        Log.i("ToolbarWidgetWrapper", "Progress display unsupported");
    }

    public final void u() {
        if ((this.f2157b & 4) != 0) {
            boolean zIsEmpty = TextUtils.isEmpty(this.j);
            Toolbar toolbar = this.f2156a;
            if (zIsEmpty) {
                toolbar.setNavigationContentDescription(this.f2168n);
            } else {
                toolbar.setNavigationContentDescription(this.j);
            }
        }
    }

    public final void v() {
        Drawable drawable;
        int i10 = this.f2157b;
        if ((i10 & 2) == 0) {
            drawable = null;
        } else if ((i10 & 1) == 0 || (drawable = this.f2160e) == null) {
            drawable = this.f2159d;
        }
        this.f2156a.setLogo(drawable);
    }
}
