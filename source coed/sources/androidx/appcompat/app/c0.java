package androidx.appcompat.app;

import android.R;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.app.Dialog;
import android.content.Context;
import android.content.res.TypedArray;
import android.util.TypedValue;
import android.view.ContextThemeWrapper;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import androidx.appcompat.widget.ActionBarContainer;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.ActionBarOverlayLayout;
import androidx.appcompat.widget.Toolbar;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;
import t0.r0;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends androidx.appcompat.app.a implements ActionBarOverlayLayout.d {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final AccelerateInterpolator f1379y = new AccelerateInterpolator();

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final DecelerateInterpolator f1380z = new DecelerateInterpolator();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f1381a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f1382b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ActionBarOverlayLayout f1383c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ActionBarContainer f1384d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public androidx.appcompat.widget.w f1385e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ActionBarContextView f1386f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f1387g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f1388h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public d f1389i;
    public d j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppCompatDelegateImpl.d f1390k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1391l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<androidx.appcompat.app.a.b> f1392m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1393n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f1394o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f1395p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1396q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f1397r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public n.g f1398s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f1399t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final a f1400v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final b f1401w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final c f1402x;

    public class a extends ag.w {
        public a() {
        }

        @Override // t0.q0
        public final void b() {
            View view;
            c0 c0Var = c0.this;
            if (c0Var.f1394o && (view = c0Var.f1387g) != null) {
                view.setTranslationY(0.0f);
                c0Var.f1384d.setTranslationY(0.0f);
            }
            c0Var.f1384d.setVisibility(8);
            c0Var.f1384d.setTransitioning(false);
            c0Var.f1398s = null;
            AppCompatDelegateImpl.d dVar = c0Var.f1390k;
            if (dVar != null) {
                dVar.a(c0Var.j);
                c0Var.j = null;
                c0Var.f1390k = null;
            }
            ActionBarOverlayLayout actionBarOverlayLayout = c0Var.f1383c;
            if (actionBarOverlayLayout != null) {
                WeakHashMap<View, p0> weakHashMap = i0.f33904a;
                i0.c.c(actionBarOverlayLayout);
            }
        }
    }

    public class b extends ag.w {
        public b() {
        }

        @Override // t0.q0
        public final void b() {
            c0 c0Var = c0.this;
            c0Var.f1398s = null;
            c0Var.f1384d.requestLayout();
        }
    }

    public class c implements r0 {
        public c() {
        }
    }

    public class d extends n.a implements androidx.appcompat.view.menu.h.a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Context f1406c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final androidx.appcompat.view.menu.h f1407d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public AppCompatDelegateImpl.d f1408e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public WeakReference<View> f1409f;

        public d(Context context, AppCompatDelegateImpl.d dVar) {
            this.f1406c = context;
            this.f1408e = dVar;
            androidx.appcompat.view.menu.h hVar = new androidx.appcompat.view.menu.h(context);
            hVar.f1608l = 1;
            this.f1407d = hVar;
            hVar.f1602e = this;
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final boolean a(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
            AppCompatDelegateImpl.d dVar = this.f1408e;
            if (dVar != null) {
                return dVar.f1330a.b(this, menuItem);
            }
            return false;
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final void b(androidx.appcompat.view.menu.h hVar) {
            if (this.f1408e == null) {
                return;
            }
            i();
            c0.this.f1386f.i();
        }

        @Override // n.a
        public final void c() {
            c0 c0Var = c0.this;
            if (c0Var.f1389i != this) {
                return;
            }
            if (c0Var.f1395p) {
                c0Var.j = this;
                c0Var.f1390k = this.f1408e;
            } else {
                this.f1408e.a(this);
            }
            this.f1408e = null;
            c0Var.t(false);
            ActionBarContextView actionBarContextView = c0Var.f1386f;
            if (actionBarContextView.f1704k == null) {
                actionBarContextView.g();
            }
            c0Var.f1383c.setHideOnContentScrollEnabled(c0Var.u);
            c0Var.f1389i = null;
        }

        @Override // n.a
        public final View d() {
            WeakReference<View> weakReference = this.f1409f;
            if (weakReference != null) {
                return weakReference.get();
            }
            return null;
        }

        @Override // n.a
        public final androidx.appcompat.view.menu.h e() {
            return this.f1407d;
        }

        @Override // n.a
        public final MenuInflater f() {
            return new n.f(this.f1406c);
        }

        @Override // n.a
        public final CharSequence g() {
            return c0.this.f1386f.getSubtitle();
        }

        @Override // n.a
        public final CharSequence h() {
            return c0.this.f1386f.getTitle();
        }

        @Override // n.a
        public final void i() {
            if (c0.this.f1389i != this) {
                return;
            }
            androidx.appcompat.view.menu.h hVar = this.f1407d;
            hVar.w();
            try {
                this.f1408e.b(this, hVar);
            } finally {
                hVar.v();
            }
        }

        @Override // n.a
        public final boolean j() {
            return c0.this.f1386f.f1712s;
        }

        @Override // n.a
        public final void k(View view) {
            c0.this.f1386f.setCustomView(view);
            this.f1409f = new WeakReference<>(view);
        }

        @Override // n.a
        public final void l(int i10) {
            m(c0.this.f1381a.getResources().getString(i10));
        }

        @Override // n.a
        public final void m(CharSequence charSequence) {
            c0.this.f1386f.setSubtitle(charSequence);
        }

        @Override // n.a
        public final void n(int i10) {
            o(c0.this.f1381a.getResources().getString(i10));
        }

        @Override // n.a
        public final void o(CharSequence charSequence) {
            c0.this.f1386f.setTitle(charSequence);
        }

        @Override // n.a
        public final void p(boolean z10) {
            this.f28508b = z10;
            c0.this.f1386f.setTitleOptional(z10);
        }
    }

    public c0(Activity activity, boolean z10) {
        new ArrayList();
        this.f1392m = new ArrayList<>();
        this.f1393n = 0;
        this.f1394o = true;
        this.f1397r = true;
        this.f1400v = new a();
        this.f1401w = new b();
        this.f1402x = new c();
        View decorView = activity.getWindow().getDecorView();
        u(decorView);
        if (z10) {
            return;
        }
        this.f1387g = decorView.findViewById(R.id.content);
    }

    public c0(Dialog dialog) {
        new ArrayList();
        this.f1392m = new ArrayList<>();
        this.f1393n = 0;
        this.f1394o = true;
        this.f1397r = true;
        this.f1400v = new a();
        this.f1401w = new b();
        this.f1402x = new c();
        u(dialog.getWindow().getDecorView());
    }

    @Override // androidx.appcompat.app.a
    public final boolean b() {
        androidx.appcompat.widget.w wVar = this.f1385e;
        if (wVar == null || !wVar.h()) {
            return false;
        }
        this.f1385e.collapseActionView();
        return true;
    }

    @Override // androidx.appcompat.app.a
    public final void c(boolean z10) {
        if (z10 == this.f1391l) {
            return;
        }
        this.f1391l = z10;
        ArrayList<androidx.appcompat.app.a.b> arrayList = this.f1392m;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).a();
        }
    }

    @Override // androidx.appcompat.app.a
    public final int d() {
        return this.f1385e.s();
    }

    @Override // androidx.appcompat.app.a
    public final Context e() {
        if (this.f1382b == null) {
            TypedValue typedValue = new TypedValue();
            this.f1381a.getTheme().resolveAttribute(studio.scillarium.ottnavigator.R.attr.actionBarWidgetTheme, typedValue, true);
            int i10 = typedValue.resourceId;
            if (i10 != 0) {
                this.f1382b = new ContextThemeWrapper(this.f1381a, i10);
            } else {
                this.f1382b = this.f1381a;
            }
        }
        return this.f1382b;
    }

    @Override // androidx.appcompat.app.a
    public final void g() {
        v(this.f1381a.getResources().getBoolean(studio.scillarium.ottnavigator.R.bool.abc_action_bar_embed_tabs));
    }

    @Override // androidx.appcompat.app.a
    public final boolean i(int i10, KeyEvent keyEvent) {
        androidx.appcompat.view.menu.h hVar;
        d dVar = this.f1389i;
        if (dVar == null || (hVar = dVar.f1407d) == null) {
            return false;
        }
        hVar.setQwertyMode(KeyCharacterMap.load(keyEvent.getDeviceId()).getKeyboardType() != 1);
        return hVar.performShortcut(i10, keyEvent, 0);
    }

    @Override // androidx.appcompat.app.a
    public final void l(boolean z10) {
        if (this.f1388h) {
            return;
        }
        m(z10);
    }

    @Override // androidx.appcompat.app.a
    public final void m(boolean z10) {
        int i10 = z10 ? 4 : 0;
        int iS = this.f1385e.s();
        this.f1388h = true;
        this.f1385e.i((i10 & 4) | (iS & (-5)));
    }

    @Override // androidx.appcompat.app.a
    public final void n() {
        this.f1385e.l();
    }

    @Override // androidx.appcompat.app.a
    public final void o(boolean z10) {
        n.g gVar;
        this.f1399t = z10;
        if (z10 || (gVar = this.f1398s) == null) {
            return;
        }
        gVar.a();
    }

    @Override // androidx.appcompat.app.a
    public final void p(String str) {
        this.f1385e.j(str);
    }

    @Override // androidx.appcompat.app.a
    public final void q(String str) {
        this.f1385e.setTitle(str);
    }

    @Override // androidx.appcompat.app.a
    public final void r(CharSequence charSequence) {
        this.f1385e.setWindowTitle(charSequence);
    }

    @Override // androidx.appcompat.app.a
    public final n.a s(AppCompatDelegateImpl.d dVar) {
        d dVar2 = this.f1389i;
        if (dVar2 != null) {
            dVar2.c();
        }
        this.f1383c.setHideOnContentScrollEnabled(false);
        this.f1386f.g();
        d dVar3 = new d(this.f1386f.getContext(), dVar);
        androidx.appcompat.view.menu.h hVar = dVar3.f1407d;
        hVar.w();
        try {
            boolean zC = dVar3.f1408e.f1330a.c(dVar3, hVar);
            hVar.v();
            if (!zC) {
                return null;
            }
            this.f1389i = dVar3;
            dVar3.i();
            this.f1386f.e(dVar3);
            t(true);
            return dVar3;
        } catch (Throwable th2) {
            hVar.v();
            throw th2;
        }
    }

    public final void t(boolean z10) {
        p0 p0VarK;
        p0 p0VarH;
        if (z10) {
            if (!this.f1396q) {
                this.f1396q = true;
                ActionBarOverlayLayout actionBarOverlayLayout = this.f1383c;
                if (actionBarOverlayLayout != null) {
                    actionBarOverlayLayout.setShowingForActionMode(true);
                }
                w(false);
            }
        } else if (this.f1396q) {
            this.f1396q = false;
            ActionBarOverlayLayout actionBarOverlayLayout2 = this.f1383c;
            if (actionBarOverlayLayout2 != null) {
                actionBarOverlayLayout2.setShowingForActionMode(false);
            }
            w(false);
        }
        if (!this.f1384d.isLaidOut()) {
            if (z10) {
                this.f1385e.r(4);
                this.f1386f.setVisibility(0);
                return;
            } else {
                this.f1385e.r(0);
                this.f1386f.setVisibility(8);
                return;
            }
        }
        if (z10) {
            p0VarH = this.f1385e.k(4, 100L);
            p0VarK = this.f1386f.h(0, 200L);
        } else {
            p0VarK = this.f1385e.k(0, 200L);
            p0VarH = this.f1386f.h(8, 100L);
        }
        n.g gVar = new n.g();
        ArrayList<p0> arrayList = gVar.f28560a;
        arrayList.add(p0VarH);
        View view = p0VarH.f33948a.get();
        long duration = view != null ? view.animate().getDuration() : 0L;
        View view2 = p0VarK.f33948a.get();
        if (view2 != null) {
            view2.animate().setStartDelay(duration);
        }
        arrayList.add(p0VarK);
        gVar.b();
    }

    public final void u(View view) {
        androidx.appcompat.widget.w wrapper;
        ActionBarOverlayLayout actionBarOverlayLayout = (ActionBarOverlayLayout) view.findViewById(studio.scillarium.ottnavigator.R.id.decor_content_parent);
        this.f1383c = actionBarOverlayLayout;
        if (actionBarOverlayLayout != null) {
            actionBarOverlayLayout.setActionBarVisibilityCallback(this);
        }
        KeyEvent.Callback callbackFindViewById = view.findViewById(studio.scillarium.ottnavigator.R.id.action_bar);
        if (callbackFindViewById instanceof androidx.appcompat.widget.w) {
            wrapper = (androidx.appcompat.widget.w) callbackFindViewById;
        } else {
            if (!(callbackFindViewById instanceof Toolbar)) {
                throw new IllegalStateException("Can't make a decor toolbar out of ".concat(callbackFindViewById != null ? callbackFindViewById.getClass().getSimpleName() : "null"));
            }
            wrapper = ((Toolbar) callbackFindViewById).getWrapper();
        }
        this.f1385e = wrapper;
        this.f1386f = (ActionBarContextView) view.findViewById(studio.scillarium.ottnavigator.R.id.action_context_bar);
        ActionBarContainer actionBarContainer = (ActionBarContainer) view.findViewById(studio.scillarium.ottnavigator.R.id.action_bar_container);
        this.f1384d = actionBarContainer;
        androidx.appcompat.widget.w wVar = this.f1385e;
        if (wVar == null || this.f1386f == null || actionBarContainer == null) {
            throw new IllegalStateException(c0.class.getSimpleName().concat(" can only be used with a compatible window decor layout"));
        }
        this.f1381a = wVar.getContext();
        if ((this.f1385e.s() & 4) != 0) {
            this.f1388h = true;
        }
        Context context = this.f1381a;
        int i10 = context.getApplicationInfo().targetSdkVersion;
        this.f1385e.getClass();
        v(context.getResources().getBoolean(studio.scillarium.ottnavigator.R.bool.abc_action_bar_embed_tabs));
        TypedArray typedArrayObtainStyledAttributes = this.f1381a.obtainStyledAttributes(null, i.a.f24157a, studio.scillarium.ottnavigator.R.attr.actionBarStyle, 0);
        if (typedArrayObtainStyledAttributes.getBoolean(14, false)) {
            ActionBarOverlayLayout actionBarOverlayLayout2 = this.f1383c;
            if (!actionBarOverlayLayout2.f1721g) {
                throw new IllegalStateException("Action bar must be in overlay mode (Window.FEATURE_OVERLAY_ACTION_BAR) to enable hide on content scroll");
            }
            this.u = true;
            actionBarOverlayLayout2.setHideOnContentScrollEnabled(true);
        }
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(12, 0);
        if (dimensionPixelSize != 0) {
            ActionBarContainer actionBarContainer2 = this.f1384d;
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.d.k(actionBarContainer2, dimensionPixelSize);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void v(boolean z10) {
        if (z10) {
            this.f1384d.setTabContainer(null);
            this.f1385e.p();
        } else {
            this.f1385e.p();
            this.f1384d.setTabContainer(null);
        }
        this.f1385e.getClass();
        this.f1385e.n(false);
        this.f1383c.setHasNonEmbeddedTabs(false);
    }

    public final void w(boolean z10) {
        boolean z11 = this.f1395p;
        boolean z12 = this.f1396q;
        final c cVar = this.f1402x;
        View view = this.f1387g;
        if (!z12 && z11) {
            if (this.f1397r) {
                this.f1397r = false;
                n.g gVar = this.f1398s;
                if (gVar != null) {
                    gVar.a();
                }
                int i10 = this.f1393n;
                a aVar = this.f1400v;
                if (i10 != 0 || (!this.f1399t && !z10)) {
                    aVar.b();
                    return;
                }
                this.f1384d.setAlpha(1.0f);
                this.f1384d.setTransitioning(true);
                n.g gVar2 = new n.g();
                float f10 = -this.f1384d.getHeight();
                if (z10) {
                    int[] iArr = {0, 0};
                    this.f1384d.getLocationInWindow(iArr);
                    f10 -= iArr[1];
                }
                p0 p0VarA = i0.a(this.f1384d);
                p0VarA.e(f10);
                final View view2 = p0VarA.f33948a.get();
                if (view2 != null) {
                    view2.animate().setUpdateListener(cVar != null ? new ValueAnimator.AnimatorUpdateListener() { // from class: t0.o0
                        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                        public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                            ((View) androidx.appcompat.app.c0.this.f1384d.getParent()).invalidate();
                        }
                    } : null);
                }
                boolean z13 = gVar2.f28564e;
                ArrayList<p0> arrayList = gVar2.f28560a;
                if (!z13) {
                    arrayList.add(p0VarA);
                }
                if (this.f1394o && view != null) {
                    p0 p0VarA2 = i0.a(view);
                    p0VarA2.e(f10);
                    if (!gVar2.f28564e) {
                        arrayList.add(p0VarA2);
                    }
                }
                boolean z14 = gVar2.f28564e;
                if (!z14) {
                    gVar2.f28562c = f1379y;
                }
                if (!z14) {
                    gVar2.f28561b = 250L;
                }
                if (!z14) {
                    gVar2.f28563d = aVar;
                }
                this.f1398s = gVar2;
                gVar2.b();
                return;
            }
            return;
        }
        if (this.f1397r) {
            return;
        }
        this.f1397r = true;
        n.g gVar3 = this.f1398s;
        if (gVar3 != null) {
            gVar3.a();
        }
        this.f1384d.setVisibility(0);
        int i11 = this.f1393n;
        b bVar = this.f1401w;
        if (i11 == 0 && (this.f1399t || z10)) {
            this.f1384d.setTranslationY(0.0f);
            float f11 = -this.f1384d.getHeight();
            if (z10) {
                int[] iArr2 = {0, 0};
                this.f1384d.getLocationInWindow(iArr2);
                f11 -= iArr2[1];
            }
            this.f1384d.setTranslationY(f11);
            n.g gVar4 = new n.g();
            p0 p0VarA3 = i0.a(this.f1384d);
            p0VarA3.e(0.0f);
            final View view3 = p0VarA3.f33948a.get();
            if (view3 != null) {
                view3.animate().setUpdateListener(cVar != null ? new ValueAnimator.AnimatorUpdateListener() { // from class: t0.o0
                    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
                    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                        ((View) androidx.appcompat.app.c0.this.f1384d.getParent()).invalidate();
                    }
                } : null);
            }
            boolean z15 = gVar4.f28564e;
            ArrayList<p0> arrayList2 = gVar4.f28560a;
            if (!z15) {
                arrayList2.add(p0VarA3);
            }
            if (this.f1394o && view != null) {
                view.setTranslationY(f11);
                p0 p0VarA4 = i0.a(view);
                p0VarA4.e(0.0f);
                if (!gVar4.f28564e) {
                    arrayList2.add(p0VarA4);
                }
            }
            boolean z16 = gVar4.f28564e;
            if (!z16) {
                gVar4.f28562c = f1380z;
            }
            if (!z16) {
                gVar4.f28561b = 250L;
            }
            if (!z16) {
                gVar4.f28563d = bVar;
            }
            this.f1398s = gVar4;
            gVar4.b();
        } else {
            this.f1384d.setAlpha(1.0f);
            this.f1384d.setTranslationY(0.0f);
            if (this.f1394o && view != null) {
                view.setTranslationY(0.0f);
            }
            bVar.b();
        }
        ActionBarOverlayLayout actionBarOverlayLayout = this.f1383c;
        if (actionBarOverlayLayout != null) {
            WeakHashMap<View, p0> weakHashMap = i0.f33904a;
            i0.c.c(actionBarOverlayLayout);
        }
    }
}
