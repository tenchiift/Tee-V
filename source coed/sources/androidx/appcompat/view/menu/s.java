package androidx.appcompat.view.menu;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class s extends h implements SubMenu {
    public final j A;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final h f1682z;

    public s(Context context, h hVar, j jVar) {
        super(context);
        this.f1682z = hVar;
        this.A = jVar;
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean d(j jVar) {
        return this.f1682z.d(jVar);
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean e(h hVar, MenuItem menuItem) {
        return super.e(hVar, menuItem) || this.f1682z.e(hVar, menuItem);
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean f(j jVar) {
        return this.f1682z.f(jVar);
    }

    @Override // android.view.SubMenu
    public final MenuItem getItem() {
        return this.A;
    }

    @Override // androidx.appcompat.view.menu.h
    public final String j() {
        j jVar = this.A;
        int i10 = jVar != null ? jVar.f1623a : 0;
        if (i10 == 0) {
            return null;
        }
        return r.f(i10, "android:menu:actionviewstates:");
    }

    @Override // androidx.appcompat.view.menu.h
    public final h k() {
        return this.f1682z.k();
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean m() {
        return this.f1682z.m();
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean n() {
        return this.f1682z.n();
    }

    @Override // androidx.appcompat.view.menu.h
    public final boolean o() {
        return this.f1682z.o();
    }

    @Override // androidx.appcompat.view.menu.h, android.view.Menu
    public final void setGroupDividerEnabled(boolean z10) {
        this.f1682z.setGroupDividerEnabled(z10);
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderIcon(int i10) {
        u(0, null, i10, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderIcon(Drawable drawable) {
        u(0, null, 0, drawable, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderTitle(int i10) {
        u(i10, null, 0, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderTitle(CharSequence charSequence) {
        u(0, charSequence, 0, null, null);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setHeaderView(View view) {
        u(0, null, 0, null, view);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setIcon(int i10) {
        this.A.setIcon(i10);
        return this;
    }

    @Override // android.view.SubMenu
    public final SubMenu setIcon(Drawable drawable) {
        this.A.setIcon(drawable);
        return this;
    }

    @Override // androidx.appcompat.view.menu.h, android.view.Menu
    public final void setQwertyMode(boolean z10) {
        this.f1682z.setQwertyMode(z10);
    }
}
