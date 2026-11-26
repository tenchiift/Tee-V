package androidx.appcompat.view.menu;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Rect;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.ListView;
import android.widget.PopupWindow;
import android.widget.TextView;
import androidx.appcompat.widget.DropDownListView;
import androidx.appcompat.widget.MenuPopupWindow;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class q extends k implements PopupWindow.OnDismissListener, View.OnKeyListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Context f1661b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h f1662c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final g f1663d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f1664e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f1665f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f1666g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MenuPopupWindow f1667h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PopupWindow.OnDismissListener f1669k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public View f1670l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f1671m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public m.a f1672n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ViewTreeObserver f1673o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f1674p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1675q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f1676r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f1678t;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f1668i = new a();
    public final b j = new b();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f1677s = 0;

    public class a implements ViewTreeObserver.OnGlobalLayoutListener {
        public a() {
        }

        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
        public final void onGlobalLayout() {
            q qVar = q.this;
            MenuPopupWindow menuPopupWindow = qVar.f1667h;
            if (!qVar.a() || menuPopupWindow.f2057y) {
                return;
            }
            View view = qVar.f1671m;
            if (view == null || !view.isShown()) {
                qVar.dismiss();
            } else {
                menuPopupWindow.show();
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
            q qVar = q.this;
            ViewTreeObserver viewTreeObserver = qVar.f1673o;
            if (viewTreeObserver != null) {
                if (!viewTreeObserver.isAlive()) {
                    qVar.f1673o = view.getViewTreeObserver();
                }
                qVar.f1673o.removeGlobalOnLayoutListener(qVar.f1668i);
            }
            view.removeOnAttachStateChangeListener(this);
        }
    }

    public q(Context context, h hVar, View view, int i10, boolean z10) {
        this.f1661b = context;
        this.f1662c = hVar;
        this.f1664e = z10;
        this.f1663d = new g(hVar, LayoutInflater.from(context), z10, R.layout.abc_popup_menu_item_layout);
        this.f1666g = i10;
        Resources resources = context.getResources();
        this.f1665f = Math.max(resources.getDisplayMetrics().widthPixels / 2, resources.getDimensionPixelSize(R.dimen.abc_config_prefDialogWidth));
        this.f1670l = view;
        this.f1667h = new MenuPopupWindow(context, null, i10, 0);
        hVar.b(this, context);
    }

    @Override // androidx.appcompat.view.menu.p
    public final boolean a() {
        return !this.f1674p && this.f1667h.f2058z.isShowing();
    }

    @Override // androidx.appcompat.view.menu.m
    public final void b(h hVar, boolean z10) {
        if (hVar != this.f1662c) {
            return;
        }
        dismiss();
        m.a aVar = this.f1672n;
        if (aVar != null) {
            aVar.b(hVar, z10);
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final void c(m.a aVar) {
        this.f1672n = aVar;
    }

    @Override // androidx.appcompat.view.menu.p
    public final void dismiss() {
        if (a()) {
            this.f1667h.dismiss();
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final void e() {
        this.f1675q = false;
        g gVar = this.f1663d;
        if (gVar != null) {
            gVar.notifyDataSetChanged();
        }
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean f(s sVar) {
        boolean z10;
        if (sVar.hasVisibleItems()) {
            l lVar = new l(this.f1661b, sVar, this.f1671m, this.f1664e, this.f1666g, 0);
            m.a aVar = this.f1672n;
            lVar.f1656h = aVar;
            k kVar = lVar.f1657i;
            if (kVar != null) {
                kVar.c(aVar);
            }
            int size = sVar.f1603f.size();
            int i10 = 0;
            while (true) {
                if (i10 >= size) {
                    z10 = false;
                    break;
                }
                MenuItem item = sVar.getItem(i10);
                if (item.isVisible() && item.getIcon() != null) {
                    z10 = true;
                    break;
                }
                i10++;
            }
            lVar.f1655g = z10;
            k kVar2 = lVar.f1657i;
            if (kVar2 != null) {
                kVar2.m(z10);
            }
            lVar.j = this.f1669k;
            this.f1669k = null;
            this.f1662c.c(false);
            MenuPopupWindow menuPopupWindow = this.f1667h;
            int width = menuPopupWindow.f2040f;
            int iK = menuPopupWindow.k();
            if ((Gravity.getAbsoluteGravity(this.f1677s, this.f1670l.getLayoutDirection()) & 7) == 5) {
                width += this.f1670l.getWidth();
            }
            if (!lVar.b()) {
                if (lVar.f1653e != null) {
                    lVar.d(width, iK, true, true);
                }
            }
            m.a aVar2 = this.f1672n;
            if (aVar2 != null) {
                aVar2.c(sVar);
            }
            return true;
        }
        return false;
    }

    @Override // androidx.appcompat.view.menu.m
    public final boolean h() {
        return false;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void j(h hVar) {
    }

    @Override // androidx.appcompat.view.menu.k
    public final void l(View view) {
        this.f1670l = view;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void m(boolean z10) {
        this.f1663d.f1593c = z10;
    }

    @Override // androidx.appcompat.view.menu.p
    public final ListView n() {
        return this.f1667h.f2037c;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void o(int i10) {
        this.f1677s = i10;
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public final void onDismiss() {
        this.f1674p = true;
        this.f1662c.c(true);
        ViewTreeObserver viewTreeObserver = this.f1673o;
        if (viewTreeObserver != null) {
            if (!viewTreeObserver.isAlive()) {
                this.f1673o = this.f1671m.getViewTreeObserver();
            }
            this.f1673o.removeGlobalOnLayoutListener(this.f1668i);
            this.f1673o = null;
        }
        this.f1671m.removeOnAttachStateChangeListener(this.j);
        PopupWindow.OnDismissListener onDismissListener = this.f1669k;
        if (onDismissListener != null) {
            onDismissListener.onDismiss();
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
        this.f1667h.f2040f = i10;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void q(PopupWindow.OnDismissListener onDismissListener) {
        this.f1669k = onDismissListener;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void r(boolean z10) {
        this.f1678t = z10;
    }

    @Override // androidx.appcompat.view.menu.k
    public final void s(int i10) {
        this.f1667h.h(i10);
    }

    @Override // androidx.appcompat.view.menu.p
    public final void show() {
        View view;
        if (a()) {
            return;
        }
        if (this.f1674p || (view = this.f1670l) == null) {
            throw new IllegalStateException("StandardMenuPopup cannot be used without an anchor");
        }
        this.f1671m = view;
        MenuPopupWindow menuPopupWindow = this.f1667h;
        androidx.appcompat.widget.k kVar = menuPopupWindow.f2058z;
        androidx.appcompat.widget.k kVar2 = menuPopupWindow.f2058z;
        kVar.setOnDismissListener(this);
        menuPopupWindow.f2049p = this;
        menuPopupWindow.f2057y = true;
        kVar2.setFocusable(true);
        View view2 = this.f1671m;
        boolean z10 = this.f1673o == null;
        ViewTreeObserver viewTreeObserver = view2.getViewTreeObserver();
        this.f1673o = viewTreeObserver;
        if (z10) {
            viewTreeObserver.addOnGlobalLayoutListener(this.f1668i);
        }
        view2.addOnAttachStateChangeListener(this.j);
        menuPopupWindow.f2048o = view2;
        menuPopupWindow.f2045l = this.f1677s;
        boolean z11 = this.f1675q;
        Context context = this.f1661b;
        g gVar = this.f1663d;
        if (!z11) {
            this.f1676r = k.k(gVar, context, this.f1665f);
            this.f1675q = true;
        }
        menuPopupWindow.q(this.f1676r);
        kVar2.setInputMethodMode(2);
        Rect rect = this.f1648a;
        menuPopupWindow.f2056x = rect != null ? new Rect(rect) : null;
        menuPopupWindow.show();
        DropDownListView dropDownListView = menuPopupWindow.f2037c;
        dropDownListView.setOnKeyListener(this);
        if (this.f1678t) {
            h hVar = this.f1662c;
            if (hVar.f1609m != null) {
                FrameLayout frameLayout = (FrameLayout) LayoutInflater.from(context).inflate(R.layout.abc_popup_menu_header_item_layout, (ViewGroup) dropDownListView, false);
                TextView textView = (TextView) frameLayout.findViewById(android.R.id.title);
                if (textView != null) {
                    textView.setText(hVar.f1609m);
                }
                frameLayout.setEnabled(false);
                dropDownListView.addHeaderView(frameLayout, null, false);
            }
        }
        menuPopupWindow.l(gVar);
        menuPopupWindow.show();
    }
}
