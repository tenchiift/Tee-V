package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.util.SparseBooleanArray;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.view.menu.ActionMenuItemView;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class ActionMenuPresenter extends androidx.appcompat.view.menu.b {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public OverflowMenuButton f1742i;
    public Drawable j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f1743k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1744l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1745m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1746n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f1747o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1748p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1749q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SparseBooleanArray f1750r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public d f1751s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public a f1752t;
    public c u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public b f1753v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final e f1754w;

    public class OverflowMenuButton extends AppCompatImageView implements ActionMenuView.a {

        public class a extends d0 {
            public a(View view) {
                super(view);
            }

            @Override // androidx.appcompat.widget.d0
            public final androidx.appcompat.view.menu.p b() {
                d dVar = ActionMenuPresenter.this.f1751s;
                if (dVar == null) {
                    return null;
                }
                return dVar.a();
            }

            @Override // androidx.appcompat.widget.d0
            public final boolean c() {
                ActionMenuPresenter.this.l();
                return true;
            }

            @Override // androidx.appcompat.widget.d0
            public final boolean d() {
                ActionMenuPresenter actionMenuPresenter = ActionMenuPresenter.this;
                if (actionMenuPresenter.u != null) {
                    return false;
                }
                actionMenuPresenter.j();
                return true;
            }
        }

        public OverflowMenuButton(Context context) {
            super(context, null, R.attr.actionOverflowButtonStyle);
            setClickable(true);
            setFocusable(true);
            setVisibility(0);
            setEnabled(true);
            w0.a(this, getContentDescription());
            setOnTouchListener(new a(this));
        }

        @Override // androidx.appcompat.widget.ActionMenuView.a
        public final boolean a() {
            return false;
        }

        @Override // androidx.appcompat.widget.ActionMenuView.a
        public final boolean b() {
            return false;
        }

        @Override // android.view.View
        public final boolean performClick() {
            if (super.performClick()) {
                return true;
            }
            playSoundEffect(0);
            ActionMenuPresenter.this.l();
            return true;
        }

        @Override // android.widget.ImageView
        public final boolean setFrame(int i10, int i11, int i12, int i13) {
            boolean frame = super.setFrame(i10, i11, i12, i13);
            Drawable drawable = getDrawable();
            Drawable background = getBackground();
            if (drawable != null && background != null) {
                int width = getWidth();
                int height = getHeight();
                int iMax = Math.max(width, height) / 2;
                int paddingLeft = (width + (getPaddingLeft() - getPaddingRight())) / 2;
                int paddingTop = (height + (getPaddingTop() - getPaddingBottom())) / 2;
                background.setHotspotBounds(paddingLeft - iMax, paddingTop - iMax, paddingLeft + iMax, paddingTop + iMax);
            }
            return frame;
        }
    }

    public class a extends androidx.appcompat.view.menu.l {
        public a(Context context, androidx.appcompat.view.menu.s sVar, View view) {
            super(context, sVar, view, false, R.attr.actionOverflowMenuStyle, 0);
            if ((sVar.A.f1644x & 32) != 32) {
                View view2 = ActionMenuPresenter.this.f1742i;
                this.f1653e = view2 == null ? (View) ActionMenuPresenter.this.f1546h : view2;
            }
            e eVar = ActionMenuPresenter.this.f1754w;
            this.f1656h = eVar;
            androidx.appcompat.view.menu.k kVar = this.f1657i;
            if (kVar != null) {
                kVar.c(eVar);
            }
        }

        @Override // androidx.appcompat.view.menu.l
        public final void c() {
            ActionMenuPresenter actionMenuPresenter = ActionMenuPresenter.this;
            actionMenuPresenter.f1752t = null;
            actionMenuPresenter.getClass();
            super.c();
        }
    }

    public class b extends ActionMenuItemView.b {
        public b() {
        }
    }

    public class c implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d f1758a;

        public c(d dVar) {
            this.f1758a = dVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            androidx.appcompat.view.menu.h.a aVar;
            ActionMenuPresenter actionMenuPresenter = ActionMenuPresenter.this;
            androidx.appcompat.view.menu.h hVar = actionMenuPresenter.f1541c;
            if (hVar != null && (aVar = hVar.f1602e) != null) {
                aVar.b(hVar);
            }
            View view = (View) actionMenuPresenter.f1546h;
            if (view != null && view.getWindowToken() != null) {
                d dVar = this.f1758a;
                if (dVar.b()) {
                    actionMenuPresenter.f1751s = dVar;
                } else if (dVar.f1653e != null) {
                    dVar.d(0, 0, false, false);
                    actionMenuPresenter.f1751s = dVar;
                }
            }
            actionMenuPresenter.u = null;
        }
    }

    public class d extends androidx.appcompat.view.menu.l {
        public d(Context context, androidx.appcompat.view.menu.h hVar, View view) {
            super(context, hVar, view, true, R.attr.actionOverflowMenuStyle, 0);
            this.f1654f = 8388613;
            e eVar = ActionMenuPresenter.this.f1754w;
            this.f1656h = eVar;
            androidx.appcompat.view.menu.k kVar = this.f1657i;
            if (kVar != null) {
                kVar.c(eVar);
            }
        }

        @Override // androidx.appcompat.view.menu.l
        public final void c() {
            ActionMenuPresenter actionMenuPresenter = ActionMenuPresenter.this;
            androidx.appcompat.view.menu.h hVar = actionMenuPresenter.f1541c;
            if (hVar != null) {
                hVar.c(true);
            }
            actionMenuPresenter.f1751s = null;
            super.c();
        }
    }

    public class e implements androidx.appcompat.view.menu.m.a {
        public e() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
            if (hVar instanceof androidx.appcompat.view.menu.s) {
                ((androidx.appcompat.view.menu.s) hVar).f1682z.k().c(false);
            }
            androidx.appcompat.view.menu.m.a aVar = ActionMenuPresenter.this.f1543e;
            if (aVar != null) {
                aVar.b(hVar, z10);
            }
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final boolean c(androidx.appcompat.view.menu.h hVar) {
            ActionMenuPresenter actionMenuPresenter = ActionMenuPresenter.this;
            if (hVar == actionMenuPresenter.f1541c) {
                return false;
            }
            ((androidx.appcompat.view.menu.s) hVar).A.getClass();
            actionMenuPresenter.getClass();
            androidx.appcompat.view.menu.m.a aVar = actionMenuPresenter.f1543e;
            if (aVar != null) {
                return aVar.c(hVar);
            }
            return false;
        }
    }

    public ActionMenuPresenter(Context context) {
        this.f1539a = context;
        this.f1542d = LayoutInflater.from(context);
        this.f1544f = R.layout.abc_action_menu_layout;
        this.f1545g = R.layout.abc_action_menu_item_layout;
        this.f1750r = new SparseBooleanArray();
        this.f1754w = new e();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final View a(androidx.appcompat.view.menu.j jVar, View view, ViewGroup viewGroup) {
        View actionView = jVar.getActionView();
        if (actionView == null || jVar.e()) {
            androidx.appcompat.view.menu.n.a aVar = view instanceof androidx.appcompat.view.menu.n.a ? (androidx.appcompat.view.menu.n.a) view : (androidx.appcompat.view.menu.n.a) this.f1542d.inflate(this.f1545g, viewGroup, false);
            aVar.c(jVar);
            ActionMenuItemView actionMenuItemView = (ActionMenuItemView) aVar;
            actionMenuItemView.setItemInvoker((ActionMenuView) this.f1546h);
            if (this.f1753v == null) {
                this.f1753v = new b();
            }
            actionMenuItemView.setPopupCallback(this.f1753v);
            actionView = (View) aVar;
        }
        actionView.setVisibility(jVar.C ? 8 : 0);
        ViewGroup.LayoutParams layoutParams = actionView.getLayoutParams();
        ((ActionMenuView) viewGroup).getClass();
        if (!(layoutParams instanceof ActionMenuView.c)) {
            actionView.setLayoutParams(ActionMenuView.k(layoutParams));
        }
        return actionView;
    }

    @Override // androidx.appcompat.view.menu.m
    public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
        j();
        a aVar = this.f1752t;
        if (aVar != null && aVar.b()) {
            aVar.f1657i.dismiss();
        }
        androidx.appcompat.view.menu.m.a aVar2 = this.f1543e;
        if (aVar2 != null) {
            aVar2.b(hVar, z10);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.appcompat.view.menu.m
    public final void e() {
        int i10;
        ViewGroup viewGroup = (ViewGroup) this.f1546h;
        ArrayList<androidx.appcompat.view.menu.j> arrayList = null;
        boolean z10 = false;
        if (viewGroup != null) {
            androidx.appcompat.view.menu.h hVar = this.f1541c;
            if (hVar != null) {
                hVar.i();
                ArrayList<androidx.appcompat.view.menu.j> arrayListL = this.f1541c.l();
                int size = arrayListL.size();
                i10 = 0;
                for (int i11 = 0; i11 < size; i11++) {
                    androidx.appcompat.view.menu.j jVar = arrayListL.get(i11);
                    if ((jVar.f1644x & 32) == 32) {
                        View childAt = viewGroup.getChildAt(i10);
                        androidx.appcompat.view.menu.j itemData = childAt instanceof androidx.appcompat.view.menu.n.a ? ((androidx.appcompat.view.menu.n.a) childAt).getItemData() : null;
                        View viewA = a(jVar, childAt, viewGroup);
                        if (jVar != itemData) {
                            viewA.setPressed(false);
                            viewA.jumpDrawablesToCurrentState();
                        }
                        if (viewA != childAt) {
                            ViewGroup viewGroup2 = (ViewGroup) viewA.getParent();
                            if (viewGroup2 != null) {
                                viewGroup2.removeView(viewA);
                            }
                            ((ViewGroup) this.f1546h).addView(viewA, i10);
                        }
                        i10++;
                    }
                }
            } else {
                i10 = 0;
            }
            while (i10 < viewGroup.getChildCount()) {
                if (viewGroup.getChildAt(i10) == this.f1742i) {
                    i10++;
                } else {
                    viewGroup.removeViewAt(i10);
                }
            }
        }
        ((View) this.f1546h).requestLayout();
        androidx.appcompat.view.menu.h hVar2 = this.f1541c;
        if (hVar2 != null) {
            hVar2.i();
            ArrayList<androidx.appcompat.view.menu.j> arrayList2 = hVar2.f1606i;
            int size2 = arrayList2.size();
            for (int i12 = 0; i12 < size2; i12++) {
                t0.b bVar = arrayList2.get(i12).A;
            }
        }
        androidx.appcompat.view.menu.h hVar3 = this.f1541c;
        if (hVar3 != null) {
            hVar3.i();
            arrayList = hVar3.j;
        }
        if (this.f1744l && arrayList != null) {
            int size3 = arrayList.size();
            if (size3 == 1) {
                z10 = !arrayList.get(0).C;
            } else if (size3 > 0) {
                z10 = true;
            }
        }
        if (z10) {
            if (this.f1742i == null) {
                this.f1742i = new OverflowMenuButton(this.f1539a);
            }
            ViewGroup viewGroup3 = (ViewGroup) this.f1742i.getParent();
            if (viewGroup3 != this.f1546h) {
                if (viewGroup3 != null) {
                    viewGroup3.removeView(this.f1742i);
                }
                ActionMenuView actionMenuView = (ActionMenuView) this.f1546h;
                OverflowMenuButton overflowMenuButton = this.f1742i;
                actionMenuView.getClass();
                ActionMenuView.c cVarJ = ActionMenuView.j();
                cVarJ.f1772a = true;
                actionMenuView.addView(overflowMenuButton, cVarJ);
            }
        } else {
            OverflowMenuButton overflowMenuButton2 = this.f1742i;
            if (overflowMenuButton2 != null) {
                Object parent = overflowMenuButton2.getParent();
                Object obj = this.f1546h;
                if (parent == obj) {
                    ((ViewGroup) obj).removeView(this.f1742i);
                }
            }
        }
        ((ActionMenuView) this.f1546h).setOverflowReserved(this.f1744l);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.appcompat.view.menu.m
    public final boolean f(androidx.appcompat.view.menu.s sVar) {
        boolean z10;
        if (sVar.hasVisibleItems()) {
            androidx.appcompat.view.menu.s sVar2 = sVar;
            while (true) {
                androidx.appcompat.view.menu.h hVar = sVar2.f1682z;
                if (hVar == this.f1541c) {
                    break;
                }
                sVar2 = (androidx.appcompat.view.menu.s) hVar;
            }
            androidx.appcompat.view.menu.j jVar = sVar2.A;
            ViewGroup viewGroup = (ViewGroup) this.f1546h;
            View view = null;
            view = null;
            if (viewGroup != null) {
                int childCount = viewGroup.getChildCount();
                for (int i10 = 0; i10 < childCount; i10++) {
                    View childAt = viewGroup.getChildAt(i10);
                    if ((childAt instanceof androidx.appcompat.view.menu.n.a) && ((androidx.appcompat.view.menu.n.a) childAt).getItemData() == jVar) {
                        view = childAt;
                        break;
                    }
                }
            }
            if (view != null) {
                sVar.A.getClass();
                int size = sVar.f1603f.size();
                int i11 = 0;
                while (true) {
                    if (i11 >= size) {
                        z10 = false;
                        break;
                    }
                    MenuItem item = sVar.getItem(i11);
                    if (item.isVisible() && item.getIcon() != null) {
                        z10 = true;
                        break;
                    }
                    i11++;
                }
                a aVar = new a(this.f1540b, sVar, view);
                this.f1752t = aVar;
                aVar.f1655g = z10;
                androidx.appcompat.view.menu.k kVar = aVar.f1657i;
                if (kVar != null) {
                    kVar.m(z10);
                }
                a aVar2 = this.f1752t;
                if (!aVar2.b()) {
                    if (aVar2.f1653e == null) {
                        throw new IllegalStateException("MenuPopupHelper cannot be used without an anchor");
                    }
                    aVar2.d(0, 0, false, false);
                }
                androidx.appcompat.view.menu.m.a aVar3 = this.f1543e;
                if (aVar3 != null) {
                    aVar3.c(sVar);
                }
                return true;
            }
        }
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean h() {
        ArrayList<androidx.appcompat.view.menu.j> arrayListL;
        int size;
        int i10;
        boolean z10;
        ActionMenuPresenter actionMenuPresenter = this;
        androidx.appcompat.view.menu.h hVar = actionMenuPresenter.f1541c;
        if (hVar != null) {
            arrayListL = hVar.l();
            size = arrayListL.size();
        } else {
            arrayListL = null;
            size = 0;
        }
        int i11 = actionMenuPresenter.f1748p;
        int i12 = actionMenuPresenter.f1747o;
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        ViewGroup viewGroup = (ViewGroup) actionMenuPresenter.f1546h;
        int i13 = 0;
        boolean z11 = false;
        int i14 = 0;
        int i15 = 0;
        while (true) {
            i10 = 2;
            z10 = true;
            if (i13 >= size) {
                break;
            }
            androidx.appcompat.view.menu.j jVar = arrayListL.get(i13);
            int i16 = jVar.f1645y;
            if ((i16 & 2) == 2) {
                i14++;
            } else if ((i16 & 1) == 1) {
                i15++;
            } else {
                z11 = true;
            }
            if (actionMenuPresenter.f1749q && jVar.C) {
                i11 = 0;
            }
            i13++;
        }
        if (actionMenuPresenter.f1744l && (z11 || i15 + i14 > i11)) {
            i11--;
        }
        int i17 = i11 - i14;
        SparseBooleanArray sparseBooleanArray = actionMenuPresenter.f1750r;
        sparseBooleanArray.clear();
        int i18 = 0;
        int i19 = 0;
        while (i18 < size) {
            androidx.appcompat.view.menu.j jVar2 = arrayListL.get(i18);
            int i20 = jVar2.f1645y;
            boolean z12 = (i20 & 2) == i10;
            int i21 = jVar2.f1624b;
            if (z12) {
                View viewA = actionMenuPresenter.a(jVar2, null, viewGroup);
                viewA.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                int measuredWidth = viewA.getMeasuredWidth();
                i12 -= measuredWidth;
                if (i19 == 0) {
                    i19 = measuredWidth;
                }
                if (i21 != 0) {
                    sparseBooleanArray.put(i21, z10);
                }
                jVar2.f(z10);
            } else {
                if ((i20 & 1) == z10) {
                    boolean z13 = sparseBooleanArray.get(i21);
                    boolean z14 = (i17 > 0 || z13) && i12 > 0;
                    if (z14) {
                        View viewA2 = actionMenuPresenter.a(jVar2, null, viewGroup);
                        viewA2.measure(iMakeMeasureSpec, iMakeMeasureSpec);
                        int measuredWidth2 = viewA2.getMeasuredWidth();
                        i12 -= measuredWidth2;
                        if (i19 == 0) {
                            i19 = measuredWidth2;
                        }
                        z14 &= i12 + i19 > 0;
                    }
                    if (z14 && i21 != 0) {
                        sparseBooleanArray.put(i21, true);
                    } else if (z13) {
                        sparseBooleanArray.put(i21, false);
                        for (int i22 = 0; i22 < i18; i22++) {
                            androidx.appcompat.view.menu.j jVar3 = arrayListL.get(i22);
                            if (jVar3.f1624b == i21) {
                                if ((jVar3.f1644x & 32) == 32) {
                                    i17++;
                                }
                                jVar3.f(false);
                            }
                        }
                    }
                    if (z14) {
                        i17--;
                    }
                    jVar2.f(z14);
                } else {
                    jVar2.f(false);
                }
                i18++;
                i10 = 2;
                actionMenuPresenter = this;
                z10 = true;
            }
            i18++;
            i10 = 2;
            actionMenuPresenter = this;
            z10 = true;
        }
        return true;
    }

    @Override // androidx.appcompat.view.menu.m
    public final void i(Context context, androidx.appcompat.view.menu.h hVar) {
        this.f1540b = context;
        LayoutInflater.from(context);
        this.f1541c = hVar;
        Resources resources = context.getResources();
        if (!this.f1745m) {
            this.f1744l = true;
        }
        int i10 = 2;
        this.f1746n = context.getResources().getDisplayMetrics().widthPixels / 2;
        Configuration configuration = context.getResources().getConfiguration();
        int i11 = configuration.screenWidthDp;
        int i12 = configuration.screenHeightDp;
        if (configuration.smallestScreenWidthDp > 600 || i11 > 600 || ((i11 > 960 && i12 > 720) || (i11 > 720 && i12 > 960))) {
            i10 = 5;
        } else if (i11 >= 500 || ((i11 > 640 && i12 > 480) || (i11 > 480 && i12 > 640))) {
            i10 = 4;
        } else if (i11 >= 360) {
            i10 = 3;
        }
        this.f1748p = i10;
        int measuredWidth = this.f1746n;
        if (this.f1744l) {
            if (this.f1742i == null) {
                OverflowMenuButton overflowMenuButton = new OverflowMenuButton(this.f1539a);
                this.f1742i = overflowMenuButton;
                if (this.f1743k) {
                    overflowMenuButton.setImageDrawable(this.j);
                    this.j = null;
                    this.f1743k = false;
                }
                int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
                this.f1742i.measure(iMakeMeasureSpec, iMakeMeasureSpec);
            }
            measuredWidth -= this.f1742i.getMeasuredWidth();
        } else {
            this.f1742i = null;
        }
        this.f1747o = measuredWidth;
        float f10 = resources.getDisplayMetrics().density;
    }

    public final boolean j() {
        Object obj;
        c cVar = this.u;
        if (cVar != null && (obj = this.f1546h) != null) {
            ((View) obj).removeCallbacks(cVar);
            this.u = null;
            return true;
        }
        d dVar = this.f1751s;
        if (dVar == null) {
            return false;
        }
        if (dVar.b()) {
            dVar.f1657i.dismiss();
        }
        return true;
    }

    public final boolean k() {
        d dVar = this.f1751s;
        return dVar != null && dVar.b();
    }

    public final boolean l() {
        androidx.appcompat.view.menu.h hVar;
        if (!this.f1744l || k() || (hVar = this.f1541c) == null || this.f1546h == null || this.u != null) {
            return false;
        }
        hVar.i();
        if (hVar.j.isEmpty()) {
            return false;
        }
        c cVar = new c(new d(this.f1540b, this.f1541c, this.f1742i));
        this.u = cVar;
        ((View) this.f1546h).post(cVar);
        return true;
    }
}
