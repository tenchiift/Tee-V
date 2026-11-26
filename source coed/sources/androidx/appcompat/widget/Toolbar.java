package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.view.ContextThemeWrapper;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import androidx.customview.view.AbsSavedState;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public class Toolbar extends ViewGroup implements t0.i {
    public ColorStateList A;
    public boolean B;
    public boolean C;
    public final ArrayList<View> D;
    public final ArrayList<View> E;
    public final int[] F;
    public final t0.l G;
    public ArrayList<MenuItem> H;
    public h I;
    public final a J;
    public v0 K;
    public ActionMenuPresenter L;
    public f M;
    public androidx.appcompat.app.z.c N;
    public androidx.appcompat.app.z.d O;
    public boolean P;
    public OnBackInvokedCallback Q;
    public OnBackInvokedDispatcher R;
    public boolean S;
    public final b T;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ActionMenuView f1936a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public AppCompatTextView f1937b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public AppCompatTextView f1938c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public AppCompatImageButton f1939d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppCompatImageView f1940e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Drawable f1941f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final CharSequence f1942g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppCompatImageButton f1943h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public View f1944i;
    public Context j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1945k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1946l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1947m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f1948n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f1949o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1950p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f1951q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f1952r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f1953s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public j0 f1954t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f1955v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final int f1956w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public CharSequence f1957x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public CharSequence f1958y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ColorStateList f1959z;

    public static class SavedState extends AbsSavedState {
        public static final Parcelable.Creator<SavedState> CREATOR = new a();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f1960c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f1961d;

        public class a implements Parcelable.ClassLoaderCreator<SavedState> {
            @Override // android.os.Parcelable.Creator
            public final Object createFromParcel(Parcel parcel) {
                return new SavedState(parcel, null);
            }

            @Override // android.os.Parcelable.ClassLoaderCreator
            public final SavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
                return new SavedState(parcel, classLoader);
            }

            @Override // android.os.Parcelable.Creator
            public final Object[] newArray(int i10) {
                return new SavedState[i10];
            }
        }

        public SavedState(Parcel parcel, ClassLoader classLoader) {
            super(parcel, classLoader);
            this.f1960c = parcel.readInt();
            this.f1961d = parcel.readInt() != 0;
        }

        @Override // androidx.customview.view.AbsSavedState, android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            super.writeToParcel(parcel, i10);
            parcel.writeInt(this.f1960c);
            parcel.writeInt(this.f1961d ? 1 : 0);
        }
    }

    public class a implements ActionMenuView.e {
        public a() {
        }
    }

    public class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            Toolbar.this.u();
        }
    }

    public class c implements androidx.appcompat.view.menu.h.a {
        public c() {
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final boolean a(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final void b(androidx.appcompat.view.menu.h hVar) {
            Toolbar toolbar = Toolbar.this;
            ActionMenuPresenter actionMenuPresenter = toolbar.f1936a.f1766t;
            if (actionMenuPresenter == null || !actionMenuPresenter.k()) {
                Iterator<t0.n> it = toolbar.G.f33931b.iterator();
                while (it.hasNext()) {
                    it.next().b(hVar);
                }
            }
            androidx.appcompat.app.z.d dVar = toolbar.O;
            if (dVar != null) {
                dVar.b(hVar);
            }
        }
    }

    public class d implements View.OnClickListener {
        public d() {
        }

        @Override // android.view.View.OnClickListener
        public final void onClick(View view) {
            f fVar = Toolbar.this.M;
            androidx.appcompat.view.menu.j jVar = fVar == null ? null : fVar.f1967b;
            if (jVar != null) {
                jVar.collapseActionView();
            }
        }
    }

    public static class e {
        public static OnBackInvokedDispatcher a(View view) {
            return view.findOnBackInvokedDispatcher();
        }

        public static OnBackInvokedCallback b(final Runnable runnable) {
            Objects.requireNonNull(runnable);
            return new OnBackInvokedCallback() { // from class: androidx.appcompat.widget.t0
                @Override // android.window.OnBackInvokedCallback
                public final void onBackInvoked() {
                    runnable.run();
                }
            };
        }

        public static void c(Object obj, Object obj2) {
            ((OnBackInvokedDispatcher) obj).registerOnBackInvokedCallback(aw.fU, (OnBackInvokedCallback) obj2);
        }

        public static void d(Object obj, Object obj2) {
            ((OnBackInvokedDispatcher) obj).unregisterOnBackInvokedCallback((OnBackInvokedCallback) obj2);
        }
    }

    public class f implements androidx.appcompat.view.menu.m {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public androidx.appcompat.view.menu.h f1966a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public androidx.appcompat.view.menu.j f1967b;

        public f() {
        }

        @Override // androidx.appcompat.view.menu.m
        public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
        }

        @Override // androidx.appcompat.view.menu.m
        public final boolean d(androidx.appcompat.view.menu.j jVar) {
            Toolbar toolbar = Toolbar.this;
            KeyEvent.Callback callback = toolbar.f1944i;
            if (callback instanceof n.b) {
                ((n.b) callback).onActionViewCollapsed();
            }
            toolbar.removeView(toolbar.f1944i);
            toolbar.removeView(toolbar.f1943h);
            toolbar.f1944i = null;
            ArrayList<View> arrayList = toolbar.E;
            for (int size = arrayList.size() - 1; size >= 0; size--) {
                toolbar.addView(arrayList.get(size));
            }
            arrayList.clear();
            this.f1967b = null;
            toolbar.requestLayout();
            jVar.C = false;
            jVar.f1635n.p(false);
            toolbar.v();
            return true;
        }

        @Override // androidx.appcompat.view.menu.m
        public final void e() {
            if (this.f1967b != null) {
                androidx.appcompat.view.menu.h hVar = this.f1966a;
                if (hVar != null) {
                    int size = hVar.f1603f.size();
                    for (int i10 = 0; i10 < size; i10++) {
                        if (this.f1966a.getItem(i10) == this.f1967b) {
                            return;
                        }
                    }
                }
                d(this.f1967b);
            }
        }

        @Override // androidx.appcompat.view.menu.m
        public final boolean f(androidx.appcompat.view.menu.s sVar) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.m
        public final boolean g(androidx.appcompat.view.menu.j jVar) {
            Toolbar toolbar = Toolbar.this;
            toolbar.c();
            ViewParent parent = toolbar.f1943h.getParent();
            if (parent != toolbar) {
                if (parent instanceof ViewGroup) {
                    ((ViewGroup) parent).removeView(toolbar.f1943h);
                }
                toolbar.addView(toolbar.f1943h);
            }
            View actionView = jVar.getActionView();
            toolbar.f1944i = actionView;
            this.f1967b = jVar;
            ViewParent parent2 = actionView.getParent();
            if (parent2 != toolbar) {
                if (parent2 instanceof ViewGroup) {
                    ((ViewGroup) parent2).removeView(toolbar.f1944i);
                }
                g gVarH = Toolbar.h();
                gVarH.f1362a = (toolbar.f1948n & 112) | 8388611;
                gVarH.f1969b = 2;
                toolbar.f1944i.setLayoutParams(gVarH);
                toolbar.addView(toolbar.f1944i);
            }
            for (int childCount = toolbar.getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt = toolbar.getChildAt(childCount);
                if (((g) childAt.getLayoutParams()).f1969b != 2 && childAt != toolbar.f1936a) {
                    toolbar.removeViewAt(childCount);
                    toolbar.E.add(childAt);
                }
            }
            toolbar.requestLayout();
            jVar.C = true;
            jVar.f1635n.p(false);
            KeyEvent.Callback callback = toolbar.f1944i;
            if (callback instanceof n.b) {
                ((n.b) callback).onActionViewExpanded();
            }
            toolbar.v();
            return true;
        }

        @Override // androidx.appcompat.view.menu.m
        public final boolean h() {
            return false;
        }

        @Override // androidx.appcompat.view.menu.m
        public final void i(Context context, androidx.appcompat.view.menu.h hVar) {
            androidx.appcompat.view.menu.j jVar;
            androidx.appcompat.view.menu.h hVar2 = this.f1966a;
            if (hVar2 != null && (jVar = this.f1967b) != null) {
                hVar2.d(jVar);
            }
            this.f1966a = hVar;
        }
    }

    public static class g extends androidx.appcompat.app.a.C0013a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f1969b;
    }

    public interface h {
    }

    public Toolbar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public Toolbar(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, R.attr.toolbarStyle);
        this.f1956w = 8388627;
        this.D = new ArrayList<>();
        this.E = new ArrayList<>();
        this.F = new int[2];
        this.G = new t0.l(new s0(this, 0));
        this.H = new ArrayList<>();
        this.J = new a();
        this.T = new b();
        Context context2 = getContext();
        int[] iArr = i.a.f24178x;
        q0 q0VarE = q0.e(context2, attributeSet, iArr, R.attr.toolbarStyle);
        t0.i0.p(this, context, iArr, attributeSet, q0VarE.f2114b, R.attr.toolbarStyle);
        TypedArray typedArray = q0VarE.f2114b;
        this.f1946l = typedArray.getResourceId(28, 0);
        this.f1947m = typedArray.getResourceId(19, 0);
        this.f1956w = typedArray.getInteger(0, 8388627);
        this.f1948n = typedArray.getInteger(2, 48);
        int dimensionPixelOffset = typedArray.getDimensionPixelOffset(22, 0);
        dimensionPixelOffset = typedArray.hasValue(27) ? typedArray.getDimensionPixelOffset(27, dimensionPixelOffset) : dimensionPixelOffset;
        this.f1953s = dimensionPixelOffset;
        this.f1952r = dimensionPixelOffset;
        this.f1951q = dimensionPixelOffset;
        this.f1950p = dimensionPixelOffset;
        int dimensionPixelOffset2 = typedArray.getDimensionPixelOffset(25, -1);
        if (dimensionPixelOffset2 >= 0) {
            this.f1950p = dimensionPixelOffset2;
        }
        int dimensionPixelOffset3 = typedArray.getDimensionPixelOffset(24, -1);
        if (dimensionPixelOffset3 >= 0) {
            this.f1951q = dimensionPixelOffset3;
        }
        int dimensionPixelOffset4 = typedArray.getDimensionPixelOffset(26, -1);
        if (dimensionPixelOffset4 >= 0) {
            this.f1952r = dimensionPixelOffset4;
        }
        int dimensionPixelOffset5 = typedArray.getDimensionPixelOffset(23, -1);
        if (dimensionPixelOffset5 >= 0) {
            this.f1953s = dimensionPixelOffset5;
        }
        this.f1949o = typedArray.getDimensionPixelSize(13, -1);
        int dimensionPixelOffset6 = typedArray.getDimensionPixelOffset(9, Integer.MIN_VALUE);
        int dimensionPixelOffset7 = typedArray.getDimensionPixelOffset(5, Integer.MIN_VALUE);
        int dimensionPixelSize = typedArray.getDimensionPixelSize(7, 0);
        int dimensionPixelSize2 = typedArray.getDimensionPixelSize(8, 0);
        d();
        j0 j0Var = this.f1954t;
        j0Var.f2088h = false;
        if (dimensionPixelSize != Integer.MIN_VALUE) {
            j0Var.f2085e = dimensionPixelSize;
            j0Var.f2081a = dimensionPixelSize;
        }
        if (dimensionPixelSize2 != Integer.MIN_VALUE) {
            j0Var.f2086f = dimensionPixelSize2;
            j0Var.f2082b = dimensionPixelSize2;
        }
        if (dimensionPixelOffset6 != Integer.MIN_VALUE || dimensionPixelOffset7 != Integer.MIN_VALUE) {
            j0Var.a(dimensionPixelOffset6, dimensionPixelOffset7);
        }
        this.u = typedArray.getDimensionPixelOffset(10, Integer.MIN_VALUE);
        this.f1955v = typedArray.getDimensionPixelOffset(6, Integer.MIN_VALUE);
        this.f1941f = q0VarE.b(4);
        this.f1942g = typedArray.getText(3);
        CharSequence text = typedArray.getText(21);
        if (!TextUtils.isEmpty(text)) {
            setTitle(text);
        }
        CharSequence text2 = typedArray.getText(18);
        if (!TextUtils.isEmpty(text2)) {
            setSubtitle(text2);
        }
        this.j = getContext();
        setPopupTheme(typedArray.getResourceId(17, 0));
        Drawable drawableB = q0VarE.b(16);
        if (drawableB != null) {
            setNavigationIcon(drawableB);
        }
        CharSequence text3 = typedArray.getText(15);
        if (!TextUtils.isEmpty(text3)) {
            setNavigationContentDescription(text3);
        }
        Drawable drawableB2 = q0VarE.b(11);
        if (drawableB2 != null) {
            setLogo(drawableB2);
        }
        CharSequence text4 = typedArray.getText(12);
        if (!TextUtils.isEmpty(text4)) {
            setLogoDescription(text4);
        }
        if (typedArray.hasValue(29)) {
            setTitleTextColor(q0VarE.a(29));
        }
        if (typedArray.hasValue(20)) {
            setSubtitleTextColor(q0VarE.a(20));
        }
        if (typedArray.hasValue(14)) {
            m(typedArray.getResourceId(14, 0));
        }
        q0VarE.f();
    }

    private ArrayList<MenuItem> getCurrentMenuItems() {
        ArrayList<MenuItem> arrayList = new ArrayList<>();
        Menu menu = getMenu();
        for (int i10 = 0; i10 < menu.size(); i10++) {
            arrayList.add(menu.getItem(i10));
        }
        return arrayList;
    }

    private MenuInflater getMenuInflater() {
        return new n.f(getContext());
    }

    public static g h() {
        g gVar = new g(-2, -2);
        gVar.f1969b = 0;
        gVar.f1362a = 8388627;
        return gVar;
    }

    public static g i(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof g) {
            g gVar = (g) layoutParams;
            g gVar2 = new g(gVar);
            gVar2.f1969b = 0;
            gVar2.f1969b = gVar.f1969b;
            return gVar2;
        }
        if (layoutParams instanceof androidx.appcompat.app.a.C0013a) {
            g gVar3 = new g((androidx.appcompat.app.a.C0013a) layoutParams);
            gVar3.f1969b = 0;
            return gVar3;
        }
        if (!(layoutParams instanceof ViewGroup.MarginLayoutParams)) {
            g gVar4 = new g(layoutParams);
            gVar4.f1969b = 0;
            return gVar4;
        }
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
        g gVar5 = new g(marginLayoutParams);
        gVar5.f1969b = 0;
        ((ViewGroup.MarginLayoutParams) gVar5).leftMargin = marginLayoutParams.leftMargin;
        ((ViewGroup.MarginLayoutParams) gVar5).topMargin = marginLayoutParams.topMargin;
        ((ViewGroup.MarginLayoutParams) gVar5).rightMargin = marginLayoutParams.rightMargin;
        ((ViewGroup.MarginLayoutParams) gVar5).bottomMargin = marginLayoutParams.bottomMargin;
        return gVar5;
    }

    public static int k(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return marginLayoutParams.getMarginEnd() + marginLayoutParams.getMarginStart();
    }

    public static int l(View view) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        return marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
    }

    public final void a(int i10, ArrayList arrayList) {
        boolean z10 = getLayoutDirection() == 1;
        int childCount = getChildCount();
        int absoluteGravity = Gravity.getAbsoluteGravity(i10, getLayoutDirection());
        arrayList.clear();
        if (!z10) {
            for (int i11 = 0; i11 < childCount; i11++) {
                View childAt = getChildAt(i11);
                g gVar = (g) childAt.getLayoutParams();
                if (gVar.f1969b == 0 && t(childAt)) {
                    int i12 = gVar.f1362a;
                    int layoutDirection = getLayoutDirection();
                    int absoluteGravity2 = Gravity.getAbsoluteGravity(i12, layoutDirection) & 7;
                    if (absoluteGravity2 != 1 && absoluteGravity2 != 3 && absoluteGravity2 != 5) {
                        absoluteGravity2 = layoutDirection == 1 ? 5 : 3;
                    }
                    if (absoluteGravity2 == absoluteGravity) {
                        arrayList.add(childAt);
                    }
                }
            }
            return;
        }
        for (int i13 = childCount - 1; i13 >= 0; i13--) {
            View childAt2 = getChildAt(i13);
            g gVar2 = (g) childAt2.getLayoutParams();
            if (gVar2.f1969b == 0 && t(childAt2)) {
                int i14 = gVar2.f1362a;
                int layoutDirection2 = getLayoutDirection();
                int absoluteGravity3 = Gravity.getAbsoluteGravity(i14, layoutDirection2) & 7;
                if (absoluteGravity3 != 1 && absoluteGravity3 != 3 && absoluteGravity3 != 5) {
                    absoluteGravity3 = layoutDirection2 == 1 ? 5 : 3;
                }
                if (absoluteGravity3 == absoluteGravity) {
                    arrayList.add(childAt2);
                }
            }
        }
    }

    @Override // t0.i
    public final void addMenuProvider(t0.n nVar) {
        t0.l lVar = this.G;
        lVar.f33931b.add(nVar);
        lVar.f33930a.run();
    }

    public final void b(View view, boolean z10) {
        g gVarI;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams == null) {
            gVarI = h();
        } else {
            gVarI = !checkLayoutParams(layoutParams) ? i(layoutParams) : (g) layoutParams;
        }
        gVarI.f1969b = 1;
        if (!z10 || this.f1944i == null) {
            addView(view, gVarI);
        } else {
            view.setLayoutParams(gVarI);
            this.E.add(view);
        }
    }

    public final void c() {
        if (this.f1943h == null) {
            AppCompatImageButton appCompatImageButton = new AppCompatImageButton(getContext(), null, R.attr.toolbarNavigationButtonStyle);
            this.f1943h = appCompatImageButton;
            appCompatImageButton.setImageDrawable(this.f1941f);
            this.f1943h.setContentDescription(this.f1942g);
            g gVarH = h();
            gVarH.f1362a = (this.f1948n & 112) | 8388611;
            gVarH.f1969b = 2;
            this.f1943h.setLayoutParams(gVarH);
            this.f1943h.setOnClickListener(new d());
        }
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return super.checkLayoutParams(layoutParams) && (layoutParams instanceof g);
    }

    public final void d() {
        if (this.f1954t == null) {
            j0 j0Var = new j0();
            j0Var.f2081a = 0;
            j0Var.f2082b = 0;
            j0Var.f2083c = Integer.MIN_VALUE;
            j0Var.f2084d = Integer.MIN_VALUE;
            j0Var.f2085e = 0;
            j0Var.f2086f = 0;
            j0Var.f2087g = false;
            j0Var.f2088h = false;
            this.f1954t = j0Var;
        }
    }

    public final void e() {
        f();
        ActionMenuView actionMenuView = this.f1936a;
        if (actionMenuView.f1762p == null) {
            androidx.appcompat.view.menu.h hVar = (androidx.appcompat.view.menu.h) actionMenuView.getMenu();
            if (this.M == null) {
                this.M = new f();
            }
            this.f1936a.setExpandedActionViewsExclusive(true);
            hVar.b(this.M, this.j);
            v();
        }
    }

    public final void f() {
        if (this.f1936a == null) {
            ActionMenuView actionMenuView = new ActionMenuView(getContext(), null);
            this.f1936a = actionMenuView;
            actionMenuView.setPopupTheme(this.f1945k);
            this.f1936a.setOnMenuItemClickListener(this.J);
            ActionMenuView actionMenuView2 = this.f1936a;
            androidx.appcompat.app.z.c cVar = this.N;
            c cVar2 = new c();
            actionMenuView2.u = cVar;
            actionMenuView2.f1767v = cVar2;
            g gVarH = h();
            gVarH.f1362a = (this.f1948n & 112) | 8388613;
            this.f1936a.setLayoutParams(gVarH);
            b(this.f1936a, false);
        }
    }

    public final void g() {
        if (this.f1939d == null) {
            this.f1939d = new AppCompatImageButton(getContext(), null, R.attr.toolbarNavigationButtonStyle);
            g gVarH = h();
            gVarH.f1362a = (this.f1948n & 112) | 8388611;
            this.f1939d.setLayoutParams(gVarH);
        }
    }

    @Override // android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return h();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        Context context = getContext();
        g gVar = new g(context, attributeSet);
        gVar.f1362a = 0;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, i.a.f24158b);
        gVar.f1362a = typedArrayObtainStyledAttributes.getInt(0, 0);
        typedArrayObtainStyledAttributes.recycle();
        gVar.f1969b = 0;
        return gVar;
    }

    @Override // android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return i(layoutParams);
    }

    public CharSequence getCollapseContentDescription() {
        AppCompatImageButton appCompatImageButton = this.f1943h;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getCollapseIcon() {
        AppCompatImageButton appCompatImageButton = this.f1943h;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getDrawable();
        }
        return null;
    }

    public int getContentInsetEnd() {
        j0 j0Var = this.f1954t;
        if (j0Var != null) {
            return j0Var.f2087g ? j0Var.f2081a : j0Var.f2082b;
        }
        return 0;
    }

    public int getContentInsetEndWithActions() {
        int i10 = this.f1955v;
        return i10 != Integer.MIN_VALUE ? i10 : getContentInsetEnd();
    }

    public int getContentInsetLeft() {
        j0 j0Var = this.f1954t;
        if (j0Var != null) {
            return j0Var.f2081a;
        }
        return 0;
    }

    public int getContentInsetRight() {
        j0 j0Var = this.f1954t;
        if (j0Var != null) {
            return j0Var.f2082b;
        }
        return 0;
    }

    public int getContentInsetStart() {
        j0 j0Var = this.f1954t;
        if (j0Var != null) {
            return j0Var.f2087g ? j0Var.f2082b : j0Var.f2081a;
        }
        return 0;
    }

    public int getContentInsetStartWithNavigation() {
        int i10 = this.u;
        return i10 != Integer.MIN_VALUE ? i10 : getContentInsetStart();
    }

    public int getCurrentContentInsetEnd() {
        androidx.appcompat.view.menu.h hVar;
        ActionMenuView actionMenuView = this.f1936a;
        return (actionMenuView == null || (hVar = actionMenuView.f1762p) == null || !hVar.hasVisibleItems()) ? getContentInsetEnd() : Math.max(getContentInsetEnd(), Math.max(this.f1955v, 0));
    }

    public int getCurrentContentInsetLeft() {
        return getLayoutDirection() == 1 ? getCurrentContentInsetEnd() : getCurrentContentInsetStart();
    }

    public int getCurrentContentInsetRight() {
        return getLayoutDirection() == 1 ? getCurrentContentInsetStart() : getCurrentContentInsetEnd();
    }

    public int getCurrentContentInsetStart() {
        return getNavigationIcon() != null ? Math.max(getContentInsetStart(), Math.max(this.u, 0)) : getContentInsetStart();
    }

    public Drawable getLogo() {
        AppCompatImageView appCompatImageView = this.f1940e;
        if (appCompatImageView != null) {
            return appCompatImageView.getDrawable();
        }
        return null;
    }

    public CharSequence getLogoDescription() {
        AppCompatImageView appCompatImageView = this.f1940e;
        if (appCompatImageView != null) {
            return appCompatImageView.getContentDescription();
        }
        return null;
    }

    public Menu getMenu() {
        e();
        return this.f1936a.getMenu();
    }

    public View getNavButtonView() {
        return this.f1939d;
    }

    public CharSequence getNavigationContentDescription() {
        AppCompatImageButton appCompatImageButton = this.f1939d;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getContentDescription();
        }
        return null;
    }

    public Drawable getNavigationIcon() {
        AppCompatImageButton appCompatImageButton = this.f1939d;
        if (appCompatImageButton != null) {
            return appCompatImageButton.getDrawable();
        }
        return null;
    }

    public ActionMenuPresenter getOuterActionMenuPresenter() {
        return this.L;
    }

    public Drawable getOverflowIcon() {
        e();
        return this.f1936a.getOverflowIcon();
    }

    public Context getPopupContext() {
        return this.j;
    }

    public int getPopupTheme() {
        return this.f1945k;
    }

    public CharSequence getSubtitle() {
        return this.f1958y;
    }

    public final TextView getSubtitleTextView() {
        return this.f1938c;
    }

    public CharSequence getTitle() {
        return this.f1957x;
    }

    public int getTitleMarginBottom() {
        return this.f1953s;
    }

    public int getTitleMarginEnd() {
        return this.f1951q;
    }

    public int getTitleMarginStart() {
        return this.f1950p;
    }

    public int getTitleMarginTop() {
        return this.f1952r;
    }

    public final TextView getTitleTextView() {
        return this.f1937b;
    }

    public w getWrapper() {
        if (this.K == null) {
            this.K = new v0(this, true);
        }
        return this.K;
    }

    public final int j(int i10, View view) {
        g gVar = (g) view.getLayoutParams();
        int measuredHeight = view.getMeasuredHeight();
        int i11 = i10 > 0 ? (measuredHeight - i10) / 2 : 0;
        int i12 = gVar.f1362a & 112;
        if (i12 != 16 && i12 != 48 && i12 != 80) {
            i12 = this.f1956w & 112;
        }
        if (i12 == 48) {
            return getPaddingTop() - i11;
        }
        if (i12 == 80) {
            return (((getHeight() - getPaddingBottom()) - measuredHeight) - ((ViewGroup.MarginLayoutParams) gVar).bottomMargin) - i11;
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int height = getHeight();
        int iMax = (((height - paddingTop) - paddingBottom) - measuredHeight) / 2;
        int i13 = ((ViewGroup.MarginLayoutParams) gVar).topMargin;
        if (iMax < i13) {
            iMax = i13;
        } else {
            int i14 = (((height - paddingBottom) - measuredHeight) - iMax) - paddingTop;
            int i15 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
            if (i14 < i15) {
                iMax = Math.max(0, iMax - (i15 - i14));
            }
        }
        return paddingTop + iMax;
    }

    public void m(int i10) {
        getMenuInflater().inflate(i10, getMenu());
    }

    public final void n() {
        ArrayList<MenuItem> arrayList = this.H;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            MenuItem menuItem = arrayList.get(i10);
            i10++;
            getMenu().removeItem(menuItem.getItemId());
        }
        Menu menu = getMenu();
        ArrayList<MenuItem> currentMenuItems = getCurrentMenuItems();
        MenuInflater menuInflater = getMenuInflater();
        Iterator<t0.n> it = this.G.f33931b.iterator();
        while (it.hasNext()) {
            it.next().d(menu, menuInflater);
        }
        ArrayList<MenuItem> currentMenuItems2 = getCurrentMenuItems();
        currentMenuItems2.removeAll(currentMenuItems);
        this.H = currentMenuItems2;
    }

    public final boolean o(View view) {
        return view.getParent() == this || this.E.contains(view);
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onAttachedToWindow() {
        super.onAttachedToWindow();
        v();
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.T);
        v();
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 9) {
            this.C = false;
        }
        if (!this.C) {
            boolean zOnHoverEvent = super.onHoverEvent(motionEvent);
            if (actionMasked == 9 && !zOnHoverEvent) {
                this.C = true;
            }
        }
        if (actionMasked != 10 && actionMasked != 3) {
            return true;
        }
        this.C = false;
        return true;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x027d  */
    /* JADX WARN: Code duplicated, block: B:103:0x028f A[LOOP:0: B:102:0x028d->B:103:0x028f, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:106:0x02a7 A[LOOP:1: B:105:0x02a5->B:106:0x02a7, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:109:0x02c6 A[LOOP:2: B:108:0x02c4->B:109:0x02c6, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:113:0x030c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:114:0x030e  */
    /* JADX WARN: Code duplicated, block: B:115:0x0312  */
    /* JADX WARN: Code duplicated, block: B:118:0x0319 A[LOOP:3: B:117:0x0317->B:118:0x0319, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:19:0x0062 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0064  */
    /* JADX WARN: Code duplicated, block: B:21:0x006b  */
    /* JADX WARN: Code duplicated, block: B:24:0x0079 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:25:0x007b  */
    /* JADX WARN: Code duplicated, block: B:26:0x0082  */
    /* JADX WARN: Code duplicated, block: B:29:0x00b6 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:30:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:31:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:34:0x00cd A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:35:0x00cf  */
    /* JADX WARN: Code duplicated, block: B:36:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:39:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:40:0x0101  */
    /* JADX WARN: Code duplicated, block: B:42:0x0106  */
    /* JADX WARN: Code duplicated, block: B:43:0x011f  */
    /* JADX WARN: Code duplicated, block: B:46:0x0125 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:47:0x0127  */
    /* JADX WARN: Code duplicated, block: B:48:0x012a  */
    /* JADX WARN: Code duplicated, block: B:50:0x012e  */
    /* JADX WARN: Code duplicated, block: B:51:0x0131  */
    /* JADX WARN: Code duplicated, block: B:54:0x0143  */
    /* JADX WARN: Code duplicated, block: B:56:0x014b A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:63:0x0164  */
    /* JADX WARN: Code duplicated, block: B:65:0x0168  */
    /* JADX WARN: Code duplicated, block: B:67:0x0179  */
    /* JADX WARN: Code duplicated, block: B:68:0x017b  */
    /* JADX WARN: Code duplicated, block: B:70:0x0187  */
    /* JADX WARN: Code duplicated, block: B:72:0x0193  */
    /* JADX WARN: Code duplicated, block: B:73:0x019d  */
    /* JADX WARN: Code duplicated, block: B:75:0x01aa A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:76:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:77:0x01af  */
    /* JADX WARN: Code duplicated, block: B:80:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:81:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:83:0x01e9  */
    /* JADX WARN: Code duplicated, block: B:84:0x020d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0210  */
    /* JADX WARN: Code duplicated, block: B:88:0x0218 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:89:0x021a  */
    /* JADX WARN: Code duplicated, block: B:91:0x021e  */
    /* JADX WARN: Code duplicated, block: B:94:0x0232  */
    /* JADX WARN: Code duplicated, block: B:95:0x0255  */
    /* JADX WARN: Code duplicated, block: B:97:0x0258  */
    /* JADX WARN: Code duplicated, block: B:98:0x027a  */
    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        int iP;
        int iQ;
        int iMax;
        int iMin;
        boolean zT;
        boolean zT2;
        int measuredHeight;
        AppCompatTextView appCompatTextView;
        AppCompatTextView appCompatTextView2;
        g gVar;
        g gVar2;
        int i14;
        boolean z11;
        int i15;
        int i16;
        int paddingTop;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int iMax2;
        int i23;
        int i24;
        int i25;
        int i26;
        ArrayList<View> arrayList;
        int size;
        int iP2;
        int i27;
        int size2;
        int i28;
        int i29;
        int size3;
        int i30;
        int i31;
        int measuredWidth;
        int i32;
        int i33;
        int i34;
        int size4;
        boolean z12 = getLayoutDirection() == 1;
        int width = getWidth();
        int height = getHeight();
        int paddingLeft = getPaddingLeft();
        int paddingRight = getPaddingRight();
        int paddingTop2 = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        int i35 = width - paddingRight;
        int[] iArr = this.F;
        iArr[1] = 0;
        iArr[0] = 0;
        WeakHashMap<View, t0.p0> weakHashMap = t0.i0.f33904a;
        int minimumHeight = getMinimumHeight();
        int iMin2 = minimumHeight >= 0 ? Math.min(minimumHeight, i13 - i11) : 0;
        if (t(this.f1939d)) {
            if (z12) {
                iQ = q(this.f1939d, i35, iMin2, iArr);
                iP = paddingLeft;
            } else {
                iP = p(this.f1939d, paddingLeft, iMin2, iArr);
            }
            if (t(this.f1943h)) {
                if (z12) {
                    iQ = q(this.f1943h, iQ, iMin2, iArr);
                } else {
                    iP = p(this.f1943h, iP, iMin2, iArr);
                }
            }
            if (t(this.f1936a)) {
                if (z12) {
                    iP = p(this.f1936a, iP, iMin2, iArr);
                } else {
                    iQ = q(this.f1936a, iQ, iMin2, iArr);
                }
            }
            int currentContentInsetLeft = getCurrentContentInsetLeft();
            int currentContentInsetRight = getCurrentContentInsetRight();
            iArr[0] = Math.max(0, currentContentInsetLeft - iP);
            iArr[1] = Math.max(0, currentContentInsetRight - (i35 - iQ));
            iMax = Math.max(iP, currentContentInsetLeft);
            iMin = Math.min(iQ, i35 - currentContentInsetRight);
            if (t(this.f1944i)) {
                if (z12) {
                    iMin = q(this.f1944i, iMin, iMin2, iArr);
                } else {
                    iMax = p(this.f1944i, iMax, iMin2, iArr);
                }
            }
            if (t(this.f1940e)) {
                if (z12) {
                    iMin = q(this.f1940e, iMin, iMin2, iArr);
                } else {
                    iMax = p(this.f1940e, iMax, iMin2, iArr);
                }
            }
            zT = t(this.f1937b);
            zT2 = t(this.f1938c);
            if (zT) {
                g gVar3 = (g) this.f1937b.getLayoutParams();
                measuredHeight = this.f1937b.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar3).topMargin + ((ViewGroup.MarginLayoutParams) gVar3).bottomMargin;
            } else {
                measuredHeight = 0;
            }
            if (zT2) {
                g gVar4 = (g) this.f1938c.getLayoutParams();
                measuredHeight = this.f1938c.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar4).topMargin + ((ViewGroup.MarginLayoutParams) gVar4).bottomMargin + measuredHeight;
            }
            if (zT || zT2) {
                if (zT) {
                    appCompatTextView = this.f1937b;
                } else {
                    appCompatTextView = this.f1938c;
                }
                if (zT2) {
                    appCompatTextView2 = this.f1938c;
                } else {
                    appCompatTextView2 = this.f1937b;
                }
                gVar = (g) appCompatTextView.getLayoutParams();
                gVar2 = (g) appCompatTextView2.getLayoutParams();
                i14 = measuredHeight;
                z11 = (!zT && this.f1937b.getMeasuredWidth() > 0) || (zT2 && this.f1938c.getMeasuredWidth() > 0);
                i15 = this.f1956w & 112;
                i16 = iMax;
                if (i15 == 48) {
                    paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
                } else if (i15 != 80) {
                    iMax2 = (((height - paddingTop2) - paddingBottom) - i14) / 2;
                    i23 = ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
                    if (iMax2 < i23) {
                        iMax2 = i23;
                    } else {
                        i24 = (((height - paddingBottom) - i14) - iMax2) - paddingTop2;
                        i25 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
                        i26 = this.f1953s;
                        if (i24 < i25 + i26) {
                            iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) gVar2).bottomMargin + i26) - i24));
                        }
                    }
                    paddingTop = paddingTop2 + iMax2;
                } else {
                    paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin) - this.f1953s) - i14;
                }
                if (z12) {
                    if (z11) {
                        i20 = this.f1950p;
                    } else {
                        i20 = 0;
                    }
                    int i36 = i20 - iArr[1];
                    iMin -= Math.max(0, i36);
                    iArr[1] = Math.max(0, -i36);
                    if (zT) {
                        g gVar5 = (g) this.f1937b.getLayoutParams();
                        int measuredWidth2 = iMin - this.f1937b.getMeasuredWidth();
                        int measuredHeight2 = this.f1937b.getMeasuredHeight() + paddingTop;
                        this.f1937b.layout(measuredWidth2, paddingTop, iMin, measuredHeight2);
                        i21 = measuredWidth2 - this.f1951q;
                        paddingTop = measuredHeight2 + ((ViewGroup.MarginLayoutParams) gVar5).bottomMargin;
                    } else {
                        i21 = iMin;
                    }
                    if (zT2) {
                        int i37 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                        this.f1938c.layout(iMin - this.f1938c.getMeasuredWidth(), i37, iMin, this.f1938c.getMeasuredHeight() + i37);
                        i22 = iMin - this.f1951q;
                    } else {
                        i22 = iMin;
                    }
                    if (z11) {
                        iMin = Math.min(i21, i22);
                    }
                    iMax = i16;
                } else {
                    if (z11) {
                        i17 = this.f1950p;
                    } else {
                        i17 = 0;
                    }
                    int i38 = i17 - iArr[0];
                    iMax = Math.max(0, i38) + i16;
                    iArr[0] = Math.max(0, -i38);
                    if (zT) {
                        g gVar6 = (g) this.f1937b.getLayoutParams();
                        int measuredWidth3 = this.f1937b.getMeasuredWidth() + iMax;
                        int measuredHeight3 = this.f1937b.getMeasuredHeight() + paddingTop;
                        this.f1937b.layout(iMax, paddingTop, measuredWidth3, measuredHeight3);
                        i18 = measuredWidth3 + this.f1951q;
                        paddingTop = measuredHeight3 + ((ViewGroup.MarginLayoutParams) gVar6).bottomMargin;
                    } else {
                        i18 = iMax;
                    }
                    if (zT2) {
                        int i39 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                        int measuredWidth4 = this.f1938c.getMeasuredWidth() + iMax;
                        this.f1938c.layout(iMax, i39, measuredWidth4, this.f1938c.getMeasuredHeight() + i39);
                        i19 = measuredWidth4 + this.f1951q;
                    } else {
                        i19 = iMax;
                    }
                    if (z11) {
                        iMax = Math.max(i18, i19);
                    }
                }
            }
            arrayList = this.D;
            a(3, arrayList);
            size = arrayList.size();
            iP2 = iMax;
            for (i27 = 0; i27 < size; i27++) {
                iP2 = p(arrayList.get(i27), iP2, iMin2, iArr);
            }
            a(5, arrayList);
            size2 = arrayList.size();
            for (i28 = 0; i28 < size2; i28++) {
                iMin = q(arrayList.get(i28), iMin, iMin2, iArr);
            }
            a(1, arrayList);
            int i40 = iArr[0];
            i29 = iArr[1];
            size3 = arrayList.size();
            i30 = i40;
            i31 = 0;
            measuredWidth = 0;
            while (i31 < size3) {
                View view = arrayList.get(i31);
                g gVar7 = (g) view.getLayoutParams();
                int i41 = i29;
                int i42 = ((ViewGroup.MarginLayoutParams) gVar7).leftMargin - i30;
                int i43 = ((ViewGroup.MarginLayoutParams) gVar7).rightMargin - i41;
                int iMax3 = Math.max(0, i42);
                int iMax4 = Math.max(0, i43);
                int iMax5 = Math.max(0, -i42);
                int iMax6 = Math.max(0, -i43);
                measuredWidth += view.getMeasuredWidth() + iMax3 + iMax4;
                i31++;
                i30 = iMax5;
                i29 = iMax6;
            }
            i33 = ((((width - paddingLeft) - paddingRight) / 2) + paddingLeft) - (measuredWidth / 2);
            i34 = measuredWidth + i33;
            if (i33 >= iP2) {
                if (i34 > iMin) {
                    iP2 = i33 - (i34 - iMin);
                } else {
                    iP2 = i33;
                }
            }
            size4 = arrayList.size();
            for (i32 = 0; i32 < size4; i32++) {
                iP2 = p(arrayList.get(i32), iP2, iMin2, iArr);
            }
            arrayList.clear();
        }
        iP = paddingLeft;
        iQ = i35;
        if (t(this.f1943h)) {
            if (z12) {
                iQ = q(this.f1943h, iQ, iMin2, iArr);
            } else {
                iP = p(this.f1943h, iP, iMin2, iArr);
            }
        }
        if (t(this.f1936a)) {
            if (z12) {
                iP = p(this.f1936a, iP, iMin2, iArr);
            } else {
                iQ = q(this.f1936a, iQ, iMin2, iArr);
            }
        }
        int currentContentInsetLeft2 = getCurrentContentInsetLeft();
        int currentContentInsetRight2 = getCurrentContentInsetRight();
        iArr[0] = Math.max(0, currentContentInsetLeft2 - iP);
        iArr[1] = Math.max(0, currentContentInsetRight2 - (i35 - iQ));
        iMax = Math.max(iP, currentContentInsetLeft2);
        iMin = Math.min(iQ, i35 - currentContentInsetRight2);
        if (t(this.f1944i)) {
            if (z12) {
                iMin = q(this.f1944i, iMin, iMin2, iArr);
            } else {
                iMax = p(this.f1944i, iMax, iMin2, iArr);
            }
        }
        if (t(this.f1940e)) {
            if (z12) {
                iMin = q(this.f1940e, iMin, iMin2, iArr);
            } else {
                iMax = p(this.f1940e, iMax, iMin2, iArr);
            }
        }
        zT = t(this.f1937b);
        zT2 = t(this.f1938c);
        if (zT) {
            g gVar8 = (g) this.f1937b.getLayoutParams();
            measuredHeight = this.f1937b.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar8).topMargin + ((ViewGroup.MarginLayoutParams) gVar8).bottomMargin;
        } else {
            measuredHeight = 0;
        }
        if (zT2) {
            g gVar9 = (g) this.f1938c.getLayoutParams();
            measuredHeight = this.f1938c.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar9).topMargin + ((ViewGroup.MarginLayoutParams) gVar9).bottomMargin + measuredHeight;
        }
        if (zT) {
            if (zT) {
                appCompatTextView = this.f1937b;
            } else {
                appCompatTextView = this.f1938c;
            }
            if (zT2) {
                appCompatTextView2 = this.f1938c;
            } else {
                appCompatTextView2 = this.f1937b;
            }
            gVar = (g) appCompatTextView.getLayoutParams();
            gVar2 = (g) appCompatTextView2.getLayoutParams();
            i14 = measuredHeight;
            if (zT) {
            }
            i15 = this.f1956w & 112;
            i16 = iMax;
            if (i15 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
            } else if (i15 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - i14) / 2;
                i23 = ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
                if (iMax2 < i23) {
                    iMax2 = i23;
                } else {
                    i24 = (((height - paddingBottom) - i14) - iMax2) - paddingTop2;
                    i25 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
                    i26 = this.f1953s;
                    if (i24 < i25 + i26) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) gVar2).bottomMargin + i26) - i24));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin) - this.f1953s) - i14;
            }
            if (z12) {
                if (z11) {
                    i20 = this.f1950p;
                } else {
                    i20 = 0;
                }
                int i310 = i20 - iArr[1];
                iMin -= Math.max(0, i310);
                iArr[1] = Math.max(0, -i310);
                if (zT) {
                    g gVar10 = (g) this.f1937b.getLayoutParams();
                    int measuredWidth5 = iMin - this.f1937b.getMeasuredWidth();
                    int measuredHeight4 = this.f1937b.getMeasuredHeight() + paddingTop;
                    this.f1937b.layout(measuredWidth5, paddingTop, iMin, measuredHeight4);
                    i21 = measuredWidth5 - this.f1951q;
                    paddingTop = measuredHeight4 + ((ViewGroup.MarginLayoutParams) gVar10).bottomMargin;
                } else {
                    i21 = iMin;
                }
                if (zT2) {
                    int i311 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                    this.f1938c.layout(iMin - this.f1938c.getMeasuredWidth(), i311, iMin, this.f1938c.getMeasuredHeight() + i311);
                    i22 = iMin - this.f1951q;
                } else {
                    i22 = iMin;
                }
                if (z11) {
                    iMin = Math.min(i21, i22);
                }
                iMax = i16;
            } else {
                if (z11) {
                    i17 = this.f1950p;
                } else {
                    i17 = 0;
                }
                int i312 = i17 - iArr[0];
                iMax = Math.max(0, i312) + i16;
                iArr[0] = Math.max(0, -i312);
                if (zT) {
                    g gVar11 = (g) this.f1937b.getLayoutParams();
                    int measuredWidth6 = this.f1937b.getMeasuredWidth() + iMax;
                    int measuredHeight5 = this.f1937b.getMeasuredHeight() + paddingTop;
                    this.f1937b.layout(iMax, paddingTop, measuredWidth6, measuredHeight5);
                    i18 = measuredWidth6 + this.f1951q;
                    paddingTop = measuredHeight5 + ((ViewGroup.MarginLayoutParams) gVar11).bottomMargin;
                } else {
                    i18 = iMax;
                }
                if (zT2) {
                    int i313 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                    int measuredWidth7 = this.f1938c.getMeasuredWidth() + iMax;
                    this.f1938c.layout(iMax, i313, measuredWidth7, this.f1938c.getMeasuredHeight() + i313);
                    i19 = measuredWidth7 + this.f1951q;
                } else {
                    i19 = iMax;
                }
                if (z11) {
                    iMax = Math.max(i18, i19);
                }
            }
        } else {
            if (zT) {
                appCompatTextView = this.f1937b;
            } else {
                appCompatTextView = this.f1938c;
            }
            if (zT2) {
                appCompatTextView2 = this.f1938c;
            } else {
                appCompatTextView2 = this.f1937b;
            }
            gVar = (g) appCompatTextView.getLayoutParams();
            gVar2 = (g) appCompatTextView2.getLayoutParams();
            i14 = measuredHeight;
            if (zT) {
            }
            i15 = this.f1956w & 112;
            i16 = iMax;
            if (i15 == 48) {
                paddingTop = getPaddingTop() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
            } else if (i15 != 80) {
                iMax2 = (((height - paddingTop2) - paddingBottom) - i14) / 2;
                i23 = ((ViewGroup.MarginLayoutParams) gVar).topMargin + this.f1952r;
                if (iMax2 < i23) {
                    iMax2 = i23;
                } else {
                    i24 = (((height - paddingBottom) - i14) - iMax2) - paddingTop2;
                    i25 = ((ViewGroup.MarginLayoutParams) gVar).bottomMargin;
                    i26 = this.f1953s;
                    if (i24 < i25 + i26) {
                        iMax2 = Math.max(0, iMax2 - ((((ViewGroup.MarginLayoutParams) gVar2).bottomMargin + i26) - i24));
                    }
                }
                paddingTop = paddingTop2 + iMax2;
            } else {
                paddingTop = (((height - paddingBottom) - ((ViewGroup.MarginLayoutParams) gVar2).bottomMargin) - this.f1953s) - i14;
            }
            if (z12) {
                if (z11) {
                    i20 = this.f1950p;
                } else {
                    i20 = 0;
                }
                int i314 = i20 - iArr[1];
                iMin -= Math.max(0, i314);
                iArr[1] = Math.max(0, -i314);
                if (zT) {
                    g gVar12 = (g) this.f1937b.getLayoutParams();
                    int measuredWidth8 = iMin - this.f1937b.getMeasuredWidth();
                    int measuredHeight6 = this.f1937b.getMeasuredHeight() + paddingTop;
                    this.f1937b.layout(measuredWidth8, paddingTop, iMin, measuredHeight6);
                    i21 = measuredWidth8 - this.f1951q;
                    paddingTop = measuredHeight6 + ((ViewGroup.MarginLayoutParams) gVar12).bottomMargin;
                } else {
                    i21 = iMin;
                }
                if (zT2) {
                    int i315 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                    this.f1938c.layout(iMin - this.f1938c.getMeasuredWidth(), i315, iMin, this.f1938c.getMeasuredHeight() + i315);
                    i22 = iMin - this.f1951q;
                } else {
                    i22 = iMin;
                }
                if (z11) {
                    iMin = Math.min(i21, i22);
                }
                iMax = i16;
            } else {
                if (z11) {
                    i17 = this.f1950p;
                } else {
                    i17 = 0;
                }
                int i316 = i17 - iArr[0];
                iMax = Math.max(0, i316) + i16;
                iArr[0] = Math.max(0, -i316);
                if (zT) {
                    g gVar13 = (g) this.f1937b.getLayoutParams();
                    int measuredWidth9 = this.f1937b.getMeasuredWidth() + iMax;
                    int measuredHeight7 = this.f1937b.getMeasuredHeight() + paddingTop;
                    this.f1937b.layout(iMax, paddingTop, measuredWidth9, measuredHeight7);
                    i18 = measuredWidth9 + this.f1951q;
                    paddingTop = measuredHeight7 + ((ViewGroup.MarginLayoutParams) gVar13).bottomMargin;
                } else {
                    i18 = iMax;
                }
                if (zT2) {
                    int i317 = paddingTop + ((ViewGroup.MarginLayoutParams) ((g) this.f1938c.getLayoutParams())).topMargin;
                    int measuredWidth10 = this.f1938c.getMeasuredWidth() + iMax;
                    this.f1938c.layout(iMax, i317, measuredWidth10, this.f1938c.getMeasuredHeight() + i317);
                    i19 = measuredWidth10 + this.f1951q;
                } else {
                    i19 = iMax;
                }
                if (z11) {
                    iMax = Math.max(i18, i19);
                }
            }
        }
        arrayList = this.D;
        a(3, arrayList);
        size = arrayList.size();
        iP2 = iMax;
        while (i27 < size) {
            iP2 = p(arrayList.get(i27), iP2, iMin2, iArr);
        }
        a(5, arrayList);
        size2 = arrayList.size();
        while (i28 < size2) {
            iMin = q(arrayList.get(i28), iMin, iMin2, iArr);
        }
        a(1, arrayList);
        int i44 = iArr[0];
        i29 = iArr[1];
        size3 = arrayList.size();
        i30 = i44;
        i31 = 0;
        measuredWidth = 0;
        while (i31 < size3) {
            View view2 = arrayList.get(i31);
            g gVar14 = (g) view2.getLayoutParams();
            int i45 = i29;
            int i46 = ((ViewGroup.MarginLayoutParams) gVar14).leftMargin - i30;
            int i47 = ((ViewGroup.MarginLayoutParams) gVar14).rightMargin - i45;
            int iMax7 = Math.max(0, i46);
            int iMax8 = Math.max(0, i47);
            int iMax9 = Math.max(0, -i46);
            int iMax10 = Math.max(0, -i47);
            measuredWidth += view2.getMeasuredWidth() + iMax7 + iMax8;
            i31++;
            i30 = iMax9;
            i29 = iMax10;
        }
        i33 = ((((width - paddingLeft) - paddingRight) / 2) + paddingLeft) - (measuredWidth / 2);
        i34 = measuredWidth + i33;
        if (i33 >= iP2) {
            if (i34 > iMin) {
                iP2 = i33 - (i34 - iMin);
            } else {
                iP2 = i33;
            }
        }
        size4 = arrayList.size();
        while (i32 < size4) {
            iP2 = p(arrayList.get(i32), iP2, iMin2, iArr);
        }
        arrayList.clear();
    }

    @Override // android.view.View
    public void onMeasure(int i10, int i11) {
        boolean z10;
        char c10;
        int iK;
        int iMax;
        int iCombineMeasuredStates;
        int iK2;
        int iCombineMeasuredStates2;
        int iMax2;
        int iL;
        boolean z11 = c1.f1999a;
        int i12 = 0;
        if (getLayoutDirection() == 1) {
            z10 = true;
            c10 = 0;
        } else {
            z10 = false;
            c10 = 1;
        }
        if (t(this.f1939d)) {
            s(this.f1939d, i10, 0, i11, this.f1949o);
            iK = k(this.f1939d) + this.f1939d.getMeasuredWidth();
            iMax = Math.max(0, l(this.f1939d) + this.f1939d.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(0, this.f1939d.getMeasuredState());
        } else {
            iK = 0;
            iMax = 0;
            iCombineMeasuredStates = 0;
        }
        if (t(this.f1943h)) {
            s(this.f1943h, i10, 0, i11, this.f1949o);
            iK = k(this.f1943h) + this.f1943h.getMeasuredWidth();
            iMax = Math.max(iMax, l(this.f1943h) + this.f1943h.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f1943h.getMeasuredState());
        }
        int currentContentInsetStart = getCurrentContentInsetStart();
        int iMax3 = Math.max(currentContentInsetStart, iK);
        int iMax4 = Math.max(0, currentContentInsetStart - iK);
        boolean z12 = z10;
        int[] iArr = this.F;
        iArr[z12 ? 1 : 0] = iMax4;
        if (t(this.f1936a)) {
            s(this.f1936a, i10, iMax3, i11, this.f1949o);
            iK2 = k(this.f1936a) + this.f1936a.getMeasuredWidth();
            iMax = Math.max(iMax, l(this.f1936a) + this.f1936a.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f1936a.getMeasuredState());
        } else {
            iK2 = 0;
        }
        int currentContentInsetEnd = getCurrentContentInsetEnd();
        int iMax5 = iMax3 + Math.max(currentContentInsetEnd, iK2);
        iArr[c10] = Math.max(0, currentContentInsetEnd - iK2);
        if (t(this.f1944i)) {
            iMax5 += r(this.f1944i, i10, iMax5, i11, 0, iArr);
            iMax = Math.max(iMax, l(this.f1944i) + this.f1944i.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f1944i.getMeasuredState());
        }
        if (t(this.f1940e)) {
            iMax5 += r(this.f1940e, i10, iMax5, i11, 0, iArr);
            iMax = Math.max(iMax, l(this.f1940e) + this.f1940e.getMeasuredHeight());
            iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, this.f1940e.getMeasuredState());
        }
        int childCount = getChildCount();
        for (int i13 = 0; i13 < childCount; i13++) {
            View childAt = getChildAt(i13);
            if (((g) childAt.getLayoutParams()).f1969b == 0 && t(childAt)) {
                iMax5 += r(childAt, i10, iMax5, i11, 0, iArr);
                int iMax6 = Math.max(iMax, l(childAt) + childAt.getMeasuredHeight());
                iCombineMeasuredStates = View.combineMeasuredStates(iCombineMeasuredStates, childAt.getMeasuredState());
                iMax = iMax6;
            } else {
                iMax5 = iMax5;
            }
        }
        int i14 = iMax5;
        int i15 = this.f1952r + this.f1953s;
        int i16 = this.f1950p + this.f1951q;
        if (t(this.f1937b)) {
            r(this.f1937b, i10, i14 + i16, i11, i15, iArr);
            int iK3 = k(this.f1937b) + this.f1937b.getMeasuredWidth();
            iL = l(this.f1937b) + this.f1937b.getMeasuredHeight();
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates, this.f1937b.getMeasuredState());
            iMax2 = iK3;
        } else {
            iCombineMeasuredStates2 = iCombineMeasuredStates;
            iMax2 = 0;
            iL = 0;
        }
        if (t(this.f1938c)) {
            iMax2 = Math.max(iMax2, r(this.f1938c, i10, i14 + i16, i11, i15 + iL, iArr));
            iL += l(this.f1938c) + this.f1938c.getMeasuredHeight();
            iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates2, this.f1938c.getMeasuredState());
        }
        int iMax7 = Math.max(iMax, iL);
        int paddingRight = getPaddingRight() + getPaddingLeft() + i14 + iMax2;
        int paddingBottom = getPaddingBottom() + getPaddingTop() + iMax7;
        int iResolveSizeAndState = View.resolveSizeAndState(Math.max(paddingRight, getSuggestedMinimumWidth()), i10, (-16777216) & iCombineMeasuredStates2);
        int iResolveSizeAndState2 = View.resolveSizeAndState(Math.max(paddingBottom, getSuggestedMinimumHeight()), i11, iCombineMeasuredStates2 << 16);
        if (!this.P) {
            i12 = iResolveSizeAndState2;
            break;
        }
        int childCount2 = getChildCount();
        for (int i17 = 0; i17 < childCount2; i17++) {
            View childAt2 = getChildAt(i17);
            if (t(childAt2) && childAt2.getMeasuredWidth() > 0 && childAt2.getMeasuredHeight() > 0) {
                i12 = iResolveSizeAndState2;
                break;
            }
        }
        setMeasuredDimension(iResolveSizeAndState, i12);
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        MenuItem menuItemFindItem;
        if (!(parcelable instanceof SavedState)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        SavedState savedState = (SavedState) parcelable;
        super.onRestoreInstanceState(savedState.f2622a);
        ActionMenuView actionMenuView = this.f1936a;
        androidx.appcompat.view.menu.h hVar = actionMenuView != null ? actionMenuView.f1762p : null;
        int i10 = savedState.f1960c;
        if (i10 != 0 && this.M != null && hVar != null && (menuItemFindItem = hVar.findItem(i10)) != null) {
            menuItemFindItem.expandActionView();
        }
        if (savedState.f1961d) {
            b bVar = this.T;
            removeCallbacks(bVar);
            post(bVar);
        }
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i10) {
        super.onRtlPropertiesChanged(i10);
        d();
        j0 j0Var = this.f1954t;
        boolean z10 = i10 == 1;
        if (z10 == j0Var.f2087g) {
            return;
        }
        j0Var.f2087g = z10;
        if (!j0Var.f2088h) {
            j0Var.f2081a = j0Var.f2085e;
            j0Var.f2082b = j0Var.f2086f;
            return;
        }
        if (z10) {
            int i11 = j0Var.f2084d;
            if (i11 == Integer.MIN_VALUE) {
                i11 = j0Var.f2085e;
            }
            j0Var.f2081a = i11;
            int i12 = j0Var.f2083c;
            if (i12 == Integer.MIN_VALUE) {
                i12 = j0Var.f2086f;
            }
            j0Var.f2082b = i12;
            return;
        }
        int i13 = j0Var.f2083c;
        if (i13 == Integer.MIN_VALUE) {
            i13 = j0Var.f2085e;
        }
        j0Var.f2081a = i13;
        int i14 = j0Var.f2084d;
        if (i14 == Integer.MIN_VALUE) {
            i14 = j0Var.f2086f;
        }
        j0Var.f2082b = i14;
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        ActionMenuPresenter actionMenuPresenter;
        androidx.appcompat.view.menu.j jVar;
        SavedState savedState = new SavedState(super.onSaveInstanceState());
        f fVar = this.M;
        if (fVar != null && (jVar = fVar.f1967b) != null) {
            savedState.f1960c = jVar.f1623a;
        }
        ActionMenuView actionMenuView = this.f1936a;
        savedState.f1961d = (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null || !actionMenuPresenter.k()) ? false : true;
        return savedState;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.B = false;
        }
        if (!this.B) {
            boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
            if (actionMasked == 0 && !zOnTouchEvent) {
                this.B = true;
            }
        }
        if (actionMasked != 1 && actionMasked != 3) {
            return true;
        }
        this.B = false;
        return true;
    }

    public final int p(View view, int i10, int i11, int[] iArr) {
        g gVar = (g) view.getLayoutParams();
        int i12 = ((ViewGroup.MarginLayoutParams) gVar).leftMargin - iArr[0];
        int iMax = Math.max(0, i12) + i10;
        iArr[0] = Math.max(0, -i12);
        int iJ = j(i11, view);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax, iJ, iMax + measuredWidth, view.getMeasuredHeight() + iJ);
        return measuredWidth + ((ViewGroup.MarginLayoutParams) gVar).rightMargin + iMax;
    }

    public final int q(View view, int i10, int i11, int[] iArr) {
        g gVar = (g) view.getLayoutParams();
        int i12 = ((ViewGroup.MarginLayoutParams) gVar).rightMargin - iArr[1];
        int iMax = i10 - Math.max(0, i12);
        iArr[1] = Math.max(0, -i12);
        int iJ = j(i11, view);
        int measuredWidth = view.getMeasuredWidth();
        view.layout(iMax - measuredWidth, iJ, iMax, view.getMeasuredHeight() + iJ);
        return iMax - (measuredWidth + ((ViewGroup.MarginLayoutParams) gVar).leftMargin);
    }

    public final int r(View view, int i10, int i11, int i12, int i13, int[] iArr) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int i14 = marginLayoutParams.leftMargin - iArr[0];
        int i15 = marginLayoutParams.rightMargin - iArr[1];
        int iMax = Math.max(0, i15) + Math.max(0, i14);
        iArr[0] = Math.max(0, -i14);
        iArr[1] = Math.max(0, -i15);
        view.measure(ViewGroup.getChildMeasureSpec(i10, getPaddingRight() + getPaddingLeft() + iMax + i11, marginLayoutParams.width), ViewGroup.getChildMeasureSpec(i12, getPaddingBottom() + getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + i13, marginLayoutParams.height));
        return view.getMeasuredWidth() + iMax;
    }

    @Override // t0.i
    public final void removeMenuProvider(t0.n nVar) {
        this.G.a(nVar);
    }

    public final void s(View view, int i10, int i11, int i12, int i13) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i10, getPaddingRight() + getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i11, marginLayoutParams.width);
        int childMeasureSpec2 = ViewGroup.getChildMeasureSpec(i12, getPaddingBottom() + getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin, marginLayoutParams.height);
        int mode = View.MeasureSpec.getMode(childMeasureSpec2);
        if (mode != 1073741824 && i13 >= 0) {
            if (mode != 0) {
                i13 = Math.min(View.MeasureSpec.getSize(childMeasureSpec2), i13);
            }
            childMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i13, 1073741824);
        }
        view.measure(childMeasureSpec, childMeasureSpec2);
    }

    public void setBackInvokedCallbackEnabled(boolean z10) {
        if (this.S != z10) {
            this.S = z10;
            v();
        }
    }

    public void setCollapseContentDescription(int i10) {
        setCollapseContentDescription(i10 != 0 ? getContext().getText(i10) : null);
    }

    public void setCollapseContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            c();
        }
        AppCompatImageButton appCompatImageButton = this.f1943h;
        if (appCompatImageButton != null) {
            appCompatImageButton.setContentDescription(charSequence);
        }
    }

    public void setCollapseIcon(int i10) {
        setCollapseIcon(cc.f.d(i10, getContext()));
    }

    public void setCollapseIcon(Drawable drawable) {
        if (drawable != null) {
            c();
            this.f1943h.setImageDrawable(drawable);
        } else {
            AppCompatImageButton appCompatImageButton = this.f1943h;
            if (appCompatImageButton != null) {
                appCompatImageButton.setImageDrawable(this.f1941f);
            }
        }
    }

    public void setCollapsible(boolean z10) {
        this.P = z10;
        requestLayout();
    }

    public void setContentInsetEndWithActions(int i10) {
        if (i10 < 0) {
            i10 = Integer.MIN_VALUE;
        }
        if (i10 != this.f1955v) {
            this.f1955v = i10;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setContentInsetStartWithNavigation(int i10) {
        if (i10 < 0) {
            i10 = Integer.MIN_VALUE;
        }
        if (i10 != this.u) {
            this.u = i10;
            if (getNavigationIcon() != null) {
                requestLayout();
            }
        }
    }

    public void setLogo(int i10) {
        setLogo(cc.f.d(i10, getContext()));
    }

    public void setLogo(Drawable drawable) {
        if (drawable != null) {
            if (this.f1940e == null) {
                this.f1940e = new AppCompatImageView(getContext(), null);
            }
            if (!o(this.f1940e)) {
                b(this.f1940e, true);
            }
        } else {
            AppCompatImageView appCompatImageView = this.f1940e;
            if (appCompatImageView != null && o(appCompatImageView)) {
                removeView(this.f1940e);
                this.E.remove(this.f1940e);
            }
        }
        AppCompatImageView appCompatImageView2 = this.f1940e;
        if (appCompatImageView2 != null) {
            appCompatImageView2.setImageDrawable(drawable);
        }
    }

    public void setLogoDescription(int i10) {
        setLogoDescription(getContext().getText(i10));
    }

    public void setLogoDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence) && this.f1940e == null) {
            this.f1940e = new AppCompatImageView(getContext(), null);
        }
        AppCompatImageView appCompatImageView = this.f1940e;
        if (appCompatImageView != null) {
            appCompatImageView.setContentDescription(charSequence);
        }
    }

    public void setNavigationContentDescription(int i10) {
        setNavigationContentDescription(i10 != 0 ? getContext().getText(i10) : null);
    }

    public void setNavigationContentDescription(CharSequence charSequence) {
        if (!TextUtils.isEmpty(charSequence)) {
            g();
        }
        AppCompatImageButton appCompatImageButton = this.f1939d;
        if (appCompatImageButton != null) {
            appCompatImageButton.setContentDescription(charSequence);
            w0.a(this.f1939d, charSequence);
        }
    }

    public void setNavigationIcon(int i10) {
        setNavigationIcon(cc.f.d(i10, getContext()));
    }

    public void setNavigationIcon(Drawable drawable) {
        if (drawable != null) {
            g();
            if (!o(this.f1939d)) {
                b(this.f1939d, true);
            }
        } else {
            AppCompatImageButton appCompatImageButton = this.f1939d;
            if (appCompatImageButton != null && o(appCompatImageButton)) {
                removeView(this.f1939d);
                this.E.remove(this.f1939d);
            }
        }
        AppCompatImageButton appCompatImageButton2 = this.f1939d;
        if (appCompatImageButton2 != null) {
            appCompatImageButton2.setImageDrawable(drawable);
        }
    }

    public void setNavigationOnClickListener(View.OnClickListener onClickListener) {
        g();
        this.f1939d.setOnClickListener(onClickListener);
    }

    public void setOnMenuItemClickListener(h hVar) {
        this.I = hVar;
    }

    public void setOverflowIcon(Drawable drawable) {
        e();
        this.f1936a.setOverflowIcon(drawable);
    }

    public void setPopupTheme(int i10) {
        if (this.f1945k != i10) {
            this.f1945k = i10;
            if (i10 == 0) {
                this.j = getContext();
            } else {
                this.j = new ContextThemeWrapper(getContext(), i10);
            }
        }
    }

    public void setSubtitle(int i10) {
        setSubtitle(getContext().getText(i10));
    }

    public void setSubtitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            AppCompatTextView appCompatTextView = this.f1938c;
            if (appCompatTextView != null && o(appCompatTextView)) {
                removeView(this.f1938c);
                this.E.remove(this.f1938c);
            }
        } else {
            if (this.f1938c == null) {
                Context context = getContext();
                AppCompatTextView appCompatTextView2 = new AppCompatTextView(context, null);
                this.f1938c = appCompatTextView2;
                appCompatTextView2.setSingleLine();
                this.f1938c.setEllipsize(TextUtils.TruncateAt.END);
                int i10 = this.f1947m;
                if (i10 != 0) {
                    this.f1938c.setTextAppearance(context, i10);
                }
                ColorStateList colorStateList = this.A;
                if (colorStateList != null) {
                    this.f1938c.setTextColor(colorStateList);
                }
            }
            if (!o(this.f1938c)) {
                b(this.f1938c, true);
            }
        }
        AppCompatTextView appCompatTextView3 = this.f1938c;
        if (appCompatTextView3 != null) {
            appCompatTextView3.setText(charSequence);
        }
        this.f1958y = charSequence;
    }

    public void setSubtitleTextColor(int i10) {
        setSubtitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setSubtitleTextColor(ColorStateList colorStateList) {
        this.A = colorStateList;
        AppCompatTextView appCompatTextView = this.f1938c;
        if (appCompatTextView != null) {
            appCompatTextView.setTextColor(colorStateList);
        }
    }

    public void setTitle(int i10) {
        setTitle(getContext().getText(i10));
    }

    public void setTitle(CharSequence charSequence) {
        if (TextUtils.isEmpty(charSequence)) {
            AppCompatTextView appCompatTextView = this.f1937b;
            if (appCompatTextView != null && o(appCompatTextView)) {
                removeView(this.f1937b);
                this.E.remove(this.f1937b);
            }
        } else {
            if (this.f1937b == null) {
                Context context = getContext();
                AppCompatTextView appCompatTextView2 = new AppCompatTextView(context, null);
                this.f1937b = appCompatTextView2;
                appCompatTextView2.setSingleLine();
                this.f1937b.setEllipsize(TextUtils.TruncateAt.END);
                int i10 = this.f1946l;
                if (i10 != 0) {
                    this.f1937b.setTextAppearance(context, i10);
                }
                ColorStateList colorStateList = this.f1959z;
                if (colorStateList != null) {
                    this.f1937b.setTextColor(colorStateList);
                }
            }
            if (!o(this.f1937b)) {
                b(this.f1937b, true);
            }
        }
        AppCompatTextView appCompatTextView3 = this.f1937b;
        if (appCompatTextView3 != null) {
            appCompatTextView3.setText(charSequence);
        }
        this.f1957x = charSequence;
    }

    public void setTitleMarginBottom(int i10) {
        this.f1953s = i10;
        requestLayout();
    }

    public void setTitleMarginEnd(int i10) {
        this.f1951q = i10;
        requestLayout();
    }

    public void setTitleMarginStart(int i10) {
        this.f1950p = i10;
        requestLayout();
    }

    public void setTitleMarginTop(int i10) {
        this.f1952r = i10;
        requestLayout();
    }

    public void setTitleTextColor(int i10) {
        setTitleTextColor(ColorStateList.valueOf(i10));
    }

    public void setTitleTextColor(ColorStateList colorStateList) {
        this.f1959z = colorStateList;
        AppCompatTextView appCompatTextView = this.f1937b;
        if (appCompatTextView != null) {
            appCompatTextView.setTextColor(colorStateList);
        }
    }

    public final boolean t(View view) {
        return (view == null || view.getParent() != this || view.getVisibility() == 8) ? false : true;
    }

    public final boolean u() {
        ActionMenuPresenter actionMenuPresenter;
        ActionMenuView actionMenuView = this.f1936a;
        return (actionMenuView == null || (actionMenuPresenter = actionMenuView.f1766t) == null || !actionMenuPresenter.l()) ? false : true;
    }

    public final void v() {
        OnBackInvokedDispatcher onBackInvokedDispatcher;
        if (Build.VERSION.SDK_INT >= 33) {
            OnBackInvokedDispatcher onBackInvokedDispatcherA = e.a(this);
            f fVar = this.M;
            boolean z10 = (fVar == null || fVar.f1967b == null || onBackInvokedDispatcherA == null || !isAttachedToWindow() || !this.S) ? false : true;
            if (z10 && this.R == null) {
                if (this.Q == null) {
                    this.Q = e.b(new r0(this, 0));
                }
                e.c(onBackInvokedDispatcherA, this.Q);
                this.R = onBackInvokedDispatcherA;
                return;
            }
            if (z10 || (onBackInvokedDispatcher = this.R) == null) {
                return;
            }
            e.d(onBackInvokedDispatcher, this.Q);
            this.R = null;
        }
    }
}
