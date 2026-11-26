package n;

import android.content.Context;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import androidx.appcompat.app.AppCompatDelegateImpl;
import androidx.appcompat.widget.ActionBarContextView;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class d extends a implements androidx.appcompat.view.menu.h.a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Context f28515c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ActionBarContextView f28516d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AppCompatDelegateImpl.d f28517e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public WeakReference<View> f28518f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f28519g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public androidx.appcompat.view.menu.h f28520h;

    @Override // androidx.appcompat.view.menu.h.a
    public final boolean a(androidx.appcompat.view.menu.h hVar, MenuItem menuItem) {
        return this.f28517e.f1330a.b(this, menuItem);
    }

    @Override // androidx.appcompat.view.menu.h.a
    public final void b(androidx.appcompat.view.menu.h hVar) {
        i();
        this.f28516d.i();
    }

    @Override // n.a
    public final void c() {
        if (this.f28519g) {
            return;
        }
        this.f28519g = true;
        this.f28517e.a(this);
    }

    @Override // n.a
    public final View d() {
        WeakReference<View> weakReference = this.f28518f;
        if (weakReference != null) {
            return weakReference.get();
        }
        return null;
    }

    @Override // n.a
    public final androidx.appcompat.view.menu.h e() {
        return this.f28520h;
    }

    @Override // n.a
    public final MenuInflater f() {
        return new f(this.f28516d.getContext());
    }

    @Override // n.a
    public final CharSequence g() {
        return this.f28516d.getSubtitle();
    }

    @Override // n.a
    public final CharSequence h() {
        return this.f28516d.getTitle();
    }

    @Override // n.a
    public final void i() {
        this.f28517e.b(this, this.f28520h);
    }

    @Override // n.a
    public final boolean j() {
        return this.f28516d.f1712s;
    }

    @Override // n.a
    public final void k(View view) {
        this.f28516d.setCustomView(view);
        this.f28518f = view != null ? new WeakReference<>(view) : null;
    }

    @Override // n.a
    public final void l(int i10) {
        m(this.f28515c.getString(i10));
    }

    @Override // n.a
    public final void m(CharSequence charSequence) {
        this.f28516d.setSubtitle(charSequence);
    }

    @Override // n.a
    public final void n(int i10) {
        o(this.f28515c.getString(i10));
    }

    @Override // n.a
    public final void o(CharSequence charSequence) {
        this.f28516d.setTitle(charSequence);
    }

    @Override // n.a
    public final void p(boolean z10) {
        this.f28508b = z10;
        this.f28516d.setTitleOptional(z10);
    }
}
