package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.os.Build;
import android.os.Handler;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.HeaderViewListAdapter;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.appcompat.widget.DropDownListView;
import androidx.appcompat.widget.MenuPopupWindow;
import androidx.appcompat.widget.g0;
import java.lang.reflect.Method;
import java.util.ArrayList;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class d extends k implements View.OnKeyListener, PopupWindow.OnDismissListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f1550b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f1551c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f1552d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f1553e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Handler f1554f;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public View f1561n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f1562o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1563p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1564q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f1565r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f1566s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f1567t;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f1568v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public m.a f1569w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ViewTreeObserver f1570x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public PopupWindow.OnDismissListener f1571y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f1572z;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f1555g = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f1556h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f1557i = new a();
    public final b j = new b();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final c f1558k = new c();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1559l = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1560m = 0;
    public boolean u = false;

    public class a implements ViewTreeObserver.OnGlobalLayoutListener {
        public a() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public final void onGlobalLayout() {
            d dVar = d.this;
            ArrayList arrayList = dVar.f1556h;
            if (!dVar.a() || arrayList.size() <= 0) {
                return;
            }
            int i10 = 0;
            if (((C0014d) arrayList.get(0)).f1576a.f2057y) {
                return;
            }
            View view = dVar.f1562o;
            if (view == null || !view.isShown()) {
                dVar.dismiss();
                return;
            }
            int size = arrayList.size();
            while (i10 < size) {
                Object obj = arrayList.get(i10);
                i10++;
                ((C0014d) obj).f1576a.show();
            }
        }
    }

    public class b implements View.OnAttachStateChangeListener {
        public b() {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewAttachedToWindow(View view) {
        }

        @Override // android.view.View.OnAttachStateChangeListener
        public final void onViewDetachedFromWindow(View view) {
            d dVar = d.this;
            ViewTreeObserver viewTreeObserver = dVar.f1570x;
            if (viewTreeObserver != null) {
                if (!viewTreeObserver.isAlive()) {
                    dVar.f1570x = view.getViewTreeObserver();
                }
                dVar.f1570x.removeGlobalOnLayoutListener(dVar.f1557i);
            }
            view.removeOnAttachStateChangeListener(this);
        }
    }

    public class c implements g0 {
        public c() {
        }

        @Override // androidx.appcompat.widget.g0
        public final void c(h hVar, j jVar) {
            d dVar = d.this;
            Handler handler = dVar.f1554f;
            handler.removeCallbacksAndMessages(null);
            ArrayList arrayList = dVar.f1556h;
            int size = arrayList.size();
            int i10 = 0;
            while (true) {
                if (i10 >= size) {
                    i10 = -1;
                    break;
                } else if (hVar == ((C0014d) arrayList.get(i10)).f1577b) {
                    break;
                } else {
                    i10++;
                }
            }
            if (i10 == -1) {
                return;
            }
            int i11 = i10 + 1;
            handler.postAtTime(new e(this, i11 < arrayList.size() ? (C0014d) arrayList.get(i11) : null, jVar, hVar), hVar, SystemClock.uptimeMillis() + 200);
        }

        @Override // androidx.appcompat.widget.g0
        public final void m(h hVar, MenuItem menuItem) {
            d.this.f1554f.removeCallbacksAndMessages(hVar);
        }
    }

    /* JADX INFO: renamed from: androidx.appcompat.view.menu.d$d, reason: collision with other inner class name */
    public static class C0014d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MenuPopupWindow f1576a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final h f1577b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f1578c;

        public C0014d(MenuPopupWindow menuPopupWindow, h hVar, int i10) {
            this.f1576a = menuPopupWindow;
            this.f1577b = hVar;
            this.f1578c = i10;
        }
    }

    public d(Context context, View view, int i10, boolean z10) {
        this.f1550b = context;
        this.f1561n = view;
        this.f1552d = i10;
        this.f1553e = z10;
        this.f1563p = view.getLayoutDirection() != 1 ? 1 : 0;
        Resources resources = context.getResources();
        this.f1551c = Math.max(resources.getDisplayMetrics().widthPixels / 2, resources.getDimensionPixelSize(R.dimen.abc_config_prefDialogWidth));
        this.f1554f = new Handler();
    }

    @Override // androidx.appcompat.view.menu.p
    public final boolean a() {
        ArrayList arrayList = this.f1556h;
        return arrayList.size() > 0 && ((C0014d) arrayList.get(0)).f1576a.f2058z.isShowing();
    }

    @Override // androidx.appcompat.view.menu.m
    public final void b(h hVar, boolean z10) {
        ArrayList arrayList = this.f1556h;
        int size = arrayList.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                i10 = -1;
                break;
            } else if (hVar == ((C0014d) arrayList.get(i10)).f1577b) {
                break;
            } else {
                i10++;
            }
        }
        if (i10 < 0) {
            return;
        }
        int i11 = i10 + 1;
        if (i11 < arrayList.size()) {
            ((C0014d) arrayList.get(i11)).f1577b.c(false);
        }
        C0014d c0014d = (C0014d) arrayList.remove(i10);
        h hVar2 = c0014d.f1577b;
        MenuPopupWindow menuPopupWindow = c0014d.f1576a;
        androidx.appcompat.widget.k kVar = menuPopupWindow.f2058z;
        hVar2.r(this);
        if (this.f1572z) {
            if (Build.VERSION.SDK_INT >= 23) {
                MenuPopupWindow.a.b(kVar, null);
            }
            kVar.setAnimationStyle(0);
        }
        menuPopupWindow.dismiss();
        int size2 = arrayList.size();
        if (size2 > 0) {
            this.f1563p = ((C0014d) arrayList.get(size2 - 1)).f1578c;
        } else {
            this.f1563p = this.f1561n.getLayoutDirection() == 1 ? 0 : 1;
        }
        if (size2 != 0) {
            if (z10) {
                ((C0014d) arrayList.get(0)).f1577b.c(false);
                return;
            }
            return;
        }
        dismiss();
        m.a aVar = this.f1569w;
        if (aVar != null) {
            aVar.b(hVar, true);
        }
        ViewTreeObserver viewTreeObserver = this.f1570x;
        if (viewTreeObserver != null) {
            if (viewTreeObserver.isAlive()) {
                this.f1570x.removeGlobalOnLayoutListener(this.f1557i);
            }
            this.f1570x = null;
        }
        this.f1562o.removeOnAttachStateChangeListener(this.j);
        this.f1571y.onDismiss();
    }

    @Override // androidx.appcompat.view.menu.m
    public final void c(m.a aVar) {
        this.f1569w = aVar;
    }

    @Override // androidx.appcompat.view.menu.p
    public final void dismiss() {
        ArrayList arrayList = this.f1556h;
        int size = arrayList.size();
        if (size > 0) {
            C0014d[] c0014dArr = (C0014d[]) arrayList.toArray(new C0014d[size]);
            for (int i10 = size - 1; i10 >= 0; i10--) {
                C0014d c0014d = c0014dArr[i10];
                if (c0014d.f1576a.f2058z.isShowing()) {
                    c0014d.f1576a.dismiss();
                }
            }
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final void e() {
        ArrayList arrayList = this.f1556h;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            ListAdapter adapter = ((C0014d) obj).f1576a.f2037c.getAdapter();
            if (adapter instanceof HeaderViewListAdapter) {
                adapter = ((HeaderViewListAdapter) adapter).getWrappedAdapter();
            }
            ((g) adapter).notifyDataSetChanged();
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean f(s sVar) {
        ArrayList arrayList = this.f1556h;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            C0014d c0014d = (C0014d) obj;
            if (sVar == c0014d.f1577b) {
                c0014d.f1576a.f2037c.requestFocus();
                return true;
            }
        }
        if (!sVar.hasVisibleItems()) {
            return false;
        }
        j(sVar);
        m.a aVar = this.f1569w;
        if (aVar != null) {
            aVar.c(sVar);
        }
        return true;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean h() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void j(h hVar) {
        hVar.b(this, this.f1550b);
        if (a()) {
            t(hVar);
        } else {
            this.f1555g.add(hVar);
        }
    }

    @Override // androidx.appcompat.view.menu.k
    public final void l(View view) {
        if (this.f1561n != view) {
            this.f1561n = view;
            this.f1560m = Gravity.getAbsoluteGravity(this.f1559l, view.getLayoutDirection());
        }
    }

    @Override // androidx.appcompat.view.menu.k
    public final void m(boolean z10) {
        this.u = z10;
    }

    @Override // androidx.appcompat.view.menu.p
    public final ListView n() {
        ArrayList arrayList = this.f1556h;
        if (arrayList.isEmpty()) {
            return null;
        }
        return ((C0014d) a9.b.b(1, arrayList)).f1576a.f2037c;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void o(int i10) {
        if (this.f1559l != i10) {
            this.f1559l = i10;
            this.f1560m = Gravity.getAbsoluteGravity(i10, this.f1561n.getLayoutDirection());
        }
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public final void onDismiss() {
        C0014d c0014d;
        ArrayList arrayList = this.f1556h;
        int size = arrayList.size();
        int i10 = 0;
        while (true) {
            if (i10 >= size) {
                c0014d = null;
                break;
            }
            c0014d = (C0014d) arrayList.get(i10);
            if (!c0014d.f1576a.f2058z.isShowing()) {
                break;
            } else {
                i10++;
            }
        }
        if (c0014d != null) {
            c0014d.f1577b.c(false);
        }
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i10, KeyEvent keyEvent) {
        if (keyEvent.getAction() != 1 || i10 != 82) {
            return false;
        }
        dismiss();
        return true;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void p(int i10) {
        this.f1564q = true;
        this.f1566s = i10;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void q(PopupWindow.OnDismissListener onDismissListener) {
        this.f1571y = onDismissListener;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void r(boolean z10) {
        this.f1568v = z10;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void s(int i10) {
        this.f1565r = true;
        this.f1567t = i10;
    }

    @Override // androidx.appcompat.view.menu.p
    public final void show() {
        if (a()) {
            return;
        }
        ArrayList arrayList = this.f1555g;
        int size = arrayList.size();
        int i10 = 0;
        while (i10 < size) {
            Object obj = arrayList.get(i10);
            i10++;
            t((h) obj);
        }
        arrayList.clear();
        View view = this.f1561n;
        this.f1562o = view;
        if (view != null) {
            boolean z10 = this.f1570x == null;
            ViewTreeObserver viewTreeObserver = view.getViewTreeObserver();
            this.f1570x = viewTreeObserver;
            if (z10) {
                viewTreeObserver.addOnGlobalLayoutListener(this.f1557i);
            }
            this.f1562o.addOnAttachStateChangeListener(this.j);
        }
    }

    /* JADX WARN: Code duplicated, block: B:70:0x015b  */
    /* JADX WARN: Code duplicated, block: B:72:0x015e  */
    public final void t(h hVar) {
        boolean z10;
        char c10;
        View childAt;
        C0014d c0014d;
        int i10;
        int i11;
        int i12;
        int width;
        MenuItem item;
        g gVar;
        int headersCount;
        int firstVisiblePosition;
        Context context = this.f1550b;
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        g gVar2 = new g(hVar, layoutInflaterFrom, this.f1553e, R.layout.abc_cascading_menu_item_layout);
        if (!a() && this.u) {
            gVar2.f1593c = true;
        } else if (a()) {
            int size = hVar.f1603f.size();
            int i13 = 0;
            while (true) {
                if (i13 >= size) {
                    z10 = false;
                    break;
                }
                MenuItem item2 = hVar.getItem(i13);
                if (item2.isVisible() && item2.getIcon() != null) {
                    z10 = true;
                    break;
                }
                i13++;
            }
            gVar2.f1593c = z10;
        }
        int iK = k.k(gVar2, context, this.f1551c);
        MenuPopupWindow menuPopupWindow = new MenuPopupWindow(context, null, this.f1552d, 0);
        menuPopupWindow.D = this.f1558k;
        menuPopupWindow.f2049p = this;
        androidx.appcompat.widget.k kVar = menuPopupWindow.f2058z;
        kVar.setOnDismissListener(this);
        menuPopupWindow.f2048o = this.f1561n;
        menuPopupWindow.f2045l = this.f1560m;
        menuPopupWindow.f2057y = true;
        kVar.setFocusable(true);
        kVar.setInputMethodMode(2);
        menuPopupWindow.l(gVar2);
        menuPopupWindow.q(iK);
        menuPopupWindow.f2045l = this.f1560m;
        ArrayList arrayList = this.f1556h;
        if (arrayList.size() > 0) {
            c0014d = (C0014d) a9.b.b(1, arrayList);
            h hVar2 = c0014d.f1577b;
            int size2 = hVar2.f1603f.size();
            int i14 = 0;
            while (true) {
                if (i14 >= size2) {
                    item = null;
                    break;
                }
                item = hVar2.getItem(i14);
                if (item.hasSubMenu() && hVar == item.getSubMenu()) {
                    break;
                } else {
                    i14++;
                }
            }
            if (item == null) {
                childAt = null;
                c10 = 0;
            } else {
                DropDownListView dropDownListView = c0014d.f1576a.f2037c;
                ListAdapter adapter = dropDownListView.getAdapter();
                if (adapter instanceof HeaderViewListAdapter) {
                    HeaderViewListAdapter headerViewListAdapter = (HeaderViewListAdapter) adapter;
                    headersCount = headerViewListAdapter.getHeadersCount();
                    gVar = (g) headerViewListAdapter.getWrappedAdapter();
                } else {
                    gVar = (g) adapter;
                    headersCount = 0;
                }
                int count = gVar.getCount();
                int i15 = 0;
                c10 = 0;
                while (true) {
                    if (i15 >= count) {
                        i15 = -1;
                        break;
                    } else if (item == gVar.getItem(i15)) {
                        break;
                    } else {
                        i15++;
                    }
                }
                childAt = (i15 != -1 && (firstVisiblePosition = (i15 + headersCount) - dropDownListView.getFirstVisiblePosition()) >= 0 && firstVisiblePosition < dropDownListView.getChildCount()) ? dropDownListView.getChildAt(firstVisiblePosition) : null;
            }
        } else {
            c10 = 0;
            childAt = null;
            c0014d = null;
        }
        if (childAt != null) {
            if (Build.VERSION.SDK_INT <= 28) {
                Method method = MenuPopupWindow.E;
                if (method != null) {
                    try {
                        Object[] objArr = new Object[1];
                        objArr[c10] = Boolean.FALSE;
                        method.invoke(kVar, objArr);
                    } catch (Exception unused) {
                        Log.i("MenuPopupWindow", "Could not invoke setTouchModal() on PopupWindow. Oh well.");
                    }
                }
            } else {
                MenuPopupWindow.b.a(kVar, false);
            }
            int i16 = Build.VERSION.SDK_INT;
            if (i16 >= 23) {
                MenuPopupWindow.a.a(kVar, null);
            }
            DropDownListView dropDownListView2 = ((C0014d) a9.b.b(1, arrayList)).f1576a.f2037c;
            int[] iArr = new int[2];
            dropDownListView2.getLocationOnScreen(iArr);
            Rect rect = new Rect();
            this.f1562o.getWindowVisibleDisplayFrame(rect);
            if (this.f1563p == 1) {
                if (dropDownListView2.getWidth() + iArr[0] + iK > rect.right) {
                    i10 = 0;
                } else {
                    i10 = 1;
                }
            } else if (iArr[0] - iK < 0) {
                i10 = 1;
            } else {
                i10 = 0;
            }
            boolean z11 = i10 == 1;
            this.f1563p = i10;
            if (i16 >= 26) {
                menuPopupWindow.f2048o = childAt;
                i11 = 0;
                i12 = 0;
            } else {
                int[] iArr2 = new int[2];
                this.f1561n.getLocationOnScreen(iArr2);
                int[] iArr3 = new int[2];
                childAt.getLocationOnScreen(iArr3);
                if ((this.f1560m & 7) == 5) {
                    iArr2[0] = this.f1561n.getWidth() + iArr2[0];
                    iArr3[0] = childAt.getWidth() + iArr3[0];
                }
                int i17 = iArr3[0] - iArr2[0];
                i11 = iArr3[1] - iArr2[1];
                i12 = i17;
            }
            if ((this.f1560m & 5) != 5) {
                width = z11 ? i12 + childAt.getWidth() : i12 - iK;
            } else if (z11) {
                width = i12 + iK;
            } else {
                iK = childAt.getWidth();
            }
            menuPopupWindow.f2040f = width;
            menuPopupWindow.f2044k = true;
            menuPopupWindow.j = true;
            menuPopupWindow.h(i11);
        } else {
            if (this.f1564q) {
                menuPopupWindow.f2040f = this.f1566s;
            }
            if (this.f1565r) {
                menuPopupWindow.h(this.f1567t);
            }
            Rect rect2 = this.f1648a;
            menuPopupWindow.f2056x = rect2 != null ? new Rect(rect2) : null;
        }
        arrayList.add(new C0014d(menuPopupWindow, hVar, this.f1563p));
        menuPopupWindow.show();
        DropDownListView dropDownListView3 = menuPopupWindow.f2037c;
        dropDownListView3.setOnKeyListener(this);
        if (c0014d == null && this.f1568v && hVar.f1609m != null) {
            FrameLayout frameLayout = (FrameLayout) layoutInflaterFrom.inflate(R.layout.abc_popup_menu_header_item_layout, (ViewGroup) dropDownListView3, false);
            TextView textView = (TextView) frameLayout.findViewById(android.R.id.title);
            frameLayout.setEnabled(false);
            textView.setText(hVar.f1609m);
            dropDownListView3.addHeaderView(frameLayout, null, false);
            menuPopupWindow.show();
        }
    }
}
