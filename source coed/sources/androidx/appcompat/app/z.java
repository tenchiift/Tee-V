package androidx.appcompat.app;

import android.content.Context;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.Window;
import androidx.appcompat.widget.ActionMenuPresenter;
import androidx.appcompat.widget.ActionMenuView;
import androidx.appcompat.widget.Toolbar;
import androidx.appcompat.widget.v0;
import java.util.ArrayList;
import java.util.WeakHashMap;
import t0.i0;
import t0.p0;

/* JADX INFO: loaded from: classes.dex */
public final class z extends androidx.appcompat.app.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final v0 f1472a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Window.Callback f1473b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e f1474c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f1475d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1476e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f1477f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList<androidx.appcompat.app.a.b> f1478g = new ArrayList<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f1479h = new a();

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            z zVar = z.this;
            Window.Callback callback = zVar.f1473b;
            Menu menuT = zVar.t();
            androidx.appcompat.view.menu.h hVar = menuT instanceof androidx.appcompat.view.menu.h ? (androidx.appcompat.view.menu.h) menuT : null;
            if (hVar != null) {
                hVar.w();
            }
            try {
                menuT.clear();
                if (!callback.onCreatePanelMenu(0, menuT) || !callback.onPreparePanel(0, null, menuT)) {
                    menuT.clear();
                }
            } finally {
                if (hVar != null) {
                    hVar.v();
                }
            }
        }
    }

    public class b implements Toolbar.h {
        public b() {
        }
    }

    public final class c implements androidx.appcompat.view.menu.m.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f1482a;

        public c() {
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final void b(androidx.appcompat.view.menu.h hVar, boolean z10) {
            if (this.f1482a) {
                return;
            }
            this.f1482a = true;
            z zVar = z.this;
            zVar.f1472a.o();
            zVar.f1473b.onPanelClosed(108, hVar);
            this.f1482a = false;
        }

        @Override // androidx.appcompat.view.menu.m.a
        public final boolean c(androidx.appcompat.view.menu.h hVar) {
            z.this.f1473b.onMenuOpened(108, hVar);
            return true;
        }
    }

    public final class d implements androidx.appcompat.view.menu.h.a {
        public d() {
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final boolean a(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
            return false;
        }

        @Override // androidx.appcompat.view.menu.h.a
        public final void b(androidx.appcompat.view.menu.h hVar) {
            ActionMenuPresenter actionMenuPresenter;
            z zVar = z.this;
            Window.Callback callback = zVar.f1473b;
            ActionMenuView actionMenuView = zVar.f1472a.f2156a.f1936a;
            if (actionMenuView != null && (actionMenuPresenter = actionMenuView.f1766t) != null && actionMenuPresenter.k()) {
                callback.onPanelClosed(108, hVar);
            } else if (callback.onPreparePanel(0, null, hVar)) {
                callback.onMenuOpened(108, hVar);
            }
        }
    }

    public class e implements AppCompatDelegateImpl.b {
        public e() {
        }
    }

    public z(Toolbar toolbar, CharSequence charSequence, Window.Callback callback) {
        b bVar = new b();
        toolbar.getClass();
        v0 v0Var = new v0(toolbar, false);
        this.f1472a = v0Var;
        callback.getClass();
        this.f1473b = callback;
        v0Var.f2165k = callback;
        toolbar.setOnMenuItemClickListener(bVar);
        v0Var.setWindowTitle(charSequence);
        this.f1474c = new e();
    }

    @Override // androidx.appcompat.app.a
    public final boolean a() {
        return this.f1472a.b();
    }

    @Override // androidx.appcompat.app.a
    public final boolean b() {
        v0 v0Var = this.f1472a;
        Toolbar.f fVar = v0Var.f2156a.M;
        if (fVar == null || fVar.f1967b == null) {
            return false;
        }
        v0Var.collapseActionView();
        return true;
    }

    @Override // androidx.appcompat.app.a
    public final void c(boolean z10) {
        if (z10 == this.f1477f) {
            return;
        }
        this.f1477f = z10;
        ArrayList<androidx.appcompat.app.a.b> arrayList = this.f1478g;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).a();
        }
    }

    @Override // androidx.appcompat.app.a
    public final int d() {
        return this.f1472a.f2157b;
    }

    @Override // androidx.appcompat.app.a
    public final Context e() {
        return this.f1472a.f2156a.getContext();
    }

    @Override // androidx.appcompat.app.a
    public final boolean f() {
        v0 v0Var = this.f1472a;
        Toolbar toolbar = v0Var.f2156a;
        a aVar = this.f1479h;
        toolbar.removeCallbacks(aVar);
        Toolbar toolbar2 = v0Var.f2156a;
        WeakHashMap<View, p0> weakHashMap = i0.f33904a;
        toolbar2.postOnAnimation(aVar);
        return true;
    }

    @Override // androidx.appcompat.app.a
    public final void g() {
    }

    @Override // androidx.appcompat.app.a
    public final void h() {
        this.f1472a.f2156a.removeCallbacks(this.f1479h);
    }

    @Override // androidx.appcompat.app.a
    public final boolean i(int i10, KeyEvent keyEvent) {
        Menu menuT = t();
        if (menuT == null) {
            return false;
        }
        menuT.setQwertyMode(KeyCharacterMap.load(keyEvent.getDeviceId()).getKeyboardType() != 1);
        return menuT.performShortcut(i10, keyEvent, 0);
    }

    @Override // androidx.appcompat.app.a
    public final boolean j(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 1) {
            k();
        }
        return true;
    }

    @Override // androidx.appcompat.app.a
    public final boolean k() {
        return this.f1472a.f2156a.u();
    }

    @Override // androidx.appcompat.app.a
    public final void l(boolean z10) {
    }

    @Override // androidx.appcompat.app.a
    public final void m(boolean z10) {
        v0 v0Var = this.f1472a;
        v0Var.i((v0Var.f2157b & (-5)) | 4);
    }

    @Override // androidx.appcompat.app.a
    public final void n() {
        this.f1472a.l();
    }

    @Override // androidx.appcompat.app.a
    public final void o(boolean z10) {
    }

    @Override // androidx.appcompat.app.a
    public final void p(String str) {
        this.f1472a.j(str);
    }

    @Override // androidx.appcompat.app.a
    public final void q(String str) {
        this.f1472a.setTitle(str);
    }

    @Override // androidx.appcompat.app.a
    public final void r(CharSequence charSequence) {
        this.f1472a.setWindowTitle(charSequence);
    }

    public final Menu t() {
        boolean z10 = this.f1476e;
        v0 v0Var = this.f1472a;
        if (!z10) {
            c cVar = new c();
            d dVar = new d();
            Toolbar toolbar = v0Var.f2156a;
            toolbar.N = cVar;
            toolbar.O = dVar;
            ActionMenuView actionMenuView = toolbar.f1936a;
            if (actionMenuView != null) {
                actionMenuView.u = cVar;
                actionMenuView.f1767v = dVar;
            }
            this.f1476e = true;
        }
        return v0Var.f2156a.getMenu();
    }
}
