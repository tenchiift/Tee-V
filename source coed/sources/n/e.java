package n;

import android.content.Context;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.view.menu.MenuItemWrapperICS;
import androidx.appcompat.view.menu.o;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e extends ActionMode {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f28521a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n.a f28522b;

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ActionMode.Callback f28523a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final Context f28524b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final ArrayList<e> f28525c = new ArrayList<>();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final v.g<Menu, Menu> f28526d = new v.g();

        public a(Context context, ActionMode.Callback callback) {
            this.f28524b = context;
            this.f28523a = callback;
        }

        public final e a(n.a aVar) {
            ArrayList<e> arrayList = this.f28525c;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                e eVar = arrayList.get(i10);
                if (eVar != null && eVar.f28522b == aVar) {
                    return eVar;
                }
            }
            e eVar2 = new e(this.f28524b, aVar);
            arrayList.add(eVar2);
            return eVar2;
        }

        public final boolean b(n.a aVar, MenuItem menuItem) {
            return this.f28523a.onActionItemClicked(a(aVar), new MenuItemWrapperICS(this.f28524b, (n0.b) menuItem));
        }

        public final boolean c(n.a aVar, Menu menu) {
            e eVarA = a(aVar);
            v.g<Menu, Menu> gVar = this.f28526d;
            Menu oVar = (Menu) gVar.get(menu);
            if (oVar == null) {
                oVar = new o(this.f28524b, (n0.a) menu);
                gVar.put(menu, oVar);
            }
            return this.f28523a.onCreateActionMode(eVarA, oVar);
        }
    }

    public e(Context context, n.a aVar) {
        this.f28521a = context;
        this.f28522b = aVar;
    }

    @Override // android.view.ActionMode
    public final void finish() {
        this.f28522b.c();
    }

    @Override // android.view.ActionMode
    public final View getCustomView() {
        return this.f28522b.d();
    }

    @Override // android.view.ActionMode
    public final Menu getMenu() {
        return new o(this.f28521a, this.f28522b.e());
    }

    @Override // android.view.ActionMode
    public final MenuInflater getMenuInflater() {
        return this.f28522b.f();
    }

    @Override // android.view.ActionMode
    public final CharSequence getSubtitle() {
        return this.f28522b.g();
    }

    @Override // android.view.ActionMode
    public final Object getTag() {
        return this.f28522b.f28507a;
    }

    @Override // android.view.ActionMode
    public final CharSequence getTitle() {
        return this.f28522b.h();
    }

    @Override // android.view.ActionMode
    public final boolean getTitleOptionalHint() {
        return this.f28522b.f28508b;
    }

    @Override // android.view.ActionMode
    public final void invalidate() {
        this.f28522b.i();
    }

    @Override // android.view.ActionMode
    public final boolean isTitleOptional() {
        return this.f28522b.j();
    }

    @Override // android.view.ActionMode
    public final void setCustomView(View view) {
        this.f28522b.k(view);
    }

    @Override // android.view.ActionMode
    public final void setSubtitle(int i10) {
        this.f28522b.l(i10);
    }

    @Override // android.view.ActionMode
    public final void setSubtitle(CharSequence charSequence) {
        this.f28522b.m(charSequence);
    }

    @Override // android.view.ActionMode
    public final void setTag(Object obj) {
        this.f28522b.f28507a = obj;
    }

    @Override // android.view.ActionMode
    public final void setTitle(int i10) {
        this.f28522b.n(i10);
    }

    @Override // android.view.ActionMode
    public final void setTitle(CharSequence charSequence) {
        this.f28522b.o(charSequence);
    }

    @Override // android.view.ActionMode
    public final void setTitleOptionalHint(boolean z10) {
        this.f28522b.p(z10);
    }
}
